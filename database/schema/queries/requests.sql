SELECT DISTINCT DocumentsT.[﻿TMID], EdgesT.Statement, EdgesT.Statement_original, DocumentsT.Content
FROM DocumentsT INNER JOIN EdgesT ON DocumentsT.[﻿TMID] = EdgesT.TMID
WHERE (((EdgesT.Class)="request"))
ORDER BY DocumentsT.[﻿TMID];
