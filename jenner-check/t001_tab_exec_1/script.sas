/* Adapted from SAS_credit_analysis.sas (Alisonol/SAS_projects)
   Original used: libname USER '/user/dataanalysis/SAS_CODES/ALISON';
   Adapted here to write to WORK so the bundle is self-contained. */

/*Tabela B cadastro de cartoes, tabela C clientes, tabela A Cliente x Cartao, tabela D faturas cartao*/

/** CRIANDO AS TABELAS INICIAIS A,B,C e D ***/

/*TABELA A*/
DATA work.tabela_a;
	INFILE DATALINES DLM='	';
	INPUT 	id_cli : 10.  
			nr_cartao : $3. ;


DATALINES;
1	123
1	765
2	564
3	098
3	567
3	234
4	012
5	789
5	876
5	432
5	890
;
Run;

/*TABELA B*/
Data work.tabela_b;
INFILE DATALINES DLM='	';
input 
	nr_cartao: $3.	
	forma_pagto : 1.
	venc_fatura_cad: 8.
	;
Datalines;
123	1	1
765	1	10
564	1	10
098	1	15
567	1	1
234	2	1
012	2	20
789	2	20
876	1	15
432	1	15
890	1	10
;
run;


/*TABELA C*/
Data work.tabela_c;
INFILE DATALINES DLM='	';

input 
	id_cli: 3.	
	dt_nascimento: $8.
	sexo: $1.
	;
Datalines;
3	20011980	F
1	25101982	F
2	08021979	F
5	12111985	M
4	07101978	M
;
run;

/*TABELA D*/
Data work.tabela_d;
INFILE DATALINES DLM='	';
input 
	nr_cartao: $3.	
	valor_fatura: 8.2
	anomes_ref: $8.;
Datalines;
123	20.0	052023
123	125.5	072023
123	189.0	062023
564	66.0	012023
564	340.0	022023
564	87.9	032023
564	67.55	052023
564	97.0	042023
098	34.5	032023
098	78.9	042023
098	35.0	062023
098	22.0	052023
567	99.0	032023
567	125.5	022023
567	36.7	012023
234	230.0	062023
234	50.0	072023
789	88.0	052023
789	65.5	062023
876	34.9	052023
876	67.55	072023
876	34.5	062023
890	22.0	042023
890	125.5	052023
;
run;


/*Criando uma nova tabela chamada tab_exec_1 que deve conter os clientes, a soma e a media do 
Valor das faturas desses cliente nos ultimos 90 dias*/

PROC SQL;
CREATE TABLE work.tab_exec_juncao AS
SELECT A.id_cli, D.nr_cartao, valor_fatura, anomes_ref FROM work.tabela_d D
LEFT JOIN work.tabela_a A
ON A.nr_cartao = D.nr_cartao
WHERE anomes_ref >= '052023'
ORDER BY id_cli ASC, anomes_ref DESC;

CREATE TABLE work.tab_exec_1 AS
SELECT id_cli, SUM(valor_fatura) AS soma_fatura, AVG(valor_fatura) AS media_fatura
FROM work.tab_exec_juncao
GROUP BY 1;

QUIT;

PROC PRINT DATA=work.tab_exec_1;
RUN;
