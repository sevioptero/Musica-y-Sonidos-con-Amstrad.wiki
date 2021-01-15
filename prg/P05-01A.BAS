10 FOR num=1 TO 12
20 READ a(y)
30 frec=440*(2^(0+((a(y)-10)/12)))
40 tono=ROUND(125000/frec)
50 SOUND 1,tono,35,15
60 NEXT
70 DATA 1,2,3,4,5,6,7,8,9,10,11,12
