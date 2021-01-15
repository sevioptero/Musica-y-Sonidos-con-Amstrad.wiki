10 CLS
20 PRINT"Elija numero de saltos (0-127)"
30 INPUT numsaltos
40 PRINT"Elija tamano del salto (-128 a +127)"
50 INPUT tamsalto
60 PRINT"Elija tiempo de pausa (0-255)"
70 INPUT tiempopausa
80 ENV 1,numsaltos,tamsalto,tiempopausa
90 SOUND 1,240,15,15,1,1,0
100 ENV 1
110 PRINT"Pulse una tecla para continuar"
120 X$=INKEY$:IF x$="" THEN 120
130 GOTO 10
