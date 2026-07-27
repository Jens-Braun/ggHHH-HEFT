#!/bin/sh

cd "${CURRENT_SOURCE_DIR}"
make process.pdf
cp process.pdf ${OUTDIR}/p0_gg_hhh.pdf
