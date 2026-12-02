SELECT Wordsfinal.base, Wordsfinal.morphsynt, Wordsfinal.TMID, Wordsfinal.order
FROM Wordsfinal
WHERE (((Wordsfinal.base)="ποιέω") AND ((Wordsfinal.morphsynt) Like "*verb.2.sg.aor.opt.act*")) OR (((Wordsfinal.base)="ποιέω") AND ((Wordsfinal.morphsynt) Like "*verb.2.sg.fut.ind.act*"));
