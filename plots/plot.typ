#import "@preview/lilaq:0.6.0" as lq
#import "model.typ": model, model_std

#set page(width: 16cm, height: 9cm, margin: 5pt)

#show: lq.set-diagram(width: 100%, height: 100%, bounds: "strict")
#show lq.selector(lq.diagram): set text(.85em)
#show: lq.layout

#let plot_resolution = 600
#let contour_resolution = 50

#let cpl_map = ([$c_(3)$], [$c_(4)$], [$c_(g)$], [$c_(2g)$], [$c_(3g)$], [$c_(t)$], [$c_(2t)$], [$c_(3t)$])

#let diff = json("merged.json")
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
  (-2, 7),
  (-200, 200),
  (-1, 1),
  (-8, 8),
  (-1.5, 1.5),
  (0.8, 1.2),
  (-6, 6),
  (-3, 3),
)
#let sm = (
  1, 1, 0, 0, 0, 1, 0, 0
)
#let heatmap(i, j, title: none) = {
  let x = lq.linspace(ranges.at(i).at(0), ranges.at(i).at(1), num: contour_resolution + 1)
  let y = lq.linspace(ranges.at(j).at(0), ranges.at(j).at(1), num: contour_resolution + 1)
  let z = (x, y) => model(mk2d(x, y, i, j), coeffs)
  let mesh = lq.colormesh(
    norm: "log",
    interpolation: "smooth",
    x, y, z
  )
  let cnt = lq.contour(
    levels: (588,),
    norm: "log",
    stroke: (paint: red, thickness: 0.4pt, dash: "dashed"),
    x, y, z
  )
  grid(
    columns: 2,
    column-gutter: 3pt,
    lq.diagram(
      title: title,
      xlabel: cpl_map.at(i),
      ylabel: cpl_map.at(j),
      xlim: ranges.at(i),
      ylim: ranges.at(j),
      xaxis: (tick-args: (density: 75%)),
      yaxis: (tick-args: (density: 75%)),
      margin: 0%,
      mesh,
      cnt,
      lq.place(sm.at(i), sm.at(j), text(red, size: 1.5em)[$star$]),
    ),
    lq.colorbar(mesh),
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
  let plot_options = plot_options.named()
  let legend_position = plot_options.remove("legend_position", default: top + right)
  lq.diagram(
    ..plot_options,
    legend: (position: legend_position, pad: 4pt),
    ..entries
      .pairs()
      .enumerate()
      .map(((i, (entry, legend))) => {
        let name = distribution
        if entry != "nominal" {
          name = base_name + entry + "]"
        }
        let vals = diff.at(name).vals
        let errs = diff.at(name).errs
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
  xlim: (-1, 1),
  ylim: (auto, auto),
  ylabel: [$sigma_"HEFT" "/" sigma_"SM"$],
  xlabel: [Relative Allowed Parameter Range],
  legend: (position: top + center),
  ..range(0, 7, inclusive: true).map(k => {
    let x = lq.linspace(ranges.at(k).at(0), ranges.at(k).at(1), num: plot_resolution + 1)
    let y = x.map(xx => model(mk1d(xx, k), coeffs))
    let y_down = x.map(xx => model(mk1d(xx, k), coeffs) - model_std(mk1d(xx, k), cov))
    let y_up = x.map(xx => model(mk1d(xx, k), coeffs) + model_std(mk1d(xx, k), cov))
    (
      lq.fill-between(
        stroke: none,
        fill: lq.color.map.petroff10.at(k).opacify(-50%),
        lq.linspace(-1, 1, num: plot_resolution + 1),
        y_down,
        y2: y_up
      ),
      lq.plot(
        lq.linspace(-1, 1, num: plot_resolution + 1),
        y,
        mark: none,
        stroke: lq.color.map.petroff10.at(k),
        label: cpl_map.at(k),
      )
    )
  }).flatten(),
  // lq.line((0%, 1), (100%, 1), stroke: (paint: red, dash: "dashed")),
  // lq.line((0%, 700), (100%, 700), stroke: (paint: red, dash: "dotted")),
)

#pagebreak()

#set page(width: 12cm, height: 9cm, margin: 5pt)

#heatmap(0, 1, title: [$sigma_"HEFT" "/" sigma_"SM"$])
#pagebreak()
#heatmap(0, 2, title: [$sigma_"HEFT" "/" sigma_"SM"$])
#pagebreak()
#heatmap(0, 3)
#pagebreak()
#heatmap(0, 4)
#pagebreak()
#heatmap(1, 2, title: [$sigma_"HEFT" "/" sigma_"SM"$])
#pagebreak()
#heatmap(1, 3)
#pagebreak()
#heatmap(1, 4)
#pagebreak()
#heatmap(0, 5)
#pagebreak()
#heatmap(0, 6)
#pagebreak()
#heatmap(0, 7)
#pagebreak()
#heatmap(1, 5)
#pagebreak()
#heatmap(1, 6)
#pagebreak()
#heatmap(1, 7)
// #pagebreak()

// #let dists = (
//   "nominal": [SM],
//   "dip_1": [$c_(3) = 2.2$, $c_4 = 7$],
//   "dip_1_1": [$c_(3) = 2.2$, $c_4 = 7$, $c_(3g) = 0.2$],
//   "dip_2": box(stroke: 0.1pt, radius: 1pt, inset: 4pt)[
//     $c_3 = 0.085$, $c_4 = 54.95$, \
//     $c_g = -0.338$, $c_(2g) = 4.697$, \
//     $c_(3g) = -1.299$, $c_t = 0.859$, \
//     $c_(2t) = 2.742$, $c_(3t) = 1.179$
//   ])

// #hist(
//   "HHH_mass",
//   dists,
//   yscale: "log",
//   margin: (x: 0%, y: 5%),
//   xlim: (360, 1.2e3),
//   ylim: (auto, auto),
//   xlabel: [$m_(3h)$ in GeV],
//   ylabel: [$1"/"sigma "d"sigma"/""d"m_(3h)$],
//   legend_position: bottom + right,
// )

// #pagebreak()

// #hist(
//   "H_pT_1",
//   dists,
//   yscale: "log",
//   margin: (x: 0%, y: 5%),
//   xlim: (auto, 600),
//   ylim: (auto, auto),
//   xlabel: [$p^h_top$ in GeV],
//   ylabel: [$1"/"sigma "d"sigma"/""d"p^h_top$],
//   legend_position: center + bottom
// )
