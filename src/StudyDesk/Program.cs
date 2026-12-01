using System.Text.Json;
using StudyDesk;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddProblemDetails();
var curriculum = JsonSerializer.Deserialize<Curriculum>(
    File.ReadAllText(Path.Combine(builder.Environment.ContentRootPath, "curriculum.json")),
    new JsonSerializerOptions(JsonSerializerDefaults.Web))
    ?? throw new InvalidDataException("The curriculum is empty.");
builder.Services.AddSingleton(curriculum);
builder.Services.AddSingleton(new StudyStore(
    builder.Configuration["StudyDataPath"]
    ?? Path.Combine(builder.Environment.ContentRootPath, "App_Data", "study.json")));

var app = builder.Build();
app.UseExceptionHandler();
app.UseDefaultFiles();
app.UseStaticFiles();

app.MapGet("/api/curriculum", () => curriculum);
app.MapGet("/api/state", (StudyStore store) => store.Read());
app.MapPost("/api/tickets", (TicketRequest request, StudyStore store) =>
{
    if (string.IsNullOrWhiteSpace(request.Title) || request.Title.Trim().Length > 120)
        return Results.ValidationProblem(new Dictionary<string, string[]>
        {
            ["title"] = ["Enter a title between 1 and 120 characters."]
        });

    var ticket = new Ticket(Guid.NewGuid(), request.Title.Trim(), false);
    store.Update(state => state with { Tickets = [.. state.Tickets, ticket] });
    return Results.Created($"/api/tickets/{ticket.Id}", ticket);
});
app.MapGet("/api/tickets/{id:guid}", (Guid id, StudyStore store) =>
    store.Read().Tickets.FirstOrDefault(ticket => ticket.Id == id) is { } ticket
        ? Results.Ok(ticket) : Results.NotFound());
app.MapPatch("/api/tickets/{id:guid}", (Guid id, TicketUpdate request, StudyStore store) =>
{
    if (request.Closed is null)
        return Results.Problem("A boolean closed value is required.", statusCode: 400);
    var found = false;
    store.Update(state =>
    {
        found = state.Tickets.Any(ticket => ticket.Id == id);
        return found ? state with
        {
            Tickets = state.Tickets.Select(ticket =>
                ticket.Id == id ? ticket with { Closed = request.Closed.Value } : ticket).ToArray()
        } : state;
    });
    return found ? Results.NoContent() : Results.NotFound();
});
app.MapPut("/api/progress/{id}", (string id, ProgressRequest request, StudyStore store) =>
{
    var lab = curriculum.Labs.FirstOrDefault(lab => lab.Id == id);
    if (lab is null)
        return Results.NotFound();
    if (request.Status is not ("not-started" or "in-progress" or "completed")
        || !lab.Modes.Contains(request.Mode ?? "")
        || request.Evidence is null || request.Evidence.Length > 8000
        || request.Answers is null || request.Answers.Length != lab.Questions.Length
        || request.Answers.Where((answer, index) =>
            answer < -1 || answer >= lab.Questions[index].Choices.Length).Any())
        return Results.Problem("Invalid status, mode, evidence, or quiz answers.", statusCode: 400);

    var correct = lab.Questions.Where((question, index) =>
        question.Answer == request.Answers[index]).Count();
    if (request.Status == "completed"
        && (string.IsNullOrWhiteSpace(request.Evidence) || correct != lab.Questions.Length))
        return Results.Problem(
            "Completion requires evidence and every knowledge check correct. Save in progress to see feedback.",
            statusCode: 400);

    var progress = new LabProgress(request.Status, request.Mode!, request.Evidence,
        request.Answers, correct, DateTimeOffset.UtcNow);
    store.Update(state => state with
    {
        Progress = new Dictionary<string, LabProgress>(state.Progress) { [id] = progress }
    });
    return Results.Ok(progress);
});

app.Run();
