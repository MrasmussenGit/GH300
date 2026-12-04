# StudyDesk project log and handoff

[Back to START HERE](../README.md).

Last updated: 2026-12-03.

## Resume here

Read this document, [README](../README.md), and
[project conventions](../.github/copilot-instructions.md) before making changes.
Check the current worktree before editing; this log is a checkpoint, not a
replacement for the code or current environment.

**Current state:** the initial GH-300 study application is implemented and
validated. Dark mode and explicit student onboarding are in place, including a
compact README, on-demand detailed guide, and personal practice-repository setup.
The repository guide now gives explicit ZIP-download recovery steps that
preserve the original folder, edits, and saved progress.
Startup guidance assumes a first-time learner with nothing built or running;
returning-user shortcuts follow the main instructions. Folder-opening steps
identify the cloned root, and terminal instructions identify VS Code's top menu.
They also explain the bottom terminal panel, checking its current directory,
and changing to the cloned root only when needed.
Startup explicitly distinguishes build/test completion from the long-running
web server: "Now listening" means open the workbook, not wait for a prompt.
The startup explanation names ASP.NET Core's built-in Kestrel server and
explicitly states that IIS is not used or required for this workflow.
README presents these expectations before the startup commands.
README and the app explicitly hand study over to the workbook: return to README
only for startup or help, not between labs. App startup steps are later reference.
L01 now orients the learner before account/editor tasks, identifies the exact
settings and VS Code locations, and reuses completed startup checks.
Its first guided actions walk through GitHub.com login, then the profile menu's
Copilot settings item before explaining the expected access result.
Login is explicitly the first numbered action; settings begin in step 2.
With approval, the stale server was restarted; the live curriculum endpoint now
verifiably serves the login-first steps on port 5080.
The app's startup reference is collapsed by default, and its introduction
identifies L01 and L02 as lab headings in the app's Your learning path section.
L01 guidance is shortened to 464 words with titled, spaced steps. Ordered
guidance supports a title line followed by newline-separated body paragraphs,
rendered with textContent; existing single-line steps remain supported.
L01 includes collapsed startup-error help for locked-file/address-in-use errors:
prefer Ctrl+C; otherwise verify the process name and project path before stopping
only its explicit PID.
Latest runtime handoff: the assistant-owned background server was stopped on
2026-12-03 after it conflicted with the learner's dotnet run command. Port 5080
was verified free. The learner should now start the app in their VS Code terminal;
do not restart an assistant-owned background copy during this exercise.
The next step is for the learner to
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
| Detailed help | [GUIDE.md](GUIDE.md) | Full tool setup, app reference, validation, and progress backup/restore |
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

### 2026-12-02 - Made the Program.cs location and opening action explicit

- Updated C# setup step 4 with the project-relative path, Explorer navigation
  (src > StudyDesk > Program.cs), and Ctrl+P Quick Open alternative.
- Clarified that the existing starter file opens in the VS Code editor, not in
  a browser or terminal, and should not be recreated.
- Named WebApplication as the specific hover target for the language-service
  check instead of asking the student to choose an unspecified C# symbol.
- Documentation-only change; no build or runtime checks were needed.

### 2026-12-02 - Consolidated repeated prerequisites and startup work

- Made prerequisites a one-pass sequence with already-completed items skipped.
  Moved the SDK before the C# language check and repository setup to the final
  prerequisite, so the linked guide returns directly to app startup.
- Removed duplicate account/plan checks, repository creation, and tool setup
  from the startup checklist. It now contains only build/test/run, opening the
  workbook, and beginning L01.
- Added explicit reuse of checks just run on unchanged code and a direct L01
  route when the app is already running; code changes still require validation.
- Replaced the repeated README sign-in/security block with a brief reminder and
  a link to the existing detailed access guide.
- Updated the access guide's return path so it no longer sends students to an
  obsolete numbered repository-setup step.
- Documentation-only change; no builds, runtime checks, account operations, or
  repository operations were performed.

### 2026-12-02 - Made the student README compact and action-first

