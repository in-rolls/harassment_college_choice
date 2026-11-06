/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: cutoff_comm1314_4.do

Description: This do file cleans cutoff
called in 1_alldata_analysis_updated2.do
=========================================================================*/


* fourth cutoff list 2013-14

replace cutoff_withcomm = cutoff_ub			if A1_co==	1	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	1	& A2==	2	& stream==	2											 & A8 == "1"
replace C5 = C5_pcsm			if A1_co==	1	& A2==	27	& diff_pcsm>=	co_range	& d_pcsm_bof==	0									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	1	& A2==	27	& d_pcsm_bof==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	1	& A2==	27	& d_pcsm_bof==	0											 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	2	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	2	& A2==	2	& stream==	2											 & A8 == "1"
																			
																			
																			
																			
//replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	6	& category==	"general"											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	13	& category==	"general"											 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	4	& A2==	13													 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	4	& A2==	13	& S14<	60											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	16	& (category==	"sc"	| category==	"st"	| category==	"obc")							 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	19	& category==	"general"											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	29	& category!=	"pwd"											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	+	3	if A1_co==	4	& A2==	2	& stream!=	2	& category==	"general"									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	2	& stream==	2	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	4	& A2==	2	& stream!=	2	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	4	& A2==	2	& stream==	2	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	4	& A2==	7	& stream==	1	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	7	& stream!=	1	& category==	"general"									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	+	3	if A1_co==	4	& A2==	8	& (stream==	2	|stream==	3)	& (category==	"general"	| category==	"obc")					 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	8	& stream==	1	& (category==	"general"	| category==	"obc")							 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	4	& A2==	8	& (stream==	2	|stream==	3)	& (category==	"sc"	| category==	"st"	| category==	"pwd")			 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	4	& A2==	8	& stream==	1	& (category==	"sc"	| category==	"st"	| category==	"pwd")					 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	4	& A2==	10	& (stream==	2	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	4	& A2==	10	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	4	& A2==	11	& (stream==	2	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	4	& A2==	11	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	4	& A2==	17	& (stream==	2	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	4	& A2==	17	& stream==	1											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	27	& (category==	"sc"	| category==	"st"	| category==	"obc")							 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	5	if A1_co==	4	& A2==	27	& stream==	3	& (category==	"sc"	| category==	"st"	| category==	"obc")					 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	4	& A2==	27	& category==	"pwd"											 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	4	& A2==	27	& stream==	3	& category==	"pwd"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	4	& A2==	27	& S14<	60											 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	4	& A2==	27													 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	4	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "1"
																			
																			
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	6	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	6	& A2==	2	& stream==	2											 & A8 == "1"
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_norange			if A1_co==	7	& A2==	11	& (stream==	2	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	7	& A2==	11	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	7	& A2==	17	& (stream==	2	|stream==	3)	& category==	"pwd"							 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	4	if A1_co==	7	& A2==	17	& (stream==	2	|stream==	3)	& category==	"obc"							 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	7	& A2==	17	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	10	if A1_co==	7	& A2==	18	& (stream==	2	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	7	& A2==	18	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	7	& A2==	13	& (stream==	2	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	7	& A2==	13	& stream==	1											 & A8 == "1"
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	9	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "1"
																			
																			
																			
																			
																			
//replace cutoff_withcomm = cutoff_ub			if A1_co==	11	& A2==	7	& d_math==	1	& d_economics==	0									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	11	& A2==	7	& d_math==	1	& d_economics==	1									 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	11	& A2==	7	& d_math==	0											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	11	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	3	if A1_co==	11	& A2==	2	& stream==	2											 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	11	& A2==	2	& d_math==	0											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	11	& A2==	11	& (stream==	2	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	11	& A2==	11	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	11	& A2==	8	& (stream==	2	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	11	& A2==	8	& stream==	1											 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	12	& A2==	8	& stream==	1	& (category==	"sc"	| category==	"st")							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	12	& A2==	8	& stream==	3	& (category==	"sc"	| category==	"st")							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	12	& A2==	8	& stream==	2	& (category==	"sc"	| category==	"st")							 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	12	& A2==	11	& (stream==	2	|stream==	3)									 & A8 == "1"
replace C5 = C5_pcmb			if A1_co==	12	& A2==	4	// either bio or bio-tech ok												 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	12	& A2==	13	& d_voc_bof==	1											 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	13	& A2==	2	& d_math==	1	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	13	& A2==	2	& d_math==	0	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	13	& A2==	7	& S14<	60											 & A8 == "1"
replace C5 = C5	-	5	if A1_co==	13	& A2==	7	& d_voc_bof==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	13	& A2==	8	& stream==	1			& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	13	& A2==	8	& (stream==	2	|stream==	3)	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	13	& A2==	8	& S8<	80	& d_english_elect==	0									 & A8 == "1"
replace C5 = C5	-	5	if A1_co==	13	& A2==	8	& d_voc_bof==	1											 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	13	& A2==	13													 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	13	& A2==	13	& S14<	75											 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	13	& A2==	27													 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	13	& A3==	2	& cutoff_withcomm!=	101	& A2!=	8	// all courses but english								 & A8 == "1"
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	14	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	14	& A2==	2	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	14	& A2==	2	& d_math==	0											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	14	& A2==	17	& stream==	1	& d_polsc==	0									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	14	& A2==	17	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	3	if A1_co==	14	& A2==	17	& stream==	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	14	& A2==	7	& (stream==	2	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	14	& A2==	7	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	14	& A2==	7	& (d_math==	0	| S14<	60)	// followed in LSR and DCAC 2014								 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	14	& A2==	11	& d_english==	0											 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	14	& A2==	8	& d_english==	0											 & A8 == "1"
																			
replace cutoff_withcomm = 		101	if A1_co==	17	& A2==	8	& S23<	75	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	17	& A2==	18	& S39<	45	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	17	& A2==	18	& S39<	41	& category==	"obc"									 & A8 == "1"
																			
																			
																			
replace C5 = C5_novoc_withmath			if A1_co==	51	& (A2==	7	| A2==	13	| A2==	23	| A2==	27)							 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	51	& (A2==	7	| A2==	13	| A2==	23	| A2==	27)	& num_voc_bof>=	2					 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	51	& A2==	8	& d_english==	0											 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	51	& A2==	10	& d_hindi==	0											 & A8 == "1"
																			
																			
replace cutoff_withcomm = cutoff_norange			if A1_co==	18	& A2==	2	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	18	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	+	2	if A1_co==	18	& A2==	2	& d_math==	0											 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	+	1	if A1_co==	18	& A2==	7	& (d_economics==	0	| S7<	75)									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	10	if A1_co==	18	& A2==	8	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	18	& A2==	8	& stream==	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	4	if A1_co==	18	& A2==	9	& (d_geography==	0	| S10<	75)									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	18	& A2==	13	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	18	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "1"


replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	19	& A3==	2	& cutoff_withcomm!=	101	& category==	"general"						 & A8 == "1"
																																					
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	20	& A2==	18	& (stream==	2	|stream==	3)	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	20	& A2==	18	& stream==	1	& category==	"general"									 & A8 == "1"
																			
																			
																			
																			
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	7	& S14<	75	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	7	& d_english==	0	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	8	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2.75	if A1_co==	21	& A2==	8	& stream==	3	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	8	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	3	if A1_co==	21	& A2==	8	& stream==	3	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	1	if A1_co==	21	& A2==	8	& stream==	3	& category==	"pwd"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	6	if A1_co==	21	& A2==	8	& stream==	3	& category==	"sc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	11	& d_history==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	11	& d_history==	0											 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	11	& (S23<	70	| S12<	70)	& d_history==	1	& category==	"general"					 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	11	& S23<	70	& d_history==	0	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	18	& d_sanskrit==	1	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	18	& d_sanskrit==	1	& (S39>	50)			& category==	"general"					 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	18	& d_sanskrit==	0											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	18	& d_sanskrit==	1	& S39<	50									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	2	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	13	& S14<	90	& category!=	"general"									 & A8 == "1"
replace C5 = C5_novoc_hr			if A1_co==	21	& A2==	13													 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	27	& (stream==	1	|stream==	2)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	27	& stream==	3											 & A8 == "1"
replace C5 = C5_novoc_withmath			if A1_co==	21	& A2==	27													 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	2	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2.5	if A1_co==	22	& A2==	2	& stream==	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	2	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	22	& A2==	2	& stream==	2	& (S1 <	97	| S23<	60)	& category==	"general"					 & A8 == "1"
replace C5 = C5_novoc			if A1_co==	22	& A2==	2													 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	22	& A2==	7	& category==	"general"											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	8	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	8	& stream==	3	& (category==	"sc"	| category==	"st"	| category==	"pwd")					 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	8	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	8	& stream==	3	& category==	"sc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	0.5	if A1_co==	22	& A2==	8	& stream==	3	& category==	"obc"									 & A8 == "1"
replace C5 = C5_witheng			if A1_co==	22	& A2==	8	& category==	"general"											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	10	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	10	& (stream==	2	| stream==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	11	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	22	& A2==	11	& stream==	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	11	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	17	& (stream==	2	| stream==	3)	& category==	"sc"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	17	& stream==	1	& category==	"sc"									 & A8 == "1"
replace C5 = C5_novoc			if A1_co==	22	& A2==	17													 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	18	& S39==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	18	& S39==	0											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	28	& stream==	4											 & A8 == "1"
replace C5 = C5_novoc			if A1_co==	22	& A2==	28													 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	23	& stream==	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	23	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	23	& stream==	2	& category==	"st"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	22	& A2==	23	& stream==	2	& category==	"sc"									 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	22	& A2==	23													 & A8 == "1"
																			
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	2	& d_english==	0	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	24	& A2==	11	& stream==	2	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	24	& A2==	11	& (stream==	1	| stream==	3)	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	-	1	if A1_co==	24	& A2==	11	& stream==	1	& S12>=	80	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	18	& S39<	60	& category==	"general"									 & A8 == "1"
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	2	& C5==	C5_novoc	& stream ==	2									 & A8 == "1"
gen diff_C5_onevoc = C5_onevoc-C5_novoc																			 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2.25	if A1_co==	29	& A2==	2	& C5==	C5_onevoc	& diff_C5_onevoc>=	2	& stream ==	2							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	2	& num_voc_bof<=	1	& stream !=	2									 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	29	& A2==	7	& S14<	80	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	7	& stream==	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	1.75	if A1_co==	29	& A2==	7	& stream!=	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	7	& d_voc_bof==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	25	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	29	& A2==	25	& stream!=	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	25	& d_voc_psy_knc_bof==	1											 & A8 == "1"
replace cutoff_withcomm= cutoff_withcomm	-	1	if A1_co==	29	& A2==	25	& S19>=	80	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	9	& d_geography==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	9	& d_geography==	0											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	28	& d_voc_bof==	0	& stream ==	1									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	5	if A1_co==	29	& A2==	28	& d_voc_bof==	1	& stream ==	1									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	28	& (stream ==	2	| stream ==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	29	& A2==	28	& S20>=	78	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	21	& d_voc_bof==	0	& stream ==	1	& S23>=	70							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	1	if A1_co==	29	& A2==	21	& d_voc_bof==	0	& stream ==	3	& S23>=	70							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	21	& d_voc_bof==	0	& stream ==	2	& S23>=	70							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	21	& d_voc_bof==	1	& S23>=	70									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	8	& d_voc_bof==	0	& stream ==	1									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	0.5	if A1_co==	29	& A2==	8	& d_voc_bof==	0	& stream ==	3									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	8	& d_voc_bof==	0	& stream ==	2									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	29	& A2==	8	& d_english_elect==	1	& d_english_core==	1									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange			if A1_co==	29	& A2==	13	& d_voc_bof==	0											 & A8 == "1"
replace C5 = C5_withmath_eng			if A1_co==	29	& A2==	13	& d_voc_bof==	0											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	18	& stream ==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	18	& (stream ==	2	| stream ==	3)									 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	30	& A2==	16	& (stream ==	1	| stream ==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	30	& A2==	16	& stream==	2											 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	13	& S14<	50											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	30	& A2==	13	& (stream ==	1	| stream ==	2)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	30	& A2==	13	& stream==	3											 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	16	& S23<	50											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	30	& A2==	16	& (stream ==	1	| stream ==	2)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	30	& A2==	16	& stream==	3											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	30	& A2==	27	& (stream ==	1	| stream ==	2)	& category==	"general"							 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	30	& A2==	27	& stream==	3	& category==	"general"									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	30	& A2==	27	& (stream ==	1	| stream ==	2)	& category==	"obc"							 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	5	if A1_co==	30	& A2==	27	& stream==	3	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	27	& S14<	60											 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	30	& A2==	27													 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	29	& S14<	50											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	30	& A2==	29	& (stream ==	1	| stream ==	2)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	30	& A2==	29	& stream==	3											 & A8 == "1"
																			
//replace cutoff_withcomm = cutoff_ub	+	3	if A1_co==	31	& A2==	2	& (stream ==	1	| stream ==	3)									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	2	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	7	& (stream ==	2	| stream ==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	7	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	8	& stream==	2	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	8	& stream==	1	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	31	& A2==	8	& stream==	3	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	8	& (stream ==	2	| stream ==	3)	& category!=	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	8	& stream==	1	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	31	& A2==	8	& S8<	85	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	31	& A2==	8	& S9<	75	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	10	& (stream ==	2	| stream ==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	10	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	11	& stream==	2	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	31	& A2==	11	& stream==	3	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	6	if A1_co==	31	& A2==	11	& stream==	1	& d_history==	1	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	5	if A1_co==	31	& A2==	11	& stream==	1	& d_history==	0	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	11	& (stream ==	2	| stream ==	3)	& category!=	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	11	& stream==	1	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	17	& (stream ==	2	| stream ==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	17	& stream==	1											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	31	& A2==	9	& d_geography==	1											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	9	& d_geography==	0											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	18	& d_sanskrit==	1	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	18	& d_sanskrit==	0	& category==	"general"									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	5	if A1_co==	31	& A2==	18	& d_sanskrit==	1	& category==	"obc"									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	18	& d_sanskrit==	0	& category==	"obc"									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	31	& A2==	18	& d_sanskrit==	1	& (category==	"sc"	| category==	"st"	| category==	"pwd")					 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	18	& d_sanskrit==	0	& (category==	"sc"	| category==	"st"	| category==	"pwd")					 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	31	& A2==	23	& S14<	90	& category==	"general"									 & A8 == "1"
replace C5 = C5_novoc			if A1_co==	31	& (A2!=	16	| A2!=	5	| A2!=	6	| A2!=	19)	& diff_C5_onevoc>	5	& C5==	C5_onevoc	// means novoc> onevoc+5		 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	+	5	if A1_co==	31	& (A2!=	16	| A2!=	5	| A2!=	6	| A2!=	19)	& diff_C5_onevoc>	5	& C5==	C5_onevoc	& cutoff_withcomm!=	101	 & A8 == "1"
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = 		101	if A1_co==	35	& A2==	2	& (S23<	55	& S11<	55)	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	35	& A2==	2	& stream!=	2	& category==	"general"									 & A8 == "1"
replace C5 = C5_novoc			if A1_co==	35	& A2==	8													 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	35	& A2==	10	& S11<	52	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	35	& A2==	11	& S12<	70	& category==	"general"									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	35	& A2==	17	& (stream ==	2	| stream ==	3)	& category==	"obc"							 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	3	if A1_co==	35	& A2==	17	& stream==	1	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	35	& A2==	18	& S39<	50	& category==	"general"									 & A8 == "1"
																			
																			
																			
																			
																			
																			
																			
																			
replace C5= C5_withmath_eng			if A1_co==	38	& A2==	7	& category==	"general"											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	38	& A2==	8	& (stream ==	2	| stream ==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	38	& A2==	8	& stream==	1											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	38	& A2==	8	& (S8<	85	| S9<	75)	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	38	& A2==	2	& stream!=	2	& category!=	"general"									 & A8 == "1"
replace C5= C5_withmath_eng			if A1_co==	38	& A2==	13			& category==	"general"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	38	& A2==	6	& S5<	84	& category==	"general"									 & A8 == "1"
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	41	& A2==	7	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	41	& A2==	7	& (stream ==	1	| stream ==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	41	& A2==	8	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	41	& A2==	8	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	3.5	if A1_co==	41	& A2==	8	& stream==	3	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	5.25	if A1_co==	41	& A2==	8	& stream==	3	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	2.5	if A1_co==	41	& A2==	8	& stream==	3	& category==	"sc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	41	& A2==	8	& stream==	3	& category==	"st"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	41	& A2==	8	& S23<	90	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	41	& A2==	11	& stream==	2	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	41	& A2==	11	& stream==	1	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	41	& A2==	11	& stream==	3	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	41	& A2==	17	& S23<	60	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	41	& A2==	13	& S14<	95	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	41	& A2==	27	& C5==	C5_pcsm											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	41	& A2==	27	& C5!=	C5_pcsm											 & A8 == "1"
																			
																			
gen num_comm_mnc_bof = d_accountancy_bof+d_business_studies_bof+d_commerce_bof+d_math_bof+d_ip_bof+d_economics_bof																			 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	42	& A2==	2	& stream==	2	& (category==	"general"	| category==	"obc")	& num_comm_mnc_bof == 	4					 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	42	& A2==	2	& (stream ==	1	| stream ==	3)	& (category==	"general"	| category==	"obc")					 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	42	& A2==	2	& d_voc_bof==	1			& (category==	"general"	| category==	"obc")					 & A8 == "1"
replace C5 = C5_novoc			if A1_co==	42	& A2==	2	& stream==	2	& diff_novoc>=	4.5	& d_voc_bof==	1							 & A8 == "1"
replace C5 = C5_novoc			if A1_co==	42	& A2==	2	& (stream ==	1	|stream ==	3)	& diff_novoc>=	0.5	& d_voc_bof==	1					 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	2	& stream==	2	& (category==	"general"	| category==	"obc")	& S14>=	45	& num_comm_mnc_bof == 	4			 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	42	& A2==	2	& stream==	2	& (category==	"general"	| category==	"obc")	& S14>=	45	& num_comm_mnc_bof == 	4			 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	4	if A1_co==	42	& A2==	2	& (stream ==	1	| stream ==	3)	& (category==	"general"	| category==	"obc")					 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	42	& A2==	2	& d_voc_bof==	1			& (category==	"general"	| category==	"obc")					 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	2	& A3==	2	& cutoff_withcomm!=	101	& (category==	"general")							 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	6	& S23<	33											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	6	& S5<	85	& (category==	"general"	| category==	"obc")							 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	6	& S5<	60	& (category==	"sc"	| category==	"st"	| category==	"pwd")					 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	16	& S23<	33											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	16	& S17<	88	& (category==	"general")									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	16	& S17<	85	& (category==	"pwd"	| category==	"obc")							 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	16	& S17<	70	& (category==	"sc"	| category==	"st")							 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	42	& A2==	16	& A3==	2	& cutoff_withcomm!=	101	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	13	& S14<	87	& (category==	"general")									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	13	& S14<	85	& (category==	"pwd"	| category==	"obc")							 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	13	& S14<	72	& category==	"sc"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	13	& S14<	70	& category==	"st"									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	13	& A3==	2	& cutoff_withcomm!=	101	& (category==	"general")							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	8	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	42	& A2==	8	& (stream ==	2	| stream ==	3)									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	8	& S8<	91	& S9<	82	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	8	& S8<	82	& S9<	78	& category==	"obc"							 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	8	& S23<	70	& (category==	"sc"	| category==	"st")	& stream==	1					 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	8	& S8<	70	& S9<	68	& category==	"sc"	& (stream ==	2	| stream ==	3)			 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	8	& S8<	72	& S9<	74	& category==	"st"	& (stream ==	2	| stream ==	3)			 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	8	& S23<	70			& category==	"pwd"							 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	8	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	7	& stream==	1	& d_economics==	1	& S23>=	33	& S14>=	55					 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	42	& A2==	7	& (stream ==	2	| stream ==	3)	& d_economics==	1	& S23>=	33	& S14>=	55			 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	3	if A1_co==	42	& A2==	7	& stream==	1	& d_economics==	0	& S23>=	33	& S14>=	55					 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	+	3	if A1_co==	42	& A2==	7	& (stream ==	2	| stream ==	3)	& d_economics==	0	& S23>=	33	& S14>=	55			 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	7	& (S23<	33	| S14<	55)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	17	& d_polsc_bof==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	42	& A2==	17	& d_polsc_bof==	0											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	17	& S23<	55											 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	42	& A2==	17	& A3==	2	& cutoff_withcomm!=	101	& (category==	"general")							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	11	& d_history==	1	& S12>=	60	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	42	& A2==	11	& d_history==	1	& stream==	1	& category==	"pwd"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	4	if A1_co==	42	& A2==	11	& d_history_bof==	1	& stream==	1	& S12<	60	& (category==	"general"	|category==	"sc"	| category==	"st")	 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	5	if A1_co==	42	& A2==	11	& d_history_bof==	1	& stream==	1	& S12<	60	& category==	"obc" 					 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	11	& d_history_bof==	1	& stream==	1	& S12<	60	& category==	"pwd"					 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	42	& A2==	11	& d_history==	0											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	11	& S23<	33											 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	11	& A3==	2	& cutoff_withcomm!=	101	& (category==	"general")							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	10	& d_hindi==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	42	& A2==	10	& d_hindi==	0											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	42	& A2==	10	& S11<	65	& category==	"general"	& stream==	1							 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	42	& A2==	10	& A3==	2	& cutoff_withcomm!=	101	& (category==	"general")							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	18	& d_sanskrit==	1	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	42	& A2==	18	& d_sanskrit==	0	& category==	"general"									 & A8 == "1"
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm=		101	if A1_co==	43	& A2==	10	& S11<	56	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	43	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	46	& A2==	2	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	46	& A2==	2	& stream!=	2											 & A8 == "1"
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	47	& A2==	2	& d_math==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	47	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "1"
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	1	if A1_co==	48	& A2==	2	& A3==	2	& cutoff_withcomm!=	101	& category==	"obc"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	48	& A2==	7	& A3==	2	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	48	& A2==	7	& A3==	1	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	48	& A2==	7	& d_math==	0	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	48	& A2==	8	& stream==	2	& category==	"st"	& S23>=	70							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	48	& A2==	8	& (stream ==	1	| stream ==	3)	& category==	"st"	& S23>=	70					 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	48	& A2==	8	& S23<	70	& category==	"st"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	48	& A2==	10	& S11<	40	& category==	"st"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	48	& A2==	18	& S39<	50	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	48	& A2==	18	& d_sanskrit ==	0											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	48	& A2==	13	& S14<	62	& (category==	"st"	| category==	"pwd")							 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	13	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	6	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "1"
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	2	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	2.5* num_voc_bof	if A1_co==	50	& A2==	2													 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	50	& A2==	27	& stream==	3	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	50	& A2==	27	& (stream ==	1	| stream ==	2)	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	50	& A2==	10	& d_hindi==	0	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	10	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	11	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	3	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "1"
																			
																			
																			
																			
																			
gen num_comm_rjc_bof = d_accountancy_bof+d_business_studies_bof+d_commerce_bof+d_math_bof+d_ip_bof+d_economics_bof+d_computer_science_bof																			 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	2	& num_comm_rjc_bof>=	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	2	& num_comm_rjc_bof<	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	8	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	8	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	52	& A2==	8	& stream==	3											 & A8 == "1"
replace C5 = C5_onevoc_witheng			if A1_co==	52	& A2==	8													 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	52	& A2==	8	& d_english==	0											 & A8 == "1"
replace C5 = C5	-	1.25	if A1_co==	52	& A2==	8	& d_voc_bof==	1											 & A8 == "1"
replace C5 = C5	+	10	if A1_co==	52	& A2==	8	& d_english_elect==	1											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	52	& A2==	10	& d_hindi==	0											 & A8 == "1"
replace C5 = C5	-	10	if A1_co==	52	& A2==	10	& d_voc_bof==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	18	& S39>=	58	& (category==	"general"	| category==	"obc")							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	18	& S39>=	50	& (category==	"general"	| category==	"obc")							 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	52	& A2==	18	& d_sanskrit==	0	& (category==	"pwd"	| category==	"st")							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	7	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	7	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	3	if A1_co==	52	& A2==	7	& stream==	3											 & A8 == "1"
replace C5 = C5_onevoc			if A1_co==	52	& A2==	7													 & A8 == "1"
replace C5 = C5	-	2.5	if A1_co==	52	& A2==	7	& num_voc_bof==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	11	& stream==	1	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	11	& stream!=	1	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	11	& stream==	1	& category==	"general"	& S23>=	65							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	52	& A2==	11	& stream==	1	& category==	"general"	& S23>=	50	& S23<	65					 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	52	& A2==	11	& stream!=	1	& category==	"general"	& S23>=	65							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	11	& stream!=	1	& category==	"general"	& S23>=	50	& S23<	65					 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	52	& A2==	11	& S11>=	92											 & A8 == "1"
replace C5 = C5	-	2*num_nonarts_bof	if A1_co==	52	& A2==	11	& stream==	1											 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	53	& A2==	10	& (stream ==	2	| stream ==	3)	& category==	"st"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	53	& A2==	10	& stream==	1	& category==	"st"									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	53	& A3==	2	& cutoff_withcomm!=	101	& A2!=	18									 & A8 == "1"
																			
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	2	& (stream ==	1	| stream ==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	54	& A2==	2	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	2	& (stream ==	2	| stream ==	3)	& category!=	"pwd"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	54	& A2==	7	& stream==	1	& category!=	"pwd"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	8	& (stream ==	2	| stream ==	3)	& category==	"st"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	54	& A2==	8	& stream==	1	& category==	"st"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	11	& (stream ==	2	| stream ==	3)	& category==	"sc"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	54	& A2==	11	& stream==	1	& category==	"sc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	10	& (stream ==	2	| stream ==	3)	& category==	"st"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	54	& A2==	10	& stream==	1	& category==	"st"									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	54	& A3==	2	& cutoff_withcomm!=	101	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	1	if A1_co==	54	& A3==	2	& cutoff_withcomm!=	101	& category==	"obc"	& A2==	10							 & A8 == "1"
																			
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	57	& A2==	2	& stream!=	2	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	57	& A2==	2	& stream==	2	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	57	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "1"
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	67	& A2==	27	& stream!=	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	67	& A2==	27	& stream==	3											 & A8 == "1"
																			
																			
																			
																			
																			
replace cutoff_withcomm=		101	if A1_co==	69	& A2==	2	& stream!=	2											 & A8 == "1"
replace C5 = C5_witheng_novoc			if A1_co==	69	& A2==	2													 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	69	& A2==	2	& A5==	"4"	& cutoff_withcomm!=	101									 & A8 == "1"
replace C5 = C5_witheng_novoc			if A1_co==	69	& A2==	8													 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	69	& A2==	8	& A5==	"4"	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	69	& A2==	10	& stream!=	2	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	69	& A2==	10	& stream==	2	& category==	"general"									 & A8 == "1"
//one language only!																			 & A8 == "1"
replace C5 = C5_novoc			if A1_co==	69	& A2==	10													 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	69	& A2==	10	& A5==	"4"	& cutoff_withcomm!=	101									 & A8 == "1"
replace C5 = C5_witheng_novoc			if A1_co==	69	& A2==	7													 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	69	& A2==	7	& A5==	"4"	& cutoff_withcomm!=	101									 & A8 == "1"
replace C5 = C5_withmath_eng_novoc			if A1_co==	69	& A2==	13													 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	69	& A2==	13	& A5==	"4"	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	69	& A2==	16	& A5==	"4"	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	69	& A2==	6	& A5==	"4"	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	69	& A2==	5	& A5==	"4"	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	69	& A2==	19	& A5==	"4"	& cutoff_withcomm!=	101									 & A8 == "1"
																			
																			
 gen num_noncomm_sgnd_bof = d_psychology_bof+d_history_bof+ d_polsc_bof+d_geography_bof+ d_philosphy_bof+ d_physics_bof ///																			 & A8 == "1"
 + d_chemistry_bof+d_biology_bof+ d_engineeringdrawing_bof+d_computer_science+ d_ip_bof+d_biotechnology_bof+ d_sociology_bof+d_mwt_bof+ d_evs_bof + d_data_processing_bof 																			 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	-	1*num_noncomm_sgnd_bof	if A1_co==	68	& A2==	2													 & A8 == "1"
replace C5 = C5_novoc			if A1_co==	68	& A2==	2													 & A8 == "1"
 gen num_nonecon_sgnd_bof =  d_engineeringdrawing_bof+d_mwt_bof+ d_data_processing_bof + d_evs_bof																			 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	-	1*num_nonecon_sgnd_bof	if A1_co==	68	& A2==	7													 & A8 == "1"
replace C5 = C5_nophysed			if A1_co==	68	& A2==	8													 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	-	1*num_nonecon_sgnd_bof	if A1_co==	68	& A2==	13													 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	68	& A2==	13													 & A8 == "1"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	68	& A2==	17	& d_polsc ==	0											 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	68	& A3==	2	& cutoff_withcomm!=	101	& A2!=	8									 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	60	& A2==	7	& stream!=	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	60	& A2==	7	& stream==	2											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	60	& A2==	7	& S14<	70	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	60	& A2==	8	& stream!=	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	60	& A2==	8	& stream==	2											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	60	& A2==	8	& (S8<	75	| S9<	70)	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	60	& A2==	11	& (stream ==	2	| stream ==	3)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	60	& A2==	11	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	60	& A2==	18	& d_sanskrit==	0											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	60	& A2==	18	& d_sanskrit==	1	& S39>=	50									 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	60	& A2==	18	& S39<	50											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	60	& A2==	9	& d_geography ==	1	& stream==	1									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	60	& A2==	9	& (d_geography ==	0	| stream!=	1)									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	60	& A2==	9	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	60	& A2==	9	& stream!=	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	60	& A2==	2	& stream!=	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	60	& A2==	2	& stream==	2											 & A8 == "1"
replace C5 = C5_withmath			if A1_co==	60	& A2==	13													 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	60	& A2==	13	& S14<	50	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	60	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "1"
																			
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	7	& (S14<	75	| S23<	75)	& (category==	"general"	| category==	"obc"	| category==	"pwd")			 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	10	& S11<	58	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	11	& S12<	65	& category==	"pwd"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	17	& S18<	69	& category==	"st"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	64	& A2==	27	& stream==	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	64	& A2==	27	& stream!=	3											 & A8 == "1"
																			
replace C5 = C5_pcmbof			if A1_co==	62	& A2==	13													 & A8 == "1"
// bof with pcm																			 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	62	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "1"
																			
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	63	& A3==	2	& cutoff_withcomm!=	101	& (A2==2 | A2==7 | A2==8 | A2==17)										 & A8 == "1"
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm= cutoff_norange	+	3	if A1_co==	65	& A2==	2	& stream!=	2											 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	65	& A2==	7	& S14<	60											 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	65	& A2==	8	& S23<	75											 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	65	& A2==	10	& S11<	60											 & A8 == "1"
replace cutoff_withcomm= cutoff_norange	+	3	if A1_co==	65	& A2==	11	& stream!=	1											 & A8 == "1"
replace cutoff_withcomm= cutoff_norange	+	3	if A1_co==	65	& A2==	11	& stream==	1	& S12<	55									 & A8 == "1"
replace cutoff_withcomm= cutoff_norange	+	3	if A1_co==	65	& A2==	17	& stream!=	1											 & A8 == "1"
replace cutoff_withcomm= cutoff_norange	+	3	if A1_co==	65	& A2==	17	& stream==	1	& S18<	55									 & A8 == "1"
replace cutoff_withcomm = 		101	if A1_co==	65	& A2==	13	& S14<	70											 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	66	& A2==	2	& stream==	1	& (category==	"general"	| category==	"obc")							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	66	& A2==	2	& stream!=	1	& (category==	"general"	| category==	"obc")							 & A8 == "1"
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	8	& stream==	1	& category!=	"pwd"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	70	& A2==	8	& stream==	3	& category!=	"pwd"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	8	& stream==	2	& category!=	"pwd"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	70	& A2==	8	& S8<	85	& S9<	80	& category==	"general"							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	7	& stream!=	2	& (category==	"general"	| category==	"obc")							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	7	& stream==	2	& (category==	"general"	| category==	"obc")							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	11	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	4	if A1_co==	70	& A2==	11	& stream==	3											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	11	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	17	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	1	if A1_co==	70	& A2==	17	& stream==	3	& (category==	"obc"	| category==	"pwd")							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	70	& A2==	17	& stream==	3	& category==	"sc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	17	& stream==	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	28	& stream==	1	& category!=	"pwd"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	28	& stream!=	1	& category!=	"pwd"									 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	70	& S23<	33													 & A8 == "1"
replace cutoff_withcomm =		101	if A1_co==	70	& S23<	50	& (A2==	5	| A2==	6	| A2==	16	| A2==	19	| A2==	4	| A2==	29)	 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	13	& stream!=	2	& category==	"sc"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	13	& stream==	2	& category==	"sc"									 & A8 == "1"
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	75	& A2==	2	& d_accountancy==	1	& stream==	2									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	75	& A2==	2	& d_accountancy==	0											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	7	& S7<	70	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	7	& S7<	65	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	7	& S7<	60	& (category==	"sc"	| category==	"st"	| category==	"pwd")					 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	7	& S14<	33											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	-	2	if A1_co==	75	& A2==	8	& S9>=	65	& category==	"obc"	& stream==	1							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	75	& A2==	8	& S8>=	62	& category==	"obc"	& stream==	1							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	75	& A2==	8	& S9>=	65	& category==	"obc"	& stream==	3							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	75	& A2==	8	& S8>=	66	& category==	"obc"	& stream==	3							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	75	& A2==	8	& S9>=	65	& category==	"obc"	& stream==	2							 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	75	& A2==	8	& S8>=	70	& category==	"obc"	& stream==	2							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	-	2	if A1_co==	75	& A2==	8	& S9>=	65	& (category==	"st"	| category==	"pwd")	& stream==	1					 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	75	& A2==	8	& S8>=	60	& (category==	"st"	| category==	"pwd")	& stream==	1					 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	75	& A2==	8	& S9>=	65	& (category==	"st"	| category==	"pwd")	& stream==	3					 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	75	& A2==	8	& S8>=	62	& (category==	"st"	| category==	"pwd")	& stream==	3					 & A8 == "1"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	75	& A2==	8	& S9>=	65	& (category==	"st"	| category==	"pwd")	& stream==	2					 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	75	& A2==	8	& S8>=	66	& (category==	"st"	| category==	"pwd")	& stream==	2					 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	10	& S11<	63	& (category==	"st"	| category==	"pwd")							 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	75	& A2==	11	& d_history==	1	& stream==	1									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	75	& A2==	11	& d_history==	0											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	11	& S12<	50	& (category==	"st"	| category==	"pwd")							 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	13	& S14<	76	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	13	& S14<	75	& (category==	"sc"	| category==	"st"	| category==	"pwd")					 & A8 == "1"
gen d_voc_viv_bof= 		d_voc_bof																	 & A8 == "1"
replace d_voc_viv_bof = 		0 if (d_physical_education==1| d_home_science==1| d_finearts==1| d_music==1)																	 & A8 == "1"
replace C5 = C5_novoc_viv			if A1_co==	75	& A2==	13													 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	75	& A2==	17	& d_polsc==	1	& stream==	1									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	75	& A2==	17	& d_polsc==	0											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	17	& S18<	80	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	75	& A2==	25	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	75	& A2==	25	& stream!=	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	75	& A2==	25	& d_psychology==	1	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	18	& S39<	55	& category==	"general"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	18	& S39<	53	& category==	"obc"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	18	& S39<	45	& (category==	"sc"	| category==	"st"	| category==	"pwd")					 & A8 == "1"
																			
																			
//replace cutoff_withcomm = cutoff_ub	+	3	if A1_co==	76	& A2==	2	& stream!=	2											 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	76	& A2==	2	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	7	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	7	& stream!=	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	76	& A2==	7	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	76	& A2==	8	& S9>=	50											 & A8 == "1"
replace cutoff_withcomm= cutoff_withcomm	-	2	if A1_co==	76	& A2==	8	& ( d_bengali==	1	| d_urdu==	1	| d_arabic==	1	| d_persian==	1	| d_sanskrit==	1)			 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	76	& A2==	8	& S23<	33											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	+	5	if A1_co==	76	& A2==	11	& stream!=	1											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	+	5	if A1_co==	76	& A2==	17	& stream!=	1											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	18	& category==	"general"											 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	76	& A2==	13	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	1	if A1_co==	76	& A2==	6	& ( d_bengali==	1	| d_urdu==	1	| d_arabic==	1	| d_persian==	1	| d_sanskrit==	1)			 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	1	if A1_co==	76	& A2==	5	& ( d_bengali==	1	| d_urdu==	1	| d_arabic==	1	| d_persian==	1	| d_sanskrit==	1)			 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	1	if A1_co==	76	& A2==	29	& ( d_bengali==	1	| d_urdu==	1	| d_arabic==	1	| d_persian==	1	| d_sanskrit==	1)			 & A8 == "1"
//replace cutoff_withcomm = cutoff_ub	-	1	if A1_co==	76	& A2==	25	& ( d_bengali==	1	| d_urdu==	1	| d_arabic==	1	| d_persian==	1	| d_sanskrit==	1)			 & A8 == "1"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	77	& A2==	7	& stream==	1											 & A8 == "1"
replace cutoff_withcomm = cutoff_lb	+	1	if A1_co==	77	& A2==	7	& stream==	2	& category!=	"st"									 & A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	77	& A2==	7	& stream==	3											 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	77	& A2==	7	& d_math==	0	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	77	& A2==	8	& d_english==	0	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm=		101	if A1_co==	77	& A2==	10	& d_hindi==	0	& category!=	"general"									 & A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	77	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "1"

