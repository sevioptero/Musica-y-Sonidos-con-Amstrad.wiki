10 s$="q2w3er5t6y7ui9oOp"
15 octava$="zsxdcvgbhnjm,l.:/"
20 WHILE x=0
30 w$=INKEY$:IF w$="" THEN 30
40 nota=INSTR(s$,w$)
50 frecuencia=440*(2*(1+((nota-10)/12)))
60 tono=ROUND(125000/frecuencia)
65 IF nota=0 THEN GOSUB 90
70 SOUND 1,tono,15,15
80 WEND
90 nota=INSTR(octava$,w$)
100 frecuencia=440*(2*(0+((nota-10)/12)))
110 tono=ROUND(125000/frecuencia)
120 RETURN
