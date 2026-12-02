SELECT Wordsfinal.*, DocumentsT.Date, DocumentsT.Content
FROM Wordsfinal INNER JOIN DocumentsT ON Wordsfinal.TMID = DocumentsT.[﻿TMID]
WHERE (((Wordsfinal.base) Like "*ξυλοκοπία*"));
