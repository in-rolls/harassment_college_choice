/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 34_balanced_spread_coed.do

Description:
This dofile creates the following graphs:
Proportion of male students in co-ed colleges
=========================================================================*/


clear
version 14 


	* Import database
	use "${data}/raw/college_enrollment.dta", clear
	
	* Create female and male proportion variable
	gen fem_prop = num_female_2015_16/num_total_2015_16
	gen male_prop = num_male_2015_16/num_total_2015_16
	
	gen catch_A1_co = A1
	
	
	gen gen_educ = 0

	tostring A1, replace

	replace gen_educ = 	1	if A1==	"1"
	replace gen_educ = 	1	if A1==	"2"
	replace gen_educ = 	1	if A1==	"3"
	replace gen_educ = 	0	if A1==	"4"
	replace gen_educ = 	0	if A1==	"5"
	replace gen_educ = 	1	if A1==	"6"
	replace gen_educ = 	1	if A1==	"7"
	replace gen_educ = 	0	if A1==	"8"
	replace gen_educ = 	1	if A1==	"9"
	replace gen_educ = 	0	if A1==	"10"
	replace gen_educ = 	1	if A1==	"11"
	replace gen_educ = 	1	if A1==	"12"
	replace gen_educ = 	1	if A1==	"13"
	replace gen_educ = 	1	if A1==	"14"
	replace gen_educ = 	0	if A1==	"15"
	replace gen_educ = 	0	if A1==	"16"
	replace gen_educ = 	1	if A1==	"17"
	replace gen_educ = 	1	if A1==	"18"
	replace gen_educ = 	1	if A1==	"19"
	replace gen_educ = 	1	if A1==	"20"
	replace gen_educ = 	1	if A1==	"21"
	replace gen_educ = 	1	if A1==	"22"
	replace gen_educ = 	0	if A1==	"23"
	replace gen_educ = 	1	if A1==	"24"
	replace gen_educ = 	0	if A1==	"25"
	replace gen_educ = 	1	if A1==	"26"
	replace gen_educ = 	1	if A1==	"27"
	replace gen_educ = 	1	if A1==	"28"
	replace gen_educ = 	1	if A1==	"29"
	replace gen_educ = 	1	if A1==	"30"
	replace gen_educ = 	1	if A1==	"31"
	replace gen_educ = 	0	if A1==	"32"
	replace gen_educ = 	0	if A1==	"33"
	replace gen_educ = 	1	if A1==	"34"
	replace gen_educ = 	1	if A1==	"35"
	replace gen_educ = 	1	if A1==	"36"
	replace gen_educ = 	0	if A1==	"37"
	replace gen_educ = 	1	if A1==	"38"
	replace gen_educ = 	1	if A1==	"39"
	replace gen_educ = 	0	if A1==	"40"
	replace gen_educ = 	1	if A1==	"41"
	replace gen_educ = 	1	if A1==	"42"
	replace gen_educ = 	1	if A1==	"43"
	replace gen_educ = 	0	if A1==	"44"
	replace gen_educ = 	0	if A1==	"45"
	replace gen_educ = 	1	if A1==	"46"
	replace gen_educ = 	1	if A1==	"47"
	replace gen_educ = 	1	if A1==	"48"
	replace gen_educ = 	0	if A1==	"49"
	replace gen_educ = 	1	if A1==	"50"
	replace gen_educ = 	1	if A1==	"51"
	replace gen_educ = 	1	if A1==	"52"
	replace gen_educ = 	1	if A1==	"53"
	replace gen_educ = 	1	if A1==	"54"
	replace gen_educ = 	0	if A1==	"55"
	replace gen_educ = 	1	if A1==	"56"
	replace gen_educ = 	1	if A1==	"57"
	replace gen_educ = 	0	if A1==	"58"
	replace gen_educ = 	0	if A1==	"59"
	replace gen_educ = 	1	if A1==	"60"
	replace gen_educ = 	1	if A1==	"61"
	replace gen_educ = 	1	if A1==	"62"
	replace gen_educ = 	1	if A1==	"63"
	replace gen_educ = 	1	if A1==	"64"
	replace gen_educ = 	1	if A1==	"65"
	replace gen_educ = 	1	if A1==	"66"
	replace gen_educ = 	1	if A1==	"67"
	replace gen_educ = 	1	if A1==	"68"
	replace gen_educ = 	1	if A1==	"69"
	replace gen_educ = 	1	if A1==	"70"
	replace gen_educ = 	1	if A1==	"71"
	replace gen_educ = 	1	if A1==	"72"
	replace gen_educ = 	0	if A1==	"73"
	replace gen_educ = 	0	if A1==	"74"
	replace gen_educ = 	1	if A1==	"75"
	replace gen_educ = 	1	if A1==	"76"
	replace gen_educ = 	1	if A1==	"77"


	su fem_prop if gen_educ==1

	* merge first_co at college level
	merge m:1 catch_A1_co using "${data}/coded/first_co_polsc", keep(3) nogen

	****************************************************
	* sorted by 2015-16 polsc first cutoff score       *
	* for only colleges that offer polsc in 2015-16    *
	****************************************************
	sort first_co
	
	************************* 
	* proportion of females *
	*************************
	
	** Graph to be included: x axis = School quality
	graph bar male_prop if womenscollege != 1,  ///
	over(catch_A1_co, sort(first_co) label(alt labsize (small))) legend(off) ///
	bargap(30) ytitle("Proportion") graphregion(color(white)) bgcolor(white) bar(1, lcolor("51 65 255") fcolor("51 65 255"))
	graph export "${output}/figures/figure_LQ_coed.pdf", replace
	

	