- Replaced the 2,410-word README with a short route: get ready once, launch,
  begin L01. Kept the preview shortcut, actual commands, expected results, and
  read/practice/check/save cycle visible.
- Moved the existing detailed onboarding and app reference to docs/GUIDE.md,
  preserving the C# extension/Program.cs instructions, objective context,
  data-safety rules, backup/restore, and maintenance details on demand.
- Updated moved relative links and the access/repository guides' return paths
  to the numbered readiness and launch sections of the short README.
- Added a repository convention to keep the student entry point compact and
  avoid duplicate prerequisite explanations.
- Verified the README is 417 words (down from 2,410) and all 54 local file and
  section links across the entry point and related guides resolve.
- Documentation-only change; no app behavior changed. No build or runtime
  checks were needed.

### 2026-12-02 - Clarified the starting point before repository setup

- Removed the README introduction's assumption that the student already has a
  repository. Introduced StudyDesk as a supplied starter app and stated that
  setup will cover creating the practice repository and getting the files.
- Relabeled the setup link as "Get the project" so obtaining the code is an
  explicit action before running it.
- Documentation-only wording change; no app behavior or link targets changed.

### 2026-12-02 - Added explicit return navigation to the student entry point

- Added consistent "Back to START HERE" links to all six documents linked from
  the README, including the setup sections reached through direct anchor links.
- Access and tool help return to Step 1; completed repository setup returns to
  Step 2. Added a one-line README hint explaining the return link.
- Documentation-only navigation change; no application behavior changed.

### 2026-12-02 - Simplified repository guidance and removed repeated account warnings

- Replaced the repository guide's sandbox/privacy wording with two plain
  sentences about practicing in your own copy and using made-up data.
- Removed repeated employer/managed-account warnings from the README and setup
  guides. Kept the detailed account and permission guidance in ACCESS.md and
  preserved destination verification and sensitive-file checks before pushing.
- Documentation-only wording change; link targets and app behavior unchanged.
  No build or runtime checks needed.

### 2026-12-02 - Replaced the confusing ZIP warning with concrete steps

- Made Download ZIP an explicit setup option and explained why it differs from
  downloading with Git, without requiring the reader to interpret "Git history."
- Added numbered source-URL, terminal-location, new-folder, and VS Code steps.
  Kept existing folders intact and stated that edits and saved progress do not
  transfer automatically.
- Reviewed the setup paths and command sequence against the surrounding guide.
  Documentation-only change; no application behavior changed, and no build or
  runtime checks were run.
- Next: follow the applicable setup option, verify the personal destination,
  and return to README startup; get transfer help first if the ZIP copy has work.

### 2026-12-02 - Made first-time startup the default path

- Removed the startup checklist's assumption that prerequisites, builds, and
  tests were already complete. Added a project-files route for readers arriving
  without a local copy.
- Split detailed startup into open-folder, terminal, build, test, run, browser,
  and L01 steps with expected results and a stop-on-error instruction.
- Aligned the compact README with that first-time path and moved returning-user
  shortcuts after the instructions instead of leading with exceptions.
- Reviewed the command order and preserved the existing commands and port.
  Documentation-only change; no build or runtime checks were run.
- Next: use the first-time setup path with a learner and refine any unclear
  instructions without pre-solving the labs.

### 2026-12-02 - Located the cloned root and VS Code terminal menu

- Added File > Open Folder, folder-picker selection, and the cloned folder
  example to README and the detailed startup guide.
- Defined the project root by its directly contained README.md, src, and
  scripts; explicitly avoided selecting a nested source or documentation folder.
- Located Terminal > New Terminal in VS Code's top menu bar, including its
  overflow menu when hidden.
- Documentation-only change; whitespace validation passed. No build or runtime
  checks were run. Next: continue first-time startup from the cloned root.

### 2026-12-02 - Explained terminal location and starting directory

- Clarified that the new PowerShell terminal appears at the bottom of VS Code
  and normally starts in the opened folder.
