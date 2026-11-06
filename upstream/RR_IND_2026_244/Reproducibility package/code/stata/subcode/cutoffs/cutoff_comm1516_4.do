/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: cutoff_comm1516_4.do

Description: This do file cleans cutoff
called in 1_alldata_analysis_updated2.do
=========================================================================*/

replace cutoff_withcomm = 		101	if A1_co==	1	& A2==	27	& stream!=	3							 & A8 == "3"
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	2	& A2==	3	& (stream==	1	|stream==	3)					 & A8 == "3"
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	4	& A3==	2									 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	4	& A2==	27	& stream!=	3							 & A8 == "3"
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	3	& A3==	2									 & A8 == "3"
															
															
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	+	0.5	if A1_co==	7	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	7	& A2==	11	& d_history==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	7	& A2==	3	& (stream==	1	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	7	& A2==	8	& d_english==	0							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	7	& A2==	10	& d_hindi==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	7	& A2==	8	& d_english_elect==	1							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	7	& A2==	10	& d_hindi_elect==	1							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	7	& A2==	18	& d_sanskrit==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	7	& A2==	18	& d_sanskrit==	1							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	7	& A2==	2	& d_math==	0							 & A8 == "3"
															
															
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	7	& A2==	17	& d_polsc==	0							 & A8 == "3"
															
															
															
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	9	& A3==	2									 & A8 == "3"
															
															
															
															
															
replace cutoff_withcomm = cutoff_ub			if A1_co==	11	& A2==	27	&( d_math==	0	| d_physics==	0)					 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	11	& A2==	27	& d_chemistry==	0	& d_computer_science==	0					 & A8 == "3"
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	12	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	12	& A2==	3	& (stream==	1	|stream==	3)					 & A8 == "3"
															
															
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	13	& A3==	2									 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	13	& A2==	27	& (d_math==	0	| d_physics==	0)					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	13	& A2==	27	& d_chemistry==	0	& d_computer_science==	0					 & A8 == "3"
															
															
															
															
															
															
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	18	& A3==	2									 & A8 == "3"
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	19	& A3==	2									 & A8 == "3"
															
															
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	1									 & A8 == "3"
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	22	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
															
															
															
															
															
replace cutoff_withcomm = cutoff_ub			if A1_co==	24	& A2==	27	&( d_math==	0	| d_physics==	0)					 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	24	& A2==	27	& d_chemistry==	0	& d_computer_science==	0					 & A8 == "3"
															
															
															
															
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	26	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	26	& A2==	3	& (stream==	1	|stream==	3)					 & A8 == "3"
															
															
															
															
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	28	& A2==	27	& stream!=	3							 & A8 == "3"
															
															
															
															
															
															
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = 		101	if A1_co==	30	& A2==	2	& d_math==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	30	& A2==	29	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	1	if A1_co==	30	& A2==	28	& A3==	2							 & A8 == "3"
replace C5 = C5_withmath			if A1_co==	30	& A2==	27									 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	30	& A2==	25	& d_psychology==	0							 & A8 == "3"
replace C5 = C5_withpsy			if A1_co==	30	& A2==	25	& d_psychology==	1							 & A8 == "3"
															
															
replace cutoff_withcomm = 		101	if A1_co==	31	& A2==	16	& (d_math==	0	| d_physics==	0	|d_chemistry==	0)			 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	31	& A2==	6	& (d_math==	0	| d_physics==	0	|d_chemistry==	0)			 & A8 == "3"
															
															
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_lb			if A1_co==	35	& A2==	11	& stream==	1							 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	35	& A2==	11	& stream!=	1							 & A8 == "3"
															
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	38	& A2==	10	& d_hindi_elect==	1							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	38	& A2==	8	& d_english_elect==	1							 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	38	& A2==	1									 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	38	& A2==	3	& (stream==	1	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	38	& A2==	3	& stream==	2							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	38	& A2==	2	& d_math==	0							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	38	& A2==	2	& (stream==	1	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	38	& A2==	7	& d_math==	0							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	38	& A2==	8	& d_english==	0							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	38	& A2==	10	& d_hindi==	0							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	38	& A2==	11	& d_history==	0							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	38	& A2==	17	& d_polsc==	0							 & A8 == "3"
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	+	1	if A1_co==	41	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	41	& A2==	1	& d_hindi_elect==	1							 & A8 == "3"
															
															
															
															
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	42	& A2==	2	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	4	if A1_co==	42	& A2==	3	& (stream==	1	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	42	& A2==	3	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	42	& A2==	8	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	17	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	10	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	11	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	18	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	1	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	42	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	13	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	14	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	43			& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	1	if A1_co==	46			& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	46	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	46	& A2==	3	& (stream==	1	|stream==	3)					 & A8 == "3"
															
															
															
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	47			& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	4	if A1_co==	47	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	4	if A1_co==	47	& A2==	3	& (stream==	1	|stream==	3)					 & A8 == "3"
															
															
															
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	48	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	1	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	1	if A1_co==	48	& A2==	7	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	48	& A2==	10	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	11	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	17	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	48	& A2==	18	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	2	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	13	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	48	& A2==	13	& d_math==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	15	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	48	& A2==	14	& A3==	2							 & A8 == "3"
															
															
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	1	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	10	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	11	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	17	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	2	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	50	& A2==	3	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	50	& A2==	27	& d_math==	1	& d_physics==	1	& d_chemistry==	1			 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	50	& A2==	27	& d_math==	1	& d_physics==	1	& d_computer_science==	1			 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	50	& A2==	27	& d_math==	1	& d_physics==	0	& d_computer_science==	0	& d_chemistry==	0	 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	27	& A3==	2	& cutoff_withcomm!=	101					 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	+	4	if A1_co==	52	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	52	& A2==	10	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	52	& A2==	17	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	52	& A2==	18	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	4	if A1_co==	52	& A2==	3	& (stream==	1	|stream==	3)	& category!=	"general"			 & A8 == "3"
replace cutoff_withcomm = 100			if A1_co==	52	& A2==	3	& (stream==	1	|stream==	3)	& category==	"general"			 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	53	& A2==	18	& A3==	2	& (category==	"general"	|category==	"obc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	53	& A3==	2	& category!=	"pwd"							 & A8 == "3"
															
															
															
															
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	1	& category!=	"pwd"							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	54			& A3==	2							 & A8 == "3"
															
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	57			& A3==	2							 & A8 == "3"
															
															
															
															
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	67	& A2==	2	& A5==	"4"	& category==	"general"					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	67	& A2==	3	& A5==	"4"	& category==	"general"					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	1.5	if A1_co==	67	& A2==	7	& A5==	"4"	& category==	"general"					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	67	& A2==	27	& A5==	"4"	& category==	"general"					 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	67	& A2==	27	& stream==	3	& category==	"general"					 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	67	& A2==	27	& stream!=	3	& category==	"general"					 & A8 == "3"
															
															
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
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	64	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	64	& A2==	2	& d_math_bof==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	64	& A2==	8	& d_english==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	64	& A2==	8	& d_english_elect==	1							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	64	& A2==	7	& d_economics_bof==	0							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	64	& A2==	7	& d_math_bof==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	64	& A2==	17	& d_polsc_bof==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	64	& A2==	10	& d_hindi==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	64	& A2==	10	& d_hindi_elect==	1							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	2.5	if A1_co==	64	& A2==	11	& d_history_bof==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	64	& A2==	18	& d_sanskrit==	0							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	64	& A2==	18	& d_sanskrit==	1							 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	64	& A2==	13	& category==	"general"		&	S14<	93			 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	64	& A2==	13	& category==	"pwd"		&	S14<	93			 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	64	& A2==	13	& category==	"sc"		&	S14<	90			 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	64	& A2==	13	& category==	"st"		&	S14<	90			 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	64	& A2==	13	& category==	"obc"		&	S14<	90			 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	64	& A2==	14	& stream==	3							 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	64	& A2==	14	& (stream==	1	|stream==	2)					 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	64	& A2==	14	& S14<	60							 & A8 == "3"
															
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	62			& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	62	& A2==	1	& (stream==	2	|stream==	3)					 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	62	& A2==	3	& (stream==	1	|stream==	3)					 & A8 == "3"
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	63			& A3==	2							 & A8 == "3"
															
															
															
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	66	& A2==	3	& (stream==	1	|stream==	3)	& cutoff_withcomm!=	101			 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	66	& A2==	1									 & A8 == "3"
replace cutoff_withcomm = cutoff_withcomm	+	3	if A1_co==	66	& A2==	1	& (stream==	2	|stream==	3)	& cutoff_withcomm!=	101			 & A8 == "3"
replace cutoff_withcomm = 		101	if A1_co==	66	& A2==	2	& d_math==	0							 & A8 == "3"
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	72	& A2==	3	& A3==	2							 & A8 == "3"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	72	& A2==	2	& A3==	2							 & A8 == "3"
															
															
															
															
															
															
															
															
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	7	& stream==	1	& (category==	"obc"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	7	& stream!=	1	& (category==	"obc"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	8	& stream==	1	& (category==	"obc"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	8	& stream!=	1	& (category==	"obc"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	10	& stream==	1	& category==	"st"					 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	10	& stream!=	1	& category==	"st"					 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	17	& stream==	1						 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	17	& stream!=	1						 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	25	& stream==	1	& category!=	"pwd"					 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	25	& stream!=	1	& category!=	"pwd"					 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	2	& stream==	2	& (category==	"obc"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	2	& stream!=	2	& (category==	"obc"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	3	& stream==	2	& (category==	"obc"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	3	& stream!=	2	& (category==	"obc"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	6	& stream==	3	& (category==	"obc"	|category==	"sc"	|category==	"general")	 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	6	& stream!=	3	& (category==	"obc"	|category==	"sc"	|category==	"general")	 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	29	& stream==	3	& (category==	"obc"	|category==	"sc"	|category==	"general")	 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	29	& stream!=	3	& (category==	"obc"	|category==	"sc"	|category==	"general")	 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	13	& stream==	3	& (category==	"general"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	13	& stream!=	3	& (category==	"general"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	12	& stream==	3	& category==	"st"					 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	12	& stream!=	3	& category==	"st"					 & A8 == "3"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	24	& stream==	3	& (category==	"st"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	24	& stream!=	3	& (category==	"st"	|category==	"sc")			 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	1									 & A8 == "3"
															
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	77	& A3==	2									 & A8 == "3"
replace cutoff_withcomm = cutoff_ub			if A1_co==	77	& A2==	1									 & A8 == "3"
