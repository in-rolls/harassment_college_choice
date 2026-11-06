/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: cutoff_comm1415_4.do

Description: This do file cleans cutoff
called in 1_alldata_analysis_updated2.do
=========================================================================*/


* fourth cutoff list 2014-15

replace cutoff_withcomm = cutoff_ub			if A1_co==	1	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	1	& A2==	2	& stream==	2											 & A8 == "2"
replace C5 = C5_pcm			if A1_co==	1	& A2==	27	& diff_pcm>	5	& C5_pcm!=	C5									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	1	& A2==	27	& C5_pcm==	C5											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	1	& A2==	27	& C5_pcm!=	C5											 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	2	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	2	& A2==	2	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	2	& A2==	3	& (stream==	1	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	2	& A2==	3	& stream==	2											 & A8 == "2"
																			
																			
replace C5 = C5_pcm			if A1_co==	4	& A2==	6													 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	6													 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	27	& (stream==	1	|stream==	2)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	5	if A1_co==	4	& A2==	27	& stream==	3	& category!=	"st"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	6	if A1_co==	4	& A2==	27	& stream==	3	& category!=	"st"									 & A8 == "2"
replace C5 = C5_pcm			if A1_co==	4	& A2==	16													 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	16													 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	13													 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	24													 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	14													 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	15													 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	4	& A2==	2	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	3	& (stream==	1	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	4	& A2==	3	& stream==	2	& category!=	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	4	if A1_co==	4	& A2==	3	& stream==	2	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	8	& (stream==	2	|stream==	3)	& (category==	"sc"	| category==	"st")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	4	& A2==	8	& stream==	1			& (category==	"sc"	| category==	"st")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	8	& (stream==	2	|stream==	3)	& (category==	"obc"	| category==	"pwd")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	4	& A2==	8	& stream==	1			& (category==	"obc"	| category==	"pwd")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	8	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	3	if A1_co==	4	& A2==	8	& stream==	1	& category==	"pwd"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	17	& (stream==	2	|stream==	3)	& category==	"st"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	3	if A1_co==	4	& A2==	17	& stream==	1	& category==	"st"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	17	& (stream==	2	|stream==	3)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	4	& A2==	17	& stream==	1			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	1	& num_voc_bof>=1												 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	5	if A1_co==	4	& A2==	1	& stream==	1	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	4.5	if A1_co==	4	& A2==	1	& stream==	1	& (category==	"st"	| category==	"pwd")							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	4	& A2==	1	& (stream==	2	|stream==	3)	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	2.5	if A1_co==	4	& A2==	1	& (stream==	2	|stream==	3)	& (category==	"st"	| category==	"pwd")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	4	& A2==	10	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	10.5	if A1_co==	4	& A2==	10	& stream==	1	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	11.5	if A1_co==	4	& A2==	10	& stream==	1	& category==	"st"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	12	if A1_co==	4	& A2==	10	& stream==	1	& category==	"pwd"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	6.5	if A1_co==	4	& A2==	10	& num_voc_bof>=1	& (category==	"st"	| category==	"pwd")								 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	3.5	if A1_co==	4	& A2==	10	& num_voc_bof>=1	& category==	"obc"										 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	6	& A2==	3	& (stream==	1	|stream==	3)									 & A8 == "2"
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	9	& A3==	2													 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	9	& A2==	2	& d_math==	0											 & A8 == "2"
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	11	& A2==	27	& d_math==	1	& d_physics==	1	& d_chemistry==	1							 & A8 == "2"
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	12	& A2==	1	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	12	& A2==	7	& (d_math==	0	|S14<	60)	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	12	& A2==	7	&( d_math==	0	|S14<	54)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	12	& A2==	8	& category==	"obc"	& stream==	1	& d_english_elect==	1							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb	+	2	if A1_co==	12	& A2==	8	& category==	"obc"	& stream==	1	& d_english_elect==	0							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	12	& A2==	8	& category==	"obc"	& stream==	3									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	12	& A2==	8	& category==	"obc"	& stream==	2									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	12	& A2==	8	& S23<	81	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	12	& A2==	10	& d_hindi==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	12	& A2==	11	& (stream==	2	|stream==	3)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	12	& A2==	11	& stream==	1			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	12	& A2==	11	& (stream==	2	|stream==	3)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	12	& A2==	25	& d_english==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	12	& A2==	3	& (d_accountancy==	0	| d_math==	0)									 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	12	& A2==	3	& d_accountancy==	0	& d_math==	0									 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	12	& A2==	2	& d_accountancy==	0											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	12	& A2==	2	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	12	& A2==	6	& S5<	85	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	12	& A2==	6	& S5<	76.5	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	12	& A2==	13	& S14<	90	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	12	& A2==	13	& S14<	81	& category==	"obc"									 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_norange	+	3	if A1_co==	13	& A2==	8	& (stream==	2	|stream==	3)	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	13	& A2==	8	& category==	"general"	& d_english_elect==	0	& S8<	80							 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	13	& A2==	8	& category==	"obc"	& d_english_elect==	0	& S8<	72							 & A8 == "2"
replace C5 = C5_novoc			if A1_co==	13	& A2==	8	& diff_novoc_one>=	5											 & A8 == "2"
replace C5 = C5_onevoc			if A1_co==	13	& A2==	8	& diff_novoc_one<	5											 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	13	& A2==	8	& diff_novoc_one<	5	& cutoff_withcomm!=	101									 & A8 == "2"
																			
replace C5 = C5_onevoc			if A1_co==	13	& A2==	8	& diff_novoc_one<	5											 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	13	& A2==	1	& diff_novoc_one<	5	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	13	& A2==	2	& category==	"general"			& S14<	60							 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	13	& A2==	2	& category==	"obc"			& S14<	54							 & A8 == "2"
replace C5 = C5_pcm			if A1_co==	13	& A2==	27	& diff_pcm<2												 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	13	& A2==	27	& (stream==	1	|stream==	2)									 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	13	& A2==	27	& stream==	2	& C5!= C5_pcm										 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	13	& A2==	13	& category==	"general"			& S14<	75							 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	13	& A2==	13	& category==	"obc"			& S14<	67.5							 & A8 == "2"
replace C5= C5_pcmbof			if A1_co==	13	& A2==	13													 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	13	& A3==	2													 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	14	& A2==	1													 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	14	& A2==	3	& (stream==	1	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	14	& A2==	3	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	14	& A2==	3	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	14	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	14	& A2==	2	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	14	& A2==	2	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	14	& A2==	21	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	14	& A2==	21	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	14	& A2==	11	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	14	& A2==	11	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	14	& A2==	7	& (stream==	1	| stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	14	& A2==	7	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	14	& A2==	7	& S14<	33											 & A8 == "2"
																			
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	7	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	8	& category==	"obc"	& S23<	78									 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	17	& A2==	11	& d_history==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	17	& A2==	17	& d_polsc==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	17	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	2	& S14<	60	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	4	& S23<	50											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	5	& S23<	50											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	6	& S23<	50											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	13	& S14<	74	& category==	"st"									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	13	& S14<	84	& category==	"pwd"									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	13	& S23<	50											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	16	& S23<	50											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	19	& S23<	50											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	12	& S23<	40											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	24	& S23<	40											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	14	& S23<	40											 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	51	& A3==	2	& category==	"general"											 & A8 == "2"
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	18	& A2==	3	& (stream==	1	|stream==	3)	& (category==	"general"	|category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	18	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
//gen numvoc_dsc2 = 		d_home_science_bof + d_music_bof + d_physical_education_bof																	 & A8 == "2"
//replace C5 = C5_onevoc			if A1_co==	18	& diff_novoc_one<	2.5													 & A8 == "2"
//replace C5 = C5_novoc			if A1_co==	18	& diff_novoc_one>=	2.5													 & A8 == "2"
//gen diff_voc_one =			C5 - C5_onevoc		// unconstrained C5 minus C5_onevoc														 & A8 == "2"
//replace C5 = C5_onevoc			if A1_co==	18	& diff_voc_one<	(2.5	 												 & A8 == "2"
//replace cutoff_withcomm = cutoff_withcomm	+	(2.5	* numvoc_dsc2)		if A1_co==	18	& numvoc_dsc2>=	1	& cutoff_withcomm!=	101									 & A8 == "2"
																			
																			
																			
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	19	& A2==	2	& (stream==	1	|stream==	3)	& (category==	"general"	|category==	"obc")					 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	19	& A2==	2	& category==	"obc"	& d_math==	0									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	19	& A2==	8	& (category==	"general"	|category==	"obc")	& S8<	90	& d_english==	1					 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	19	& A2==	8	& category==	"obc"	& S8<	77	& d_english_core==	1							 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	19	& A2==	8	& category==	"obc"	& S8<	75	& d_english_elect==	1							 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	19	& A2==	3	& (stream==	1	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	19	& A3==	2													 & A8 == "2"
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	20	& A2==	1	& stream==	1			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	20	& A2==	1	& (stream==	2	|stream==	3)	& category==	"obc"							 & A8 == "2"
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	1													 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	7	& (stream==	1	|stream==	3)	& S14>	75	& (category==	"general"	|category==	"obc")			 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	7	& stream==	2			& S14>	75	& (category==	"general"	|category==	"obc")			 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	7	& S14<	75	& (category==	"general"	|category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	7	& d_english==	0	& (category==	"general"	|category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	8	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb	+	0.5	if A1_co==	21	& A2==	8	& stream==	3	& category!=	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb	+	1	if A1_co==	21	& A2==	8	& stream==	3	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	8	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	8	& S8<	85	& S9<	75			& (category==	"general"	|category==	"obc")			 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	10	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	10	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	10	& S11<	80	& (category==	"general"	|category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	11	& d_history==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	11	& d_history==	0											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	11	& S23<	70											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	18	& d_sanskrit==	1	& (category== 	"sc"	| category==	"st"	| category==	"pwd")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	18	& d_sanskrit==	1	& S39>	50			& (category==	"general"	|category==	"obc")			 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	18	& d_sanskrit==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	18	& d_sanskrit==	1	& S39<	50									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	2	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	2	& (stream==	1	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	21	& A2==	27	& (stream==	1	|stream==	2)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	21	& A2==	27	& stream==	3											 & A8 == "2"
replace C5 = bot_withmath_novoc			if A1_co==	21	& A2==	27	// best three with math, max one lang and novoc												 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	21	& A2==	13	& S14<	90	& (category==	"general"	|category==	"obc")							 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	7	& stream==	1			& (category==	"general"	|category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	7	& (stream==	2	| stream==	3)	& (category==	"general"	|category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	8	& stream==	1			& (category==	"general"	|category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	8	& (stream==	2	| stream==	3)	& (category==	"general"	|category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	11	& stream==	1			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	11	& (stream==	2	| stream==	3)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	18	& stream==	1			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	18	& (stream==	2	| stream==	3)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	28	& stream!=	1	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	28	& stream==	1	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	28	& stream!=	2	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	28	& stream==	2	& category==	"obc"									 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	24	& A2==	1													 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	1	& S23<	60	& d_english==	1	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	1	& S11<	60	& d_hindi==	1	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	1	& S39<	60	& d_sanskrit==	1	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	1	& S23<	50	& d_english==	1	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	1	& S11<	50	& d_hindi==	1	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	1	& S39<	50	& d_sanskrit==	1	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	24	& A2==	8	& d_english_elect==	1	& category==	"pwd"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	10	& S11<	33	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	24	& A2==	11	& (stream==	1	| stream==	3)	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	24	& A2==	11	& stream==	2	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	1	if A1_co==	24	& A2==	11	& S12>	80	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	1	if A1_co==	24	& A2==	11	& S12>	70	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	1	if A1_co==	24	& A2==	17	& d_polsc==	1	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	25	& S23<	80	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	25	& S23<	70	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	18	& S39<	60	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	18	& S39<	50	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	2	& S14<	33	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	21	& S23<	75	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	21	& S23<	65	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	22	& A2==	27	& stream==	3											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	22	& A2==	27	& (stream==	1	| stream==	2)									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	24	& A2==	27	& d_math==	0	& category==	"obc"									 & A8 == "2"
																			
replace cutoff_withcomm = 		101	if A1_co==	26	& A2==	7	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	26	& A2==	7	& (S14<	59.5	| S23<	54)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	26	& A2==	8	& stream==	1			& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	26	& A2==	8	& (stream==	2	| stream==	3)	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	26	& A2==	8	& (S8<	85	| S9<	80)	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	26	& A2==	8	& (S8<	76.5	| S9<	71.5)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	26	& A2==	17	& d_polsc==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	26	& A2==	17	& d_polsc==	0											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	26	& A2==	28	& S23<	63	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	2	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	17	& A2==	3	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	26	& A2==	1	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	26	& A2==	1	& (stream==	2	| stream==	3)									 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	28	& A2==	1													 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	3	& (stream==	1	| stream==	3)									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	3	& (S1<	33	| S27<	33)									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	2	& (stream==	1	| stream==	3)									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	2	& (S1<	33	| S27<	33	| d_math==	0)							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	7	& S14<	60											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	8	& (S8<	65	| S9<	70)									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	10	& S11<	50											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	28	& A2==	11	& d_history==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	28	& A2==	11	& d_history==	0											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	11	& S12<	60											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	28	& A2==	17	& d_polsc==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	28	& A2==	17	& d_polsc==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	28	& A2==	27	& stream==	3											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	28	& A2==	27	& (stream==	1	| stream==	2)									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	13	& S14<	75											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	16	& S14<	60											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	24	& S14<	60											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	12	& d_english==	0											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	28	& A2==	21	& S23<	60											 & A8 == "2"
																			
																			
																			
//replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	1	& num_voc_knc_bof==	0	& stream ==	1									 & A8 == "2"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	1	& num_voc_knc_bof==	1	& (stream ==	2	| stream ==	3)							 & A8 == "2"
//replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	17	& stream==	1											 & A8 == "2"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	17	& (stream ==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	7	& d_voc_knc_bof==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	7	& d_voc_knc_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	28	& d_voc_knc_bof==	0	& stream ==	1									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	28	& (stream ==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	29	& A2==	13	& d_math_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	9	& d_geography==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	9	& d_geography==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	18	& stream ==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	18	& (stream ==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	29	& A2==	21	& d_voc_knc_bof==	0	& stream ==	1									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	29	& A2==	21	& d_voc_knc_bof==	0	& stream ==	2									 & A8 == "2"
																			
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	25	& S23<	60	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	25	& S23<	54	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	30	& A2==	2	& (stream ==	1	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	30	& A2==	2	& stream==	2											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	2	& S14<	60	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	2	& S14<	54	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	30	& A2==	27	& (stream ==	1	| stream ==	2)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	30	& A2==	27	& stream==	3											 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	27	& S14<	60	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	27	& S14<	54	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	13	& S14<	50	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	30	& A2==	13	& S14<	45	& category==	"obc"									 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	7	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	7	& (stream ==	1	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	8	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	8	& (stream ==	1	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	11	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	31	& A2==	11	& stream==	3											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	5	if A1_co==	31	& A2==	11	& stream==	1	& d_history==	1									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	31	& A2==	11	& stream==	1	& category==	"obc"	& d_history==	0	& d_history==	0					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	11	& stream==	2			& (category==	"sc"	| category==	"st"	| category==	"pwd")			 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	11	& (stream ==	1	| stream ==	3)	& (category==	"sc"	| category==	"st"	| category==	"pwd")			 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	2	if A1_co==	31	& A2==	9	& d_geography==	1	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	9	& d_geography==	0	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	31	& A2==	9	& S23<	60	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	2	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	2	& (stream ==	1	| stream ==	3)									 & A8 == "2"
replace C5 = C5	-	(4	* num_noncomm_bof)		if A1_co==	31	& A2==	2	& stream!=	2	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	31	& A2==	2	& (S23<	33	| S14<	33)	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	31	& A2==	3	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	3	& (stream ==	1	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	31	& A2==	3	& (S23<	33	| S14<	33)	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace C5 = C5	+	(4	* num_noncomm_bof)		if A1_co==	31	& A2==	3	& stream!=	2	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	31	& A2==	23													 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	2	& (d_commerce_bof==	0	| d_accountancy_bof==	0)									 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	25	& d_psychology_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	7	& d_economics_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	8	& d_english_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	11	& d_history_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	10	& d_hindi_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	13	& d_math_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	17	& d_polsc_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	18	& d_sanskrit_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	28	& d_sociology_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	23	& d_statistics_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	21	& d_journalism_bof==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	2	if A1_co==	34	& A2==	1													 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	34	& A2==	2	& d_math_bof==	0											 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	35	& A2==	2	& (stream ==	1	| stream ==	3)	& (category==	"general"	| category==	"pwd")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	35	& A2==	2	& stream==	2			& (category==	"general"	| category==	"pwd")					 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	35	& A2==	2	& (S14<	33	| d_math==	0	|stream!=	2)							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	35	& A2==	3	& (stream ==	1	| stream ==	3)	& (category==	"general"	| category==	"pwd")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	35	& A2==	3	& stream==	2	& (category==	"general"	| category==	"pwd")							 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	35	& A2==	3	& (S14<	33	| d_math==	0	|stream!=	2)							 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	35	& A2==	7	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	35	& A2==	11	& (stream ==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	35	& A2==	11	& stream==	1											 & A8 == "2"
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	36	& A2==	8	& (stream ==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	36	& A2==	8	& stream==	1											 & A8 == "2"
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	38	& A2==	1	& category==	"st"	& d_voc_bof==	1									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	5	if A1_co==	38	& A2==	1	& category==	"st"	& d_voc_bof==	0									 & A8 == "2"
replace C5= C5_withmath_eng			if A1_co==	38	& A2==	7													 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	38	& A2==	8			& d_english_elect==	1									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	38	& A2==	8	& (S8<	87	| S9<	77)									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	38	& A2==	10	& S11<	68	& category!=	"general"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	38	& A2==	11	& (stream ==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	38	& A2==	11	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	38	& A2==	17	& d_polsc==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	38	& A2==	17	& d_polsc==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	38	& A2==	2	& (stream ==	1	| stream ==	3)	& d_math==	1							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	38	& A2==	2	& stream==	2	& d_math==	1									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	38	& A2==	2	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	38	& A2==	3	& (stream ==	1	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	38	& A2==	3	& stream==	2											 & A8 == "2"
replace C5= C5_withmath_eng			if A1_co==	38	& A2==	13			& category==	"general"									 & A8 == "2"
																			
																			
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	41	& A2==	1	& (stream==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	41	& A2==	1	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	41	& A2==	7	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	41	& A2==	7	& (stream ==	1	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	41	& A2==	8	& (stream==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	41	& A2==	8	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	41	& A2==	10	& (stream ==	2	| stream ==	3)	& num_voc_bof<=	1							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	41	& A2==	10	& stream==	1	& num_voc_bof<=	1									 & A8 == "2"
replace cutoff_withcomm =		101	if A1_co==	41	& A2==	10	& d_hindi==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	41	& A2==	7	& stream==	1			& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	41	& A2==	7	& (stream ==	2	| stream ==	3)	& category==	"general"							 & A8 == "2"
replace C5 = C5_novoc			if A1_co==	41	& A2==	11													 & A8 == "2"
replace C5 = C5_novoc			if A1_co==	41	& A2==	13													 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_withcomm	-	1	if A1_co==	42	& A2==	2	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	1	if A1_co==	42	& A2==	3	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	42	& A2==	16	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	8	& stream==	1	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	42	& A2==	8	& (stream ==	2	| stream ==	3)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	8	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	42	& A2==	10	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	42	& A2==	17	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	42	& A2==	11	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	1	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	42	& A2==	1	& (stream ==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	42	& A2==	1	& A3==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	42	& A2==	7	& stream==	1			& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	42	& A2==	7	& (stream ==	2	| stream ==	3)	& category==	"general"							 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	43	& A2==	3	& stream==	2	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	43	& A2==	3	& (stream ==	1	| stream ==	3)	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	43	& A2==	2	& stream==	2	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	43	& A2==	2	& (stream ==	1	| stream ==	3)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	43	& A2==	2	& S14<	33	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	43	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	46	& A2==	27	& C5!=C5_pcm												 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	46	& A2==	27	& C5==C5_pcm												 & A8 == "2"
																			
																			
																			
																			
replace cutoff_withcomm=		101	if A1_co==	47	& A2==	2	& S14<	33											 & A8 == "2"
																			
																			
																			
																			
																			
replace C5 = C5_rajdhani			if A1_co==	48															 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	48	& A2==	1	& stream==	1	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	48	& A2==	1	& (stream ==	2	| stream ==	3)	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	1	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	7	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	10	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	18	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	48	& A2==	18	& d_sanskrit==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	48	& A2==	2	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	48	& A2==	2	& (stream ==	1	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	48	& A2==	2	& d_math==	0											 & A8 == "2"
replace C5 = C5_pcm			if A1_co==	48	& A2==	29													 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	29	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	13	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace C5 = C5_pcm			if A1_co==	48	& A2==	15													 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	15	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	48	& A2==	14	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	+	2.5	if A1_co==	48	& d_voc_bof==	1			& cutoff_withcomm!=	101									 & A8 == "2"
replace C5 = C5_pcm			if A1_co==	48	& A2==	14													 & A8 == "2"
																			
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	1	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	2	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	3	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	27	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	50	& A2==	27	& stream==	3											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	50	& A2==	27	& (stream ==	1	| stream ==	2)									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	10	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	11	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	50	& A2==	17	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	50	& A2==	23	& S14<	90	& category==	"general"									 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	3	& A2==	7	& (stream ==	1	| stream ==	3)	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	3	& A2==	7	& S14<	60											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	3	& A2==	8	& stream ==	1	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	3	& A2==	8			& S8<	80									 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	3	& A2==	10	& d_hindi==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	4	if A1_co==	3	& A2==	3	& (stream ==	1	| stream ==	3)	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	4	if A1_co==	3	& A2==	2	& (stream ==	1	| stream ==	3)	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	3	& A2==	2	& S14<	60											 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	3			& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	7	& (stream ==	1	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	7	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	52	& A2==	7	& (d_english==	0	| d_math==	0)									 & A8 == "2"
//replace C5 = C5_novoc 			if A1_co==	52	& A2==	7													 & A8 == "2"
//replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	10	& stream==	1											 & A8 == "2"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	10	& (stream ==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	52	& A2==	10	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	+	10	if A1_co==	52	& A2==	10	& d_voc_bof==	1	& diff_novoc<	-10	// C5_voc>C5_novoc+10								 & A8 == "2"
//replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	18	& d_sanskrit==	1											 & A8 == "2"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	18	& d_sanskrit==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	52	& A2==	18	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
//replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	2	& stream==	2	& d_comm_catb_rjc==	0									 & A8 == "2"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	2	& (stream ==	1	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	52	& A2==	13	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	52	& A2==	13	& (stream ==	2	| stream ==	3)									 & A8 == "2"
replace C5 = C5_withmath_eng_novoc			if A1_co==	52	& A2==	13													 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	52	& A2==	13	& (d_math==	0	| d_english==	0)									 & A8 == "2"
replace C5 = C5_novoc_withmath_orstat			if A1_co==	52	& A2==	23													 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	53	& A2==	1	& stream==	1			& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	53	& A2==	1	& (stream ==	2	| stream ==	3)	& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	53	& A2==	7	& stream==	1			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	53	& A2==	7	& (stream ==	2	| stream ==	3)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	53	& A2==	8	& stream==	1			& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	53	& A2==	8	& (stream ==	2	| stream ==	3)	& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	53	& A2==	17	& (stream ==	2	| stream ==	3)	& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	53	& A2==	17	& stream==	1			& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	53	& A2==	3	& stream==	2			& (category==	"obc"	| category==	"st")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	53	& A2==	3	& (stream ==	1	| stream ==	3)	& (category==	"obc"	| category==	"st")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	53	& A2==	2	& (stream ==	1	| stream ==	3)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	53	& A2==	2	& stream==	2			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	53	& A2==	13	& (stream ==	1	| stream ==	2)	& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	53	& A2==	13	& stream==	3			& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	53	& A3==	2	& cutoff_withcomm!=	101	& (A2== 1| A2==7| A2==8| A2==10| A2==11| A2==17| A2==2| A2==3| A2==13)										 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	1													 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	54	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	54	& A2==	7	& stream==	1			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	7	& (stream ==	2	| stream ==	3)	& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	54	& A2==	8	& stream==	1			& (category==	"obc"	| category==	"st")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	8	& (stream ==	2	| stream ==	3)	& (category==	"obc"	| category==	"st")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	54	& A2==	3	& stream==	2			& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	3	& (stream ==	1	| stream ==	3)	& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	54	& A2==	2	& (stream ==	1	| stream ==	3)	& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	54	& A2==	2	& stream==	2			& category!=	"pwd"							 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	56	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
																			
																			
																			
																			
																			
replace C5 = C5_pcm			if A1_co==	57	& A2==	27	& diff_pcm> 	co_range											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	57	& A2==	27	& C5 == C5_pcm												 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	57	& A2==	27	& C5!=C5_pcm												 & A8 == "2"
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = 		101	if A1_co==	67	& A2==	17	& S14<	75											 & A8 == "2"
replace cutoff_withcomm = 		101	if A1_co==	67	& A2==	17	& d_english==	0											 & A8 == "2"
																			
																			
																			
replace cutoff_withcomm=		101	if A1_co==	69	& A2==	2	& S14<	70	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	69	& A2==	2	& stream!=	3	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	69	& A2==	3	& stream!=	3	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	69	& A2==	3	& S23<	60	& category==	"general"									 & A8 == "2"
//replace cutoff_withcomm = cutoff_lb			if A1_co==	69	& A2==	1	& stream==	1	& category==	"general"									 & A8 == "2"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	69	& A2==	1	& stream==	2	& category==	"general"									 & A8 == "2"
//replace cutoff_withcomm = cutoff_lb			if A1_co==	69	& A2==	8	& stream==	1	& category==	"general"									 & A8 == "2"
//replace cutoff_withcomm = cutoff_ub			if A1_co==	69	& A2==	8	& stream==	2	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	69	& A2==	7	& S14<	80	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	69	& (A2==5| A2==6| A2==12|A2==14|A2==15|A2==16| A2==19|A2==24|A2==13|A2==29)				& S23<	50	& category==	"general"	// all science subjects need min 50 in english for gen category						 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	69	& A5==	"4"	& (A2==2| A2==3 |A2==1|A2==8|A2==7|A2==13)	& cutoff_withcomm!=	101										 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	-	5	if A1_co==	69	& A5==	"4"	& (A2==10|A2==6| A2==11| A2==17|A2==14|A2==15|A2==16| A2==19|A2==24|A2==5|A2==29)	& cutoff_withcomm!=	101										 & A8 == "2"
																			
replace cutoff_withcomm = 		101	if A1_co==	68	& A2==	8		&	S8<	70									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	68	& A2==	2	& (S14<	50	| d_math==	0)									 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	68	& A2==	17	& d_polsc==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	-	3	if A1_co==	68	& A5==	"4"	& cutoff_withcomm!=	101											 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	-	2	if A1_co==	68	& A3==	2	& cutoff_withcomm!=	101	& A5!=	"4"	& A2!=	8							 & A8 == "2"
																			
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	60	& A2==	1	& stream==	1			& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	60	& A2==	1	& (stream ==	2	| stream ==	3)	& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	60	& A2==	8	& stream==	1			& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	60	& A2==	8	& (stream ==	2	| stream ==	3)	& category!=	"pwd"							 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	60	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
																			
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	8	& S23<	89	& (category==	"obc"	| category==	"pwd")							 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	7	& (S7<	82	| S14<	82	| S23<	82)	& category==	"obc"					 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	17	& S18<	79	& category==	"pwd"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	17	& S18<	75	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	18	& S39<	45	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	18	& S39<	40	& category!=	"general"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	13	& S14<	86	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	64	& A2==	27	& stream==	3											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	64	& A2==	27	& (stream ==	1	| stream ==	2)									 & A8 == "2"
replace C5 = C5_withmath			if A1_co==	64	& A2==	2													 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	64	& A2==	2	& d_math==	0	& category==	"obc"									 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	62	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
																			
																			
																			
																			
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	63	& A3==	2	& cutoff_withcomm!=	101											 & A8 == "2"
																			
																			
																			
																			
																			
replace cutoff_withcomm=		101	if A1_co==	65	& A2==	2	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	65	& A2==	8	& S23<	75											 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	65	& A2==	10	& S11<	60											 & A8 == "2"
replace cutoff_withcomm= cutoff_norange	+	2	if A1_co==	65	& A2==	17	& stream!=	1											 & A8 == "2"
																			
																			
replace cutoff_withcomm=		101	if A1_co==	66	& A2==	1	& num_voc_bof>	1	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace C5= C5_novoc			if A1_co==	66	& A2==	2	& (category==	"general"	| category==	"obc")									 & A8 == "2"
replace C5= C5_novoc			if A1_co==	66	& A2==	3	& (category==	"general"	| category==	"obc")									 & A8 == "2"
replace C5= C5_novoc			if A1_co==	66	& A2==	10	& (category==	"general"	| category==	"obc")									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	66	& A2==	2	& stream==	2	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	66	& A2==	2	& (stream ==	1	| stream ==	3)	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	66	& A2==	3	& stream==	2	& (category==	"general"	| category==	"obc")							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	66	& A2==	3	& (stream ==	1	| stream ==	3)	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	66	& A2==	2	& S14<	55	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	66	& A2==	2	& S14<	50	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	66	& A2==	10	& S11<	60	& category==	"general"									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	66	& A2==	10	& S11<	54	& category==	"obc"									 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	2	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	1	if A1_co==	70	& A2==	2	& stream==	1	& (category==	"general"	| category==	"pwd")							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	0.5	if A1_co==	70	& A2==	2	& stream==	1	& (category==	"obc"	| category==	"st")							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	0.25	if A1_co==	70	& A2==	2	& stream==	1	& category==	"sc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	2	& stream==	3											 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	70	& A2==	2	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	2	& stream==	3											 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	70	& A2==	2	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	8	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	1	if A1_co==	70	& A2==	8	& stream==	3	& category==	"st"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	8	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	10													 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	7	& stream==	1			& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	7	& (stream ==	2	| stream ==	3)	& (category==	"general"	| category==	"obc")					 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	28	& stream==	1			& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	28	& (stream ==	2	| stream ==	3)	& category==	"general"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	28	& stream==	1			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	28	& stream ==	2			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	1.5	if A1_co==	70	& A2==	28	& stream ==	3			& category==	"obc"							 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	17	& stream==	1	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	1	if A1_co==	70	& A2==	17	& stream==	3	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	17	& stream==	2	& category==	"obc"									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	13	& stream==	1			& (category==	"sc"	| category==	"st")					 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	13	& (stream ==	2	| stream ==	3)	& (category==	"sc"	| category==	"st")					 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	70	& A2==	13	& d_math==	0	& S14<	33									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	70	& A2==	23	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	70	& A2==	23	& (stream ==	2	| stream ==	3)									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	70	& A2==	23	& d_math==	0	& S14<	33									 & A8 == "2"
																			
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	72	& A2==	2	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	3	if A1_co==	72	& A2==	3	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	5	if A1_co==	72	& A2==	9	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
																			
																			
replace cutoff_withcomm = cutoff_norange	+	2.5* num_voc_bof	if A1_co==	75	& A2==	1													 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	75	& A2==	8	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	75	& A2==	8	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	8	& (S8<	70	| S9<	65)	& (category==	"st"	|category==	"pwd")	& stream==	1			 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	8	& (S8<	75	| S9<	70)	& (category==	"st"	|category==	"pwd")	& (stream ==	2	| stream ==	3)	 & A8 == "2"
replace C5 = C5_novoc			if A1_co==	75	& A2==	8	// only creative writing and transaltion studies can be included in bof												 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	8	& S23<	55											 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	10	& S11<	60											 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	10	& (d_english==	0	& d_sanskrit==	0)									 & A8 == "2"
replace cutoff_withcomm = cutoff_norange	+	5	if A1_co==	75	& A2==	11	& d_history==	0											 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	11	& num_voc_bof>	1	// max one voc in bof										 & A8 == "2"
replace cutoff_withcomm= cutoff_norange	+	5	if A1_co==	75	& A2==	17	& S18<	70	& stream==	1									 & A8 == "2"
replace cutoff_withcomm= cutoff_norange	+	5	if A1_co==	75	& A2==	17	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	18	& S39<	45											 & A8 == "2"
replace cutoff_withcomm= cutoff_norange	+	2.5 * num_noncomm_bof	if A1_co==	75	& A2==	3	// max one comm related voc subject can be included in bof												 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	3	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	2	& d_math==	0											 & A8 == "2"
replace cutoff_withcomm= cutoff_norange	+	2.5 * num_noncomm_bof	if A1_co==	75	& A2==	2	// max one comm related voc subject can be included in bof												 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	13	& S14<	70	& (category==	"st"	|category==	"pwd")							 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	75	& A2==	13	& num_voc_bof>	1	// max one voc in bof										 & A8 == "2"
																			
																			
																			
																			
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	1													 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	76	& A2==	7	& d_economics==	0	& d_math==	0									 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	7	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	7	& stream==	2											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub	-	3	if A1_co==	76	& A2==	7	& stream==	3											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	8	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	8	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	76	& A2==	10	& S11<	70											 & A8 == "2"
replace cutoff_withcomm = cutoff_lb			if A1_co==	76	& A2==	10	& stream==	1											 & A8 == "2"
replace cutoff_withcomm = cutoff_ub			if A1_co==	76	& A2==	10	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm= cutoff_lb			if A1_co==	76	& A2==	11	& stream==	1	& d_history==	1									 & A8 == "2"
replace cutoff_withcomm= cutoff_lb	+	2	if A1_co==	76	& A2==	11	& stream==	1	& d_history==	0									 & A8 == "2"
replace cutoff_withcomm= cutoff_ub			if A1_co==	76	& A2==	11	& (stream==	2	|stream==	3)	& d_history==	0							 & A8 == "2"
replace cutoff_withcomm= cutoff_lb			if A1_co==	76	& A2==	17	& stream==	1											 & A8 == "2"
replace cutoff_withcomm= cutoff_ub			if A1_co==	76	& A2==	17	& (stream==	2	|stream==	3)									 & A8 == "2"
replace cutoff_withcomm= cutoff_lb			if A1_co==	76	& A2==	25	& d_psychology==	1											 & A8 == "2"
replace cutoff_withcomm= cutoff_ub			if A1_co==	76	& A2==	25	& d_psychology==	0											 & A8 == "2"
replace cutoff_withcomm= cutoff_lb			if A1_co==	76	& A2==	18	& S39>=	60											 & A8 == "2"
replace cutoff_withcomm= cutoff_ub			if A1_co==	76	& A2==	18	& d_sanskrit==	0											 & A8 == "2"
replace cutoff_withcomm= cutoff_ub	+	3	if A1_co==	76	& A2==	2	& (stream==	1	|stream==	3)	& d_voc_bof==	0							 & A8 == "2"
replace cutoff_withcomm= cutoff_ub	+	3	if A1_co==	76	& A2==	3	& (stream==	1	|stream==	3)	& d_voc_bof==	0							 & A8 == "2"
replace cutoff_withcomm= cutoff_ub	+	6	if A1_co==	76	& A2==	2	& (stream==	1	|stream==	3)	& d_voc_bof==	1	& num_voc_bof<=	1					 & A8 == "2"
replace cutoff_withcomm= cutoff_ub	+	6	if A1_co==	76	& A2==	3	& (stream==	1	|stream==	3)	& d_voc_bof==	1	& num_voc_bof<=	1					 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	76	& A2==	2	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm = cutoff_withcomm	-	2	if A1_co==	76	& A2==	3	& A3==	2	& cutoff_withcomm!=	101									 & A8 == "2"
replace cutoff_withcomm= cutoff_lb			if A1_co==	76	& A2==	13	& stream==	1	& S14>=	80									 & A8 == "2"
replace cutoff_withcomm= cutoff_ub			if A1_co==	76	& A2==	13	& (stream==	2	|stream==	3)	& S14>=	80							 & A8 == "2"
replace C5 = C5_pcm			if A1_co==	76	& A2==	13	& stream==	3											 & A8 == "2"
replace cutoff_withcomm=		101	if A1_co==	76	& A2==	13	& S14<	80											 & A8 == "2"