- Added Get-Location, a quoted Set-Location example only for an incorrect
  directory, and Get-ChildItem confirmation of the root's expected contents.
- Kept startup commands at the cloned root rather than inside a source folder.
- Documentation-only change; whitespace validation passed. No build or runtime
  checks were run. Next: continue build/test/run from the confirmed root.

### 2026-12-02 - Named the terminal prompt as the command entry point

- Clarified in README that startup commands are run one at a time at the
  terminal prompt, pressing Enter and waiting for success before the next.
- Documentation-only wording change; no build or runtime checks were run.
  Next: continue the existing startup sequence.

### 2026-12-02 - Made the long-running web server explicit

- Clarified that build and test return to the prompt, but the last startup
  command hosts StudyDesk on a local web server at http://localhost:5080 and
  stays running.
- Made "Now listening" the signal to stop waiting and open the browser.
  Leave the terminal open; Ctrl+C intentionally stops the server and app.
- Documentation-only change; whitespace validation passed. No build or runtime
  checks were run. Next: open the workbook once the server reports readiness.

### 2026-12-02 - Explained .NET hosting without IIS

- Named Kestrel as ASP.NET Core's built-in web server in both startup guides.
  Explained that dotnet run hosts the local website without IIS or a separate
  web-server installation.
- Checked the explanation against the application's default WebApplication
  setup and Project launch profile. Documentation-only change; whitespace
  validation passed. No build or runtime checks were run.
- Next: open the local website after the readiness message.

### 2026-12-02 - Put startup expectations before the README commands

- Moved the build/test/run explanation above the command block so learners
  know before running it that the last command hosts the website using Kestrel,
  not IIS, and does not return to the prompt.
- Documentation-only relocation; whitespace and explanation-before-command
  ordering checks passed. No build or runtime checks were run.
- Next: follow the README startup sequence, then open the local workbook.

### 2026-12-02 - Made the README-to-app handoff explicit

- Added an explicit stop-reading-README instruction before L01, with return
  conditions for restarting the app or using setup/reference help.
- Mirrored the handoff above the app's Begin L01 link and explained continuing
  through labs and resuming saved progress without returning between labs.
- Relabeled the app's startup instructions as reference for later, not work
  to repeat while already using the workbook.
- Validation: dotnet build src\StudyDesk passed with zero warnings/errors;
  all 115 isolated smoke checks passed. An HTTP check of the running home page
  confirmed handoff text precedes Begin L01 and includes return guidance.
  The previously shared browser page was unavailable, so no visual check ran.
- Next: refresh the workbook page, begin L01, and follow the lab instructions.

### 2026-12-02 - Grounded L01 setup in concrete places and actions

- Added a first guided step explaining the workbook, VS Code/IDE, and practice
  ticket board before asking the learner to use them.
- Replaced the vague GitHub settings direction with the personal settings URL,
  a clickable reading resource, expected result, and return-to-workbook action.
  Reused the setup access check rather than requiring it again.
- Named VS Code's Accounts menu, Copilot status, and official VS Code setup
  reference. Removed the unnecessary C# Dev Kit requirement.
- Reused unchanged build/test results, prohibited a duplicate app instance,
  and gave concrete ticket, restart, source-file, and Chat instructions.
- Preserved lab IDs, quizzes, acceptance criteria, and progress storage.
- Validation: build passed with zero warnings/errors; all 115 isolated smoke
  checks passed, including curriculum coverage. Whitespace check passed.
- Next: the learner must restart the existing server and refresh the browser
  to load the updated curriculum, which is read at application startup.
  No learner-owned server was stopped or learner storage inspected.

### 2026-12-02 - Walked beginners through GitHub settings navigation

- Made the first L01 action open GitHub.com in a separate tab, sign in, and use
  the upper-right profile menu to open personal Settings, not repository Settings.
- Split finding Copilot, interpreting access, and returning to StudyDesk into
  separate numbered actions. Included a direct URL when navigation labels differ
  and retained reuse of an already-completed access check.
