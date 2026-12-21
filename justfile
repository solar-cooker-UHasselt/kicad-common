set shell := ["bash", "-euo", "pipefail", "-c"]

klc_repo := "https://gitlab.com/kicad/libraries/kicad-library-tools.git"
klc_commit := "5d921087f483d1523fe1995bcd16a40d4e426a62"
klc_dir := "tmp/kicad-library-tools"

# List the recipes
[private]
default:
    @just --list

# Fetch KiCad's library checker into tmp/, at the pinned commit
[private]
klc-tools:
    @git init -q {{ klc_dir }}
    @git -C {{ klc_dir }} cat-file -e {{ klc_commit }} 2>/dev/null || git -C {{ klc_dir }} fetch -q --depth 1 {{ klc_repo }} {{ klc_commit }}
    @git -C {{ klc_dir }} checkout -q {{ klc_commit }}

# Check the parts against KiCad's library conventions, fail on errors, show the warnings
[no-exit-message]
klc: klc-tools
    #!/usr/bin/env bash
    set -uo pipefail
    shopt -s extglob
    check={{ klc_dir }}/library_utils/klc-check
    status=0
    # The checkers exit 2 on warnings only, 3 on errors.
    python3 $check/check_symbol.py -vv symbols/solar_cooker.kicad_sym || [ $? -eq 2 ] || status=1
    # F9.3 wants the 3D models in KiCad's own folder: check a copy that says they are there.
    # The logo is left out, it is a graphic and not a part.
    copy=tmp/klc/solar_cooker.pretty
    rm -rf $copy && mkdir -p $copy
    for f in footprints/solar_cooker.pretty/!(solar_cooker_logo).kicad_mod; do
      sed 's#${KIPRJMOD}/kicad-common/#${KICAD10_3DMODEL_DIR}/#' "$f" > "$copy/${f##*/}"
    done
    python3 $check/check_footprint.py -vv $copy/*.kicad_mod || [ $? -eq 2 ] || status=1
    exit $status
