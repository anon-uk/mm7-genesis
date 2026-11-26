# unit545 notes (`CODE_C25047..CODE_C2526F`)

- `CODE_C25198` preserves `d0.b` (`$0002,x`) across dispatch to `CODE_C251CD`/`CODE_C25218`/`CODE_C25261` which immediately compare it against `$35(a5)`.
- No direct hardware register accesses in this unit.