- Validation: build passed with zero warnings/errors; all 115 isolated smoke
  checks and the curriculum whitespace check passed.
- Next: restart the server and refresh the browser to load the revised L01.
  No learner-owned server was stopped or progress changed.

### 2026-12-02 - Separated login from checking settings

- Made L01 step 1 begin "Log in to GitHub" and cover only opening GitHub and
  signing in (or keeping the correct existing sign-in).
- Moved the profile-menu and settings navigation to step 2, explicitly after
  login, before interpreting Copilot access.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  passed. A focused check confirmed login is step 1 and settings follow it;
  the curriculum whitespace check passed.
- Next: restart the server and refresh the browser to replace the old in-memory
  curriculum. The learner's running server and progress were left untouched.

### 2026-12-02 - Separated starting a lab from optional startup reference

- Collapsed the app's startup commands into a native details panel labeled
  optional reference for later, reusing existing dark-theme styles.
- Explained before Begin L01 that the link opens a lab on the same page.
  Removed the redundant Begin L01 instruction inside the startup reference.
- Clarified that after completing L01, learners stay in the StudyDesk browser
  tab and click the L02 heading in Your learning path, not in README or a doc.
- Validation: build passed with zero warnings/errors and all 115 smoke checks
  passed. Browser checks with intercepted synthetic state confirmed the reference
  starts collapsed, expands, and closes, Begin L01 opens the lab, and L02 exists.
  The test page was cleared and interception removed afterward.
- The running server still served the old curriculum during validation; a server
  restart is needed for the prior L01 curriculum edits. This HTML layout change
  needs only a browser refresh. No learner progress or server process was changed.
- Next: refresh the app to see the simpler start section and follow the lab path.

### 2026-12-02 - Applied login-first instructions to the running app

- Made L01 step 1 a short login-only instruction beginning "Log in to
  github.com." Step 2 opens personal Settings and Copilot after login.
- Confirmed that the live curriculum endpoint still served the original steps
  despite the file edits. With explicit approval, identified and stopped only
  the StudyDesk server on port 5080, then started the updated app.
- Validation: build passed with zero warnings/errors; all 115 isolated smoke
  checks and the curriculum whitespace check passed. The restarted server's
  curriculum endpoint confirmed the exact login-first and settings-second text.
- Left the requested server running at http://localhost:5080 in detached
  PowerShell session studydesk-live. No learner storage was read or edited.
- Next: refresh the browser and open L01 to see the verified updated steps.

### 2026-12-02 - Shortened and formatted the first guided lab

- Replaced dense L01 paragraphs with 12 focused, titled actions, totaling
  464 words; the longest step is 59 words. Login remains first, settings second.
- Shortened the access banner and retained account navigation, setup-result
  reuse, ticket persistence, Chat, inline suggestions, and save instructions.
- Added newline-aware ordered-step rendering using safe text nodes, plus
  dark-theme step blocks, visible numbering, spacing, and readable line width.
  Other labs' existing single-line instructions still render without titles.
- Restarted the assistant-owned server to load the updated curriculum.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Browser checks with synthetic state verified
  all 12 titles, login/settings order, step spacing, and no horizontal overflow
  at 390px. Focused rendering checks verified HTML-like text remains literal
  and single-line steps retain their content. Cleared the test page and route.
- Next: refresh StudyDesk to see the shorter, formatted L01. The normal server
  remains running in detached PowerShell session studydesk-live.

### 2026-12-03 - Corrected the Copilot settings menu path

- Updated L01 to use GitHub profile picture > Copilot settings directly in
  that menu, replacing the unnecessary Settings/sidebar route.
- Restarted the assistant-owned server and verified its live curriculum
  endpoint serves the corrected instruction.
- Validation: build passed with zero warnings/errors; all 115 isolated smoke
  checks and whitespace checks passed.
- Next: refresh StudyDesk and continue L01. Server remains running on port
  5080 in detached PowerShell session studydesk-live.

### 2026-12-03 - Clarified what the earlier README check means

