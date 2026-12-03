# StudyDesk detailed setup and reference

[Back to START HERE](../README.md).

Use this guide only when you need
extra setup help, background, or backup and maintenance instructions.
All terminal commands in this guide run from the project root, not this docs folder.

## What we will use to study

- We will use **StudyDesk**, a small **C# / ASP.NET Core 10** ticket-board
  application, as our practice project for the GitHub Copilot GH-300 exam.
- This repository contains a working starter app. You will run it first;
  you do not need to create a new project or build it from scratch.
- You will use Copilot to understand the existing code, add ticket features,
  write tests, and review changes. The goal is to practice using Copilot
  responsibly, not just to finish a C# application.
- The same app provides your study workbook: 10 guided labs, 10 independent
  challenges, and 20 knowledge-check questions with explanations, mapped to
  all six exam domains.
- Your lab progress and study notes are saved locally. Hands-on practice is
  tracked separately from conceptual study and access-restricted alternatives.
- Complete [Prerequisites - what you need before starting](#prerequisites---what-you-need-before-starting)
  once, then use the [Startup checklist - do these steps now](#startup-checklist---do-these-steps-now)
  to launch the app and begin L01. We will refine
  the instructions as you work through them. All app screens use dark mode.

**Returning after a disconnected chat?** Start with the
[project log and handoff](PROJECT-LOG.md) for decisions, meaningful changes,
verified results, and next steps. Keep it updated as the project evolves.

Designed for intermediate experience, flexible study time, and a tentative
early-January 2027 exam. No Azure deployment, AI API key, or Azure spending is needed.
**Your Azure subscription does not itself grant GitHub Copilot access.**

## Prerequisites - what you need before starting

[Back to START HERE](../README.md#1-get-ready---once) - Step 1: Get ready.

Complete these items once, in order. If an item is already set up, keep it and
move to the next item; do not reinstall tools, recheck the same account, or
create another repository. Copilot sign-in inside VS Code is covered in L01.

- **A GitHub account.** This is required for the GitHub Copilot exercises.
  Use your existing personal account if you have one; you do not need a second
  account just for this course. Keep practice in a separate repository under
  your personal account, and use synthetic data.
  Make the repository private if you do not want to publish your code.
  If you do not have a personal account,
  [create a free GitHub account](https://github.com/signup).
  You will use the same account on GitHub.com and when signing into Copilot
  in VS Code. An Azure or Microsoft account alone is not a substitute.
- **GitHub Copilot access on that account.** A GitHub account does not
  automatically include every Copilot feature. Open
  [your personal Copilot settings](https://github.com/settings/copilot)
  after signing in and look at the plan/status panel near the top.
  **New account?** Copilot Free may already be available; if not, use an
  explicitly Free setup option when offered, not a paid trial. Follow the
  [new-account steps](ACCESS.md#if-you-just-created-your-github-account).
  A message such as **"GitHub Copilot Enterprise is active for your account"**
  confirms access; you do not need to buy another plan.
  For managed accounts, not-enabled/setup prompts, active plans, trials, expired access, limits,
  policy blocks, and editor problems, see
  [the access-state table and actions](ACCESS.md#match-the-state-to-the-next-action).
- **The .NET 10 SDK**, not just the runtime. This builds and runs StudyDesk.
  Get it from the [official .NET 10 download page](https://dotnet.microsoft.com/en-us/download/dotnet/10.0)
  if it is not already installed.
- **VS Code with Microsoft's C# extension installed and enabled.**
  This adds C# code completion, error diagnostics, and code navigation.
  To set it up in VS Code:
  1. Press **Ctrl+Shift+X** to open the **Extensions** view.
  2. Search for **C#** and select **C#**, published by **Microsoft**.
     The exact extension ID is `ms-dotnettools.csharp`; you can search for
     `@id:ms-dotnettools.csharp` to avoid similarly named extensions.
     Here is its [official Marketplace page](https://marketplace.visualstudio.com/items?itemName=ms-dotnettools.csharp).
  3. Click **Install**. If it is already installed but disabled, choose **Enable**
     for this workspace. Reload VS Code if prompted.
  4. Open this project's [src/StudyDesk/Program.cs](../src/StudyDesk/Program.cs)
     **in the VS Code editor**, not in a browser or terminal:
     - Press **Ctrl+Shift+E** to show the file Explorer on the left.
     - Expand **src**, then **StudyDesk**, then click **Program.cs**.
     - Alternatively, press **Ctrl+P**, type `src\StudyDesk\Program.cs`, and
       press **Enter**.
     - This file already exists in the starter project; do not create a new one.
       Let the C# tooling finish loading. With the .NET SDK installed, hover over
       `WebApplication` near the top of the file: a type-information popup
       confirms language support beyond text coloring.

  Already using Microsoft's **C# Dev Kit**? It installs the C# extension as a
  dependency, so you do not need a second copy. Dev Kit provides additional
  project/testing tools but is not required for this project's command-line
  build and smoke checks.
- **PowerShell and a web browser.** PowerShell runs the setup and test commands;
  your browser displays the local study workbook.
- **Internet access** for GitHub sign-in, Copilot, documentation, and initial
  project restore. **Git** is needed for the personal-repository setup and Git
  exercises; it is not needed merely to run the local workbook.
- **Your own practice repository.** Use your personal practice copy
  for code changes and later pull requests. Complete the
  [step-by-step repository setup guide](REPOSITORY-SETUP.md) now if needed;
  its verification path lets you keep an existing correctly configured practice
  repository. After this final prerequisite, go to the
  [Startup checklist - do these steps now](#startup-checklist---do-these-steps-now).

**Not required:** an Azure account, Azure subscription, AI API key, paid cloud
deployment, or access to an employer's GitHub organization. StudyDesk runs
locally without a GitHub login; the account and Copilot access are for the
hands-on Copilot exercises. Organization-only labs have conceptual alternatives.

**Sign-in reminder:** use official GitHub/Copilot sign-in flows. StudyDesk itself
requires no login: never enter credentials into the workbook. Keep it local and
use synthetic data only. See the [sign-in safety details](ACCESS.md#sign-in-safety-boundary)
for permissions and storage limitations.

[Back to START HERE](../README.md#1-get-ready---once) - continue with the next
unfinished item in Step 1. No need to read the rest of this guide now.

## How the study process works

You do not need to read this entire guide or finish a course before doing a lab.
Reading and practice happen together, one lab at a time.

1. **Set up once.** Complete the
   [prerequisites](#prerequisites---what-you-need-before-starting), then the
   [startup checklist](#startup-checklist---do-these-steps-now).
   This gets your learning environment ready; it is not the whole first lab.
2. **Switch to the app and begin L01.** Read that lab's objectives, access
   requirements, and concepts. Use its official reading links for the topic you
   are about to practice, not as a requirement to read all the documentation.
3. **Read a step, then do it.** Work through the guided instructions in your
   editor, terminal, or GitHub account. Return to the app to check what comes
   next. Use the independent challenge afterward if you want extra practice.
4. **Check and record what you learned.** Answer the lab's knowledge checks,
   save as `in-progress` for feedback, and record your observations and results.
   Mark it `completed` when you meet its acceptance criteria and all answers
   are correct. Use conceptual mode when you could not perform the tool steps.
5. **Continue to the next lab.** Repeat the same read/practice/check cycle for
   L02 onward. You can stop mid-lab and save your work.

Your route is: **README setup -> L01 reading and practice -> L01 checks and
notes -> L02**, and so on. The remaining guide sections are reference material,
not reading you must finish before L01.

## Set up the app before L01

### Starting from a fresh clone

You now have the project files on your computer, but StudyDesk is not running
yet. The [Startup checklist - do these steps now](#startup-checklist---do-these-steps-now)
section in this guide walks you through starting its local server and opening
the study workbook in your browser. The server runs on your own computer;
nothing is deployed to Azure.

### Startup checklist - do these steps now

**First time here? You do not need to have built or started anything yet.**
The steps below take the supplied project files and turn them into a running
workbook. You do not need to write any code.

1. **Open the folder you just cloned.** In VS Code's **top menu bar**, choose
   **File > Open Folder**. In the folder picker, browse to your cloned folder
   (for example, **GH300-Practice**), select it, and click **Select Folder**.
   Open the **root** of that folder, not src, StudyDesk, or docs inside it.
   "Root" means the top-level project folder: README.md, src, and scripts should
   appear directly inside it in the Explorer on the left.
   No project files yet? Follow [Get the project](REPOSITORY-SETUP.md), then
   return here. For missing tools, use the
   [tool setup instructions](#prerequisites---what-you-need-before-starting).
2. **Open a terminal.** In VS Code's **top menu bar**, choose
   **Terminal > New Terminal**. If Terminal is hidden, look in the **...**
   overflow menu. A terminal panel opens at the bottom of VS Code.
   Use **PowerShell**. It normally starts in the folder you opened, but the
   starting directory matters: the commands below use paths relative to it.
   Run `Get-Location` to display the current folder's full path.
   If it is your cloned root folder, no directory change is needed.
   Otherwise, run the following in that bottom terminal, replacing the example
   path with your cloned folder's actual full path (keep the quotes):

   ```powershell
   Set-Location "C:\path\to\GH300-Practice"
   ```

   Run `Get-ChildItem` to list the folder's contents. You should see README.md,
   src, and scripts. Stay in this root folder for all commands below; do not
   change into src, StudyDesk, or docs.
3. **Build the app.** Paste this command into the terminal and press Enter:

   ```powershell
   dotnet build .\src\StudyDesk
   ```

   This compiles the supplied C# code into an app you can run. Wait for
   **Build succeeded** before continuing. The first build may take longer
   while .NET downloads the required components.
4. **Test the app.** In the same terminal, run:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\Smoke-Test.ps1
   ```

   This checks the app using temporary made-up data, not your saved progress.
   Wait for **PASS** before continuing.
5. **Start the app.** In the same terminal, run:

   ```powershell
   dotnet run --project .\src\StudyDesk
   ```

   This last command starts StudyDesk as a **local website** at
   **http://localhost:5080**, using **Kestrel, the web server built into ASP.NET
   Core (.NET)**. The .NET app runs its own web server on your computer:
   **this does not use IIS**, and no separate web-server installation or
   configuration is needed. Unlike build and test, **it does not
   return to the terminal prompt while the app is running**.
   When you see **Now listening on: http://localhost:5080**, the app is ready:
   stop waiting and go to step 6. Leave the terminal open to keep the server
   running. Press Ctrl+C only when you want to stop the server and app.
6. **Open the workbook.** Open **http://localhost:5080** in your browser.
   You should see the StudyDesk home page. Nothing is deployed to the internet.
7. **Begin L01.** Click **Begin L01** on the home page and follow that lab's
   reading and guided steps. You do not need to read the rest of this guide first.

**If a command fails:** stop at that step. Keep the error message and get help
before running the next command.

**Returning later?** If the workbook is still running, open its browser page
and continue; do not start a second copy. If you stopped it without changing
code, use step 5 to start it again. After code changes, repeat build and test
before starting it. If L01 asks for checks you just ran on unchanged code,
use those results.

Optional VS Code tasks are available for building, running, and smoke checks.
Stop the run task or press Ctrl+C in its terminal when finished.

## Official objectives, verified first

Checked **December 1, 2026**, against the
[official English GH-300 study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/gh-300),
which specifies **skills measured as of August 7, 2026**.

| Domain | Official weight | Primary labs |
| --- | --- | --- |
| Use GitHub Copilot responsibly | 15-20% | L02, L04, L08 |
| Use GitHub Copilot features | 25-30% | L01, L04-L06, L09 |
| Understand GitHub Copilot data and architecture | 10-15% | L07 |
| Apply prompt engineering and context crafting | 10-15% | L02, L04 |
| Improve developer productivity with GitHub Copilot | 10-15% | L01-L03, L06 |
| Configure privacy, content exclusions, and safeguards | 10-15% | L08-L09 |

The official page duplicates the features domain in its overview; this project
uses the **six detailed domain sections**, not seven domains or doubled weighting.
The ranges are official coverage ranges, not an allocation this app normalizes.

**Product/exam discrepancy:** the guide still names Spark, but GitHub's
[official retirement notice](https://blog.github.com/changelog/2026-08-04-upcoming-deprecation-of-github-spark-on-github-com/)
says new apps stopped on August 4 and the experience retired in August 2026.
L06 teaches its historical purpose conceptually, not through an impossible live lab.
Recheck the guide 7-10 days before the actual exam.

- [Objective-by-objective map and coverage checklist](OBJECTIVES.md)
- [Licenses, roles, costs, and conceptual alternatives](ACCESS.md)
- [Flexible schedule and progress rules](STUDY-PLAN.md)

## What you build

The working baseline creates, lists, closes, reopens, and persists tickets.
Labs add search, filtering, validation tests, count displays, and an independent
feature. Use only synthetic tickets. Do not pre-solve every challenge with a
single agent prompt: compare approaches and record why you accepted or rejected
the results.

The browser workbook contains step-by-step guidance, starter prompts, independent
challenges, acceptance criteria, official reading, and quiz explanations.
Its source is [curriculum.json](../src/StudyDesk/curriculum.json).

| Lab | Focus | Evidence classification |
| --- | --- | --- |
| L01 | Setup, inline suggestions, Chat, request flow | Hands-on + concepts |
| L02 | Responsible use, zero/few-shot prompts, search | Hands-on + concepts |
| L03 | Unit/integration tests, refactoring, synthetic data, measurement | Hands-on + concepts |
| L04 | Scoped edits, agents, sessions, subagents, MCP | Hands-on if supported; otherwise conceptual |
| L05 | Standalone Copilot CLI and reviewed scripts | Hands-on if available; otherwise conceptual |
| L06 | Review, PR summaries, Spaces; historical Spark | Mixed; Spark always conceptual |
| L07 | Data flow, filtering, lifecycle, LLM limits | Conceptual only |
| L08 | Privacy, exclusions, public-code filtering, troubleshooting | Restricted hands-on or conceptual |
| L09 | Org policies, audit logs, subscription API | Restricted hands-on or conceptual |
| L10 | Independent feature and six-domain teach-back | Hands-on + conceptual review |

## Progress and data safety

Tickets, quiz answers, evidence, status, evidence type, and update times persist in
`src\StudyDesk\App_Data\study.json`, excluded from Git. The app writes a temporary
file then replaces the data file; write errors are surfaced, not reported as saved.
Only one process should use a given data file. This is **single-user local storage**,
not a multi-instance database.

- `hands-on` means you actually performed the lab's required tool interactions.
- `conceptual` means explanation, reading, or an access-restricted substitute.
- Conceptual completions never increment the hands-on count.
- Evidence is self-reported: passing a quiz cannot prove you did the exercises.
- Independent challenges are stretch work; record whether you completed them.
- This project's percentages and quiz results are **not an exam score prediction**.

Use **Export progress backup** to download a JSON snapshot. To restore, stop the
app, back up your current data file, copy the exported JSON to the data path above,
and restart. Do not restore while the app is running. Invalid JSON causes an
explicit startup failure; restore a known-good backup rather than discarding it.
Do not upload your evidence to a public repository or an AI prompt.

Run the app only on loopback. It has no authentication and is not designed for
Azure/public hosting. Do not override its URL to a network interface. Repository
instructions discourage reading study data but **are not enforced exclusions**.

## Validation and project layout

```powershell
dotnet build .\src\StudyDesk
powershell -ExecutionPolicy Bypass -File .\scripts\Smoke-Test.ps1
```

The smoke script builds the app, starts its own loopback server on an allocated
port with isolated temporary data, checks real HTTP behavior and curriculum
shape, restarts to verify persistence, and stops only its own process.
It does not use or alter your real progress.

- [Program.cs](../src/StudyDesk/Program.cs): minimal API endpoints and validation.
- [StudyStore.cs](../src/StudyDesk/StudyStore.cs): synchronized local persistence.
- [Models.cs](../src/StudyDesk/Models.cs): typed API, curriculum, and progress models.
- [wwwroot](../src/StudyDesk/wwwroot): dependency-free browser workbook.
- [Smoke-Test.ps1](../scripts/Smoke-Test.ps1): integration checks, extended in labs.
- [Repository instructions](../.github/copilot-instructions.md) and
  [reusable test prompt](../.github/prompts/ticket-tests.prompt.md): real customization
  examples to inspect and improve.

There are no third-party runtime packages or AI calls in the application.
Copilot exercises take place in your editor, CLI, or GitHub account.
No subscription, organization policy, billing action, or cloud resource is
created automatically.
