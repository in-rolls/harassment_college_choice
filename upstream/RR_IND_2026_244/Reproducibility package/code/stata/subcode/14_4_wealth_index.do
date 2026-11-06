/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 14_4_wealth_index.do

* created ses index for studentd
* called in alldata_prep
=========================================================================*/


forval i = 1/3{
	replace B9_c_`i' = lower(B9_c_`i')
	replace B9_c_`i' = trim(B9_c_`i')
}

* import excel file with B9_c cleaned
	do "${stata}/subcode/14_4_1_B9_c_clean.do"

	tempfile B9_c
	save `B9_c'

	clear
	import excel using "${data}/raw/car_price.xlsx", first
	sort B9_c B9_c_price
	by B9_c: replace B9_c_price = B9_c_price[1]
	duplicates drop
	rename B9_c B9_c_1 
	rename B9_c_price B9_c1_price
	tempfile B9_c1
	save `B9_c1'
	
	rename B9_c_1 B9_c_2
	rename B9_c1_price B9_c2_price
	tempfile B9_c2	
	save `B9_c2'

	rename B9_c_2 B9_c_3
	rename B9_c2_price B9_c3_price
	tempfile B9_c3
	save `B9_c3'

	use `B9_c', clear	
	merge m:1 B9_c_1 using `B9_c1', nogen keep(1 3)
	merge m:1 B9_c_2 using `B9_c2', nogen keep(1 3)
	merge m:1 B9_c_3 using `B9_c3', nogen keep(1 3)

	egen B9_c_price = rowmax( B9_c1_price B9_c2_price B9_c3_price)

* SES index
* dummy for owned house
	gen d_ownh = 0 if A10_b!=""
	replace d_ownh = 1 if A10_b=="1"

* dummy for house (vs flat)
	gen d_house = 0 if A10_c != ""	
	replace d_house = 1 if A10_c == "2"	

	replace A15 = . if A15==99

* atleast a laptop or comp of own
	gen d_atcl = 0 if A16!=.
	replace d_atcl = 1 if A16!=1
	lab var d_atcl "dummy = 1 if student has own lap &/or comp"

* if mode includes car then do you have a driver
	gen d_mode_car = 0
	forval i = 1/4{
		replace d_mode_car = 1 if orig_B1a_m_`i'=="2 Car"
	}

	gen d_driver = 0 if d_mode_car!=0
	replace d_driver = 1 if d_mode_car==1 & B3==2

* number of cars
destring B9_a, replace
// assume missings = 0
replace B9_a = 0 if B9_a==.


* access to cars
replace B9_b = "" if B9_b=="."
destring B9_b, replace
// no access if no car listed in prev question
replace B9_b = 0 if B9_a==0

* car type
	forval i = 1/3{
		replace B9_c_`i' = lower(B9_c_`i')
		replace B9_c_`i' = trim(B9_c_`i')
	}

* number of scooters
* B10
replace B10="0" if B10=="."
destring B10, replace
replace B10 = 0 if B10==.

* number of motorcycles
* B11
replace B11=0 if B11==.

* B12 - money spent per month excluding travel
* B13 - money spent on travel

* C3 - type of school
gen d_pvtsch = 0 if C3!=.
replace d_pvtsch = 1 if C3==1|C3==2|C3==3

tostring D4, replace
tostring D2, replace

* D6
	tempfile wealth_temp
	save `wealth_temp'

	codebook studentid if d_delhires==1

	use "${data}/coded/alldata_cleaned.dta", clear
	keep studentid D1 D2 D3* D4 D5* D6 D7 D8 D9 E1 E2 E3 F1 F2 F3* F4 ///
		F5 F6 F7 F8 F9 G1 G2 G3 G4
		
	duplicates drop studentid, force

	merge 1:m studentid using `wealth_temp', nogen

	codebook studentid if d_delhires==1

	* parents education
	gen D8_yrs=.
	replace	D8_yrs=	1	if	D8==	"1"
	replace	D8_yrs=	2	if	D8==	"2"
	replace	D8_yrs=	2	if	D8==	"3"
	replace	D8_yrs=	3	if	D8==	"4"
	replace	D8_yrs=	4	if	D8==	"5"
	replace	D8_yrs=	5	if	D8==	"6"
	replace	D8_yrs=	6	if	D8==	"7"
	replace	D8_yrs=	7	if	D8==	"8"
	replace	D8_yrs=	8	if	D8==	"9"
	replace	D8_yrs=	9	if	D8==	"10"
	replace	D8_yrs=	10	if	D8==	"11"
	replace	D8_yrs=	11	if	D8==	"12"
	replace	D8_yrs=	12	if	D8==	"13"
	replace	D8_yrs=	13	if	D8==	"14"
	replace	D8_yrs=	14	if	D8==	"15"
	replace	D8_yrs=	15	if	D8==	"16"
	replace	D8_yrs=	17	if	D8==	"17"
	replace	D8_yrs=	19	if	D8==	"18"
	replace	D8_yrs=	0	if	D8==	"19"

	gen D9_yrs=.
	replace	D9_yrs=	1	if	D9==	"1"
	replace	D9_yrs=	2	if	D9==	"2"
	replace	D9_yrs=	2	if	D9==	"3"
	replace	D9_yrs=	3	if	D9==	"4"
	replace	D9_yrs=	4	if	D9==	"5"
	replace	D9_yrs=	5	if	D9==	"6"
	replace	D9_yrs=	6	if	D9==	"7"
	replace	D9_yrs=	7	if	D9==	"8"
	replace	D9_yrs=	8	if	D9==	"9"
	replace	D9_yrs=	9	if	D9==	"10"
	replace	D9_yrs=	10	if	D9==	"11"
	replace	D9_yrs=	11	if	D9==	"12"
	replace	D9_yrs=	12	if	D9==	"13"
	replace	D9_yrs=	13	if	D9==	"14"
	replace	D9_yrs=	14	if	D9==	"15"
	replace	D9_yrs=	15	if	D9==	"16"
	replace	D9_yrs=	17	if	D9==	"17"
	replace	D9_yrs=	19	if	D9==	"18"
	replace	D9_yrs=	0	if	D9==	"19"


preserve
	replace B9_c_price = 0 if B9_c_price==. & d_car!=.
	duplicates drop studentid, force
	pca d_ownh d_atcl B9_a B10 B12 d_pvtsch D8_yrs D9_yrs B9_c_price 
	predict w_pca

	mdesc d_ownh d_atcl B9_a B10 B12 d_pvtsch D8_yrs D9_yrs d_bus d_car B9_c_price

	local varlist d_ownh d_atcl B9_a B9_b B10 B11 B12 d_pvtsch D8_yrs D9_yrs d_bus d_car d_house 
	foreach var of local varlist{
		corr w_pca `var' 
	}

	*create continuous variable of wealth rank
	sort w_pca
	bys w_pca: gen newid = 1 if _n==1
	gen tpca = sum(newid) if w_pca!=.
	egen num_ranks = max(tpca)

	gen ses_ind = tpca/num_ranks

	keep studentid ses_ind D8_yrs D9_yrs d_pvtsch B9_a B10 B12 B9_c_price
	lab var ses_ind "SES index - 0 to 1, higher=richer"
	
	save "${data}/coded/wealth_index.dta", replace

restore
