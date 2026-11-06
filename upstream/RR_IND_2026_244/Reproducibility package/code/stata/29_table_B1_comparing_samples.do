/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 36_table_A1_comparing_samples.do

Description: 
This dofile creates the table:
Comparison of Student Characteristics
=========================================================================*/

	* Import database
	use "${data}/raw/comparing_samples_updated.dta", clear

*----------------------- Delhi residents by sex and data -----------------------

count if data=="fs" & d_fem==1
matrix a = r(N)

count if data=="ss" & d_fem==1
matrix a = a,r(N)

count if data=="admin" & d_fem==1
matrix a = a,r(N)

count if data=="fs" & d_fem==0
matrix a = a,r(N)

count if data=="ss" & d_fem==0
matrix a = a,r(N)

count if data=="admin" & d_fem==0
matrix a = a,r(N)

matrix rownames a = "Delhi residents"
matrix colnames a = "Full Survey" "Short Survey" "Admin Data" "Full Survey" "Short Survey" "Admin Data"

*---------------------------- Proportion of surveyed ---------------------------

matrix b = (0.74, 0.82, 0.80, 0.67, 0.62, 0.68)
matrix rownames b = "Proportion of surveyed"
matrix colnames b = "Full Survey" "Short Survey" "Admin Data" "Full Survey" "Short Survey" "Admin Data"

*-------------------------------- Social category ------------------------------

* General category
ttest d_A6_1 if d_fem==1, by(d_ss_fs)
matrix c1 = (r(mu_2),r(mu_1))\(.,r(t))

ttest d_A6_1 if d_fem==1, by(d_admin_fs)
matrix c1 = c1,(r(mu_1)\r(t))

ttest d_A6_1 if d_fem==0, by(d_ss_fs)
matrix c1 = c1,(r(mu_2)\.),(r(mu_1)\r(t))

ttest d_A6_1 if d_fem==0, by(d_admin_fs)
matrix c1 = c1,(r(mu_1)\r(t))


* SC category
ttest d_A6_2 if d_fem==1, by(d_ss_fs)
matrix c2 = (r(mu_2),r(mu_1))\(.,r(t))

ttest d_A6_2 if d_fem==1, by(d_admin_fs)
matrix c2 = c2,(r(mu_1)\r(t))

ttest d_A6_2 if d_fem==0, by(d_ss_fs)
matrix c2 = c2,(r(mu_2)\.),(r(mu_1)\r(t))

ttest d_A6_2 if d_fem==0, by(d_admin_fs)
matrix c2 = c2,(r(mu_1)\r(t))


* ST category
ttest d_A6_3 if d_fem==1, by(d_ss_fs)
matrix c3 = (r(mu_2),r(mu_1))\(.,r(t))

ttest d_A6_3 if d_fem==1, by(d_admin_fs)
matrix c3 = c3,(r(mu_1)\r(t))

ttest d_A6_3 if d_fem==0, by(d_ss_fs)
matrix c3 = c3,(r(mu_2)\.),(r(mu_1)\r(t))

ttest d_A6_3 if d_fem==0, by(d_admin_fs)
matrix c3 = c3,(r(mu_1)\r(t))



* OBC category
ttest d_A6_4 if d_fem==1, by(d_ss_fs)
matrix c4 = (r(mu_2),r(mu_1))\(.,r(t))

ttest d_A6_4 if d_fem==1, by(d_admin_fs)
matrix c4 = c4,(r(mu_1)\r(t))

ttest d_A6_4 if d_fem==0, by(d_ss_fs)
matrix c4 = c4,(r(mu_2)\.),(r(mu_1)\r(t))

ttest d_A6_4 if d_fem==0, by(d_admin_fs)
matrix c4 = c4,(r(mu_1)\r(t))

* Combining all social categories matrices together
matrix c = c1\c2\c3\c4

matrix rownames c = "General" "\vspace{0.1mm}" "SC" "\vspace{0.1mm}" "ST" "\vspace{0.1mm}" "OBC" "\vspace{0.1mm}"
matrix colnames c = "Full Survey" "Short Survey" "Admin Data" "Full Survey" "Short Survey" "Admin Data"


*-------------------------- High school exam score (%) -------------------------

ttest C5 if d_fem==1, by(d_ss_fs)
matrix d = (r(mu_2)\.),(r(mu_1)\r(t))

matrix d = d,(.\.)

ttest C5 if d_fem==0, by(d_ss_fs)
matrix d = d,((r(mu_2)\.),(r(mu_1)\r(t)))

matrix d = d,(.\.)

matrix rownames d = "High school exam score (\%)" "\vspace{0.1mm}"
matrix colnames d = "Full Survey" "Short Survey" "Admin Data" "Full Survey" "Short Survey" "Admin Data"


*-------------------------- Distance to college (kms.) -------------------------

ttest rt2coll if d_fem==1, by(d_ss_fs)
matrix e = (r(mu_2)\.),(r(mu_1)\r(t))

ttest rt2coll if d_fem==1, by(d_admin_fs)
matrix e = e,(r(mu_1)\r(t))

ttest rt2coll if d_fem==0, by(d_ss_fs)
matrix e = e,((r(mu_2)\.),(r(mu_1)\r(t)))

ttest rt2coll if d_fem==0, by(d_admin_fs)
matrix e = e,(r(mu_1)\r(t))

matrix rownames e = "Distance to college (kms.)" "\vspace{0.1mm}"
matrix colnames e = "Full Survey" "Short Survey" "Admin Data" "Full Survey" "Short Survey" "Admin Data"



*--------------------------- Distance to center (kms.) -------------------------

ttest rt2centre if d_fem==1, by(d_ss_fs)
matrix f = (r(mu_2)\.),(r(mu_1)\r(t))

ttest rt2centre if d_fem==1, by(d_admin_fs)
matrix f = f,(r(mu_1)\r(t))

ttest rt2centre if d_fem==0, by(d_ss_fs)
matrix f = f,((r(mu_2)\.),(r(mu_1)\r(t)))

ttest rt2centre if d_fem==0, by(d_admin_fs)
matrix f = f,(r(mu_1)\r(t))

matrix rownames f = "Distance to center (kms.)" "\vspace{0.1mm}"
matrix colnames f = "Full Survey" "Short Survey" "Admin Data" "Full Survey" "Short Survey" "Admin Data"



*------------ Combining all matrices and exporting the resulting table ---------

matrix table_1 = c\d\e\f

* 1
esttab matrix(a, fmt(%10.0fc)) using "${output}/tables/table_B1_updated.tex", ///
       nomtitle noeqlines nomtitles nonumbers nodepvars ///
       title("Comparison of Student Characteristics") ///
	   replace fragment ///
	   prehead("\begin{tabular}{lcccccc} \hline \hline" ///
				"Data & \multicolumn{3}{c}{Female} & \multicolumn{3}{c}{Male} \\ \cmidrule(lr){2-4} \cmidrule(lr){5-7}") 

* 2
esttab matrix(b, fmt(2)) using "${output}/tables/table_B1_updated.tex", ///
       nomtitle nolines nomtitles nonumbers nodepvars collabels(,none) ///
	   append fragment

* 3
esttab matrix(table_1, fmt(2)) using "${output}/tables/table_B1_updated.tex", ///
	   append fragment ///
        noobs nonumbers nolines nomtitles collabels(,none) ///
		posthead("\\ \textit{Social Category} & & & & & & \\") ///
		postfoot("\hline \end{tabular}")
