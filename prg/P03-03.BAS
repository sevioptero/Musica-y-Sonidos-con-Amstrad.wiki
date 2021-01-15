10 CLS
20 PRINT"Elija numero de tono (0-4095)"
30 INPUT t
40 PRINT"Elija numero de duracion (1-32767)"
50 INPUT d
60 PRINT"Elija volumen (0-7)"
70 INPUT v
80 PRINT"Elija ruido (0-31)"
90 INPUT r
100 SOUND 1,t,d,v,0,0,r
110 PRINT"Pulse una tecla para continuar"
120 x$=INKEY$:IF X$="" THEN 120 ELSE 10
