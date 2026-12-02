# StudyDesk project log and handoff

Last updated: 2026-12-02.

## Resume here

Read this document, [README](../README.md), and
[project conventions](../.github/copilot-instructions.md) before making changes.
Check the current worktree before editing; this log is a checkpoint, not a
replacement for the code or current environment.

**Current state:** the initial GH-300 study application is implemented and
validated. Dark mode and explicit student onboarding are in place, including a
personal practice-repository setup guide. The next step is for the learner to
verify their practice repository, start L01, and refine the workbook through
actual use, not for an agent to solve remaining exercises in advance.

**Repository checkpoint:** checked 2026-12-02, local Git history now exists
(latest local commit observed: `0b1cc61`), and the worktree was clean before this
documentation update. Earlier entries describing untracked files refer to the
initial session, not the current state. The assistant has not performed a commit
or push. Remote backup status has not been verified; do not treat this document
as a remote backup.

## Purpose and standing decisions

- One small local C# / ASP.NET Core application for GH-300 preparation, named
  **StudyDesk**. It is both the study workbook and a ticket board to extend.
- Use ASP.NET Core minimal APIs, nullable C#, built-in .NET APIs, and a
  dependency-free browser UI. The baseline has no third-party runtime packages.
- Keep all UI dark by default, including new screens, forms, and feedback.
- Make the student's entry point explicit. Explain what commands do, why they
  matter, and what success looks like; do not rely on chat-only instructions.
- Provide guided labs, independent challenges, knowledge checks, saved evidence,
  and progress mapped to the official objectives.
- Distinguish hands-on evidence from conceptual study. Missing license, role, or
  client support must have an honestly labeled alternative.
- Keep the app local and single-user. No Azure resource, deployment, AI API key,
  organization policy, subscription, or billing change is needed or created.
- Use synthetic data only. Do not read learner storage or paste it into prompts.
  Preserve curriculum and progress during ticket-feature exercises.
- Refine the project incrementally as the learner uses it.

## Current contents

| Area | Entry point | What exists |
| --- | --- | --- |
| Student startup | [README](../README.md), [workbook page](../src/StudyDesk/wwwroot/index.html) | Build/test/run instructions, explanations, success indicators, Begin L01 link |
| API | [Program.cs](../src/StudyDesk/Program.cs) | Curriculum/state reads, ticket creation/read/close/reopen, validated progress saves |
| Persistence | [StudyStore.cs](../src/StudyDesk/StudyStore.cs) | Synchronized JSON state, temporary-file replacement, explicit write failures |
| Models | [Models.cs](../src/StudyDesk/Models.cs) | Typed ticket, curriculum, quiz, and progress records |
| Curriculum | [curriculum.json](../src/StudyDesk/curriculum.json) | 10 labs, 10 independent challenges, 20 original questions with explanations |
| Browser | [app.js](../src/StudyDesk/wwwroot/app.js), [style.css](../src/StudyDesk/wwwroot/style.css) | Dark workbook, dashboard, ticket board, lab forms, JSON backup export |
| Objective map | [OBJECTIVES.md](OBJECTIVES.md) | Detailed six-domain mapping and final gap-review checklist |
| Access | [ACCESS.md](ACCESS.md) | Plan/role requirements, cost warnings, conceptual substitutes |
| Practice repository | [REPOSITORY-SETUP.md](REPOSITORY-SETUP.md) | Create a personal destination, copy starter history, verify before pushing, return to app setup |
| Schedule | [STUDY-PLAN.md](STUDY-PLAN.md) | Flexible session-based sequence and readiness review |
| Validation | [Smoke-Test.ps1](../scripts/Smoke-Test.ps1) | 115 isolated HTTP/curriculum/persistence checks |
| Customization | [instructions](../.github/copilot-instructions.md), [test prompt](../.github/prompts/ticket-tests.prompt.md), [VS Code tasks](../.vscode/tasks.json) | Conventions, reusable prompting example, build/run/test tasks |

