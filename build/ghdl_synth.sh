#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
set -e

SYNTH_FILE="../src/synth.lst"
SYNTH_OUT="../src/gen/base"

mkdir -p "$SYNTH_OUT"

function postprocess_module () {
    infile="$1"
    old_module="$2"
    new_module="$3"

    [[ "$old_module" == "$new_module" ]] && return

    sed -i -E \
        -e "s/^(\s*module\s+)$old_module/\1${new_module}/i" \
        "$infile"
}

function synth () {
    entity="$1"
    generic_args="$2"

    new_entity="${entity}_base"
    outfile="$SYNTH_OUT/${new_entity}.v"

    cmd=(ghdl --synth --std=08 --no-formal --out=verilog $generic_args "$entity")

    echo "${cmd[*]} > $outfile"
    "${cmd[@]}" > "$outfile"

    postprocess_module "$outfile" "$entity" "$new_entity"
}

while IFS= read -r line || [[ -n "$line" ]]; do
    line="$(echo "$line" | xargs)"
    [[ -z "$line" || "$line" =~ ^# ]] && continue

    entity="${line%% *}"

    generic_args=""
    if [[ "$line" == *" "* ]]; then
        generics="${line#* }"
        IFS=',' read -ra gen_array <<< "$generics"
        for g in "${gen_array[@]}"; do
            g="$(echo "$g" | xargs)"
            generic_args="${generic_args} -g${g}"
        done
    fi

    synth "$entity" "$generic_args"

done < "$SYNTH_FILE"
