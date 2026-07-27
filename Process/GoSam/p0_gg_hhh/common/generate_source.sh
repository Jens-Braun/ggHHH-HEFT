#!/bin/sh

cd "${CURRENT_SOURCE_DIR}"
make -f Makefile.source color.f90 kinematics.f90 > /dev/null
cp color.f90 kinematics.f90 "${OUTDIR}" 
