# notebooks/

One folder per book chapter. Each notebook reads the Zenon database from `../database/csv/` and, where needed,
external data and hand annotations from `../data/`, through `paths.py`, and writes to `../outputs/<chapter>/`. 

Run a notebook from its own folder, for example:

    cd notebooks/chapter05
    jupyter nbconvert --to notebook --execute chapter05.ipynb --inplace

The notebooks are cleaned-up copies of the original notebooks written in 2022–2023. Paths were updated and every changed line is marked `# CHANGED`. Where a notebook originally read an
export of the database, it now reads the database itself.

## Book figures and tables

| Chapter | Figure / table in the book | Made by | Output in `outputs/` |
|---|---|---|---|
| 4 | Fig. 17 (`fig:net-677`), Table 18 (`tab:ties-677`) | `chapter04/tm677_network.ipynb` | `chapter04/fig_net-677.tex` (TikZ code), edge, node and degree lists |
| 5 | Fig. 18 (`fig:rivertransport`) | `chapter05/chapter05.ipynb` | `chapter05/recreated/rivertransport.png` |
| 5 | Fig. 19 (`fig:originanddestination-counts`) | `chapter05/chapter05.ipynb` | `chapter05/recreated/OriginandDestinationcounts.png` |
| 5 | Fig. 22 (`fig:expandedpercentury`) | `chapter05/chapter05.ipynb` | `chapter05/recreated/ExpandedperCentury.png` |
| 5 | Fig. 24 (`fig:origin-destionation-comparison`) | `chapter05/chapter05.ipynb` | `chapter05/recreated/OriginandDestination_BCEvsCE.png` |
| 5 | Fig. 26 (`fig:dest-freq`) | `chapter05/chapter05.ipynb` | `chapter05/recreated/originfrequencybycent.png` |
| 5 | Figs. 20, 21, 23, 25 (networks, drawn in Gephi) | `chapter05/chapter05.ipynb` (edge and node lists) | `chapter05/recreated/gephi/*.csv` |
| 6 | Table 26 (`tab:opening-formula`), Table 34 (`tab:opening-closing-letters`) | `chapter06/letters.ipynb`, then `chapter06/build_unified_letters.py` | `chapter06/letters_unified/table1_…csv`, `table4_…csv` |
| 6 | Fig. 27 (`fig:distributionoftexttypes`) | `chapter06/letters.ipynb` | `chapter06/figures/fig_text-type-distribution.png` |
| 6 | Fig. 28 (`fig:kalospoieo`) | `chapter06/letters.ipynb` | `chapter06/figures/fig_kalos-poieo-heatmap_2023-08-11.png` |
| 6 | Tables 30, 31 (`tab:petition-distribution`, `tab:closing-petition`) | `chapter06/petitions.ipynb` | `chapter06/texttypes_2022/`, `chapter06/tables_2022/` |
| 8 | Fig. 51 (`fig:reltypes`) | `chapter08/chapter08.ipynb` | `chapter08/recreated/plot_relationshiptypes.png` |
| 8 | Fig. 53 (`fig:count-interactions`) | `chapter08/chapter08.ipynb` | `chapter08/recreated/plot_classcounts.png` |
| 8 | Fig. 56 (`fig:net-measures`) | `chapter08/chapter08.ipynb` | `chapter08/recreated/fullnet_measures.png` |
| 8 | Fig. 57 (`fig:zenon-measures`) | `chapter08/chapter08.ipynb` | `chapter08/recreated/zenon_relandinteractioncounts.png` |
| 8 | Fig. 60 (`fig:top10-degree`) | `chapter08/chapter08.ipynb` | `chapter08/recreated/noZennet_measures.png` |
| 8 | Fig. 61 (`fig:eigencentrality`) | `chapter08/chapter08.ipynb` | `chapter08/recreated/noZen_eigen.png` |
| 8 | Fig. 62 (`fig:top20-attestations`) | `chapter08/chapter08.ipynb` | `chapter08/recreated/plot_frequencyofattest20top.png` |

Not made here: drawings and diagrams (chapters 2–4), and the network graphs of chapters 5, 7 and 8, which were
laid out in Gephi and finished in Illustrator.

## Order of the chapter 6 steps

1. `letters.ipynb` (needs the Keersmaekers corpus, see `../data/chapter06/duke_nlp_keersmaekers/README.md`)
2. `build_unified_letters.py` (reads the output of step 1 and `../database/csv/DocumentsT.csv`)

`petitions.ipynb` is independent.

## Notes

- The four chapter 8 network-measure figures (56, 60, 61, 62) are saved at the current Matplotlib default of
  100 dpi; the printed 2023 versions were 72 dpi. Values and labels are identical.
- `build_unified_letters.py` reads the current `DocumentsT`; if text types are corrected in the database, the
  chapter 6 tables follow.
