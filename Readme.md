# Triple Higgs Production in Higgs Effective Field Theory with Parton Shower Effects

This repository contains the auxiliary files of 

> J. Braun, G. Heinrich and D. Reichelt, _Triple Higgs production in Higgs effective field theory with parton shower effects_, [2611.36457](https://arxiv.org/pdf/2611.36457)

## Content of this repository

| File/Folder | Content |
|:------:|:-------|
| `Analysis` | The RIVET analysis used in the study |
| `fit/generate_model.py` | Automatically derives the parameterization from the diagrams using `FeynGraph` and writes `model.[py,tex,typ]` |
| `fit/fit.py` | Runs the fit using data from all `json` files | 
| `fit/model.py` | Parameterization of the total cross section in importable Python format |
| `ggHHH_HEFT_UFO` | `UFO-2` model used in the study |
| `plots/plot.typ` | Generates the single coupling variation plot and the density plots from `fit.json` and `model.typ` |
| `Setup.yaml` | Setup input file for the creation of the phase space |
| `Sherpa.yaml` | Main `Sherpa` input file with decays and parton shower disabled |
| `SherpaShower.yaml` | Input file with decays, but no parton shower | 
| `SherpaDecayShower.yaml` | Input file with decays and parton shower |

## Running the setup

> [!IMPORTANT]
> Running this setup requires `GoSam-3.0.4` and `SHERPA-3.1.0` (or a git revision newer than commit `1e6e9034`)

1. Setup and compile the process files
    ```bash
    Sherpa Setup.yaml
    Sherpa
    ./makelibs
    ```

2. Run the integration
      ```bash
      Sherpa -e 0
      ```
      or with `MPI`:
      ```bash
      mpirun -np <jobs> Sherpa -e 0
      ```

3. Generate Events
    ```bash
    Sherpa
    ```
