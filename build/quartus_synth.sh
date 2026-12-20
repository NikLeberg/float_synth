#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
set -e

# Start this script from wihin the /quartus subdir to keep parent dir clean.

GENERIC_OP=fconv GENERIC_VARIANT=base quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fconv GENERIC_VARIANT=opt quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fconv GENERIC_VARIANT=altera quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fconv GENERIC_VARIANT=flopoco quartus_sh -t ../quartus_synth.tcl

GENERIC_OP=fadd GENERIC_VARIANT=base quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fadd GENERIC_VARIANT=opt quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fadd GENERIC_VARIANT=altera quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fadd GENERIC_VARIANT=flopoco quartus_sh -t ../quartus_synth.tcl

GENERIC_OP=fmul GENERIC_VARIANT=base quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fmul GENERIC_VARIANT=opt quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fmul GENERIC_VARIANT=altera quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fmul GENERIC_VARIANT=flopoco quartus_sh -t ../quartus_synth.tcl

GENERIC_OP=fdiv GENERIC_VARIANT=base quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fdiv GENERIC_VARIANT=opt quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fdiv GENERIC_VARIANT=altera quartus_sh -t ../quartus_synth.tcl
# GENERIC_OP=fdiv GENERIC_VARIANT=flopoco quartus_sh -t ../quartus_synth.tcl

# GENERIC_OP=fsqrt GENERIC_VARIANT=base quartus_sh -t ../quartus_synth.tcl
# GENERIC_OP=fsqrt GENERIC_VARIANT=opt quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fsqrt GENERIC_VARIANT=altera quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=fsqrt GENERIC_VARIANT=flopoco quartus_sh -t ../quartus_synth.tcl

GENERIC_OP=iconv GENERIC_VARIANT=base quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=iconv GENERIC_VARIANT=opt quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=iconv GENERIC_VARIANT=altera quartus_sh -t ../quartus_synth.tcl
GENERIC_OP=iconv GENERIC_VARIANT=flopoco quartus_sh -t ../quartus_synth.tcl
