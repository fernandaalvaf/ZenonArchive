# database/

The Zenon database: the 829 papyri of the Zenon archive in the Cairo Museum (P.Cair.Zen. I–V), the people and
places attested in them, and the interactions between those people. It was built in Microsoft Access
during the dissertation and exported to open formats in October 2026.

**The CSV files in `csv/` are the published data.** `schema/schema.sql` describes the tables with their keys,
indexes and relationships in SQL (SQLite), for loading the CSV files into a database.

## Tables

| Table | Rows | What it holds |
|---|---|---|
| `DocumentsT` | 829 | one row per text: TM number (`TMID`), date (as written and converted), text type (`Content`), papyri.info link, translation |
| `PeopleT` | 2,263 | people (`PerID` = Trismegistos person ID): name, description, residence, provenance, ethnicity, sex |
| `AttestationsT` | 9,321 | each mention of a person in a text (`RefID` = Trismegistos reference ID), with line and form of the name |
| `FunctionsT` | 188 | functions and occupations (Trismegistos function IDs) |
| `PeoplesfunctionsT` | 2,819 | person–function links, per attestation |
| `FathersT` | 319 | patronymics (person → father) |
| `KinshipT` | 385 | family relationships between people of the corpus (father/child, siblings, household), collected from Trismegistos and checked by hand; used for the networks of chapter 8 |
| `ResidencesT` | 1,042 | person → place |
| `GeoT` | 125 | places (Trismegistos Geo), with region and nome |
| `EdgesT` | 2,113 | interactions and relationships between two people in a text: source, target, statement (with the Greek), basis, mood, class, valence; for the network analysis of chapter 8 also the standardized class (`ClassStd`), the relationship type (`RelType`, empty for interactions) and `NetworkExcluded` (three edges left out of the network) |
| `BasisT`, `basis_typeT`, `MoodT`, `Mood_typeT` | 2, 4, 6, 23 | vocabularies used by `EdgesT` |
| `RequestsT` | 90 | request formulas (sentence, text, lines, type) |
| `Progress` | 829 | work log per text (done, unsuited, remarks) |
| `Wordsfinal` | 43,375 | the words of the texts with morphology and lemma (from the Trismegistos Words / Duke NLP annotation) |
| `Baetens` | 109 | petition formats and functions after Baetens (2020) |
| `Content_petitions_12072022`, `Contentsupdate` | 60, 252 | text-type corrections applied in 2022 |
| `wordsfinal_ImportErrors` | 5 | Access import log, kept for completeness |

Column details (types, sizes, descriptions) are in `schema/access-fields.csv`; keys and indexes in
`schema/schema.sql` and `schema/access-indexes.csv`; the 24 relationships of the Access database in
`schema/access-relationships.csv`. `schema/queries/` holds the 25 saved Access queries as SQL (Access dialect).

## CSV format

UTF-8 without BOM, LF line ends, header row, rows sorted by primary key, empty field = NULL, booleans 0/1.
Dates are kept as text, exactly as entered in Access.

## Known issues

- **State of the Trismegistos data.** The data taken from Trismegistos reflect Trismegistos as it was when they
  were collected (2022–2023). They are not synchronized with later changes in Trismegistos; the TM IDs allow
  comparison with the current records. Empty fields mean that nothing was recorded at the time of collection.
- **Records outside the 829 texts.** `AttestationsT` also lists attestations of the people of the corpus in other
  texts, so `AttestationsT.ID` is a TM text ID, not a key of `DocumentsT`. Some edges in `EdgesT` were annotated in
  Zenon texts outside the 829 Cairo texts (TM 1407, 1701, 1916, 2377); some of their people are not in `PeopleT`.
  `Wordsfinal` contains the words of three such texts (TM 1005, 1884, 1916). These records are kept.
- **Unnamed people.** The IDs 397406 (an engineer) and 5926401 (a potter) in `EdgesT` stand for people who are not
  named in the text and have no Trismegistos person record.
- 23 rows refer to a record that is not in the database (the records above and three residences whose place is
  not in `GeoT`).
- Ten Access field names contained an invisible U+FEFF character; it was removed in the export.
- Dates are text; a date model is not yet decided.
- The data were checked for consistency and corrected in 2026.
