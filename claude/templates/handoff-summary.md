## Summary
<one or two sentences: what the issue's work does and why>

## Acceptance criteria
- <criterion>: `<test name>` failed before, passes now
- <criterion>: manual: <step>

## Checks
<tool>: <result>, ...; tests: <n> pass (all | changed) or skipped; full suite: `<command>`
<!-- Full suite only with `Run tests: changed` or `skip`. Details of warnings go under Known issues. -->

<!-- Sections below only when they have content. One line per item. -->
## Other changes
- <supporting work no criterion covers, e.g. a new helper>
## Additional tests
<!-- Write tests: tdd only -->
- `<test name>`: added for <code it covers> | changed for <criterion>
## Test coverage gaps
<!-- Write tests: tdd only -->
- `file:line`: <why no test>
## Known issues
- **[must fix | should fix | nit]** `file:line`: <the issue> (<reviewer | tool name>)
## Disagreements with the reviewer
- `file:line`: <the finding> — <why it's not a problem>
## Scope changes
- <what differs from the issue> — <why>
## Follow-ups
- `file:line`: <the problem>

<details><summary>Reviewer report</summary>

<each round under "Round <n>", in the reviewer-summary.md format>

</details>
