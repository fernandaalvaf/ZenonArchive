SELECT PeopleT.[﻿PerID], PeopleT.OriginalName, Count(AttestationsT.[﻿RefID]) AS CountOf﻿RefID
FROM PeopleT INNER JOIN AttestationsT ON PeopleT.[﻿PerID] = AttestationsT.PerID
GROUP BY PeopleT.[﻿PerID], PeopleT.OriginalName
HAVING (((Count(AttestationsT.[﻿RefID]))>3));
