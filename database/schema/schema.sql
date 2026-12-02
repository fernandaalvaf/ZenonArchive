-- Zenon database: tables, keys and indexes (SQLite).
-- The data are in database/csv/ (one CSV file per table).

CREATE TABLE "AttestationsT" (
  "RefID" INTEGER NOT NULL,
  "PerID" INTEGER,
  "Check" INTEGER,
  "Textline" TEXT,
  "Appearsas" TEXT,
  "Act" TEXT,
  "ID" INTEGER,
  "Date" TEXT,
  "Note" TEXT,
  "Functions" TEXT,
  PRIMARY KEY ("RefID"),
  FOREIGN KEY ("PerID") REFERENCES "PeopleT"("PerID")
);

CREATE TABLE "Baetens" (
  "ID" INTEGER,
  "TMID" INTEGER,
  "Formats" TEXT,
  "Functions" TEXT,
  PRIMARY KEY ("ID")
);

CREATE TABLE "BasisT" (
  "BasisID" INTEGER,
  "values" TEXT,
  PRIMARY KEY ("BasisID")
);

CREATE TABLE "Content_petitions_12072022" (
  "ID" INTEGER,
  "TMID" INTEGER,
  "Content" TEXT,
  PRIMARY KEY ("ID")
);

CREATE TABLE "Contentsupdate" (
  "ID" INTEGER,
  "TMID" INTEGER,
  "Content" TEXT,
  PRIMARY KEY ("ID")
);

CREATE TABLE "DocumentsT" (
  "TMID" INTEGER NOT NULL,
  "Date" TEXT,
  "OriginalDates" TEXT,
  "Translated" TEXT,
  "Translation" TEXT,
  "Papyriinfo" TEXT,
  "Content" TEXT,
  "Datestatus" TEXT,
  "BCAD" TEXT,
  "year_f" TEXT,
  "month_f" TEXT,
  "day_f" TEXT,
  "year_i" TEXT,
  "month_i" TEXT,
  "day_i" TEXT,
  "Sender_status" TEXT,
  "SenderID" INTEGER,
  "AddreseeID" INTEGER,
  "OriginID" INTEGER,
  "DestinationID" INTEGER,
  "Title" TEXT,
  "Summary" TEXT,
  "PCZSeries" INTEGER,
  "Obs" TEXT,
  PRIMARY KEY ("TMID"),
  FOREIGN KEY ("OriginID") REFERENCES "GeoT"("GeoID"),
  FOREIGN KEY ("SenderID") REFERENCES "PeopleT"("PerID")
);

CREATE TABLE "EdgesT" (
  "EdgesID" INTEGER,
  "Source" INTEGER,
  "Target" INTEGER,
  "Statement" TEXT,
  "Statement_original" TEXT,
  "BasisID" INTEGER,
  "basis_typeID" INTEGER,
  "MoodID" INTEGER,
  "Mood_typeID" INTEGER,
  "Activity" TEXT,
  "Type" TEXT,
  "Valence" TEXT,
  "Status" TEXT,
  "Class" TEXT,
  "TMID" INTEGER,
  "Attestation_line" TEXT,
  "yi1" TEXT,
  "mi1" TEXT,
  "di1" TEXT,
  "yi2" TEXT,
  "mi2" TEXT,
  "di2" TEXT,
  "yf1" TEXT,
  "mf1" TEXT,
  "df1" TEXT,
  "Obs" TEXT,
  "Checked" INTEGER,
  "ClassStd" TEXT,          -- class used in the network analysis (chapter 8)
  "RelType" TEXT,           -- relationship type; empty = interaction
  "NetworkExcluded" TEXT,   -- reason, if the edge is left out of the network analysis
  PRIMARY KEY ("EdgesID"),
  FOREIGN KEY ("basis_typeID") REFERENCES "basis_typeT"("basis_typeID"),
  FOREIGN KEY ("BasisID") REFERENCES "BasisT"("BasisID"),
  FOREIGN KEY ("TMID") REFERENCES "DocumentsT"("TMID"),
  FOREIGN KEY ("Mood_typeID") REFERENCES "Mood_typeT"("Mood_typeID"),
  FOREIGN KEY ("MoodID") REFERENCES "MoodT"("MoodID"),
  FOREIGN KEY ("Source") REFERENCES "PeopleT"("PerID")
);

CREATE TABLE "KinshipT" (
  "KinID" INTEGER,
  "Source" INTEGER,         -- TM Per ID
  "Target" INTEGER,         -- TM Per ID
  "Type" TEXT,
  "Label" TEXT,             -- e.g. father/child, sibling
  "TMID" INTEGER,           -- text, where the relationship is attested in a text of the corpus
  PRIMARY KEY ("KinID")
);