- Replaced "Reuse your README setup result" with an explicit reference to
  checking the Copilot plan while following this project's README, explaining
  that the same check does not need repeating.
- Separated the billing/privacy caution into a second short paragraph.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified the live curriculum includes the exact clarification.
- Next: refresh StudyDesk and continue L01; the server remains running on
  port 5080 in detached PowerShell session studydesk-live.

### 2026-12-03 - Removed the redundant workbook-tab direction

- Removed "Return to this StudyDesk tab" from L01's Keep your setup results
  step, leaving its build/test and server guidance unchanged.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  confirmed the sentence is absent from that live curriculum step.
- Next: refresh StudyDesk and continue L01. Server remains running on port
  5080 in detached PowerShell session studydesk-live.

### 2026-12-03 - Clarified where the ticket board is on the page

- Reworded L01's ticket exercise to stay on the same page and scroll up to the
  exact ticket-board heading above Your learning path.
- Named the New synthetic ticket input, quoted the sample text to type, and
  separated navigation, ticket actions, and returning to L01 into paragraphs.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified the live curriculum includes the same-page and return directions.
- Next: refresh StudyDesk and try the ticket exercise. The normal server
  remains running in detached PowerShell session studydesk-live.

### 2026-12-03 - Explained when startup checks need no further action

- Replaced "Keep your setup results" and "Reuse successful build/test results"
  with concrete Build succeeded/PASS messages and an explicit done condition.
- Separated the missing-checks route and warning not to start a second app
  into short paragraphs.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified the live curriculum serves the rewritten instruction.
- Next: refresh StudyDesk and continue to the ticket exercise once the setup
  checks are complete. Server remains running in session studydesk-live.

### 2026-12-03 - Removed the premature setup-check reminder from L01

- Removed the startup-results step entirely rather than explaining setup jargon
  again. The guided flow now goes from Copilot sign-in directly to the ticket
  exercise; students already using the workbook are not sent back to setup.
- This supersedes the earlier Keep your setup results / No need to repeat
  startup wording iterations.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified the live sign-in-to-ticket sequence and removal of the reminder.
- Next: refresh StudyDesk and continue the guided exercise. The server remains
  running in detached PowerShell session studydesk-live.

### 2026-12-03 - Explained the purpose of trying the ticket board

- Added a short purpose paragraph before ticket-board navigation: experience
  the app as a user before asking Copilot to explain its code, then improve
  that same board in later labs.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified the live purpose paragraph precedes the exercise actions.
- Next: refresh StudyDesk and try the ticket board. The normal server remains
  running in detached PowerShell session studydesk-live.

### 2026-12-03 - Identified the VS Code terminal used for restarting

- Replaced the unexplained "server terminal" with the VS Code bottom terminal
  used for the README's dotnet run command, identified by Now listening output.
- Explained View > Terminal for a hidden panel, Ctrl+C before restarting,
  and Terminal > New Terminal in the cloned root if the original terminal and
  app were closed. If the app still runs elsewhere, obtain help stopping it
  rather than starting a duplicate.
- Added the purpose: verifying the ticket is saved across an app restart.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  confirmed the terminal options and restart guidance in its live curriculum.
- Next: refresh StudyDesk. This session's app is still assistant-owned and
  running in background session studydesk-live, not the learner's visible
  terminal; help stop that copy before a learner-managed restart exercise.

### 2026-12-03 - Put terminal restart actions in a clear order

- Rewrote the restart guidance to begin with View > Terminal at the bottom of
  VS Code, then select the original terminal or create one if none exist.
- Distinguished running-server output from a PowerShell prompt. Explicitly
  stated that Ctrl+C stops both app and built-in web server.
- Added Get-Location and a quoted Set-Location example, then a browser check
  for another running copy before starting again.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  checked the live show/stop/folder/duplicate-check/start action order.
- Next: refresh StudyDesk. The background app remains in studydesk-live;
  assist with stopping it before a learner-managed restart if requested.

### 2026-12-03 - Shortened restart guidance into two terminal cases