The baseline ticket board intentionally does not implement every lab extension.
Search, filtering, additional unit tests, priority, and the capstone are learner
work. Do not mistake these exercises for missing baseline implementation.

## Meaningful history

### 2026-12-01 - Verified official scope before building

- Consulted the
  [official English GH-300 guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/gh-300).
  It lists skills effective **August 7, 2026**.
- Recorded six detailed domains: responsible use (15-20%), features (25-30%),
  architecture (10-15%), prompting/context (10-15%), productivity (10-15%),
  and privacy/safeguards (10-15%). The page duplicates features in its overview;
  the project does not double-count it as a seventh domain.
- Verified current plan, CLI, content-exclusion, review, and Spaces documentation;
  linked sources in the curriculum and access guide.
- Identified an exam/product mismatch: Spark is still named in the guide, but
  GitHub's [retirement notice](https://blog.github.com/changelog/2026-08-04-upcoming-deprecation-of-github-spark-on-github-com/)
  makes a new live Spark app unavailable. Cover it conceptually and recheck
  exam scope before the exam.
- Clarified that Azure resources and Azure's portal Copilot do not establish
  GitHub Copilot entitlement. GitHub plan and organization access remain
  unverified; check GitHub Settings > Copilot rather than assuming or purchasing.

### 2026-12-01 - Built and validated the initial application

- Scaffolded an ASP.NET Core 10 minimal API application using the installed SDK.
- Added the ticket baseline, local persistence, API-boundary validation, static
  workbook, curriculum, objective map, access guide, flexible schedule, and
  Copilot customization examples.
- Progress requires nonblank evidence and every quiz answer correct for a
  completed status. In-progress saves allow unanswered questions and feedback.
- Conceptual completions never increment the hands-on count. L07 is conceptual
  only; restricted labs provide explicit alternatives.
- Kept synthetic validation storage separate from learner storage. Excluded
  learner data from Git and build/publish content.
- Resolved the initial duplicate SDK Content-item build error by updating the
  existing curriculum content item rather than including it twice.
- Validation: `dotnet build .\src\StudyDesk` passed with zero warnings/errors;
  the PowerShell smoke script passed **115 checks**, including restart
  persistence, boundary validation, quiz rules, and curriculum shape.
- Browser verification covered ticket creation/closing, literal rendering of
  HTML-like text, progress saves, reload persistence, conceptual classification,
  rejected completion, mobile layout, and generated backup JSON.
- An export check opened a Save dialog, which the learner canceled. This only
  canceled the download; it did not undo code or saved progress. Avoid triggering
  downloads during automated checks without warning.

### 2026-12-01 - Made dark mode the default

- Replaced the light palette with shared dark CSS theme colors for page surfaces,
  cards, forms, badges, code blocks, warnings, errors, and feedback.
- Set native controls to a dark color scheme and retained visible focus styles.
- Added the dark-mode convention to repository instructions and README.
- Validation: build passed with zero warnings/errors; all **115 smoke checks**
  passed. Browser checks confirmed dark surfaces and controls, sampled text
  contrast of at least 4.5:1, and no horizontal overflow at 390px.
- Did not alter curriculum or learner progress.

### 2026-12-01 - Added an obvious student starting point

- Added **Start here: your first study session** as the first workbook section.
- Explained the study goal, terminal location, .NET prerequisite, build/test/run
  sequence, expected success messages, local-server lifetime, and error handling.
- Explained that build success is not behavioral correctness, and that smoke
  checks use isolated synthetic data rather than learner progress.
- Added a prominent **Begin L01** link that opens, scrolls to, and focuses the
  first lab; reloading its deep link preserves the expanded lab.
- Explained how to save in-progress work and why not to start with independent
  challenges or run duplicate app instances.
- Mirrored the startup explanations in README so they are available before the
  server starts.
- Browser validation found that default fragment navigation displaced focus.
  Adjusted the link handler to update the fragment without losing focus.
