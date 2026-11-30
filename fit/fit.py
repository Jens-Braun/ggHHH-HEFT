#!/usr/bin/python3

import json
import os
from typing import cast

import iminuit
import numpy as np
from iminuit.cost import LeastSquares
from iminuit.typing import Model

from model import N_COEFFS, model

XSEC_SM = 5.09366e-05
XSEC_SM_ERR = 5.54116e-09

xsecs = []
for file in os.listdir():
    if file.startswith("xsec"):
        with open(file, "r") as f:
            xsecs.extend(json.loads(f.read()))
xsecs = [(l[0], (l[1][0], l[1][1])) for l in xsecs]
print(f"Fitting {len(xsecs)} coupling values...")

lsq = LeastSquares(
    np.array([list(l[0].values()) for l in xsecs]).T,
    [l[1][0] for l in xsecs],
    [l[1][1] for l in xsecs],
    cast(Model, model),
)
m = iminuit.Minuit(lsq, ([0.0] * N_COEFFS))
m.migrad()
print(
    "Fit converged {} with chi-squared per DOF {}.".format(
        "successfully" if m.valid else "unsuccessfully",
        cast(iminuit.util.FMin, m.fmin).reduced_chi2,
    )
)

with open("fit.json", "w") as f:
    f.write(
        json.dumps(
            {
                "coeffs": list(np.array(m.values) / XSEC_SM),
                "cov": (cast(iminuit.util.Matrix, m.covariance) / XSEC_SM / XSEC_SM).tolist(),
            },
            indent=2,
        )
    )
