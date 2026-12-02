# data/

Input files of the notebooks that are not part of the Zenon database: data collected from external sources and the
author's hand annotations. Everything that comes from the database is read directly from `../database/csv/`.

File names follow `<source>_<content>_<YYYY-MM-DD>.<ext>`; the date is that of the collection or annotation.

All files are published under CC BY-SA 4.0 (see `../LICENSE-data`). When reusing files from external sources,
credit those sources as well (see "Sources and attribution" in `../README.md`).

| File | What | Source | Terms |
|---|---|---|---|
| `chapter05/trismegistos_scrape_2023/tm_expanded-corpus-dataset_2023-07-31.csv`, `tm_expanded-corpus-count-per-century_2023-07-30.csv` | Greek letters on papyrus, 3rd c. BCE – 3rd c. CE, with origin and destination (the "expanded corpus" of chapter 5) | collected from Trismegistos in July 2023 | Trismegistos, CC BY-SA 4.0; published with the permission of the Trismegistos team |
| `chapter05/trismegistos_geo/tm_geo-export_2023-07-30.csv` | places with coordinates | Trismegistos Geo export, July 2023 | Trismegistos Data Services, CC BY-SA 4.0 |
| `chapter06/hand_annotation/manual_letters-greetings-corrected_2023-08-12.xlsx`, `manual_petitions-annotated_2022-08-16.csv` | hand-corrected greetings of the letters; hand-annotated petitions | the author | own work |
| `chapter06/petitions_manual_annotation/petitions_manual-annotation_2022-08-11.xlsx` | petitions, manual annotation | the author | own work |
| `chapter06/duke_nlp_keersmaekers/` | annotated Greek corpus | Keersmaekers, from the Duke Databank | not included; see the README in that folder |
| `chapter08/gephi_measures_2023/gephi_nodes-measures-with-zenon_2023-03-17.csv`, `…-without-zenon_2023-03-17.csv` | node tables with the network measures computed in Gephi (March 2023, before the corrections of 2026; see the note in chapter 8 of the book) | the author | own work |
| `chapter08/attestations_2022/tm_attestations-scrape_2022-12-28.xlsx` | attestations of people in the Zenon texts | collected from Trismegistos, December 2022 | Trismegistos, CC BY-SA 4.0; published with the permission of the Trismegistos team |
