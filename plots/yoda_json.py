#!/usr/bin/env python3

import json

import yoda

aos = yoda.read("merged.yoda")

d = {}
for path, ao in aos.items():
    print(path)
    name = ao.name()
    if path.startswith("/RAW") or not name.startswith("H"):
        continue
    scatter = ao.mkScatter()
    edges = scatter.edges(0)
    vals = scatter.vals(1)
    errs = scatter.errAvgs(1)
    d[name] = {"edges": edges.tolist(), "vals": vals.tolist(), "errs": errs.tolist()}

with open("analysis.json", "w") as f:
    f.write(json.dumps(d))
