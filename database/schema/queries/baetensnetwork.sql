SELECT Baetens.TMID, Baetens.Formats, EdgesT.*
FROM (Baetens INNER JOIN DocumentsT ON Baetens.TMID = DocumentsT.[﻿TMID]) INNER JOIN EdgesT ON DocumentsT.[﻿TMID] = EdgesT.TMID;
