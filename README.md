# StudyDesk: hands-on GH-300 study project

A small **C# / ASP.NET Core 10** ticket board that doubles as your study workbook:
10 guided labs, 10 independent challenges, 20 original scenario questions with
explanations, and persistent evidence-based progress across all six exam domains.
The baseline app works; you implement the ticket extensions yourself.
The workbook uses dark mode throughout, including native form controls.

**Returning after a disconnected chat?** Start with the
[project log and handoff](docs/PROJECT-LOG.md) for decisions, meaningful changes,
verified results, and next steps. Keep it updated as the project evolves.

Designed for intermediate experience, flexible study time, and a tentative
early-January 2027 exam. No Azure deployment, AI API key, or Azure spending is needed.
**Your Azure subscription does not itself grant GitHub Copilot access.**

## Start here

The workbook's first section, **Start here: your first study session**, explains
the commands below, their expected results, and why building is different from
testing. Its **Begin L01** link opens the first lab directly. You can also use
this README before the app is running.

1. Check **GitHub > Settings > Copilot** for your actual plan. Start with your
   existing entitlement or Free; do not purchase a plan until you identify a
   feature you need. See [access requirements](docs/ACCESS.md).
2. Use the .NET 10 SDK and VS Code with C# support, or Visual Studio supporting
   .NET 10. Run these commands from this repository:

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

3. Open **http://localhost:5080** and expand **L01**. The first run may show a
   firewall or local browser prompt; no cloud service is required.
4. Create a synthetic ticket, complete the lab, select `in-progress`, and save
   to check your answers. Then add evidence, select `completed`, and save again.
   All knowledge checks must be correct to complete a lab.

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
