/* Sample rows stand in for the CSV that PROC IMPORT read from the author's folder */
data WORK.Datanalisis;
	input var1 var2 var3;
	datalines;
12.5 3.1 100
14.2 2.8 120
9.8 4.0 85
11.1 3.5 95
15.7 2.2 140
13.3 3.0 110
8.9 4.4 70
10.4 3.8 90
16.1 2.0 150
12.0 3.3 105
13.9 2.9 125
9.2 4.1 80
;
run;

/*Para visualizar el archivo como tabla*/
PROC PRINT data=work.Datanalisis;
run;

/*Se realiza una normalización de los datos, es decir, se convierten en variables Z con media = 0 y varianza de 1*/
proc standard data=Datanalisis out=salida mean=0 std=1 noprint;
var var1 var2 var3;
run;

/*la instrucción obtiene los resultados de la tabla salida, junto con los coeficientes de pearson y spearman*/
proc corr data=salida outs=Salida_spearman outp=Salida_Pearson noprint;
var var1 var2 var3;
run;

proc print data=Salida_Pearson; run;
proc print data=Salida_spearman; run;
