10 CLS
20 PRINT"Elija numero de escalones (0-239)"
30 INPUT numesc
40 PRINT"Elija tamano de escalones (-128 a +127)"
50 INPUT tamaesc
60 PRINT"Elija duracion de escalones (0-255)"
70 INPUT duraesc
80 ENT 1,numesc,tamaesc,duraesc
90 SOUND 1,240,100,15,0,1,0
100 ENT 1
110 PRINT"Pulse una tecla para continuar"
120 x$=INKEY$:IF X$="" THEN 120
130 GOTO 10
