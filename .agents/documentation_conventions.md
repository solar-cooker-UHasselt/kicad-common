# Documentation conventions

This repo's documentation rules. The shared conventions are the `check-docs` skill,
which reads this file first and follows it where the two differ.

## Doc map

Each document and the one type it is:

| File                                   | Type      |
| -------------------------------------- | --------- |
| `README.md`                            | how-to    |
| `AGENTS.md`                            | reference |
| `docs/eurocircuits.md`                 | reference |
| `docs/parts.md`                        | reference |
| `.agents/commit_conventions.md`        | reference |
| `.agents/documentation_conventions.md` | reference |

The README's tables of parts are reference inside the how-to, as the shared
conventions allow for a list of what ships.

## Where things go

- **`docs/`**: the register of parts (`parts.md`), and the sizes and part codes for a board
  maker, one file per maker, linked from the README. How to order is not here.
- **`.agents/`**: `commit_conventions.md` (types, scopes, the library check, one part
  per commit), `documentation_conventions.md` (this file).

## Exceptions

- **Part names.** A footprint is named after its part as printed, with its capitals and
  hyphens: `MEM2061-01-188-00-A.kicad_mod`. Its 3D model has the same name,
  `MEM2061-01-188-00-A.step`, as the KLC asks (F9.3).
- **`solar_cooker.pretty/` and `solar_cooker.3dshapes/`.** KiCad's names for a directory of
  footprints and one of 3D models, after the library name `solar_cooker` the boards use.
- **Design rules.** `<maker>-<class>.kicad_dru`, with hyphens, e.g.
  `eurocircuits-proto-6c.kicad_dru`. Boards name it in their justfile (`rules`), so a
  rename is a change in every board.

## Check

Every relative link in the repo's own Markdown resolves: the fallback link check in the
`check-docs` skill.
