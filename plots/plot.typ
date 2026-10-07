#import "@preview/lilaq:0.6.0" as lq
#import "model.typ": model, model_std

#set page(width: 16cm, height: 9cm, margin: 5pt)

#show: lq.set-diagram(width: 100%, height: 100%, bounds: "strict")
#show lq.selector(lq.diagram): set text(.7em)
#show: lq.layout

#let plot_resolution = 200
#let contour_resolution = 50

#let cpl_map = ([$c_(3)$], [$c_(4)$], [$c_(g)$], [$c_(2g)$], [$c_(3g)$], [$c_(t)$], [$c_(2t)$], [$c_(3t)$])

#let diff = json("analysis.json")
#let (coeffs, cov) = json("fit.json")

#let mk1d(x, k) = {
  let res = (1.0, 1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0)
  res.at(k) = x
  res
}
#let mk2d(x, y, n, m) = {
  let res = (1.0, 1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0)
  res.at(n) = x
  res.at(m) = y
  res
}

#let ranges = (
  (-1, 6),
  (-10, 30),
  (-5, 5),
  (-5, 5),
  (-5, 5),
  (0.5, 1.5),
  (-5, 5),
  (-5, 5),
)
#let heatmap(i, j) = {
  let cnt = lq.colormesh(
    norm: "log",
    interpolation: "smooth",
    lq.linspace(ranges.at(i).at(0), ranges.at(i).at(1), num: contour_resolution + 1),
    lq.linspace(ranges.at(j).at(0), ranges.at(j).at(1), num: contour_resolution + 1),
    (x, y) => model(mk2d(x, y, i, j), coeffs),
  )
  grid(
    columns: 2,
    column-gutter: 3pt,
    lq.diagram(
      xlabel: cpl_map.at(i),
      ylabel: cpl_map.at(j),
      cnt,
      lq.place(1.0, 1.0, text(red, size: 1.5em)[$star$]),
    ),
    lq.colorbar(cnt, label: [$sigma_"HEFT" "/" sigma_"SM"$]),
  )
}

#let hist_error(edges, vals, errs, ..plot_options) = {
  (
    lq.fill-between(
      stroke: none,
      fill: plot_options.fill.opacify(-50%),
      edges.flatten(),
      vals.zip(errs).map(((v, e)) => (v + e, v + e)).flatten(),
      y2: vals.zip(errs).map(((v, e)) => (v - e, v - e)).flatten(),
    ),
    lq.plot(
      stroke: plot_options.fill,
      edges.flatten(),
      vals.map(v => (v, v)).flatten(),
      mark: none,
      label: plot_options.legend,
    ),
  )
}
#let hist(distribution, entries, ..plot_options) = {
  let base_name = distribution + "[GoSam."
  lq.diagram(
    ..plot_options,
    legend: (position: plot_options.at("legend_position", default: top + right), pad: 4pt),
    ..entries
      .pairs()
      .enumerate()
      .map(((i, (entry, legend))) => {
        let name = base_name + entry + "]"
        let vals = diff.at(name).vals
        let errs = diff.at(name).errs
        if entry == "sm" {
          vals = vals.map(v => v * 48.5758)
          errs = errs.map(v => v * 48.5758)
        }
        hist_error(
          diff.at(name).edges,
          vals,
          errs,
          legend: legend,
          fill: lq.color.map.petroff10.at(i),
        )
      })
      .flatten(),
  )
}

#lq.diagram(
  yscale: "log",
  xlim: (-2, 4),
  ylim: (1e-5, auto),
  ylabel: [$sigma_"HEFT" "/" sigma_"SM"$],
  xlabel: [$c_X$],
  legend: (position: bottom + right),
  ..range(0, 7, inclusive: true).map(k => {
    (
      lq.fill-between(
        stroke: none,
        fill: lq.color.map.petroff10.at(k).opacify(-50%),
        lq.linspace(-2, 4, num: plot_resolution + 1),
        x => model(mk1d(x, k), coeffs) - model_std(mk1d(x, k), cov),
        y2: x => model(mk1d(x, k), coeffs) + model_std(mk1d(x, k), cov)
      ),
      lq.plot(
        lq.linspace(-2, 4, num: plot_resolution + 1),
        x => model(mk1d(x, k), coeffs),
        mark: none,
        stroke: lq.color.map.petroff10.at(k),
        label: cpl_map.at(k),
      )
    )
  }).flatten(),
  lq.line((0%, 1), (100%, 1), stroke: (paint: red, dash: "dashed")),
)

#pagebreak()
#heatmap(0, 1)
#pagebreak()
#heatmap(1, 2)
#pagebreak()
#heatmap(0, 3)
#pagebreak()

#hist(
  "HHH_mass",
  ("sm": [SM], "mcfm_1": [$c_(3) = 0.6, c_4 = 60$], "mcfm_2": [$c_3 = 1.2, c_4 = -55$]),
  yscale: "log",
  margin: (x: 0%, y: 5%),
  xlim: (auto, 1.2e3),
  ylim: (5e-7, auto),
  xlabel: [$m_(H H H)$ in GeV],
  ylabel: [$1"/"sigma "d"sigma"/""d"m_(H H H)$],
)

#pagebreak()

#hist(
  "H_pT",
  ("sm": [SM], "mcfm_1": [$c_(3) = 0.6, c_4 = 60$], "mcfm_2": [$c_3 = 1.2, c_4 = -55$]),
  yscale: "log",
  margin: (x: 0%, y: 5%),
  xlim: (auto, 1e3),
  ylim: (5e-8, auto),
  xlabel: [$p^H_top$ in GeV],
  ylabel: [$1"/"sigma "d"sigma"/""d"p^H_top$],
)
