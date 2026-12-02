SELECT Count(PeoplesfunctionsT.PerID) AS CountOfPerID, PeoplesfunctionsT.PerID, PeopleT.Label
FROM FunctionsT INNER JOIN (PeopleT INNER JOIN PeoplesfunctionsT ON PeopleT.[﻿PerID] = PeoplesfunctionsT.PerID) ON FunctionsT.[﻿FuID] = PeoplesfunctionsT.FuID
GROUP BY PeoplesfunctionsT.PerID, PeopleT.Label
HAVING (((Count(PeoplesfunctionsT.PerID))>1))
ORDER BY Count(PeoplesfunctionsT.PerID) DESC;
