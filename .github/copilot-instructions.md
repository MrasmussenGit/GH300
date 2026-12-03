# StudyDesk conventions

- Read docs/PROJECT-LOG.md when resuming work. Update its dated history, current state, actual validation results, and next steps after meaningful decisions or changes; omit secrets, personal/account data, and learner evidence.
- This is a local, single-user GH-300 practice application, not a production service.
- Use ASP.NET Core minimal APIs, nullable C#, and built-in .NET APIs.
- Keep manual study work in the existing application; avoid adding dependencies without a reason.
- Persist state through StudyStore and validate inputs at the API boundary.
- Use textContent, not innerHTML, for user-provided strings.
- Use dark mode by default for all StudyDesk UI, including forms, feedback, and new screens; reuse the shared CSS theme colors.
- Keep the student README compact and action-first. Link to detailed setup/reference guides instead of adding repeated explanations or prerequisite checks.
- Use synthetic data only. Do not read App_Data or include personal evidence in prompts.
- These instructions are guidance, NOT enforced content exclusion or an access control.
- Preserve the curriculum and learner progress when implementing ticket-board exercises.
- Review changes, run dotnet build src\StudyDesk and the PowerShell smoke checks, and report actual results.
- During review, prioritize input validation, persistence, unintended file access, and unsafe DOM rendering.
