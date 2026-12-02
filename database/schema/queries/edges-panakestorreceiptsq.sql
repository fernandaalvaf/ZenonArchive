SELECT EdgesT.Source, PeopleT.*
FROM PeopleT INNER JOIN (DocumentsT INNER JOIN EdgesT ON DocumentsT.[﻿TMID] = EdgesT.TMID) ON PeopleT.[﻿PerID] = EdgesT.Source
WHERE (((DocumentsT.Content) Like "*Receipt*") AND ((DocumentsT.OriginalDates) Like "*29*"));
