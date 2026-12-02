

# START HERE - StudyDesk GH-300 Practice

VS CODE (Windows): PRESS Ctrl+Shift+V FOR FORMATTED MARKDOWN.
This is an editor shortcut, not a terminal command.
Already viewing formatted text? Skip this tip and continue below.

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
- Start with the [Startup checklist - do these steps now](#startup-checklist---do-these-steps-now)
  in this README, then follow L01 in the app. We will refine
  the instructions as you work through them. All app screens use dark mode.

**Returning after a disconnected chat?** Start with the
[project log and handoff](docs/PROJECT-LOG.md) for decisions, meaningful changes,
verified results, and next steps. Keep it updated as the project evolves.

Designed for intermediate experience, flexible study time, and a tentative
early-January 2027 exam. No Azure deployment, AI API key, or Azure spending is needed.
**Your Azure subscription does not itself grant GitHub Copilot access.**

## Prerequisites - what you need before starting

- **A GitHub account.** This is required for the GitHub Copilot exercises.
  Use your existing personal account if you have one; you do not need a second
  account just for this course. Keep practice in a separate repository under
  your personal account, outside any employer organization, and use synthetic
  data. Make the repository private if you do not want to publish your code.
  If you do not have a personal account,
  [create a free GitHub account](https://github.com/signup).
  If your only account is employer-managed, follow your employer's rules and use
  a personal account for independent study outside that enterprise.
  You will use the same account on GitHub.com and when signing into Copilot
  in VS Code. An Azure or Microsoft account alone is not a substitute.
- **GitHub Copilot access on that account.** A GitHub account does not
  automatically include every Copilot feature. Open
  [your personal Copilot settings](https://github.com/settings/copilot)
  after signing in and look at the plan/status panel near the top.
  **New account?** Copilot Free may already be available; if not, use an
  explicitly Free setup option when offered, not a paid trial. Follow the
  [new-account steps](docs/ACCESS.md#if-you-just-created-your-github-account).
  A message such as **"GitHub Copilot Enterprise is active for your account"**
  confirms access; you do not need to buy another plan. If it says access is
  managed by an organization, confirm that personal study is permitted.
  For not-enabled/setup prompts, active plans, trials, expired access, limits,
  policy blocks, and editor problems, see
  [the access-state table and actions](docs/ACCESS.md#match-the-state-to-the-next-action).
- **Your own practice repository.** Use a repository under your personal account
  for code changes and later pull requests, not the course starter or an
  employer repository. Follow the
  [step-by-step repository setup guide](docs/REPOSITORY-SETUP.md) when you reach
  **Prepare your practice repository** in the startup checklist.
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
  4. Open [Program.cs](src/StudyDesk/Program.cs) and let the C# tooling finish
     loading. With the .NET SDK installed, hovering over a C# symbol should show
     type information; this confirms language support beyond text coloring.

  Already using Microsoft's **C# Dev Kit**? It installs the C# extension as a
  dependency, so you do not need a second copy. Dev Kit provides additional
  project/testing tools but is not required for this project's command-line
  build and smoke checks.
- **GitHub Copilot enabled in VS Code.** C# language support and Copilot are
  separate: installing C# does not sign you into Copilot or give you a Copilot
  plan. L01 walks through Copilot sign-in and verifies a real interaction.
- **The .NET 10 SDK**, not just the runtime. This builds and runs StudyDesk.
  Get it from the [official .NET 10 download page](https://dotnet.microsoft.com/en-us/download/dotnet/10.0).
- **PowerShell and a web browser.** PowerShell runs the setup and test commands;
  your browser displays the local study workbook.
- **Internet access** for GitHub sign-in, Copilot, documentation, and initial
  project restore. **Git** is needed for the personal-repository setup and Git
  exercises; it is not needed merely to run the local workbook.

**Not required:** an Azure account, Azure subscription, AI API key, paid cloud
deployment, or access to an employer's GitHub organization. StudyDesk runs
locally without a GitHub login; the account and Copilot access are for the
hands-on Copilot exercises. Organization-only labs have conceptual alternatives.

### Where you sign in - and where you do not

- **GitHub.com:** sign in on GitHub's HTTPS website to check your plan and use
  repository features. Enable two-factor authentication or a passkey.
- **VS Code / Copilot CLI:** use the official tools' GitHub sign-in flow. Check
  the publisher, requested permissions, and account before authorizing. Only
  approve a sign-in or device code you initiated yourself.
- **StudyDesk at localhost:5080:** no sign-in is required. The workbook does not
  implement GitHub authentication or collect GitHub passwords or tokens.
  Never enter a password, personal access token, recovery code, or API key into
  its tickets, study notes, or chat prompts. A GitHub login form on this local
  workbook would be unexpected; stop rather than enter credentials.

A separate practice repository helps organize your work; it does not sandbox
Copilot agents or restrict all their tools. Review tool permissions and proposed
commands, and keep employer repositories and sensitive files out of the study
workspace. The local workbook has no authentication and stores unencrypted study
data: keep it on loopback and use synthetic data only. This is not a guarantee
that any cloned code or extension is safe.

## How the study process works

You do not need to read this entire README or finish a course before doing a lab.
Reading and practice happen together, one lab at a time.

1. **Set up once using this README.** Go to
   [Startup checklist - do these steps now](#startup-checklist---do-these-steps-now)
   in this file. Complete its numbered steps to build, test, and run StudyDesk.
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
notes -> L02**, and so on. The remaining README sections are reference material,
not reading you must finish before L01.

## Set up the app before L01

### Starting from a fresh clone

You now have the project files on your computer, but StudyDesk is not running
yet. The [Startup checklist - do these steps now](#startup-checklist---do-these-steps-now)
section in this README walks you through starting its local server and opening
the study workbook in your browser. The server runs on your own computer;
nothing is deployed to Azure.

Follow the checklist once, in order: check your account access, prepare your
practice repository, check your tools, build and test the app, then run it and
open the home page.

### Startup checklist - do these steps now

Use this checklist to get the app running. Once its home page opens, continue
with L01 inside the app rather than reading the rest of this README first.

1. **Sign in to GitHub and check your personal Copilot access.**
   If you do not have a GitHub account yet,
   [create a free account](https://github.com/signup) first.
   In your web browser, sign in to GitHub and open
   [your personal Copilot settings](https://github.com/settings/copilot).
   You can also click your profile picture in the top-right corner of GitHub,
   choose **Settings**, then **Copilot**.
   This is your account's settings page, **not this repository's Settings tab,
   VS Code settings, or the Azure portal**.
   Look at the **plan/status panel near the top of the page**:
   - If it says a Copilot plan **is active for your account**, this check is
     complete. You do not need to click an upgrade or change a setting.
   - If it says **managed by an organization**, confirm that using the provided
     access for personal study is allowed. A personal GitHub account can have
     an organization-provided Copilot seat; this does not make you an admin.
   - If it offers Copilot Free with no active access shown, review the Free setup
     option if available. Do not start a paid trial or enter payment details just
     to follow this course.
   - If the status is unclear, access is blocked, or setup offers only payment,
     stop and use the [access-result guide](docs/ACCESS.md#check-your-copilot-access---what-to-look-for).

   **Expected result:** you know which account has usable Copilot access and
   whether organization permission is needed. Leave policy switches and usage
   limits unchanged. Continue to **step 2: Prepare your practice repository**.
   IDE sign-in and a real Copilot interaction will be verified in L01.
2. **Prepare your practice repository.** Follow
   [Set up your own StudyDesk practice repository](docs/REPOSITORY-SETUP.md).
   It explains how to create an empty personal GitHub repository, put the starter
   code into it, verify the destination before sending changes, and keep private
   study data out. If you already have the correct personal repository, the
   guide explains what to verify and skip.
   Return here when you reach its **Return to the app startup instructions** step.
3. **Build, test, and run.** Make sure the **.NET 10 SDK** is installed. Open this project folder in
   VS Code with C# support, then choose **Terminal > New Terminal**.
   Use PowerShell in the project root (the folder containing this README,
   src, and scripts). Run these commands in order:

   ```powershell
   dotnet build .\src\StudyDesk
   powershell -ExecutionPolicy Bypass -File .\scripts\Smoke-Test.ps1
   dotnet run --project .\src\StudyDesk
   ```

   **Build** compiles the C# code (look for `Build succeeded`). **Smoke test**
   verifies real HTTP behavior using temporary synthetic data (look for `PASS`).
   **Run** starts your local workbook; keep that terminal open and use Ctrl+C to
   stop it. If a command fails, investigate before continuing. Do not start a
   second app process if one is already running.

4. Open **http://localhost:5080** manually in your browser. The first run may
   show a firewall or local browser prompt; no cloud service is required.
5. On the home page, click **Begin L01**. Setup is now finished: follow the
   reading and guided steps in that lab. If it asks you to verify a build or
   test you just ran, use those results; there is no need to repeat unchanged
   setup work just to begin.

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

- [Objective-by-objective map and coverage checklist](docs/OBJECTIVES.md)
- [Licenses, roles, costs, and conceptual alternatives](docs/ACCESS.md)
- [Flexible schedule and progress rules](docs/STUDY-PLAN.md)

## What you build

The working baseline creates, lists, closes, reopens, and persists tickets.
Labs add search, filtering, validation tests, count displays, and an independent
feature. Use only synthetic tickets. Do not pre-solve every challenge with a
single agent prompt: compare approaches and record why you accepted or rejected
the results.

The browser workbook contains step-by-step guidance, starter prompts, independent
challenges, acceptance criteria, official reading, and quiz explanations.
Its source is [curriculum.json](src/StudyDesk/curriculum.json).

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

- [Program.cs](src/StudyDesk/Program.cs): minimal API endpoints and validation.
- [StudyStore.cs](src/StudyDesk/StudyStore.cs): synchronized local persistence.
- [Models.cs](src/StudyDesk/Models.cs): typed API, curriculum, and progress models.
- [wwwroot](src/StudyDesk/wwwroot): dependency-free browser workbook.
- [Smoke-Test.ps1](scripts/Smoke-Test.ps1): integration checks, extended in labs.
- [Repository instructions](.github/copilot-instructions.md) and
  [reusable test prompt](.github/prompts/ticket-tests.prompt.md): real customization
  examples to inspect and improve.

There are no third-party runtime packages or AI calls in the application.
Copilot exercises take place in your editor, CLI, or GitHub account.
No subscription, organization policy, billing action, or cloud resource is
created automatically.
