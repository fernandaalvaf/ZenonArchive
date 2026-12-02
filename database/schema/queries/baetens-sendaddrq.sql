SELECT Baetens.TMID, Baetens.Formats, Baetens.Functions, DocumentsT.SenderID, DocumentsT.AddreseeID
FROM Baetens INNER JOIN DocumentsT ON Baetens.TMID = DocumentsT.[﻿TMID];