- Validation: build passed with zero warnings/errors; all **115 smoke checks**
  passed. Final browser checks passed for first-section placement, command
  order, L01 navigation/focus/deep-link reload, dark mode, 390px layout, and no
  JavaScript errors.

### 2026-12-01 - Established this ongoing handoff log

- Added this repository document at the learner's request to survive a lost chat
  connection or a new assistant session.
- Linked it from README and instructed future contributors/assistants to read
  and update it after meaningful work.
- Documentation-only change; no new build or test run was needed. Validation
  results above belong to their respective implementation checkpoints.

### 2026-12-01 - Clarified fresh-clone startup

- Clarified that cloning retrieves committed source but does not start the app,
  launch VS Code, or open a browser. Project files still need a commit and remote
  push before a remote clone can include them; neither was performed.
- Added a fresh-clone entry point in README: install the .NET 10 SDK, open the
  repository, use the root PowerShell terminal, build/test/run, then manually
  open http://localhost:5080/.
- Confirmed the configured `http` launch profile uses port 5080. Documented
  `--launch-profile http` for explicit selection. The root route displays the
  existing Start here home page by default once the server is running.
- Explained that port 5087 belonged to temporary browser checks and that a fresh
  clone does not include ignored learner progress.
- Documentation-only clarification checked against launch settings; no new
  runtime checks were run.

### 2026-12-01 - Made README recognition and Markdown viewing explicit

- Kept the standard README.md filename so GitHub displays it automatically;
  changed its heading to **START HERE - StudyDesk GH-300 Practice**.
- Put Windows VS Code Markdown preview instructions immediately below the
  heading: Ctrl+Shift+V for preview, Ctrl+K then V for side-by-side preview,
  or Command Palette > Markdown: Open Preview.
- Clarified these are editor commands, not terminal commands.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-01 - Made preview instructions readable without formatting

- Replaced the opening Markdown-preview paragraph with short numbered steps,
  plain shortcut text, and separate alternatives.
- Added the editor-focus step and explained the key sequence for side-by-side
  preview. Kept the instructions readable in both raw source and rendered form.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-01 - Put the preview shortcut on the very first line

- Added a plain-text, uppercase VS Code preview instruction before the README
  heading so it is immediately visible when the raw file opens after cloning.
- The first line explicitly says to press Ctrl+Shift+V; the second clarifies
  editor focus and that this is not a terminal command.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-01 - Removed circular README preview instructions

- Removed the redundant "Open README.md" step and the extended preview tutorial:
  the student is already in the file to read those instructions.
- Kept a short, plain-text shortcut tip directly below the current heading,
  with an explicit instruction to skip it if already viewing formatted text.
- This supersedes the earlier preview-instruction layout; the heading remains
  first in the current README.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-01 - Explained the starter project's role before listing features

- Replaced the abrupt opening app description with a "What we will use to study"
  section using student-oriented bullets.
- Explained that StudyDesk is the provided working starter project, not a
  separate app the student must first create, and that Copilot skills are the
  learning goal.
- Connected the ticket exercises, built-in workbook, local progress, and
  conceptual alternatives to the setup-then-L01 learning sequence.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-01 - Removed Git publishing jargon from student startup

- Reworded fresh-clone setup to assume the student already has the project files
  and explain the next action: start a local server to view the workbook.
- Removed commit/push/remote prerequisites and temporary verification-port
  history from the student introduction. Repository backup status and test-server
  history remain in this developer handoff log.
- Removed the duplicate startup sequence and standalone run example before the
  checklist, leaving one build/test/run flow with explicit terminal instructions.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-01 - Made the reading/practice sequence explicit

- Added a README study-process section: setup once, switch to L01 in the app,
  alternate topic reading with guided practice, then check answers and save
  evidence before proceeding to L02.
- Clarified that neither the entire README nor all linked documentation must be
  read before the first lab; later README sections are reference material.
- Labeled the startup checklist as actions to do now and made its exit point
  explicit: click Begin L01, then follow that lab rather than keep reading.