- Replaced the long show/stop/folder/check sequence with 137 words beginning
  with the two requested cases: terminal still running the app, or not visible.
  Kept the PowerShell-prompt, duplicate-copy, and saved-ticket checks concise.
- Displayed the restart command in its own code block. Ordered guidance now
  supports standalone backtick-wrapped code lines, rendered with textContent.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Browser checks with synthetic state verified
  case order, the exact code block, literal HTML-like code, unchanged paragraph
  and plain-step rendering, and no horizontal overflow at 390px.
- Restarted the assistant-owned server with the updated curriculum, then
  cleared the browser test page and route. Next: refresh StudyDesk.
  Server remains running in detached PowerShell session studydesk-live.

### 2026-12-03 - Removed the premature already-at-a-prompt aside

- Removed "Already at a prompt? Skip Ctrl+C." from the first restart paragraph,
  which now ends at "Wait for the PowerShell prompt."
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified the removal in the live curriculum.
- Next: refresh StudyDesk. Server remains running in studydesk-live.

### 2026-12-03 - Located the terminal list and identified the app terminal

- Explained that open terminals may be listed on the right of VS Code's
  terminal panel, with names such as dotnet or PowerShell.
- Replaced "select the app's terminal" with a concrete output check:
  Now listening on http://localhost:5080 without a command prompt.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified the terminal-list guidance in the live curriculum.
- Next: refresh StudyDesk. Server remains running in studydesk-live.

### 2026-12-03 - Removed vague background-copy help wording

- Removed "App still running elsewhere? Get help stopping that copy first."
  from the restart exercise. The new-terminal instruction now leads directly
  into the command, without an unexplained help detour.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified the removal in its live curriculum.
- Next: refresh StudyDesk. Server remains running in studydesk-live.

### 2026-12-03 - Added optional already-running troubleshooting

- Added a short restart-step warning for StudyDesk file locks or address-in-use
  errors, pointing to collapsed help below the Guided lab steps.
- Added optional typed lab troubleshooting content. Labs without help retain
  their existing layout; no progress or ticket contracts changed.
- Help prefers Ctrl+C, obtains the PID from the error or port 5080, verifies
  StudyDesk's process name and executable path in the cloned project, and only
  then demonstrates Stop-Process -Id with a clearly replaceable example PID.
  It explicitly forbids stopping all dotnet/StudyDesk processes by name.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Browser checks with synthetic state verified
  collapsed/expanded help, four code blocks, verification-before-stop guidance,
  no help on L02, and no horizontal overflow at 390px. No tutorial stop command
  was executed; the test page and route were cleared afterward.
- Restarted the assistant-owned server. Next: refresh StudyDesk and expand
  Startup error: app already running? only when needed. The server remains
  running in detached PowerShell session studydesk-live.

### 2026-12-03 - Clarified command location and opening troubleshooting

- Adopted "At the prompt, navigate to your cloned folder and run."
- Replaced the vague open-help direction with explicit same-page scrolling
  past the numbered Guided lab steps, then clicking the troubleshooting heading
  to expand it before retrying.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  confirmed both wording changes in its live curriculum.
- Next: refresh StudyDesk. Server remains running in studydesk-live.

### 2026-12-03 - Connected terminal visibility, folder, and prompt instructions

- Replaced the disconnected no-terminal/prompt wording with explicit transitions:
  reveal the bottom terminal panel, navigate to the cloned root, then enter the
  command at the PowerShell prompt in that folder.
- Identified the root by README.md, src, and scripts, and retained terminal-list
  identification and stopping the running app before restarting.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified the terminal/directory/prompt sequence in the live curriculum.
- Next: refresh StudyDesk. Server remains running in studydesk-live.

### 2026-12-03 - Separated the no-terminal case onto its own paragraph

- Moved "If the panel has no terminals" to a separate paragraph rather than
  appending it to the running-terminal/Ctrl+C instructions. Folder navigation
  and command entry follow as their own paragraphs.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified separate browser paragraphs in order using synthetic state.
  Cleared the test page and route afterward.
