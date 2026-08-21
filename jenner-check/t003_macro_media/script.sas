/* Adapted from SAS_credit_analysis.sas (Alisonol/SAS_projects)
   Exercises the %media macro defined in the source script, which computes
   the average invoice value per reference month (anomes_ref) via PROC MEANS. */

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

/* Calculando o valor medio de faturas referente a cada anomes_ref e guarde estes valores em variaveis macro */

%MACRO media(var);
PROC MEANS DATA=work.tabela_d MEAN NONOBS NOLABELS MAXDEC=2 ;
var &var;
class anomes_ref;
output out=media mean=&var._media;
title "Valor Medio";
RUN;
%MEND;

%MEDIA(valor_fatura);

PROC PRINT DATA=work.media;
RUN;
