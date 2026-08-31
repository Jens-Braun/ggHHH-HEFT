[default]
run:
    Sherpa

build:
    Sherpa
    ./makelibs

full:
    Sherpa Setup.yaml
    ./makelibs
    Sherpa
    ./makelibs
    Sherpa

rebuild: clean build

gosam:
    gosam.py ggHHH.rc

clean:
    rm -rf gosam_process gosam.crashed Process References.tex makelibs

