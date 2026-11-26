# unit744 notes (CODE_C38522..CODE_C387AF)

- `CODE_C38530`: `INC $02` executes in `A16` mode (16-bit LE increment of `$02/$03`).
- `CODE_C38522` / `CODE_C3860E`: `d1`/`d2` high bytes masked after sub-handler calls and at `CODE_C38680` exit to preserve the X8 invariant.
- `CODE_C3860E` / `CODE_C386C4`: `$0C23`, `$0C05`, `$0C21` are odd addresses; accessed byte-wise.
- No direct hardware register pokes or traps in this unit.
