# ZenonArchive

[![DOI](https://zenodo.org/badge/670808015.svg)](https://zenodo.org/badge/latestdoi/670808015)

Data and code behind *Exploring the Zenon Archive*: a relational database of the
829 papyri of the Zenon archive in the Cairo Museum (P.Cair.Zen.), the people and places they mention, and the
interactions and relationships between those people; and the notebooks and scripts that produce the charts and
tables of the book.

## Contents

| Folder | What |
|---|---|
| [`database/`](database/) | the Zenon database: 20 tables as CSV (the published form), the schema and the saved queries |
| [`notebooks/`](notebooks/) | one folder per book chapter with the notebooks and scripts that make its charts and tables |
| [`data/`](data/) | the input files of the notebooks: frozen snapshots of the database and of external sources, as they were when the figures were made |
| [`outputs/`](outputs/) | what the notebooks and scripts produce (figures, tables, edge lists for Gephi) |
| `Tools/Graph_Papovertime/` | the notebook of version 1 (2023), kept as it was |

Network graphs in the book were laid out in Gephi and finished in Illustrator; they are not produced here, but
the edge and node lists they were built from are (see [`notebooks/README.md`](notebooks/README.md)).

## How to cite

Wolff, F. 2026. *ZenonArchive: The Zenon Database and the Code of Exploring the Zenon Archive*. Version v1.0.
Zenodo. https://doi.org/10.5281/zenodo.24755179

To cite all versions, use the concept DOI https://doi.org/10.5281/zenodo.8185081, which always resolves to the latest
version. An earlier record of this repository (2023, published under the name Alvares Freire, containing only a single
notebook) is https://doi.org/10.5281/zenodo.8185082. See also [`CITATION.cff`](CITATION.cff).

## Use of AI tools

Generative AI (Claude by Anthropic, used through Claude Code) assisted in preparing this repository:

- converting the Microsoft Access database to CSV and documenting its structure;
- cleaning up the notebooks for publication (file paths, comments, removal of unused cells) and documenting every
  change with `# CHANGED`;
- reconstructing the plotting code of chapter 5 (2025), which follows the original notebooks of 2023;
- checking the database for inconsistencies;
- writing the README files.

All corrections to the data were decided by the author and checked against the sources (Trismegistos, papyri.info). The collection of the data, the annotation of the interactions and relationships between people, and the analysis are the author's own work.

## Licence

- **Data** (`database/`, `data/`, `outputs/`): [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/),
  see [`LICENSE-data`](LICENSE-data). Reuse requires credit to this dataset and to the sources below, and
  adaptations must be shared under the same licence.
- **Code** (`notebooks/`, `Tools/`): MIT, see [`LICENSE`](LICENSE).

## Sources and attribution

The database was built on the structure and identifiers of Trismegistos and combines data taken from the
following sources with the annotation made for this study (interactions and relationships between people,
text types, request formulas, corrections).

| Source | What it provides here | Terms |
|---|---|---|
| [Trismegistos](https://www.trismegistos.org) (Depauw and Gheldof 2014) | TM numbers of texts, people (TM Per), attestations (TM Ref), functions and places (TM Geo), with their metadata (`DocumentsT`, `PeopleT`, `AttestationsT`, `PeoplesfunctionsT`, `FunctionsT`, `GeoT`, `ResidencesT`, `FathersT`); the snapshots in `data/chapter05/` and `data/chapter08/attestations_2022/` | CC BY-SA 4.0; published with the permission of the Trismegistos team |
| Trismegistos Petitions; Baetens (2020) | petition formats and functions (`Baetens`, `data/chapter06/baetens_2020/`) | CC BY-SA 4.0; published with the permission of the Trismegistos team |
| [papyri.info](https://papyri.info): Duke Databank of Documentary Papyri (DDbDP) and Heidelberger Gesamtverzeichnis (HGV) | Greek texts and translations quoted in `EdgesT` and `DocumentsT`, links to papyri.info | CC BY 3.0 |
| Keersmaekers, annotated corpus of the documentary papyri ([duke-nlp](https://github.com/alekkeersmaekers/duke-nlp); Keersmaekers et al. 2019) | words with morphology and lemma (`Wordsfinal`); the corpus read by `letters.ipynb`, which is not included | annotation CC BY-SA 4.0, texts CC BY 3.0 |
| [ORBIS](https://orbis.stanford.edu) (Scheidel 2020) | travel times between Thebes and Alexandria, typed into the chapter 5 notebook (Fig. 18) | cited as a source; no ORBIS data files are included |

References:

- Baetens, G. 2020. *A Survey of Petitions and Related Documents from Ptolemaic Egypt*. Revised version (2020) of a
  2017 PhD. Leuven.
- Depauw, M., and T. Gheldof. 2014. "Trismegistos: An Interdisciplinary Platform for Ancient World Texts and Related
  Information." In *Theory and Practice of Digital Libraries – TPDL 2013 Selected Workshops*, edited by
  Ł. Bolikowski, 40–52. Communications in Computer and Information Science 416. Cham: Springer.
  https://doi.org/10.1007/978-3-319-08425-1_5
- Keersmaekers, A., W. Mercelis, C. Swaelens, and T. van Hal. 2019. "Creating, Enriching and Valorizing Treebanks
  of Ancient Greek." In *Proceedings of the 18th International Workshop on Treebanks and Linguistic Theories
  (TLT, SyntaxFest 2019)*, 109–117. https://doi.org/10.18653/v1/W19-7812
- Scheidel, W. 2020. *ORBIS: The Stanford Geospatial Network Model of the Roman World*. http://orbis.stanford.edu/
