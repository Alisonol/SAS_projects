/* Adapted from SAS_credit_analysis.sas (Alisonol/SAS_projects)
   Reuses the same tabela_a/b/d DATALINES setup from the source script,
   then runs the count + average-filter PROC SQL query unmodified. */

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

/*Realizando uma contagem de clientes com forma de pagamento = 1 e retorne o valor medio de todas as 
faturas existentes*/

PROC SQL;
SELECT COUNT(DISTINCT A.id_cli) AS contagem, 
AVG(D.valor_fatura) AS valor_medio
FROM work.tabela_A AS A
LEFT JOIN work.tabela_b AS B
ON A.nr_cartao = B.nr_cartao
LEFT JOIN work.tabela_d AS D
ON A.nr_cartao = D.nr_cartao
WHERE forma_pagto = 1
AND valor_fatura IS NOT NULL;
QUIT;
