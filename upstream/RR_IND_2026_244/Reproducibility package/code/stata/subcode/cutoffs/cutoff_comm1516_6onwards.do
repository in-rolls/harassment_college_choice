/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: cutoff_comm1516_6onwards.do

Description: This do file cleans cutoff
called in 1_alldata_analysis_updated2.do
=========================================================================*/

replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	4	& A3==	2									 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	3	& A3==	2									 & A8 == "3"
																													
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	9	& A3==	2									 & A8 == "3"
														
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	13	& A3==	2									 & A8 == "3"
																														
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	18	& A3==	2									 & A8 == "3"
																																												
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	19	& A3==	2									 & A8 == "3"
																														
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	30	& A2==	29	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	1	if A1_co==	30	& A2==	28	& A3==	2							 & A8 == "3"
															
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	42	& A2==	2	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
															
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	42	& A2==	3	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	42	& A2==	8	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	17	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	10	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	11	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	18	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	1	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
															
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	13	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	14	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	43			& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
																														
replace cutoff_withcomm = cutoff_norange	-	1	if A1_co==	46			& A3==	2							 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	47			& A3==	2							 & A8 == "3"
															
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	1	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	1	if A1_co==	48	& A2==	7	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	48	& A2==	10	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	11	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	17	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	48	& A2==	18	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	2	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	13	& A3==	2							 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	15	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	14	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	48	& A2==	29	& A3==	2							 & A8 == "3"
																														
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	1	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	10	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	11	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	17	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	2	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	3	& A3==	2							 & A8 == "3"
																													
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	27	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
																														
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	52	& A2==	10	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	52	& A2==	17	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	52	& A2==	18	& A3==	2							 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	53	& A2==	18	& A3==	2	& (A6==	"general"	|A6==	"obc")			 & A8 == "3"
																														
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	54			& A3==	2							 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	57			& A3==	2							 & A8 == "3"
																														
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	69	& A2==	12	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	69	& A2==	14	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	69	& A2==	15	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	69	& A2==	19	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	69	& A2==	16	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	69	& A2==	13	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	69	& A2==	6	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	69	& A2==	5	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	69	& A2==	2	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	69	& A2==	3	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	69	& A2==	17	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	69	& A2==	11	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	69	& A2==	10	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	69	& A2==	7	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	69	& A2==	8	& A5==	"4"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	69	& A2==	1	& A5==	"4"							 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	68			& A5==	"4"							 & A8 == "3"
																													
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	60			& A3==	2							 & A8 == "3"
																														
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	63			& A3==	2							 & A8 == "3"
															
														
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	72	& A2==	3	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	72	& A2==	2	& A3==	2							 & A8 == "3"
																														
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	77	& A3==	2									 & A8 == "3"
