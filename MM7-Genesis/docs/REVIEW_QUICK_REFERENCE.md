# Port review quick reference

Start with the [stub review packet](STUB_REVIEW.md) for the current inventory and source locations. Run its commands from `MM7-Genesis/`. Follow the repository's [coordination and integration rules](../../AGENTS.md) and consult the [handoff decision table](../HANDOFF.md#1-decisions-do-not-reopen-without-asking-the-owner) before changing an established decision.

## Find the evidence

- Read the assigned routine and its unit notes first. Search for the exact `CODE_` label in the annotated shard and in `src/`. Follow direct references as needed. Check [accepted.txt](../src/gen/accepted.txt) to see which generated units the normal build includes.
- Read `not run` as an absence of observed execution in that capture. Treat inferred or mixed CPU modes as assumptions to check against the surrounding instructions and incoming paths.
- Use the [translation guide](TRANSLATION_GUIDE.md) for register mapping, byte order, flags, and stack rules. Use [ram.asm](../src/ram.asm#L12) for the current `TRAP_ADDR` definition. See [porting conventions](../PORTING.md) for broader engine context.

## Record the checks

| Check | Evidence to record |
| --- | --- |
| Isolated assembly | Units passed to `tools/check_unit.sh`, exit status, and first error if any. External routines may resolve to generated traps in this check. |
| Full build | Candidate revision and exact unit list, `./build.sh` exit status, and ROM built. |
| RAM parity | Frames, input scripts, trigger, and unmatched-frame count. The integration gate expects zero unmatched frames and `no divergence`. |
| Coverage | One result for each of the six scripts, with frames run and final `TRAP_ADDR`. Record which candidate routines were observed if execution evidence is available. |

The [validation workflow](../CLAUDE.md) has the project commands and integration gates. Record `pending` for any check without evidence from the candidate under review.
