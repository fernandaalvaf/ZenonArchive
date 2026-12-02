SELECT poieoQ.*, Wordsfinal.order, Wordsfinal.word, Wordsfinal.meaning, Wordsfinal.morphsynt, DocumentsT.SenderID, PeopleT.Label, DocumentsT.AddreseeID
FROM (poieoQ INNER JOIN Wordsfinal ON poieoQ.TMID = Wordsfinal.TMID) INNER JOIN (PeopleT INNER JOIN DocumentsT ON (PeopleT.[﻿PerID] = DocumentsT.SenderID) AND (PeopleT.[﻿PerID] = DocumentsT.SenderID)) ON Wordsfinal.TMID = DocumentsT.[﻿TMID]
WHERE (((Wordsfinal.order)=[poieoQ]![order]+1));
