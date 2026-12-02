SELECT PeoplesfunctionsT.PerID, PeoplesfunctionsT.FuID, Count(PeoplesfunctionsT.FuID) AS CountOfFuID
FROM PeoplesfunctionsT
GROUP BY PeoplesfunctionsT.PerID, PeoplesfunctionsT.FuID;
