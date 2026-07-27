#!/bin/sh

cd "${CURRENT_SOURCE_DIR}"

if [ -e ../diagrams-1.hh ] && head -n 100 ../diagrams-1.hh | grep -q 'Local' ;
	then
		sed -i -e "s/Local diagram/Id diag/g" ../diagrams-1.hh;
fi
if [ -f Makefile.source ];
	then
		make -f Makefile.source > /dev/null;
fi
cp   d*h*.f90 abbrev*h*.f90 diagramsl0*.f90  "${OUTDIR}" 2>/dev/null || :
