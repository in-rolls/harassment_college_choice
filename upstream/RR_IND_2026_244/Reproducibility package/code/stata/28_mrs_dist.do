/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 35_mrs_dist.do

Description: Creates MRS graphs
=========================================================================*/

clear all
set more off

* master directory
*	cd $safetyfirst
	
	
******************
* Distribution regressions- no controls	

* Benchmark , robust major and insamplecoll
******************

	local genderlist all female male

foreach g of local genderlist{	
			
		
			* load coefficients and MRS output generated from matlab
				clear
				insheet using "$mixed_logit/`g'_benchmark.txt"

			* transpose data such that observations become variables
				sxpose, clear force

				rename _var1 coef_route_saf_mode
				rename _var2 coef_first_co
				rename _var3 coef_route_time_calc
				rename _var4 coef_m_route_cost
				rename _var5 mrs_sq_`g'
				rename _var6 mrs_st_`g'
				rename _var7 mrs_sc_`g'
				
				destring *, replace
				gen mixl_studentid = _n
				
				gen ex_util = 0
				
				keep mixl_studentid mrs* // mixl_studentid

					
*			tostring mixl_studentid, replace
				
				tempfile `g'_mrs
				save ``g'_mrs'
}

	* Merge all information
		use `all_mrs', clear
		merge 1:1 mixl_studentid using `female_mrs', gen(m_fem)
		merge 1:1 mixl_studentid using `male_mrs'

	* Density graphs
	* All graphs
	_pctile mrs_sq_all, percentiles(2.5 97.5)
	kdensity mrs_sq_all if mrs_sq_all >= r(r1) & mrs_sq_all <= r(r2), lcolor(gs6) lwidth(thick) title("") xtitle("") ytitle("Density", margin(l+0 r+4 b+2 t-1)) ylabel(,format(%9.1fc) grid angle(horizontal)) xlab(,nogrid) legend(off) graphregion(color(white)) bgcolor(white) note("")
	graph save "${output}/figures/mrs_sq_all", replace
	
	_pctile mrs_st_all, percentiles(2.5 97.5)
	kdensity mrs_st_all if mrs_st_all >= r(r1) & mrs_st_all <= r(r2), lcolor(gs6) lwidth(thick) title("") xtitle("") ytitle("Density", margin(l+0 r+4 b+2 t-1))  ylabel(,format(%9.1fc) grid angle(horizontal)) xlab(,nogrid)  legend(off) graphregion(color(white)) bgcolor(white) note ("")
	graph save "${output}/figures/mrs_st_all", replace
	
	_pctile mrs_sc_all, percentiles(2.5 97.5)
	kdensity mrs_sc_all if mrs_sc_all >= r(r1) & mrs_sc_all <= r(r2), lcolor(gs6) lwidth(thick) title("") xtitle("") ytitle("Density", margin(l+0 r+4 b+2 t-1))  ylabel(,format(%9.1fc) grid angle(horizontal)) xlab(,nogrid)  legend(off) graphregion(color(white)) bgcolor(white) note ("")
	graph save "${output}/figures/mrs_sc_all", replace
	
	* Female and male graphs
	
	* drop 2.5% and 97.5% 
	_pctile mrs_sq_female, percentiles(2.5 97.5)
	local f1 = r(r1)
	local f2 = r(r2)
	_pctile mrs_sq_male, percentiles(2.5 97.5)
	local m1 = r(r1)
	local m2 = r(r2)
	twoway (kdensity mrs_sq_female if mrs_sq_female >= `f1' & mrs_sq_female <= `f2', lcolor("204 51 51") lwidth(medthick)) (kdensity mrs_sq_male if mrs_sq_male >= `m1' & mrs_sq_male <= `m2', lcolor("51 65 255") lpattern(dash) lwidth(medthick)), legend(off) xtitle("") ytitle("") ylabel(0(0.35)1.4,format(%9.1fc) grid angle(horizontal)) title("") xlab(,nogrid) graphregion(color(white)) bgcolor(white) note("") graphregion(color(white)) bgcolor(white) 
	graph save "${output}/figures/mrs_sq_dfem", replace
	
	_pctile mrs_st_female, percentiles(2.5 97.5)
	local f1 = r(r1)
	local f2 = r(r2)
	_pctile mrs_st_male, percentiles(2.5 97.5)
	local m1 = r(r1)
	local m2 = r(r2)
	twoway (kdensity mrs_st_female if mrs_st_female >= `f1' & mrs_st_female <= `f2', lcolor("204 51 51") lwidth(medthick)) (kdensity mrs_st_male if mrs_st_male >= `m1' & mrs_st_male <= `m2', lcolor("51 65 255") lpattern(dash) lwidth(medthick)), title("") legend(off) xtitle("") ytitle("") ylabel(,format(%9.1fc) grid angle(horizontal)) title("") xlab(,nogrid) graphregion(color(white)) bgcolor(white) note("") 
	graph save "${output}/figures/mrs_st_dfem", replace
	
	_pctile mrs_sc_female, percentiles(2.5 97.5)
	local f1 = r(r1)
	local f2 = r(r2)
	_pctile mrs_sc_male, percentiles(2.5 97.5)
	local m1 = r(r1)
	local m2 = r(r2)
	twoway (kdensity mrs_sc_female if mrs_sc_female >= `f1' & mrs_sc_female <= `f2', lcolor("204 51 51") lwidth(medthick)) (kdensity mrs_sc_male if mrs_sc_male >= `m1' & mrs_sc_male <= `m2', lcolor("51 65 255") lpattern(dash) lwidth(medthick)), title("") legend(off) xtitle("") ytitle("") ylabel(0(2.5)10,format(%9.1fc) grid angle(horizontal)) title("") xlab(,nogrid) graphregion(color(white)) bgcolor(white) note("")
	graph save "${output}/figures/mrs_sc_dfem", replace
	
	* Graph combine
	twoway (kdensity mrs_sq_all, legend(label(1 "Full sample")) lcolor(gs6) lwidth(thick)) (kdensity mrs_sq_female, legend(label(2 "Female")) lcolor("204 51 51")) (kdensity mrs_sq_male, legend(label(3 "Male")) lcolor("51 65 255") lpattern(dash)),  legend(size(small) cols(3) colgap(6))
	graph save "${output}/figures/mrs_all_dfem", replace
	
	graph combine "${output}/figures/mrs_sq_all" "${output}/figures/mrs_sq_dfem" , title("MRS(Safety, Score)", position(11) margin(l+6 r+0 b+2 t-1) size(small) color(black)) graphregion(color(white)) name(mrs_sq, replace)
	
	graph combine "${output}/figures/mrs_st_all" "${output}/figures/mrs_st_dfem" , title("MRS(Safety, Time)", position(11) margin(l+6 r+0 b+2 t-1) size(small) color(black)) graphregion(color(white)) name(mrs_st, replace)
	
	graph combine "${output}/figures/mrs_sc_all" "${output}/figures/mrs_sc_dfem" , title("MRS(Safety, Cost)", position(11) margin(l+6 r+0 b+2 t-1) size(small) color(black)) graphregion(color(white)) name(mrs_sc, replace)
	
	grc1leg2 mrs_sq mrs_st mrs_sc "${output}/figures/mrs_all_dfem", col(1) graphregion(color(white)) legendfrom("${output}/figures/mrs_all_dfem") hidelegendfrom 
	graph export "${output}/figures/mrs.png", replace width(1400) height(1300)

	putpdf begin, margin(left,0) margin(right,0) margin(top,0) margin(bottom,0) 
	putpdf paragraph, halign(center)
	putpdf image "${output}/figures/mrs.png", linebreak width(10) height(8)
	putpdf save "${output}/figures/mrs.pdf", replace
			