- Removed premature lab-completion instructions from setup and allowed reuse of
  just-verified setup results rather than rerunning unchanged steps.
- Aligned the study plan's session guidance with this sequence. Independent
  challenges remain optional stretch work after guided practice.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-01 - Replaced vague setup directions with exact section links

- Replaced "startup checklist below" and related setup references with the exact
  heading, "Startup checklist - do these steps now", linked within README.
- Stated explicitly that the numbered setup steps are in this same file,
  rather than requiring the student to guess the destination.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-01 - Distinguished personal Copilot settings from repository settings

- Replaced the ambiguous "GitHub > Settings > Copilot" startup instruction with
  an explicit personal-account check in a web browser and a direct link to
  https://github.com/settings/copilot.
- Added the profile-picture navigation path and distinguished it from repository
  settings, VS Code settings, and the Azure portal. No account data was accessed.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-01 - Added explicit prerequisites, starting with a GitHub account

- Added a prominent README prerequisites section before the study/setup flow,
  beginning with a GitHub account and a free account-creation link.
- Distinguished account creation from Copilot access, and stated that Azure
  credentials or resources do not replace a GitHub account for these exercises.
- Listed the editor, .NET 10 SDK, PowerShell, browser, and connectivity needs,
  with Git needed for cloning/Git exercises rather than local app execution.
- Clarified that the local workbook needs no GitHub login, paid plan, Azure
  resource, or employer organization; actual Copilot practice needs account
  access. Added account-creation guidance to the checklist and access guide.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-02 - Clarified account reuse, study separation, and sign-in safety

- Checked GitHub's official account guidance: use an existing personal account
  and a dedicated practice repository rather than require another personal
  account. Distinguished enterprise-managed accounts and employer policy.
- Added README and access-guide explanations of personal repository separation,
  optional private visibility, and why repository separation is not an agent
  sandbox or a transfer of Copilot access to a new account.
- Inspected the API and browser request paths without reading learner storage.
  Confirmed the current workbook implements no GitHub authentication or token
  collection; local browser API calls use the app's own endpoints.
- Distinguished GitHub.com and official-tool authentication from the local
  workbook, which needs no login. Added permission-review, MFA/passkey,
  user-initiated device-code, and no-credentials-in-notes guidance.
- Documented that local storage is unencrypted, the app has no authentication,
  loopback/synthetic-data limits still apply, and these observations are not a
  blanket security guarantee or a vulnerability assessment.
- Corrected the stale no-commits checkpoint after observing existing local Git
  history. Did not inspect remote URLs, change credentials, commit, or push.
- Documentation-only changes; no new build or runtime checks were run.

### 2026-12-02 - Added an actionable personal-repository setup guide

- Chose one linked repository-setup guide instead of creating a document for
  every prerequisite. README remains the student entry point.
- Explained repository/local folder/clone/commit/push terminology and the purpose
  of a personal practice copy, with private visibility recommended unless the
  student deliberately wants to share the code.
- Added steps for creating an empty repository, using an existing starter clone
  or cloning into a new folder, preserving the starter connection, and making
  the personal repository the push destination.
- Required owner/destination/tracked-file review before pushing, preserved
  existing work, distinguished ignored from already-tracked files, and cautioned
  against credentials, sensitive history, and force pushes.
- Included an already-set-up skip path, a clear return to README build/test/run,
  and the later branch/change/test/review/commit/push workflow.
- Added a numbered repository-preparation step to the README checklist and a
  cross-link from the access guide. No repository was created, remotes changed,
  credentials accessed, commit made, or code pushed by the assistant.
- Documentation-only change; no build or runtime checks were run.

### 2026-12-02 - Made the Copilot settings check outcome-driven

- Replaced "check your settings" with the exact page area to inspect, example
  active-status wording, result-specific actions, and a completion condition.
- Added an access-result table covering active individual/organization access,
  Free setup, blocked/expired/unclear access, and payment-only offers.
- Distinguished an organization-provided seat on a personal account from an
  enterprise-managed user account, permitted-use checks, and admin permissions.
