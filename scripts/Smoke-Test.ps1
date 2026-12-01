param()

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$project = Join-Path $root 'src\StudyDesk'
$assembly = Join-Path $project 'bin\Debug\net10.0\StudyDesk.dll'
$temporaryDirectory = Join-Path ([IO.Path]::GetTempPath()) ("StudyDesk-Smoke-" + [Guid]::NewGuid().ToString('N'))
$dataPath = Join-Path $temporaryDirectory 'state.json'
$server = $null
$script:checks = 0

function Assert-True([bool] $Condition, [string] $Message) {
    if (-not $Condition) { throw "FAIL: $Message" }
    $script:checks++
}

function Start-StudyServer {
    $listener = [Net.Sockets.TcpListener]::new([Net.IPAddress]::Loopback, 0)
    $listener.Start()
    $port = $listener.LocalEndpoint.Port
    $listener.Stop()
    $script:baseUrl = "http://127.0.0.1:$port"
    $stdout = Join-Path $temporaryDirectory ("stdout-" + [Guid]::NewGuid().ToString('N') + '.log')
    $stderr = Join-Path $temporaryDirectory ("stderr-" + [Guid]::NewGuid().ToString('N') + '.log')
    $script:server = Start-Process -FilePath 'dotnet' -ArgumentList @(
        "`"$assembly`"", '--urls', $script:baseUrl, '--StudyDataPath', "`"$dataPath`""
    ) -WorkingDirectory $project -PassThru -WindowStyle Hidden -RedirectStandardOutput $stdout -RedirectStandardError $stderr
    $deadline = [DateTime]::UtcNow.AddSeconds(25)
    while ([DateTime]::UtcNow -lt $deadline) {
        if ($script:server.HasExited) {
            throw ("StudyDesk exited during startup.`n" + (Get-Content $stderr -Raw) + (Get-Content $stdout -Raw))
        }
        try {
            $null = Invoke-WebRequest "$script:baseUrl/api/state" -UseBasicParsing -TimeoutSec 2
            return
        }
        catch [System.Net.WebException] {
            if ($_.Exception.Response) { throw }
            Start-Sleep -Milliseconds 150
        }
    }
    throw "StudyDesk did not become ready at $script:baseUrl."
}

function Stop-StudyServer {
    if ($script:server -and -not $script:server.HasExited) {
        Stop-Process -Id $script:server.Id
        $script:server.WaitForExit()
    }
    $script:server = $null
}

function Request([string] $Method, [string] $Path, $Body = $null) {
    $parameters = @{
        Uri = "$script:baseUrl$Path"
        Method = $Method
        UseBasicParsing = $true
        TimeoutSec = 10
    }
    if ($null -ne $Body) {
        $parameters.ContentType = 'application/json'
        $parameters.Body = ConvertTo-Json -InputObject $Body -Depth 20 -Compress
    }
    Invoke-WebRequest @parameters
}

function Assert-Status([int] $Expected, [string] $Method, [string] $Path, $Body = $null) {
    try { $actual = [int](Request $Method $Path $Body).StatusCode }
    catch {
        if (-not $_.Exception.Response) { throw }
        $actual = [int]$_.Exception.Response.StatusCode
    }
    Assert-True ($actual -eq $Expected) "$Method $Path expected $Expected, got $actual"
}

