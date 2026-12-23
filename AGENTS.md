# AGENTS.md

Guidance for AI coding agents working in this repository. `CLAUDE.md` is a symlink to
this file.

Make sure to also read [`README.md`](README.md) for the human-facing docs: how a board
mounts this library and the parts in it.

## Project overview

The shared KiCad 10 library of the solar-cooker-UHasselt boards: symbols, footprints
and 3D models KiCad's own library does not have, each checked against its datasheet,
and the custom DRC rules per board maker. No code. Board repos mount it as a git
submodule at `kicad-common/` and pin a commit, so a change reaches a board only when
that board updates its submodule.

Before adding a part, check that it is still sold and whether KiCad's own library has
it: a board uses KiCad's part where one fits, and only what is missing lives here.

Boards name the 3D models by path and never embed them, although KiCad 10 offers to.
Embedding copies each model into every board file and its git history (the MEM2061
model alone is almost 3 MB), while the submodule already supplies them, locally and in
CI.

## Repository map

```
symbols/solar_cooker.kicad_sym      # all symbols, one library
footprints/solar_cooker.pretty/     # all footprints, one .kicad_mod per part
solar_cooker.3dshapes/              # 3D models, <part>.step, named by the footprints
design-rules/                       # custom DRC rules, <maker>-<class>.kicad_dru
docs/eurocircuits.md                # sizes and part codes for our board maker
docs/parts.md                       # the register: source, datasheet and check of each part
justfile                            # recipes: klc (the library conventions check)
README.md                           # the parts in short, the commands, a new board
.github/CODEOWNERS                  # who approves pull requests
.agents/                            # commit and documentation conventions
```

## Where things live

| To change…                       | Edit                                                                           |
| -------------------------------- | ------------------------------------------------------------------------------ |
| A symbol                         | `symbols/solar_cooker.kicad_sym`, in KiCad's symbol editor                     |
| A footprint                      | `footprints/solar_cooker.pretty/<part>.kicad_mod`, in KiCad's footprint editor |
| A 3D model                       | `solar_cooker.3dshapes/<part>.step`, and the footprint that names it           |
| A board maker's limits           | `design-rules/<maker>-<class>.kicad_dru`                                       |
| Where a part came from, its date | its entry in `docs/parts.md`, and its row in the README                         |

The maintainer edits symbols and footprints in KiCad. Agents read the files, check
parts against datasheets, and change text files (the register, the design rules, docs).

## Setup

Nothing to install for the files. The checks need KiCad 10 (`kicad-cli`), `just`, `git`
and `python3`.

## Checks

```bash
just klc   # KiCad's library conventions: errors fail, warnings are shown
```

The parts follow the [KLC](https://klc.kicad.org/), its reference designators included: `U`
for a chip, `BT` for a battery, `JP` for a solder jumper. A new or changed part has no
errors in `just klc` before its commit. Where we differ:

- The 3D models are in this repository, not in KiCad's own folder (F9.3), so a clone and
  the CI have them. `just klc` checks a copy of the footprints with KiCad's path in it.
- The logo is not checked, because it is a graphic and not a part.
- The BOM fields (Manufacturer, MPN, Supplier, SPN) give a warning (S6.2), which is fine.

A symbol that has to break another rule gets a private `KLC_<rule>` field that says why,
KiCad's own
[exception system](https://gitlab.com/groups/kicad/libraries/-/wikis/KLC-Exception-System).
Footprints do not have that yet.

The checker covers 36 of the 84 rules (2026-12-21). By hand, for each part:

- The pads and pins against the datasheet (F4.1), pin 1 at the top left (F4.2), a thermal
  pad (F4.4).
- The 3D model lines up with the pads (M2.2), and its license lets us share it (M1.1).
- Pins connect on the outside of the symbol (S3.5), and an active-low pin has a bar,
  `~{RST}` (S4.7).

The libraries stay in KiCad 10 format and the register matches them: the check in
[.agents/commit_conventions.md](.agents/commit_conventions.md), run on a copy. Each 3D
model a footprint names exists in `solar_cooker.3dshapes/`. A change is then tested in a
board: its submodule pointed at the change, `just check` there.

Before finishing, re-read the diff and check it follows existing patterns, is minimal
(nothing unrelated touched), and passes the check. (Our convention.)

## Tools

- **kicad-happy.** Its `datasheets` and `kicad` skills help check a part against its
  datasheet. House rules it does not know are in this file and `.agents/`.

## Security

- No secrets, no CI. Datasheet PDFs stay in `tmp/`, never committed: `docs/parts.md`
  links the datasheet instead.
- Never commit `tmp/`, backups or lock files. `.gitignore` covers them.

## Commit & PR guidelines

**Never commit. Propose the message only**, and the maintainer reviews and commits
manually. Do not run `git commit` / `git push` / `git add` unless explicitly told to.
(Our convention.)

Use the `propose-commit` skill: Conventional Commits, one part per commit with its
register entry, the message handed over in `tmp/`. This repo's types, scopes and rules:
[.agents/commit_conventions.md](.agents/commit_conventions.md). **Never use em dashes or
semicolons** in commit messages or any written output. (Our convention.)

Pull requests follow the org's
[CONTRIBUTING.md](https://github.com/solar-cooker-UHasselt/.github/blob/main/.github/CONTRIBUTING.md),
enforced by the org's
[rulesets](https://github.com/solar-cooker-UHasselt/.github/tree/main/rulesets).

## Documentation

Use the `check-docs` skill when writing or reshaping a README or an agent file: one
Diátaxis type per file, the README shape, naming. This repo's doc map, exceptions and
link check: [.agents/documentation_conventions.md](.agents/documentation_conventions.md).
(Our convention.)

## Deployment

- None. Boards pick up a change by updating their submodule and committing the new
  pointer. Renovate does it in ds3231.

## References

- agents.md spec: <https://agents.md/>
- KiCad library conventions: <https://klc.kicad.org/>
- Their checker, pinned in the `justfile` because KiCad plans to move its folder:
  <https://gitlab.com/kicad/libraries/kicad-library-tools/-/blob/main/library_utils/README.md>
- KiCad file formats: <https://dev-docs.kicad.org/en/file-formats/>
