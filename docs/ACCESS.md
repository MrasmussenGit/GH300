# Access, licensing, and safe alternatives

[Back to START HERE](../README.md#1-get-ready---once) - Step 1: Get ready.

Sources checked December 1, 2026. Confirm availability again before paying:
[current plans](https://docs.github.com/en/copilot/get-started/plans).
Feature support, quotas, model choice, and policy can change.

Copilot Free enrollment and account-troubleshooting guidance rechecked
December 2, 2026 against
[Getting started with a Copilot plan](https://docs.github.com/en/copilot/how-tos/manage-your-account/get-started-with-a-copilot-plan)
and [Troubleshooting common issues](https://docs.github.com/en/copilot/how-tos/troubleshoot-copilot/troubleshoot-common-issues).
The states here describe common situations, not a promise that every account
will show identical labels or buttons.

## Your starting point

You need a **GitHub account** for the Copilot exercises. If you do not have one,
[create a free account](https://github.com/signup), then use the same account
for GitHub.com and Copilot sign-in in your IDE. Account creation is separate
from enabling a Copilot plan; check
[your personal Copilot settings](https://github.com/settings/copilot).
The local StudyDesk workbook itself does not require a GitHub login.

## Check your Copilot access - what to look for

[Back to START HERE](../README.md#1-get-ready---once) - after this check, continue with **Tools**.

**Purpose:** confirm you can use Copilot for the exercises, not configure every
feature on the settings page.

1. In your web browser, sign into your personal GitHub account and open
   [Copilot settings](https://github.com/settings/copilot).
2. Read the **plan/status panel near the top**, under the GitHub Copilot heading.
   Look for a plan name and whether access is active. Wording can change.
3. Use the matching result:

### If you just created your GitHub account

Creating the account and getting Copilot access are separate concepts, but
**you may already have Copilot Free available**. Current GitHub documentation says
most individual developers can start using Free without a separate setup step.
Do not assume a missing activation button means you must buy a plan.

1. Finish any account-verification prompts GitHub actually shows, such as email
   verification. Do this on GitHub, not in StudyDesk.
2. Visit [Copilot on GitHub](https://github.com/copilot) while signed in. If the
   chat is available, try a harmless question such as "What does dotnet build do?"
   A response confirms that web chat works; it does not yet verify IDE access.
3. If setup is offered instead, choose the explicitly **Free** option if
   available. Current documented labels include **Sign up for Copilot Free**
   in VS Code and **Start using Copilot Free** in GitHub settings. Read the
   displayed terms before accepting. A paid trial is not the same as Free.
4. Recheck [Copilot settings](https://github.com/settings/copilot) to identify
   the plan or remaining restriction, then use the table. If web chat is
   working but the plan label is unclear, record that distinction rather than
   claiming every feature is enabled.

**New-account success:** Copilot Free or another permitted entitlement is
available on your account, with no paid subscription required for this course.
Continue to repository setup; L01 verifies the separate VS Code sign-in and
inline-suggestion experience.

### Match the state to the next action

| What the page shows | What it means | What to do |
| --- | --- | --- |
| A message such as "GitHub Copilot Enterprise is active for your account" | That account has active Copilot access | No purchase or upgrade is needed. If organization-managed, check permitted use as described next. |
| Copilot Free is active, or Free web chat already works | Free access is available, even if you did not activate it manually | Continue to repository setup and L01 within Free's limits. Do not select an upgrade just to proceed. |
| An active paid individual plan or eligible no-cost Student/teacher/maintainer access | The account already has access under that offer | Keep existing access and continue. A different offer's Free button may not appear because you already have access. Verify individual features in their labs. |
| "Managed by" an organization or an assigned organization seat | The organization supplies access and controls applicable policy | Confirm personal study is allowed before using it. Do not change policies, billing, or subscriptions. |
| No usable access yet, with "Sign up for Copilot Free", "Start using Copilot Free", or equivalent Free setup | Free enrollment is offered but may need completion | Select the explicitly Free option, review its terms, complete the prompted GitHub sign-in/setup, and recheck access. Stop if the flow unexpectedly requires a paid subscription or payment details. |
| A sign-in, email-verification, or authorization prompt instead of usable Copilot | Account setup or authentication is incomplete | Complete the official GitHub prompt you initiated, then return to Copilot. Never share a verification/device code or enter it in StudyDesk. |
| A paid-trial offer or an active trial with an end date | A time-limited paid-plan trial is being offered or used, not permanent Free access | Do not start a trial just for this project. If already on one, review its end date and renewal terms in personal Billing & licensing; deliberately manage it there if needed. Do not assume it will end without charges. |
| An expired trial, canceled subscription, failed renewal, or a plan that did not activate after checkout | Previous paid access does not establish current access | Read the current status in Copilot settings and personal Billing & licensing. Use Free if it is available. Do not repeat checkout, add payment, or assume updating a card restores access just to continue studying. Ask GitHub Support about an unresolved paid-account issue. |
| A usage limit, exhausted allowance, rate-limit notice, or upgrade prompt during use | You may have active access but no remaining allowance for that action, or a temporary request limit | Read the displayed limit/reset/retry message. Wait as directed or do conceptual work; do not enable paid overage. A missing feature is not automatically a quota problem. |
| "Request access", no assigned organization seat, or a feature disabled by organization policy | Organization access or a specific feature is not authorized/enabled | Ask the authorized administrator only if appropriate. Do not change organization policy or try another account to bypass restrictions. Use conceptual alternatives while access is absent. |
| Web access works, but VS Code says signed out, disabled, or unavailable | Account entitlement and editor configuration are separate; an IDE problem is possible | In L01, verify the same account, current client, official Copilot tooling, and permitted editor/file/language enablement. Follow official troubleshooting; do not disable organization safeguards or assume a new plan is needed. |
| "Not eligible", "contact Support", a persistent access/403 error, only paid offers, or an unfamiliar state | Eligibility, account restrictions, or another unresolved problem may apply | Check the official eligibility/troubleshooting guidance. Managed accounts and accounts with another Copilot entitlement may not be eligible for Free. If a restriction remains, contact GitHub Support. Do not create another account to bypass it. |

These states can overlap. For example, an organization plan can be active while
one feature is policy-disabled, and an active Free account can reach its usage
limit. First establish account access, then distinguish **allowance**, **feature
policy**, and **editor configuration** rather than treating all failures as
"Copilot is not enabled."

### What about the other switches on the page?

The feature list is not a checklist of things to enable for the course:

- **Enabled** means the listed capability is allowed in that scope, not that
  you have verified it works in your editor or have administrator permissions.
- **Disabled** may be your own setting, plan eligibility, or enforced policy.
  Read the label/help text and identify who controls it before acting.
- **Managed/locked** controls belong to the organization or enterprise. Leave
  them unchanged; a personal repository does not override them.
- **Privacy, public-code matching, and data-use choices** should be reviewed
  against their current descriptions and your applicable policy. Do not turn
  them all on or off just to finish setup. L08 covers those controls explicitly.
- **Additional paid usage, billing, and spending limits** are not required.
  Leave them unchanged; running StudyDesk itself incurs no Copilot or Azure fee.

An organization-provided seat on a personal account is different from an
enterprise-managed user account. Neither an active seat nor an "Enabled" feature
label grants organization administrative permissions or permission to override
policy. A separate personal repository does not remove usage restrictions.

You do **not** need to enable every feature, spend the displayed usage allowance,
click an IDE/CLI installation button, or change any switches to pass this check.
The IDE and CLI setup steps happen in their own labs.

**This step is finished when:** you have identified active access for the
account you will use and confirmed any required permission for personal study.
Do not record organization names, account identifiers, or billing details in
your evidence.

**Next:** [Back to START HERE](../README.md#1-get-ready---once).
Your Copilot-access check is complete; continue with the next unfinished item,
**Tools**. Use the linked detailed setup guide if needed.
Do not repeat this account check in the startup checklist.
L01 will later verify that Copilot actually works in your editor; an active
plan alone does not prove that.

### Existing account or a new study account?

Use your existing personal GitHub account rather than creating a second personal
account solely for this course. GitHub's
[account guidance](https://docs.github.com/en/get-started/learning-about-github/types-of-github-accounts)
describes using one personal account across projects and suggests combining
multiple self-created personal accounts.

For separation, use a dedicated practice repository under your personal account,
outside employer organizations, and synthetic content. Choose private visibility
if you do not want to publish the code. Your existing Copilot access stays
associated with the account that has it; do not assume another account inherits
it. If your only account is enterprise-managed, follow employer policy and use a
personal account for independent study outside that enterprise.

Repository separation is organization, not a tool sandbox. Do not open employer
code in the study workspace or assume an agent cannot reach other local files.
Review its scope, command approvals, MCP connections, and data access.

For the actual create/copy/verify steps, follow
[Set up your own StudyDesk practice repository](REPOSITORY-SETUP.md) at the final
README prerequisite, then continue to the startup checklist. You do not need
one repository per lab.

### Sign-in safety boundary

StudyDesk implements no GitHub sign-in, OAuth callback, or credential-entry form.
Its browser API requests go to its own local endpoints. It does not need your
GitHub password or a token.

Sign in on GitHub's HTTPS website and through official Copilot/IDE/CLI
authentication flows. Verify the publisher and authorization request; approve
only sign-ins or device codes you initiated. Use two-factor authentication or a
passkey. Signing into an authorized tool is not the same as giving that tool
unlimited permission: inspect scopes, requested actions, and applicable policy.

Never put credentials, recovery codes, or tokens in StudyDesk notes, tickets,
source files, or prompts. If a local StudyDesk page asks for them, stop and
investigate. Local storage is unencrypted, and the app has no authentication.
Keep the server on loopback and use only synthetic data. These boundaries explain
the current design; they are not a blanket security certification of the app,
an arbitrary clone, or an installed extension.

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
