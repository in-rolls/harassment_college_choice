/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 20_balanced_spread.do

Description:
This dofile creates the following graphs:
Variation of student and area characteristics around colleges
Average high school exam score by gender
Proportion of female students
Average socioeconomic status of students by gender
Average area safety
Average route safety
=========================================================================*/

	version 14 

	* use the main dataset and merge the datasets 
	clear

	use "${data}/coded/data_postclean_updated_final", clear

	keep if chosen==1
	drop catch_A1_co

	* merge students characteristics
	merge 1:m studentid using "${data}/raw/stud_coll_catchment"

	keep if _m==3

	* merge catchment college nhood safety
	drop coll_nhood_safety _m
	destring catch_A1_co, replace
	merge m:1 catch_A1_co using "${data}/coded/coll_nhood_safety.dta"

	drop if _m==2
	drop _m

	gen num_stud = 1

	preserve

	collapse C5 route_saf_mode first_co rank_1co ses_ind, by(d_fem catch_A1_co)
	
	rename first_co first_co_mean_studs
	
	* merge first cutoff data from 2015, polsc - created in Cutoffcleaning.do
	merge m:1 catch_A1_co	using "${data}/coded/first_co_polsc", nogen
	
	lab var d_fem "Gender"
	label define d_femlab 0 "Male" 1 "Female"
	label values d_fem d_femlab

	* average high school exam score *	
	corr C5 first_co if d_fem==1 & first_co!=.
	mat C = r(C)
	global corr_exf: display %10.3fc = `=C[2,1]'
	
	graph bar C5 if d_fem==1 & first_co!=.,  ///
	yscale(range(70 95)) ylabel(70 75 80 85 90 95) over(catch_A1_co, sort(first_co) label(nolab)) asyvars ylab(,angle(90)) legend(off) ///
	bargap(30) exclude0 ytitle("Exam score") graphregion(color(white)) bgcolor(white) ///
	bar(1, lcolor("204 51 51") fcolor("204 51 51")) bar(2, lcolor("204 51 51") fcolor("204 51 51")) bar(3, lcolor("204 51 51") fcolor("204 51 51")) bar(4, lcolor("251 162 127") fcolor("251 162 127")) bar(5, lcolor("251 162 127") fcolor("251 162 127")) bar(6, lcolor("204 51 51") fcolor("204 51 51")) bar(7, lcolor("251 162 127") fcolor("251 162 127")) bar(8, lcolor("204 51 51") fcolor("204 51 51")) bar(9, lcolor("204 51 51") fcolor("204 51 51")) bar(10, lcolor("204 51 51") fcolor("204 51 51")) bar(11, lcolor("204 51 51") fcolor("204 51 51")) bar(12, lcolor("204 51 51") fcolor("204 51 51")) bar(13, lcolor("204 51 51") fcolor("204 51 51")) bar(14, lcolor("204 51 51") fcolor("204 51 51")) bar(15, lcolor("204 51 51") fcolor("204 51 51")) bar(16, lcolor("204 51 51") fcolor("204 51 51")) bar(17, lcolor("204 51 51") fcolor("204 51 51")) bar(18, lcolor("204 51 51") fcolor("204 51 51")) bar(19, lcolor("204 51 51") fcolor("204 51 51")) bar(20, lcolor("251 162 127") fcolor("251 162 127")) bar(21, lcolor("204 51 51") fcolor("204 51 51")) bar(22, lcolor("204 51 51") fcolor("204 51 51")) bar(23, lcolor("204 51 51") fcolor("204 51 51")) bar(24, lcolor("204 51 51") fcolor("204 51 51")) bar(25, lcolor("204 51 51") fcolor("204 51 51")) bar(26, lcolor("204 51 51") fcolor("204 51 51")) bar(27, lcolor("204 51 51") fcolor("204 51 51")) bar(28, lcolor("204 51 51") fcolor("204 51 51")) bar(29, lcolor("251 162 127") fcolor("251 162 127")) bar(30, lcolor("204 51 51") fcolor("204 51 51")) bar(31, lcolor("204 51 51") fcolor("204 51 51")) bar(32, lcolor("204 51 51") fcolor("204 51 51")) bar(33, lcolor("204 51 51") fcolor("204 51 51")) bar(34, lcolor("251 162 127") fcolor("251 162 127")) bar(35, lcolor("251 162 127") fcolor("251 162 127")) bar(36, lcolor("251 162 127") fcolor("251 162 127")) bar(37, lcolor("204 51 51") fcolor("204 51 51")) bar(38, lcolor("204 51 51") fcolor("204 51 51")) bar(39, lcolor("204 51 51") fcolor("204 51 51")) bar(40, lcolor("204 51 51") fcolor("204 51 51")) bar(41, lcolor("204 51 51") fcolor("204 51 51")) bar(42, lcolor("204 51 51") fcolor("204 51 51")) bar(43, lcolor("204 51 51") fcolor("204 51 51")) bar(44, lcolor("204 51 51") fcolor("204 51 51")) subtitle("Females") ///
		text(95 95 "Corr:$corr_exf")
		graph save "${output}/figures/female_C5", replace
	
	corr C5 first_co if d_fem==0 & first_co!=.
	mat C = r(C)
	global corr_exm: display %10.3fc = `=C[2,1]'
	
	graph bar C5 if d_fem==0 & first_co!=.,  ///
	yscale(range(70 95)) ylabel(70 75 80 85 90 95) over(catch_A1_co, sort(first_co) label(alt labsize(small))) asyvars showyvars ylab(,angle(90))  legend(off) b1title("College codes")  ///
	bargap(30) exclude0 ytitle("Exam score") graphregion(color(white)) bgcolor(white) ///
	bar(1, lcolor("51 65 255") fcolor("51 65 255")) bar(2, lcolor("51 65 255") fcolor("51 65 255")) bar(3, lcolor("51 65 255") fcolor("51 65 255")) bar(4, lcolor("0 191 255") fcolor("0 191 255")) bar(5, lcolor("0 191 255") fcolor("0 191 255")) bar(6, lcolor("51 65 255") fcolor("51 65 255")) bar(7, lcolor("0 191 255") fcolor("0 191 255")) bar(8, lcolor("51 65 255") fcolor("51 65 255")) bar(9, lcolor("51 65 255") fcolor("51 65 255")) bar(10, lcolor("51 65 255") fcolor("51 65 255")) bar(11, lcolor("51 65 255") fcolor("51 65 255")) bar(12, lcolor("51 65 255") fcolor("51 65 255")) bar(13, lcolor("51 65 255") fcolor("51 65 255")) bar(14, lcolor("51 65 255") fcolor("51 65 255")) bar(15, lcolor("51 65 255") fcolor("51 65 255")) bar(16, lcolor("51 65 255") fcolor("51 65 255")) bar(17, lcolor("51 65 255") fcolor("51 65 255")) bar(18, lcolor("51 65 255") fcolor("51 65 255")) bar(19, lcolor("51 65 255") fcolor("51 65 255")) bar(20, lcolor("0 191 255") fcolor("0 191 255")) bar(21, lcolor("51 65 255") fcolor("51 65 255")) bar(22, lcolor("51 65 255") fcolor("51 65 255")) bar(23, lcolor("51 65 255") fcolor("51 65 255")) bar(24, lcolor("51 65 255") fcolor("51 65 255")) bar(25, lcolor("51 65 255") fcolor("51 65 255")) bar(26, lcolor("51 65 255") fcolor("51 65 255")) bar(27, lcolor("51 65 255") fcolor("51 65 255")) bar(28, lcolor("51 65 255") fcolor("51 65 255")) bar(29, lcolor("0 191 255") fcolor("0 191 255")) bar(30, lcolor("51 65 255") fcolor("51 65 255")) bar(31, lcolor("51 65 255") fcolor("51 65 255")) bar(32, lcolor("51 65 255") fcolor("51 65 255")) bar(33, lcolor("51 65 255") fcolor("51 65 255")) bar(34, lcolor("0 191 255") fcolor("0 191 255")) bar(35, lcolor("0 191 255") fcolor("0 191 255")) bar(36, lcolor("0 191 255") fcolor("0 191 255")) bar(37, lcolor("51 65 255") fcolor("51 65 255")) bar(38, lcolor("51 65 255") fcolor("51 65 255")) bar(39, lcolor("51 65 255") fcolor("51 65 255")) bar(40, lcolor("51 65 255") fcolor("51 65 255")) bar(41, lcolor("51 65 255") fcolor("51 65 255")) bar(42, lcolor("51 65 255") fcolor("51 65 255")) bar(43, lcolor("51 65 255") fcolor("51 65 255")) bar(44,lcolor("51 65 255") fcolor("51 65 255")) subtitle("Males") ///
			text(95 95 "Corr:$corr_exm")
		graph save "${output}/figures/male_C5", replace

		graph combine "${output}/figures/female_C5" "${output}/figures/male_C5", col(1) graphregion(color(white))
		graph export "${output}/figures/figure_8_a.pdf", replace

	******************
	* average SES *
	******************
	corr ses_ind first_co if d_fem==1 & first_co !=. 
	mat C = r(C)
	global corr_sesf: display %10.3fc = `=C[2,1]'
	
	graph bar ses_ind if d_fem==1 & first_co!=.,  ///
	yscale(range(0 0.8)) ylabel(0 0.2 0.4 0.6 0.8) over(catch_A1_co, sort(first_co) label(nolab)) asyvars ylab(,angle(90)) legend(off) ///
	bargap(30) exclude0 ytitle("SES index") graphregion(color(white)) bgcolor(white) ///
	bar(1, lcolor("204 51 51") fcolor("204 51 51")) bar(2, lcolor("204 51 51") fcolor("204 51 51")) bar(3, lcolor("204 51 51") fcolor("204 51 51")) bar(4, lcolor("251 162 127") fcolor("251 162 127")) bar(5, lcolor("251 162 127") fcolor("251 162 127")) bar(6, lcolor("204 51 51") fcolor("204 51 51")) bar(7, lcolor("251 162 127") fcolor("251 162 127")) bar(8, lcolor("204 51 51") fcolor("204 51 51")) bar(9, lcolor("204 51 51") fcolor("204 51 51")) bar(10, lcolor("204 51 51") fcolor("204 51 51")) bar(11, lcolor("204 51 51") fcolor("204 51 51")) bar(12, lcolor("204 51 51") fcolor("204 51 51")) bar(13, lcolor("204 51 51") fcolor("204 51 51")) bar(14, lcolor("204 51 51") fcolor("204 51 51")) bar(15, lcolor("204 51 51") fcolor("204 51 51")) bar(16, lcolor("204 51 51") fcolor("204 51 51")) bar(17, lcolor("204 51 51") fcolor("204 51 51")) bar(18, lcolor("204 51 51") fcolor("204 51 51")) bar(19, lcolor("204 51 51") fcolor("204 51 51")) bar(20, lcolor("251 162 127") fcolor("251 162 127")) bar(21, lcolor("204 51 51") fcolor("204 51 51")) bar(22, lcolor("204 51 51") fcolor("204 51 51")) bar(23, lcolor("204 51 51") fcolor("204 51 51")) bar(24, lcolor("204 51 51") fcolor("204 51 51")) bar(25, lcolor("204 51 51") fcolor("204 51 51")) bar(26, lcolor("204 51 51") fcolor("204 51 51")) bar(27, lcolor("204 51 51") fcolor("204 51 51")) bar(28, lcolor("204 51 51") fcolor("204 51 51")) bar(29, lcolor("251 162 127") fcolor("251 162 127")) bar(30, lcolor("204 51 51") fcolor("204 51 51")) bar(31, lcolor("204 51 51") fcolor("204 51 51")) bar(32, lcolor("204 51 51") fcolor("204 51 51")) bar(33, lcolor("204 51 51") fcolor("204 51 51")) bar(34, lcolor("251 162 127") fcolor("251 162 127")) bar(35, lcolor("251 162 127") fcolor("251 162 127")) bar(36, lcolor("251 162 127") fcolor("251 162 127")) bar(37, lcolor("204 51 51") fcolor("204 51 51")) bar(38, lcolor("204 51 51") fcolor("204 51 51")) bar(39, lcolor("204 51 51") fcolor("204 51 51")) bar(40, lcolor("204 51 51") fcolor("204 51 51")) bar(41, lcolor("204 51 51") fcolor("204 51 51")) bar(42, lcolor("204 51 51") fcolor("204 51 51")) bar(43, lcolor("204 51 51") fcolor("204 51 51")) bar(44, lcolor("204 51 51") fcolor("204 51 51")) subtitle("Females") ///
	text(0.83 98 "Corr:$corr_sesf")
		graph save "${output}/figures/female_ses", replace
	
	corr ses_ind first_co if d_fem==0 & first_co !=. 
	mat C = r(C)
	global corr_sesm: display %10.3fc = `=C[2,1]'
	
	graph bar ses_ind if d_fem==0 & first_co!=.,  ///
	yscale(range(0 0.8)) ylabel(0 0.2 0.4 0.6 0.8) over(catch_A1_co, sort(first_co) label(alt labsize (small))) ylab(,angle(90)) asyvars showyvars legend(off) b1title("College codes")  ///
	bargap(30) exclude0 ytitle("SES index") graphregion(color(white)) bgcolor(white) ///
	bar(1, lcolor("51 65 255") fcolor("51 65 255")) bar(2, lcolor("51 65 255") fcolor("51 65 255")) bar(3, lcolor("51 65 255") fcolor("51 65 255")) bar(4, lcolor("0 191 255") fcolor("0 191 255")) bar(5, lcolor("0 191 255") fcolor("0 191 255")) bar(6, lcolor("51 65 255") fcolor("51 65 255")) bar(7, lcolor("0 191 255") fcolor("0 191 255")) bar(8, lcolor("51 65 255") fcolor("51 65 255")) bar(9, lcolor("51 65 255") fcolor("51 65 255")) bar(10, lcolor("51 65 255") fcolor("51 65 255")) bar(11, lcolor("51 65 255") fcolor("51 65 255")) bar(12, lcolor("51 65 255") fcolor("51 65 255")) bar(13, lcolor("51 65 255") fcolor("51 65 255")) bar(14, lcolor("51 65 255") fcolor("51 65 255")) bar(15, lcolor("51 65 255") fcolor("51 65 255")) bar(16, lcolor("51 65 255") fcolor("51 65 255")) bar(17, lcolor("51 65 255") fcolor("51 65 255")) bar(18, lcolor("51 65 255") fcolor("51 65 255")) bar(19, lcolor("51 65 255") fcolor("51 65 255")) bar(20, lcolor("0 191 255") fcolor("0 191 255")) bar(21, lcolor("51 65 255") fcolor("51 65 255")) bar(22, lcolor("51 65 255") fcolor("51 65 255")) bar(23, lcolor("51 65 255") fcolor("51 65 255")) bar(24, lcolor("51 65 255") fcolor("51 65 255")) bar(25, lcolor("51 65 255") fcolor("51 65 255")) bar(26, lcolor("51 65 255") fcolor("51 65 255")) bar(27, lcolor("51 65 255") fcolor("51 65 255")) bar(28, lcolor("51 65 255") fcolor("51 65 255")) bar(29, lcolor("0 191 255") fcolor("0 191 255")) bar(30, lcolor("51 65 255") fcolor("51 65 255")) bar(31, lcolor("51 65 255") fcolor("51 65 255")) bar(32, lcolor("51 65 255") fcolor("51 65 255")) bar(33, lcolor("51 65 255") fcolor("51 65 255")) bar(34, lcolor("0 191 255") fcolor("0 191 255")) bar(35, lcolor("0 191 255") fcolor("0 191 255")) bar(36, lcolor("0 191 255") fcolor("0 191 255")) bar(37, lcolor("51 65 255") fcolor("51 65 255")) bar(38, lcolor("51 65 255") fcolor("51 65 255")) bar(39, lcolor("51 65 255") fcolor("51 65 255")) bar(40, lcolor("51 65 255") fcolor("51 65 255")) bar(41, lcolor("51 65 255") fcolor("51 65 255")) bar(42, lcolor("51 65 255") fcolor("51 65 255")) bar(43, lcolor("51 65 255") fcolor("51 65 255")) bar(44,lcolor("51 65 255") fcolor("51 65 255")) subtitle("Males") ///
	text(0.83 98 "Corr:$corr_sesm")
		graph save "${output}/figures/male_ses", replace

		graph combine "${output}/figures/female_ses" "${output}/figures/male_ses", col(1) graphregion(color(white))
		graph export "${output}/figures/figure_8_c.pdf", replace

	restore


	* create graphs based on collapsed data by catchment
	collapse d_fem coll_nhood_safety ses_ind (sum) num_stud, by(catch_A1_co)

	* merge first_co at college level
	merge m:1 catch_A1_co using "${data}/coded/first_co_polsc", nogen

	merge m:1 catch_A1_co using "${data}/raw/randcoor_route_saf_bycollege.dta", nogen


	* NHOOD SAFETY                                     
	* sorted by 2015-16 polsc first cutoff score       
	* for only colleges that offer polsc in 2015-16    
	sort first_co
	gen n= _n
	gen odd = mod(n,2)
	gen catch_A1_co_forgraph = catch_A1_co if odd==1
	tostring catch_A1_co_forgraph, replace
	replace catch_A1_co_forgraph = "" if catch_A1_co_forgraph=="."
	
	************************* 
	* proportion of females *
	*************************
	corr d_fem first_co if first_co !=. 
	mat C = r(C)
	global corr_prop: display %10.3fc = `=C[2,1]'
	
	graph bar d_fem if first_co!=.,  ///
	over(catch_A1_co, sort(first_co) label(alt labsize (small))) ylab(,angle(90)) asyvars showyvars legend(off) b1title("College codes") ///
	bargap(30) exclude0 ytitle("Proportion") graphregion(color(white)) bgcolor(white) ///
	bar(1, lcolor("gs6") fcolor("gs6")) bar(2, lcolor("gs6") fcolor("gs6")) bar(3, lcolor("gs6") fcolor("gs6")) bar(4, lcolor("ebg") fcolor("ebg")) bar(5, lcolor("ebg") fcolor("ebg")) bar(6, lcolor("gs6") fcolor("gs6")) bar(7, lcolor("ebg") fcolor("ebg")) bar(8, lcolor("gs6") fcolor("gs6")) bar(9, lcolor("gs6") fcolor("gs6")) bar(10, lcolor("gs6") fcolor("gs6")) bar(11, lcolor("gs6") fcolor("gs6")) bar(12, lcolor("gs6") fcolor("gs6")) bar(13, lcolor("gs6") fcolor("gs6")) bar(14, lcolor("gs6") fcolor("gs6")) bar(15, lcolor("gs6") fcolor("gs6")) bar(16, lcolor("gs6") fcolor("gs6")) bar(17, lcolor("gs6") fcolor("gs6")) bar(18, lcolor("gs6") fcolor("gs6")) bar(19, lcolor("gs6") fcolor("gs6")) bar(20, lcolor("ebg") fcolor("ebg")) bar(21, lcolor("gs6") fcolor("gs6")) bar(22, lcolor("gs6") fcolor("gs6")) bar(23, lcolor("gs6") fcolor("gs6")) bar(24, lcolor("gs6") fcolor("gs6")) bar(25, lcolor("gs6") fcolor("gs6")) bar(26, lcolor("gs6") fcolor("gs6")) bar(27, lcolor("gs6") fcolor("gs6")) bar(28, lcolor("gs6") fcolor("gs6")) bar(29, lcolor("ebg") fcolor("ebg")) bar(30, lcolor("gs6") fcolor("gs6")) bar(31, lcolor("gs6") fcolor("gs6")) bar(32, lcolor("gs6") fcolor("gs6")) bar(33, lcolor("gs6") fcolor("gs6")) bar(34, lcolor("ebg") fcolor("ebg")) bar(35, lcolor("ebg") fcolor("ebg")) bar(36, lcolor("ebg") fcolor("ebg")) bar(37, lcolor("gs6") fcolor("gs6")) bar(38, lcolor("gs6") fcolor("gs6")) bar(39, lcolor("gs6") fcolor("gs6")) bar(40, lcolor("gs6") fcolor("gs6")) bar(41, lcolor("gs6") fcolor("gs6")) bar(42, lcolor("gs6") fcolor("gs6")) bar(43, lcolor("gs6") fcolor("gs6")) bar(44,lcolor("gs6") fcolor("gs6")) /// 
	text(1 96 "Corr:$corr_prop")
		graph export "${output}/figures/figure_8_b.pdf", replace
	
	************************* 
	*  Average area safety  *
	*************************
	corr coll_nhood_safety first_co if first_co !=. 
	mat C = r(C)
	global corr_nhood: display %10.3fc = `=C[2,1]'
	
	graph bar coll_nhood_safety if first_co!=.,  ///
	over(catch_A1_co, sort(first_co) label(alt labsize (small))) ylab(,angle(90)) asyvars showyvars legend(off) b1title("College codes") ///
	bargap(30) exclude0 ytitle("Area safety (SD)") graphregion(color(white)) bgcolor(white) ///
	bar(1, lcolor("gs6") fcolor("gs6")) bar(2, lcolor("gs6") fcolor("gs6")) bar(3, lcolor("gs6") fcolor("gs6")) bar(4, lcolor("ebg") fcolor("ebg")) bar(5, lcolor("ebg") fcolor("ebg")) bar(6, lcolor("gs6") fcolor("gs6")) bar(7, lcolor("ebg") fcolor("ebg")) bar(8, lcolor("gs6") fcolor("gs6")) bar(9, lcolor("gs6") fcolor("gs6")) bar(10, lcolor("gs6") fcolor("gs6")) bar(11, lcolor("gs6") fcolor("gs6")) bar(12, lcolor("gs6") fcolor("gs6")) bar(13, lcolor("gs6") fcolor("gs6")) bar(14, lcolor("gs6") fcolor("gs6")) bar(15, lcolor("gs6") fcolor("gs6")) bar(16, lcolor("gs6") fcolor("gs6")) bar(17, lcolor("gs6") fcolor("gs6")) bar(18, lcolor("gs6") fcolor("gs6")) bar(19, lcolor("gs6") fcolor("gs6")) bar(20, lcolor("ebg") fcolor("ebg")) bar(21, lcolor("gs6") fcolor("gs6")) bar(22, lcolor("gs6") fcolor("gs6")) bar(23, lcolor("gs6") fcolor("gs6")) bar(24, lcolor("gs6") fcolor("gs6")) bar(25, lcolor("gs6") fcolor("gs6")) bar(26, lcolor("gs6") fcolor("gs6")) bar(27, lcolor("gs6") fcolor("gs6")) bar(28, lcolor("gs6") fcolor("gs6")) bar(29, lcolor("ebg") fcolor("ebg")) bar(30, lcolor("gs6") fcolor("gs6")) bar(31, lcolor("gs6") fcolor("gs6")) bar(32, lcolor("gs6") fcolor("gs6")) bar(33, lcolor("gs6") fcolor("gs6")) bar(34, lcolor("ebg") fcolor("ebg")) bar(35, lcolor("ebg") fcolor("ebg")) bar(36, lcolor("ebg") fcolor("ebg")) bar(37, lcolor("gs6") fcolor("gs6")) bar(38, lcolor("gs6") fcolor("gs6")) bar(39, lcolor("gs6") fcolor("gs6")) bar(40, lcolor("gs6") fcolor("gs6")) bar(41, lcolor("gs6") fcolor("gs6")) bar(42, lcolor("gs6") fcolor("gs6")) bar(43, lcolor("gs6") fcolor("gs6")) bar(44,lcolor("gs6") fcolor("gs6")) /// 
	text(2 96 "Corr:$corr_nhood")
		graph export "${output}/figures/figure_8_d.pdf", replace

	************************
	* average route safety *
	************************
	corr std_route_saf first_co if first_co !=. 
	mat C = r(C)
	global corr_route: display %10.3fc = `=C[2,1]'
	
	graph bar std_route_saf if first_co!=.,  ///
	over(catch_A1_co, sort(first_co) label(alt labsize (small))) ylab(,angle(90)) asyvars showyvars legend(off) b1title("College codes") ///
	bargap(30) exclude0 ytitle("Average route safety") graphregion(color(white)) bgcolor(white) ///
	bar(1, lcolor("gs6") fcolor("gs6")) bar(2, lcolor("gs6") fcolor("gs6")) bar(3, lcolor("gs6") fcolor("gs6")) bar(4, lcolor("ebg") fcolor("ebg")) bar(5, lcolor("ebg") fcolor("ebg")) bar(6, lcolor("gs6") fcolor("gs6")) bar(7, lcolor("ebg") fcolor("ebg")) bar(8, lcolor("gs6") fcolor("gs6")) bar(9, lcolor("gs6") fcolor("gs6")) bar(10, lcolor("gs6") fcolor("gs6")) bar(11, lcolor("gs6") fcolor("gs6")) bar(12, lcolor("gs6") fcolor("gs6")) bar(13, lcolor("gs6") fcolor("gs6")) bar(14, lcolor("gs6") fcolor("gs6")) bar(15, lcolor("gs6") fcolor("gs6")) bar(16, lcolor("gs6") fcolor("gs6")) bar(17, lcolor("gs6") fcolor("gs6")) bar(18, lcolor("gs6") fcolor("gs6")) bar(19, lcolor("gs6") fcolor("gs6")) bar(20, lcolor("ebg") fcolor("ebg")) bar(21, lcolor("gs6") fcolor("gs6")) bar(22, lcolor("gs6") fcolor("gs6")) bar(23, lcolor("gs6") fcolor("gs6")) bar(24, lcolor("gs6") fcolor("gs6")) bar(25, lcolor("gs6") fcolor("gs6")) bar(26, lcolor("gs6") fcolor("gs6")) bar(27, lcolor("gs6") fcolor("gs6")) bar(28, lcolor("gs6") fcolor("gs6")) bar(29, lcolor("ebg") fcolor("ebg")) bar(30, lcolor("gs6") fcolor("gs6")) bar(31, lcolor("gs6") fcolor("gs6")) bar(32, lcolor("gs6") fcolor("gs6")) bar(33, lcolor("gs6") fcolor("gs6")) bar(34, lcolor("ebg") fcolor("ebg")) bar(35, lcolor("ebg") fcolor("ebg")) bar(36, lcolor("ebg") fcolor("ebg")) bar(37, lcolor("gs6") fcolor("gs6")) bar(38, lcolor("gs6") fcolor("gs6")) bar(39, lcolor("gs6") fcolor("gs6")) bar(40, lcolor("gs6") fcolor("gs6")) bar(41, lcolor("gs6") fcolor("gs6")) bar(42, lcolor("gs6") fcolor("gs6")) bar(43, lcolor("gs6") fcolor("gs6")) bar(44,lcolor("gs6") fcolor("gs6")) /// 
	text(0.4 96 "Corr:$corr_route")
		graph export "${output}/figures/figure_8_e.pdf", replace

