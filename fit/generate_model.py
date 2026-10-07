#!/usr/bin/env python3

import copy
import itertools

import feyngraph as fg

V_MAP = {
    "V_1": "cHHHH",
    "V_2": "cHHH",
    "V_26": "cttH",
    "V_27": "cttHHH",
    "V_28": "cttHH",
    "V_77": "cggHHH",
    "V_78": "cggHH",
    "V_79": "cggH",
}
IDX_MAP = {
    "cHHH": 0,
    "cHHHH": 1,
    "cggH": 2,
    "cggHH": 3,
    "cggHHH": 4,
    "cttH": 5,
    "cttHH": 6,
    "cttHHH": 7,
}
TEX_MAP = {
    "cHHH": "c_3",
    "cHHHH": "c_4",
    "cggH": "c_g",
    "cggHH": "c_{2g}",
    "cggHHH": "c_{3g}",
    "cttH": "c_t",
    "cttHH": "c_{2t}",
    "cttHHH": "c_{3t}",
}

m = fg.Model.from_ufo("../ggHHH_HEFT_UFO")


def filter(d: fg.Diagram) -> bool:
    return not d.color_tadpole(0)


s = fg.DiagramSelector()
s.select_on_shell()
s.select_self_loops(0)
s.select_coupling_power("QCD", 2)
s.select_coupling_power("QED", 3)
s.select_propagator_count("b", 0)
s_tree = copy.deepcopy(s)
s_tree.select_coupling_power("NP", 1)
s_loop = copy.deepcopy(s)
s_loop.add_custom_function(filter)
s_loop.select_coupling_power("NP", 0)

diags_tree = fg.generate_diagrams(["g"] * 2, ["H"] * 3, 0, model=m, selector=s_tree)
diags_loop = fg.generate_diagrams(["g"] * 2, ["H"] * 3, 1, model=m, selector=s_loop)

couplings = set()
for d in itertools.chain(diags_tree, diags_loop):
    vertices = [v.interaction().name() for v in d.vertices()]
    unique = set(vertices)
    counts = {V_MAP[k]: vertices.count(k) for k in unique if k in V_MAP}
    couplings.add(tuple(counts.items()))
couplings = [dict(x) for x in couplings]
coupl_sq = []
for cpl1 in couplings:
    for cpl2 in couplings:
        coupl_sq.append(
            {
                k: (cpl1.get(k, 0)) + (cpl2.get(k, 0))
                for k in itertools.chain(cpl1.keys(), cpl2.keys())
            }
        )
coupl_sq = [dict(x) for x in {tuple(sorted(x.items())) for x in coupl_sq}]

py_model = f"""\
N_COEFFS = {len(coupl_sq)}
def model(cpl, A) -> float:
    return \
"""
for i, d in enumerate(coupl_sq):
    if i != 0:
        py_model += "+"
    py_model += f"A[{i}]*"
    l = []
    for cpl, power in d.items():
        sl = f"cpl[{IDX_MAP[cpl]}]"
        if power != 1:
            sl += f"**{power}"
        l.append(sl)
    py_model += "*".join(l)
py_model += "\n"

cpl_vec = []
for i, d in enumerate(coupl_sq):
        l = []
        for cpl, power in d.items():
            sl = f"cpl[{IDX_MAP[cpl]}]"
            if power != 1:
                sl += f"**{power}"
            l.append(sl)
        cpl_vec.append("*".join(l))
py_model += f"""
import numpy as np
def model_std(cpl, cov: np.ndarray) -> float:
    cpl_vec = np.array([{','.join(cpl_vec)}])
    return np.sqrt(cpl_vec.T @ cov @ cpl_vec)
"""

with open("model.py", "w") as f:
    f.write(py_model)

typst_model = "#let model(cpl, coeffs) = {\n  "
for i, d in enumerate(coupl_sq):
    if i != 0:
        typst_model += " + "
    typst_model += f"coeffs.at({i})*"
    l = []
    for cpl, power in d.items():
        sl = f"cpl.at({IDX_MAP[cpl]})"
        if power != 1:
            sl = "*".join([sl] * power)
        l.append(sl)
    typst_model += "*".join(l)
typst_model += "\n}"

cpl_vec = []
for i, d in enumerate(coupl_sq):
        l = []
        for cpl, power in d.items():
            sl = f"cpl.at({IDX_MAP[cpl]})"
            if power != 1:
                sl = "*".join([sl] * power)
            l.append(sl)
        cpl_vec.append("*".join(l))
typst_model += f"""
#let model_std(cpl, cov) = {{
    let cpl_vec = ({','.join(cpl_vec)})
    calc.sqrt(
        cpl_vec.enumerate().zip(cpl_vec.enumerate()).map((((i, x), (j, y))) => x * y * cov.at(i).at(j)).sum()
    )
}}
"""

with open("model.typ", "w") as f:
    f.write(typst_model)

tex_model = r"\sigma_\mathrm{HEFT} = \sigma_\mathrm{SM} \left("
for i, d in enumerate(coupl_sq):
    if i != 0:
        tex_model += "+"
    tex_model += f"A_{{{i}}} "
    l = []
    for cpl, power in d.items():
        sl = TEX_MAP[cpl]
        if power != 1:
            sl += f"^{{{power}}}"
        l.append(sl)
    tex_model += " ".join(l)
tex_model += r"\right)"

with open("model.tex", "w") as f:
    f.write(tex_model)