- Next: refresh StudyDesk. Server remains running in studydesk-live.

### 2026-12-03 - Added a quick restart route above the beginner walkthrough

- Added Quick version at the top of the ticket-restart step: Ctrl+C in the
  app's terminal, run again from the cloned root, wait for readiness, refresh,
  verify the saved ticket, and continue without repeating the detailed route.
- Labeled the full walkthrough Detailed instructions (if needed).
- Added safe standalone bold-line rendering as step subheadings, using shared
  dark-theme colors and spacing. Existing text and command rendering remain.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Browser checks with synthetic state verified
  heading order, a complete quick route, literal HTML-like headings/code,
  unchanged plain steps, and no horizontal overflow at 390px.
- Restarted the assistant-owned server and cleared the browser test page/route.
  Next: refresh StudyDesk. Server remains running in studydesk-live.

### 2026-12-03 - Named the terminal, browser page, and next L01 action

- Updated the quick route to navigate in the terminal to the project root and
  run the single-quoted command, excluding those explanatory quotes when typing.
- Replaced "refresh the workbook" with "refresh the StudyDesk app page in your
  browser" in both restart routes.
- Named Open Copilot Chat as the next step within L01. L02 follows completion
  and saving of L01, not the midpoint ticket-restart exercise.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Restarted the assistant-owned server and
  verified the quoted command, page name, and next-step wording live.
- Next: refresh StudyDesk. Server remains running in studydesk-live.

### 2026-12-03 - Returned app startup control to the learner's terminal

- Investigated the learner's startup error and confirmed an existing StudyDesk
  process was listening on port 5080 and serving HTTP 200.
- Stopped only the assistant-owned studydesk-live process tree, then verified
  port 5080 has no listener. No learner process or saved storage was touched.
- Did not restart a background copy: the learner needs the visible dotnet run
  terminal for the guided Ctrl+C/restart exercise.
- Validation: port availability verified directly. No code change or new build
  or smoke run was needed for this runtime handoff.
- Next: the learner runs dotnet run --project .\src\StudyDesk in their VS Code
  PowerShell terminal, then refreshes the app page.

### 2026-12-03 - Made the Chat-opening instruction menu-first

- Changed L01's main Chat instruction to VS Code's View > Chat menu, explained
  that the panel normally opens on the right, and said an already-visible
  panel means the learner can continue.
- Kept the Command Palette route as an explicitly optional alternative.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Verified menu-first ordering and the
  already-open guidance in the saved curriculum.
- Left the learner-owned server untouched. Next: restart it with Ctrl+C and
  dotnet run --project .\src\StudyDesk, then refresh to load the updated text.

### 2026-12-03 - Explained lab status badges and saving partial progress

- Added visible guidance above the lab list explaining that badges show saved
  progress, and opening a lab does not change not-started.
- Named the bottom-of-lab Status control, in-progress selection, note field,
  and Save and check answers button. Clarified partial work and unanswered
  questions can be saved.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Browser checks with synthetic state verified
  the instructions above the list and unchanged badge when L01 opens.
  Cleared the test page and route; no learner progress was read or saved.
- Next: refresh the app to see the guidance; no server restart is needed for
  this HTML-only change. The learner-owned server was left running untouched.

### 2026-12-03 - Clarified what the exam-objectives list describes

- Renamed the shared lab heading to This lab covers these exam objectives.
  Objective content and curriculum mapping remain unchanged.
- Validation: build passed with zero warnings/errors; all 115 smoke checks
  and whitespace checks passed. Browser checks with synthetic state confirmed
  the heading in all ten labs; cleared the test page and route afterward.
- Next: refresh the app. No server restart is needed; the learner-owned server
  was left running untouched.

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
normal student entry point. Temporary test data was cleaned up. The later
assistant-owned studydesk-live server on port 5080 was stopped after a conflict
with the learner's startup command. Port 5080 was verified free; the learner
should start the app in their VS Code terminal. Recheck state when resuming.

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
