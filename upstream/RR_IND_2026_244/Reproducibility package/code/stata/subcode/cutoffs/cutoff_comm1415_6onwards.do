/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: cutoff_comm1415_6onwards.do

Description: This do file cleans cutoff
called in 1_alldata_analysis_updated2.do
=========================================================================*/

replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	9	& A3==	2													 & A8 == "2"
																																					
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	51	& A3==	2	& category==	"general"											 & A8 == "2"
																		
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	18	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
																		
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	43	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	53	& A3==	2	& cutoff_withcomm!=	101	& (A2== 1| A2==7| A2==8| A2==10| A2==11| A2==17| A2==2| A2==3| A2==13)										 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	54	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	56	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
																																						
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	68	& A3==	2	& cutoff_withcomm!=	101	& A5!=	"4"	& A2!=	8							 & A8 == "2"
																		
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	60	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"																																				
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	63	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
