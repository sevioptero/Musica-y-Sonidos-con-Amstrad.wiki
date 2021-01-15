10 :
20 REM Inicializar programa
30 :
40 ZONE 40
50 ENV 1
60 CLS
70 :
80 REM Definir menu
90 :
100 PRINT"GENERADOR DE ENVOLVENTES DE VOLUMEN"
110 PRINT,,"1. Envolvente de volumen"
120 PRINT,,,"Elija"
130 a$=INKEY$
140 a=VAL(a$):IF a<>1 THEN 130
150 PRINT a 
160 ON a GOTO 170
170 CLS
180 :
190 REM Elegir numero de secciones
200 REM de la envolvente especificada
210:
220 PRINT "ENVOLVENTE NUMERO 1"
230 PRINT,,,"Introduzca numero de secciones (max. 5)"
240 INPUT secciones
250 FOR sec=1 TO secciones
260 PRINT"Introduzca numero de escalones (0-127)"
270 INPUT ne(sec)
280 PRINT,,"Introduzca altura de los escalones (-128 a +127)"
290 INPUT te(sec)
300 PRINT,,"Introduzca duracion de los escalones (0-255)"
310 INPUT de
320 :
330 REM Escribir parametros en la instruccion
340 REM de envolvente de volumen
350 :
360 ENV 1,ne(1),te(1),de(1),ne(2),te(2),de(2),ne(3),te(3),de(3),ne(4),te(4),de(4),ne(5),te(5),de(5)
370:
380 REM Ir a la siguiente seccion, si la hay
390 :
400 NEXT
410 :
420 REM Captar parametros para
430 REM instruccion SOUND
440 :
450 CLS
460 PRINT"PARAMETROS DE SONIDO"
470 PRINT"Que canal?"
480 INPUT canal
490 PRINT"Duracion?"
500 INPUT duracion
510 PRINT"Ruido (0 a 31)?"
520 INPUT ruido
530 :
540 REM Ejecutar SOUND
550 :
560 SOUND canal,478,duracion,1,1,0,ruido
570 :
580 REM Escribir parametros
590 REM de envolvente
600 :
610 CLS
620 PRINT,,"Los parametros de la envolvente son los siguientes:"
630 PRINT"Envolvente 1"
640 FOR x=1 TO 5
650 PRINT"NS";x;"=";ne(x)
660 PRINT"TS";x;"=";te(x)
670 PRINT"TP";x;"=";de(x)
680 NEXT
690 PRINT"Quiere oirla otra vez?"
700 a$=INKEY$:IF a$="" THEN 700
710 IF a$="S" OR a$="s" THEN 560
720 PRINT"Quiere cambiar los parametros?"
730 PRINT"del sonido"
740 a$=INKEY$:IF a$="" THEN 740
750 IF a$="S" OR a$="s" THEN 450
760 GOTO 40