- Explicitly told students not to change policy, billing, or usage limits just
  to complete this check, and named the next step: prepare the practice repo.
- Kept account identity, organization identity, usage totals, and screenshots
  out of the documentation; examples are generic.
- Documentation-only change; no account settings were changed and no build or
  runtime checks were run.

### 2026-12-02 - Covered new-account enrollment and distinct Copilot states

- Rechecked official Copilot enrollment and troubleshooting documentation.
  Corrected the assumption that every new personal account needs manual
  activation: current docs say most individuals can start Free without setup.
- Added a new-account sequence, actual documented Free button examples, a
  harmless web-chat check, and explicit separation from later IDE verification.
- Expanded access guidance for active Free/paid/eligible no-cost access,
  enrollment and verification prompts, organization seats, trials, expired or
  canceled plans, failed activation/renewal, quotas/rate limits, policy blocks,
  editor configuration, and account restrictions/support.
- Explained overlapping states and settings ownership; do not buy a trial,
  enable paid overage, change managed controls, or create accounts to bypass
  restrictions. Deferred privacy-setting exercises to L08.
- Added README links directly to the new-account steps and state/action table.
- Documentation-only change; official sources were checked, but no account
  setup, settings changes, build, or runtime checks were performed.

### 2026-12-02 - Named the Microsoft C# extension and its setup steps

- Replaced the vague C#-support prerequisite with the extension name, Microsoft
  publisher, exact ID, official Marketplace link, and Ctrl+Shift+X install/
  enable/reload instructions.
- Added a language-service check using Program.cs hover information rather than
  treating syntax coloring as proof of working C# tooling.
- Explained that C# Dev Kit includes the C# extension and that neither extension
  installation nor language support establishes Copilot account access.
- Verified the instructions against Microsoft's C# documentation and the
  official extension listing. Documentation-only change; did not install or
  enable extensions, build the app, or run runtime checks.

## How to run and validate

From the repository root in PowerShell:

```powershell
dotnet build .\src\StudyDesk
powershell -ExecutionPolicy Bypass -File .\scripts\Smoke-Test.ps1
dotnet run --project .\src\StudyDesk
```

Open **http://localhost:5080**. Keep the run terminal open; Ctrl+C stops it.
Do not start a second copy if the learner already has one running.

Agent-owned browser-check servers used **127.0.0.1:5087** with isolated temporary
storage and have been stopped. A stale browser tab at that address is not the
normal student entry point. Temporary test data was cleaned up. No persistent
server has been left running by the assistant; recheck current process state if
needed rather than assuming a learner-owned server is absent.

Learner storage is excluded from Git. Do not inspect it to reconstruct study
history; ask the learner about progress instead. This project log records
development milestones, not private learner evidence or a transcript.

## Next steps and open items

1. Learner starts the app using README, follows the new Start here section, and
   begins L01. Do not claim any lab is completed on the learner's behalf.
2. Confirm actual GitHub Copilot entitlement through the learner's own settings.
   No credentials, account identifiers, or organization details are needed.
3. Refine confusing instructions based on actual use while preserving existing
   curriculum, progress, and dark mode.
4. Local Git history exists as of 2026-12-02; remote backup is unverified.
   If a commit or push is requested, review exactly what will be included and
   exclude private/generated data before acting.
5. Recheck official objectives and feature availability 7-10 days before the
   actual exam; do not treat this dated verification as permanent.

## Keeping this log useful

After each meaningful decision, feature/fix, validation milestone, or change in
next steps:

- Add a dated entry with what changed and why, relevant files, actual checks and
  results, and remaining gaps. Update Resume here and Next steps when needed.
- Record failures that affect resumption and their resolution; omit routine tool
  chatter, full logs, redundant transcript details, and transient scratch data.
- Distinguish requested, implemented, verified, and not-yet-done work.
- Keep secrets, personal/account information, internal organization information,
  screenshots, and learner evidence out of this document.
- Do not automatically commit, push, or mark labs complete just to update the log.
