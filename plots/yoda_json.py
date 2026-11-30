#!/usr/bin/env python3

import json
import re

import yoda

aos = yoda.read("merged.yoda")

d = {}
for path, ao in aos.items():
    name = ao.name()
    if path.startswith("/RAW") or not name.startswith("H"):
        continue
    suffix = re.search(r"[^\[\]]+(\[[^\]]+\])", name)
    if suffix is None:
        suffix = ""
    else:
        suffix = suffix.group(1)
    if suffix.startswith("[EXTRA"):
        continue
    print(path)
    xsec = aos[f"/_XSEC{suffix}"]
    ao.scale(1./xsec.val())
    scatter = ao.mkScatter()
    edges = scatter.edges(0)
    vals = scatter.vals(1)
    errs = scatter.errAvgs(1)
    d[name] = {"edges": edges.tolist(), "vals": vals.tolist(), "errs": errs.tolist()}

with open("analysis.json", "w") as f:
    f.write(json.dumps(d))
