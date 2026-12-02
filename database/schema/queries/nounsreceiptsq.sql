SELECT DocumentsT.Content, DocumentsT.[﻿TMID], Wordsfinal.word, Wordsfinal.base, Wordsfinal.meaning
FROM DocumentsT INNER JOIN Wordsfinal ON DocumentsT.[﻿TMID] = Wordsfinal.TMID
WHERE (((DocumentsT.Content) Like "*receipt*") AND ((Wordsfinal.class)="Noun"));
