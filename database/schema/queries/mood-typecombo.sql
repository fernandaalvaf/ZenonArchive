SELECT Mood_typeT.Mood_typeID, Mood_typeT.values
FROM Mood_typeT
WHERE (((Mood_typeT.MoodID)=[Forms]![InteractionF]![MoodCombo]));
