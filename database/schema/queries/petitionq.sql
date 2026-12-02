SELECT DocumentsT.Content, DocumentsT.[﻿TMID], Progress.Progress, DocumentsT.Title, DocumentsT.Papyriinfo
FROM DocumentsT INNER JOIN Progress ON (DocumentsT.[﻿TMID] = Progress.[﻿TMID]) AND (DocumentsT.[﻿TMID] = Progress.[﻿TMID])
WHERE (((DocumentsT.Content)="Petition"));
