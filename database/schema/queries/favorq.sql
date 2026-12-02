SELECT Wordsfinal.meaning, Wordsfinal.word, Wordsfinal.morphsynt, Wordsfinal.TMID, Wordsfinal.line
FROM Wordsfinal INNER JOIN DocumentsT ON Wordsfinal.TMID = DocumentsT.[﻿TMID]
WHERE (((Wordsfinal.meaning) Like "*favour*"));
