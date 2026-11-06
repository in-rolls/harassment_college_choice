/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: cutoff_comm1314_6onwards.do

Description: This do file cleans cutoff
called in 1_alldata_analysis_updated2.do
=========================================================================*/

replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	4	& A3==	2	& cutoff_withcomm!=	101											& A8 == "1"
																			
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	9	& A3==	2	& cutoff_withcomm!=	101											& A8 == "1"
																		
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	13	& A3==	2	& cutoff_withcomm!=	101	& A2!=	8	// all courses but english								& A8 == "1"
																																						
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	51	& A3==	2	& A2==	7	& cutoff_withcomm!=	101	& category==	"general"							& A8 == "1"

replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	19	& A3==	2	& cutoff_withcomm!=	101	& category==	"general"									& A8 == "1"
																			
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	43	& A3==	2	& cutoff_withcomm!=	101											& A8 == "1"
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	47	& A3==	2	& cutoff_withcomm!=	101											& A8 == "1"
																																						
replace cutoff_withcomm = cutoff_lb			if A1_co==	48	& A2==	2	& A3==	2	& category==	"obc"									& A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	48	& A2==	2	& A3==	1	& category==	"obc"									& A8 == "1"
replace cutoff_withcomm = cutoff_lb			if A1_co==	48	& A2==	7	& A3==	2	& category==	"obc"									& A8 == "1"
replace cutoff_withcomm = cutoff_ub			if A1_co==	48	& A2==	7	& A3==	1	& category==	"obc"									& A8 == "1"
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	8	& A3==	2	& cutoff_withcomm!=	101									& A8 == "1"
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	11	& A3==	2	& cutoff_withcomm!=	101									& A8 == "1"
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	48	& A2==	10	& A3==	2	& cutoff_withcomm!=	101									& A8 == "1"
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	13	& A3==	2	& cutoff_withcomm!=	101									& A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	6	& A3==	2	& cutoff_withcomm!=	101									& A8 == "1"
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	2	& A3==	2	& cutoff_withcomm!=	101									& A8 == "1"
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	10	& A3==	2	& cutoff_withcomm!=	101									& A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	11	& A3==	2	& cutoff_withcomm!=	101									& A8 == "1"
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	3	& A3==	2	& cutoff_withcomm!=	101											& A8 == "1"
																																						
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	53	& A3==	2	& cutoff_withcomm!=	101	& A2!=	18									& A8 == "1"
																			
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	54	& A3==	2	& cutoff_withcomm!=	101	& category==	"general"									& A8 == "1"
replace cutoff_withcomm = cutoff_withcomm	-	1	if A1_co==	54	& A3==	2	& cutoff_withcomm!=	101	& category==	"obc"	& A2==	10							& A8 == "1"
																			
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	57	& A3==	2	& cutoff_withcomm!=	101											& A8 == "1"
																																						
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	68	& A3==	2	& cutoff_withcomm!=	101	& A2!=	8									& A8 == "1"
																			
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	60	& A3==	2	& cutoff_withcomm!=	101											& A8 == "1"
																																						
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	62	& A3==	2	& cutoff_withcomm!=	101											& A8 == "1"

replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	63	& A3==	2	& cutoff_withcomm!=	101	& (A2==2 | A2==7 | A2==8 | A2==17)										& A8 == "1"
																																						
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	77	& A3==	2	& cutoff_withcomm!=	101											& A8 == "1"
