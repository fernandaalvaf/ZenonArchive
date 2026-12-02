SELECT PeopleT.[﻿PerID], PeoplesfunctionsT.*, FunctionsT.Label, AttestationsT.ID
FROM AttestationsT INNER JOIN (FunctionsT INNER JOIN (PeopleT INNER JOIN PeoplesfunctionsT ON PeopleT.[﻿PerID] = PeoplesfunctionsT.PerID) ON FunctionsT.[﻿FuID] = PeoplesfunctionsT.FuID) ON (PeopleT.[﻿PerID] = AttestationsT.PerID) AND (AttestationsT.[﻿RefID] = PeoplesfunctionsT.RefID)
WHERE (((PeopleT.[﻿PerID])=3391));
