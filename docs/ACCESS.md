# Access, licensing, and safe alternatives

Sources checked December 1, 2026. Confirm availability again before paying:
[current plans](https://docs.github.com/en/copilot/get-started/plans).
Feature support, quotas, model choice, and policy can change.

## Your starting point

You need a **GitHub account** for the Copilot exercises. If you do not have one,
[create a free account](https://github.com/signup), then use the same account
for GitHub.com and Copilot sign-in in your IDE. Account creation is separate
from enabling a Copilot plan; check
[your personal Copilot settings](https://github.com/settings/copilot).
The local StudyDesk workbook itself does not require a GitHub login.

An Azure subscription is not an entitlement to GitHub Copilot. You do not need
Azure AI Foundry, Azure OpenAI, a model API key, or a hosted application here.
Inspect your personal Copilot settings to check whether existing access already
meets your needs.

Use Free where available to start core IDE exercises, within its allowance.
A paid individual plan may be useful for usage or feature access, but is not
required to run StudyDesk and does not provide organization administrative rights.
Do not purchase organization access just to turn a tabletop exercise into a lab.

| Activity | Required access | Alternative when absent |
| --- | --- | --- |
| Run app, edit C#, run local checks | .NET 10 SDK, local file/command permission | Read and trace code; local tooling still needed to execute |
| IDE suggestions, Chat | GitHub Copilot entitlement, supported IDE, available allowance | Draft prompts and review concepts; label conceptual |
| Scoped edits, agents, sessions, subagents | Supporting client/version, available plan allowance, policy permission | Compare workflow and delegation plans on paper |
| MCP | Supporting client and policy; independently trusted server; network permission and provider-specific requirements | Diagram data/tool boundaries; do not connect unknown servers |
| Standalone CLI | Current Copilot CLI, GitHub login, allowance; managed-device installation permission | Review official help and script drafts |
| Spaces | Copilot license including Free; source/repository permissions; applicable policy | Design a context bundle and explain access boundaries |
| Native code review, PR summaries | A repository/PR and feature eligibility under current plan, allowance, surface, and policy | Local diff review and manual PR description; not equivalent to native feature practice |
| Personal privacy/editor settings | Your own account and nonmanaged setting permission | Read-only review of settings and current policy |
| Enforced content exclusion | Business/Enterprise; organization-owned repo with Copilot enabled for repo settings; repo admin, org owner, or enterprise owner as appropriate | Tabletop pattern, scope, support, and troubleshooting plan |
| Org feature/code-review policy | Eligible organization offering and authorized administrative role; inherited enterprise settings may restrict changes | Policy matrix, including inheritance and cost implications |
| Audit logs | Authorized access for the relevant org/enterprise audit log | Interpret documented event types; do not fabricate observed events |
| Subscription/seat REST API | Eligible organization, documented authentication and endpoint-specific permissions | Request/response templates; authorized read-only inventory if possible |
| Spark | Retired; live new-app exercise unavailable | Historical purpose + official retirement notice |

Native code review is not the same as asking Chat to review a pasted diff.
Likewise, a Chat-written PR description is not practice with GitHub's native
summary control. The workbook asks you to state these access gaps explicitly.
Do not assume an unavailable button always means an upgrade is needed: check
client, policy, repository permissions, and current docs first.

## Important current nuances

- [Spaces](https://docs.github.com/copilot/concepts/context/spaces) documents
  availability with Copilot licenses including Free.
- [CLI quickstart](https://docs.github.com/en/copilot/get-started/cli-quickstart)
  documents the standalone `copilot` command, Windows WinGet installation, and an
  npm alternative requiring Node.js 22+. Old `gh copilot` tutorials are not the
  current standalone CLI instructions.
- [Code review availability](https://docs.github.com/en/copilot/concepts/agents/code-review)
  includes organization-configured cases for users without individual licenses.
  These require administrator policy and can incur metered charges; do not
  enable paid usage as a study shortcut.
- [Exclusion support](https://docs.github.com/en/copilot/concepts/security-governance-and-network-settings/content-exclusion)
  currently includes several agent surfaces. Avoid memorizing obsolete blanket
  claims that all agents ignore exclusions. Read the supported-client table.
- [Repository exclusions](https://docs.github.com/en/copilot/how-tos/configure-content-exclusion/exclude-content-from-copilot)
  are for organization-owned repositories with Copilot enabled, not personal
  repositories, even when a personal-repository owner has an organization seat.
- Content exclusion is not a filesystem security boundary. Current docs describe
  indirect-access limitations, third-party MCP limitations, and unsupported
  symlink/remote-filesystem cases. Never test by trying to bypass the guardrail.
- `.gitignore`, editor file hiding, and repository instruction files are not
  enforced exclusion policy.
- [Spark retirement](https://blog.github.com/changelog/2026-08-04-upcoming-deprecation-of-github-spark-on-github-com/)
  prevents a new live Spark lab despite the exam guide still naming it.

## Safe organization tabletop

Without internal access, complete L09 conceptually:

1. Draft desired settings, scope, role, inheritance, rollback, and potential cost.
2. Explain the difference between enabling review and permitting paid usage by
   unlicensed members.
3. Locate actual documented audit event categories; describe expected evidence,
   never claim an event was observed without access.
4. Draft `GET /orgs/{org}/copilot/billing/seats` using placeholders and verify
   current authentication requirements in the
   [REST documentation](https://docs.github.com/en/rest/copilot).
5. Describe assignment/removal requests and billing effects without issuing them.
   Even if you run read-only inventory, unexecuted mutations remain conceptual.

Never paste tokens into Chat or evidence. Never alter employer policies or
subscriptions without explicit permission. No real organization name is needed
for this project.