try {
    $null = New-Item -ItemType Directory -Path $temporaryDirectory
    & dotnet build $project --nologo
    if ($LASTEXITCODE -ne 0) { throw 'dotnet build failed.' }
    Start-StudyServer
    $page = Request 'GET' '/'
    Assert-True ($page.Content.Contains('StudyDesk') -and $page.Content.Contains('id="labs"')) 'Workbook page is served.'
    $js = (Request 'GET' '/app.js').Content
    Assert-True ($js.Contains('textContent') -and -not $js.Contains('innerHTML')) 'Browser uses text rendering, not HTML injection.'

    $curriculum = (Request 'GET' '/api/curriculum').Content | ConvertFrom-Json
    Assert-True ($curriculum.domains.Count -eq 6) 'Six unique official domains.'
    Assert-True (@($curriculum.domains.id | Select-Object -Unique).Count -eq 6) 'Domain IDs are unique.'
    Assert-True ($curriculum.labs.Count -eq 10) 'Ten labs.'
    Assert-True (@($curriculum.labs.id | Select-Object -Unique).Count -eq 10) 'Lab IDs are unique.'
    $questionCount = 0
    foreach ($lab in $curriculum.labs) {
        Assert-True ($lab.steps.Count -gt 0 -and $lab.acceptance.Count -gt 0 -and
            -not [string]::IsNullOrWhiteSpace($lab.challenge) -and $lab.concepts.Count -gt 0) "$($lab.id) has guidance, challenge, concepts, and evidence criteria."
        Assert-True ($lab.questions.Count -gt 0 -and $lab.resources.Count -gt 0) "$($lab.id) has checks and official resources."
        foreach ($domain in $lab.domains) {
            Assert-True ($curriculum.domains.id -contains $domain) "$($lab.id) maps to a known domain."
        }
        foreach ($question in $lab.questions) {
            $questionCount++
            Assert-True ($question.answer -ge 0 -and $question.answer -lt $question.choices.Count -and
                -not [string]::IsNullOrWhiteSpace($question.explanation)) "$($lab.id) has valid answer keys and feedback."
        }
    }
    Assert-True ($questionCount -eq 20) 'Twenty original knowledge checks.'
    foreach ($domain in $curriculum.domains) {
        Assert-True (@($curriculum.labs | Where-Object { $_.domains -contains $domain.id }).Count -gt 0) "$($domain.id) has mapped labs."
    }
    $initial = (Request 'GET' '/api/state').Content | ConvertFrom-Json
    Assert-True ($initial.tickets.Count -eq 0) 'Isolated store starts without tickets.'

    Assert-Status 400 'POST' '/api/tickets' @{}
    Assert-Status 400 'POST' '/api/tickets' @{ title = $null }
    Assert-Status 400 'POST' '/api/tickets' @{ title = '   ' }
    Assert-Status 400 'POST' '/api/tickets' @{ title = ('x' * 121) }
    Assert-Status 201 'POST' '/api/tickets' @{ title = ('x' * 120) }
    $syntheticTitle = '<img src=x onerror=alert(1)> synthetic'
    $ticketResponse = Request 'POST' '/api/tickets' @{ title = "  $syntheticTitle  " }
    $ticket = $ticketResponse.Content | ConvertFrom-Json
    Assert-True ($ticketResponse.StatusCode -eq 201 -and $ticket.title -eq $syntheticTitle) 'Ticket is created, trimmed, and preserved as text.'
    Assert-Status 200 'GET' "/api/tickets/$($ticket.id)"
    Assert-Status 400 'PATCH' "/api/tickets/$($ticket.id)" @{}
    Assert-Status 204 'PATCH' "/api/tickets/$($ticket.id)" @{ closed = $true }
    $unknownId = [Guid]::NewGuid()
    Assert-Status 404 'PATCH' "/api/tickets/$unknownId" @{ closed = $true }
    Assert-Status 404 'GET' "/api/tickets/$unknownId"

    $progress = @{ status = 'in-progress'; mode = 'hands-on'; evidence = '<script>synthetic evidence</script>'; answers = @(-1, -1) }
    $saved = (Request 'PUT' '/api/progress/l01' $progress).Content | ConvertFrom-Json
    Assert-True ($saved.correct -eq 0 -and $saved.status -eq 'in-progress') 'Incomplete answers can be saved.'
    $progress.status = 'completed'
    Assert-Status 400 'PUT' '/api/progress/l01' $progress
    $progress.answers = @($curriculum.labs[0].questions | ForEach-Object { $_.answer })
    $progress.evidence = ' '
    Assert-Status 400 'PUT' '/api/progress/l01' $progress
    $progress.evidence = ('x' * 8001)
    Assert-Status 400 'PUT' '/api/progress/l01' $progress
    $progress.evidence = '<script>synthetic evidence</script>'
    $progress.status = 'invalid'
    Assert-Status 400 'PUT' '/api/progress/l01' $progress
    $progress.status = 'completed'
    $progress.mode = 'invalid'
    Assert-Status 400 'PUT' '/api/progress/l01' $progress
    $progress.mode = 'hands-on'
    $progress.answers = @(999, 0)
    Assert-Status 400 'PUT' '/api/progress/l01' $progress
    $progress.answers = @(0)
    Assert-Status 400 'PUT' '/api/progress/l01' $progress
    $progress.answers = $null
    Assert-Status 400 'PUT' '/api/progress/l01' $progress
    $progress.answers = @($curriculum.labs[0].questions | ForEach-Object { $_.answer })
    Assert-Status 404 'PUT' '/api/progress/unknown-lab' $progress
    $saved = (Request 'PUT' '/api/progress/l01' $progress).Content | ConvertFrom-Json
    Assert-True ($saved.correct -eq 2 -and $saved.status -eq 'completed') 'Valid completed lab is persisted with score.'

    $conceptual = @{
        status = 'completed'
        mode = 'hands-on'
        evidence = 'Synthetic lifecycle teach-back.'
        answers = @($curriculum.labs[6].questions | ForEach-Object { $_.answer })
    }
    Assert-Status 400 'PUT' '/api/progress/l07' $conceptual
    $conceptual.mode = 'conceptual'
    Assert-Status 200 'PUT' '/api/progress/l07' $conceptual
    Assert-Status 400 'PUT' '/api/progress/l01' @{}

    Stop-StudyServer
    Start-StudyServer
    $persisted = (Request 'GET' '/api/state').Content | ConvertFrom-Json
    $persistedTicket = $persisted.tickets | Where-Object { $_.id -eq $ticket.id }
    Assert-True ($persistedTicket.closed -and $persistedTicket.title -eq $syntheticTitle) 'Ticket title and closed status survive restart.'
    Assert-True ($persisted.progress.l01.status -eq 'completed' -and
        $persisted.progress.l01.evidence -eq $progress.evidence -and
        $persisted.progress.l01.correct -eq 2) 'Quiz answers, evidence, and completion survive restart.'
    Assert-True ($persisted.progress.l07.mode -eq 'conceptual') 'Conceptual classification survives restart.'
    Assert-Status 204 'PATCH' "/api/tickets/$($ticket.id)" @{ closed = $false }
    $reopened = (Request 'GET' "/api/tickets/$($ticket.id)").Content | ConvertFrom-Json
    Assert-True (-not $reopened.closed) 'A closed ticket can be reopened.'
    Write-Host "PASS: $script:checks checks, including restart persistence, validation, and curriculum coverage."
}
finally {
    Stop-StudyServer
    if (Test-Path -LiteralPath $temporaryDirectory) {
        Remove-Item -LiteralPath $temporaryDirectory -Recurse -Force
    }
}
