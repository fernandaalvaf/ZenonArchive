SELECT Wordsfinal.morphsynt, Wordsfinal.TMID, Wordsfinal.line, Wordsfinal.word, DocumentsT.SenderID
FROM Wordsfinal INNER JOIN DocumentsT ON Wordsfinal.TMID = DocumentsT.[﻿TMID]
WHERE (((Wordsfinal.morphsynt) Like "*imp.*")) OR (((Wordsfinal.word)="εὐτύχει")) OR (((Wordsfinal.word)="ἔρρωσο"));
