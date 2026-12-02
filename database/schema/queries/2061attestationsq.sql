SELECT AttestationsT.PerID, DocumentsT.[﻿TMID], DocumentsT.Content, AttestationsT.[﻿RefID], AttestationsT.Publicationline, AttestationsT.Appearsas, AttestationsT.Act, AttestationsT.Date, AttestationsT.Note, AttestationsT.Functions
FROM DocumentsT INNER JOIN AttestationsT ON DocumentsT.[﻿TMID] = AttestationsT.ID
WHERE (((AttestationsT.PerID)=2927));
