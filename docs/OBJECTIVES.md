# Official objective map and coverage checklist

[Back to START HERE](../README.md).

Authority: [Microsoft Learn GH-300 English study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/gh-300).
Verified December 1, 2026; skills effective August 7, 2026.
The six detailed domains are authoritative for this map; the overview contains
a duplicate features entry. Rows group related official bullets, with no added
exam domains.

**H** = actual Copilot/tool practice; **C** = conceptual explanation;
**R** = hands-on requires additional entitlement/role/client support.
Running the app cannot prove architecture, provider data handling, or legal
claims. A conceptual substitute provides study coverage, not hands-on evidence.

## 1. Use GitHub Copilot responsibly (15-20%)

| Official objectives | Labs | Type | Observable evidence |
| --- | --- | --- | --- |
| Risks and limitations of generative AI; ethical/responsible usage; harms and mitigations | L02, L04, L08 | H + C | Rejected unsafe/unsupported suggestion, harm/mitigation explanation, synthetic-data boundary |
| Need to validate AI output; operate Copilot responsibly | L02-L06, L10 | H + C | Independent expected results, reviewed permissions, regression checks |

## 2. Use GitHub Copilot features (25-30%)

| Official objectives | Labs | Type | Observable evidence |
| --- | --- | --- | --- |
| Enable in IDE; trigger inline suggestions, Chat, CLI, agent mode | L01, L04, L05 | H / R | Setup, accepted/rejected completion, Chat, reviewed agent and CLI interaction |
| Configure content exclusions for files/repositories (app knowledge) | L08 | R + C | Actual authorized policy verification or clearly labeled tabletop |
| CLI definition, benefits, installation, key features/commands | L05 | H + C | Installed-version help, install explanation, interactive/programmatic comparison |
| CLI interactive use and sessions; scripts and file management | L05 | H | Reviewed ticket-export script, session observations, targeted cleanup |
| Agent Mode, Copilot Edits, MCP; agent sessions and subagents for context | L04 | R + C | Scoped patch, reviewed multi-file agent task, session notes, bounded subagent, approved read-only MCP call |
| Code review and coding assistance | L02-L04, L06 | H / R | Verified review finding, tested feature; distinguish native review from Chat |
| Spaces, Spark, PR summaries, customizable review standards | L06 | H / R + C | Space/context comparison, corrected native summary, instruction change; Spark historical explanation only |
| Chat limits, options, feedback, commands; prompt-file reuse | L01, L03 | H + C | Discovered commands, allowance diagnosis, reusable prompt invocation or explicit paste distinction |
| Organization policies; code-review policies; IDE/github.com availability | L09 | R + C | Policy matrix; actual reversible policy change only if authorized |
| Audit log events | L09 | R + C | Actual redacted observation or documented interpretation, labeled accurately |
| REST API subscription management | L09 | R + C | Read-only inventory if authorized; assignment/removal design, authorization and billing explanation |

## 3. Understand GitHub Copilot data and architecture (10-15%)

| Official objectives | Labs | Type | Observable evidence |
| --- | --- | --- | --- |
| Data usage, flow, sharing; input processing and prompt building | L07 | C | Plan-specific dated sources; selected-context data-flow diagram |
| Proxy filtering and post-processing | L07 | C | Documentation-backed high-level explanation without invented internals |
| Suggestion lifecycle; LLM/Copilot limitations | L07, L02 | C + supporting H | Lifecycle teach-back and a validated model error |

## 4. Apply prompt engineering and context crafting (10-15%)

| Official objectives | Labs | Type | Observable evidence |
| --- | --- | --- | --- |
| Prompt structure/context; context determination; zero/few-shot; best practices | L02 | H + C | Compared vague, explicit zero-shot, and few-shot responses |
| Prompt engineering principles; process flow and chat history | L02, L04, L07 | H + C | Task/context/constraints/acceptance prompt; fresh-session and bounded-context notes |

## 5. Improve developer productivity with GitHub Copilot (10-15%)

| Official objectives | Labs | Type | Observable evidence |
| --- | --- | --- | --- |
| Code generation, refactoring, documentation | L02-L04 | H | Working search, preserved contracts, corrected endpoint documentation |
| Learning and reduced context switching | L01, L03 | H + C | In-editor request-flow explanation verified against source |
| Sample data and legacy modernization | L03 | H | Reviewed synthetic tickets; imperative-loop refactor with unchanged results |
| Unit/integration tests, edge cases, assertions | L03 | H | Pure-helper unit tests, real HTTP checks, failing-then-passing regression |
| Security suggestions and performance optimization | L03 | H + C | Verified security observation and measurement, or justified no-change decision |

## 6. Configure privacy, content exclusions, and safeguards (10-15%)

| Official objectives | Labs | Type | Observable evidence |
| --- | --- | --- | --- |
| Privacy settings, exclusions, editor settings | L08-L09 | H / R + C | Actual setting observations, exclusion verification or tabletop, scope/role distinction |
| Output ownership and limitations | L08 | C | Explanation based on current terms, not a legal guarantee |
| Suggestions matching public code filtering | L08 | H / R + C | Setting and controller identified; authorized change only if appropriate |
| Troubleshoot suggestions and exclusions | L01, L08 | H + C | Systematic client/account/quota/policy/pattern/connectivity diagnosis |

## Final gap review

For **each row**, record in L10 evidence:

- Can I explain it without notes?
- Did I actually practice it? Which artifact or observed behavior proves that?
- If access was missing, what conceptual substitute did I complete?
- What remains unfamiliar, and which official source will I revisit?

Lab counts are not domain mastery scores. A lab mapped to multiple domains does
not prove every objective in each domain; use this checklist for granular review.
Read-only seat inventory does not prove executed subscription mutations.
Spark retirement does not remove its mention from the published exam guide.
