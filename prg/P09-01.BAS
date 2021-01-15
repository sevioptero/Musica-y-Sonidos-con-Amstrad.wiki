10 s$="q2w3er5t6y7ui9oOp"
20 WHILE x=0
30 w$=INKEY$:IF w$="" THEN 30
40 nota=INSTR(s$,w$)
50 frecuencia=440*(2*(1+((nota-10)/12)))
60 tono=ROUND(125000/frecuencia)
70 SOUND 1,tono,15,15
80 WEND