CREATE TABLE "FathersT" (
  "PatrID" INTEGER,
  "PerID" INTEGER,
  "FatherID" INTEGER,
  PRIMARY KEY ("PatrID"),
  FOREIGN KEY ("PerID") REFERENCES "PeopleT"("PerID")
);

CREATE TABLE "FunctionsT" (
  "FuID" INTEGER,
  "FunctionDescription" TEXT,
  "Label" TEXT,
  PRIMARY KEY ("FuID")
);

CREATE TABLE "GeoT" (
  "GeoID" INTEGER NOT NULL,
  "region" TEXT,
  "nomos_code" TEXT,
  "name_standard" TEXT,
  "full_name" TEXT,
  "status" TEXT,
  "location" TEXT,
  "coordinates;" TEXT,
  PRIMARY KEY ("GeoID")
);

CREATE TABLE "MoodT" (
  "MoodID" INTEGER,
  "values" TEXT,
  "basis_typeID" INTEGER,
  PRIMARY KEY ("MoodID"),
  FOREIGN KEY ("basis_typeID") REFERENCES "basis_typeT"("basis_typeID")
);

CREATE TABLE "Mood_typeT" (
  "Mood_typeID" INTEGER,
  "values" TEXT,
  "MoodID" INTEGER,
  PRIMARY KEY ("Mood_typeID"),
  FOREIGN KEY ("MoodID") REFERENCES "MoodT"("MoodID")
);

CREATE TABLE "PeopleT" (
  "PerID" INTEGER NOT NULL,
  "OriginalName" TEXT,
  "Label" TEXT,
  "Description" TEXT,
  "Residence" TEXT,
  "Provenance" INTEGER,
  "Ethnicity" TEXT,
  "NameOrigin" TEXT,
  "Sex" TEXT,
  "Check" INTEGER,
  PRIMARY KEY ("PerID"),
  FOREIGN KEY ("Provenance") REFERENCES "GeoT"("GeoID")
);

CREATE TABLE "PeoplesfunctionsT" (
  "PersonFuID" INTEGER NOT NULL,
  "RefID" INTEGER,
  "PerID" INTEGER,
  "FuID" INTEGER,
  PRIMARY KEY ("PersonFuID"),
  FOREIGN KEY ("RefID") REFERENCES "AttestationsT"("RefID"),
  FOREIGN KEY ("FuID") REFERENCES "FunctionsT"("FuID"),
  FOREIGN KEY ("PerID") REFERENCES "PeopleT"("PerID")
);

CREATE TABLE "Progress" (
  "ID" INTEGER,
  "TMID" INTEGER,
  "Progress" INTEGER,
  "Unsuited" TEXT,
  "Obs" TEXT,
  PRIMARY KEY ("ID"),
  FOREIGN KEY ("TMID") REFERENCES "DocumentsT"("TMID")
);

CREATE TABLE "RequestsT" (
  "ID" INTEGER,
  "Sentence" TEXT,
  "TMID" INTEGER,
  "Lines" TEXT,
  "type" TEXT,
  PRIMARY KEY ("ID"),
  FOREIGN KEY ("TMID") REFERENCES "DocumentsT"("TMID")
);

CREATE TABLE "ResidencesT" (
  "ID" INTEGER,
  "PerID" INTEGER,
  "GeoID" INTEGER,
  PRIMARY KEY ("ID"),
  FOREIGN KEY ("GeoID") REFERENCES "GeoT"("GeoID"),
  FOREIGN KEY ("PerID") REFERENCES "PeopleT"("PerID")
);

CREATE TABLE "Wordsfinal" (
  "ID" INTEGER,
  "word" TEXT,
  "morphsynt" TEXT,
  "base" TEXT,
  "meaning" TEXT,
  "TMID" INTEGER,
  "line" INTEGER,
  "order" INTEGER,
  "split" TEXT,
  "class" TEXT,
  PRIMARY KEY ("ID")
);

CREATE TABLE "basis_typeT" (
  "basis_typeID" INTEGER,
  "values" TEXT,
  "BasisID" INTEGER,
  PRIMARY KEY ("basis_typeID"),
  FOREIGN KEY ("BasisID") REFERENCES "BasisT"("BasisID")
);

CREATE TABLE "wordsfinal_ImportErrors" (
  "Error" TEXT,
  "Field" TEXT,
  "Row" INTEGER
);
