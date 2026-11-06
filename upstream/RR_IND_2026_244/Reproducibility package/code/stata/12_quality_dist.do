/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 19_quality_dist.do

Description: 
This file creates the following figure:
Variation in Quality of the Full Survey Sample Colleges
=========================================================================*/

	* Import excel database, sheet polsc 
	import excel "${data}\raw\RankofColl_col.xlsx", sheet("polsc") firstrow clear

	* Political Science graph
		graph bar cutoff ,  ///
		yscale(range(74 98)) ylabel(74 79 84 89 94 99, angle(0) labcolor(gray) labsize(small)) over(A1, sort(cutoff) label(labsize (small) labcolor(gray))) asyvars showyvars legend(off) ///
		bargap(40) exclude0 ytitle("2015-16 Cutoff %", color(gray)) b1title("College codes", color(gray)) graphregion(color(white)) bgcolor(white) ///
		bar(1,  lcolor("ebg") fcolor("ebg")) bar(2,  lcolor("ebg") fcolor("ebg")) bar(3,  lcolor("ebg") fcolor("ebg")) bar(4, lcolor("magenta") fcolor("magenta")) bar(5, lcolor("51 122 183") fcolor("51 122 183")) bar(6,  lcolor("ebg") fcolor("ebg")) bar(7, lcolor("gold") fcolor("gold")) bar(8,  lcolor("ebg") fcolor("ebg")) bar(9,  lcolor("ebg") fcolor("ebg")) bar(10,  lcolor("ebg") fcolor("ebg")) bar(11,  lcolor("ebg") fcolor("ebg")) bar(12,  lcolor("ebg") fcolor("ebg")) bar(13,  lcolor("ebg") fcolor("ebg")) bar(14,  lcolor("ebg") fcolor("ebg")) bar(15,  lcolor("ebg") fcolor("ebg")) bar(16,  lcolor("ebg") fcolor("ebg")) bar(17,  lcolor("ebg") fcolor("ebg")) bar(18,  lcolor("ebg") fcolor("ebg")) bar(19, lcolor("ebg") fcolor("ebg")) bar(20,  lcolor("midgreen") fcolor("midgreen")) bar(21,  lcolor("ebg") fcolor("ebg")) bar(22,  lcolor("ebg") fcolor("ebg")) bar(23,  lcolor("ebg") fcolor("ebg")) bar(24,  lcolor("ebg") fcolor("ebg")) bar(25,  lcolor("ebg") fcolor("ebg")) bar(26,  lcolor("ebg") fcolor("ebg")) bar(27, lcolor("ebg") fcolor("ebg")) bar(28, lcolor("ebg") fcolor("ebg")) bar(29, lcolor("49 176 213") fcolor("49 176 213")) bar(30,  lcolor("ebg") fcolor("ebg")) bar(31,  lcolor("ebg") fcolor("ebg")) bar(32, lcolor("ebg") fcolor("ebg")) bar(33, lcolor("ebg") fcolor("ebg")) bar(34, lcolor("gray") fcolor("gray")) bar(35, lcolor("orange") fcolor("orange")) bar(36, lcolor("red") fcolor("red")) bar(37, lcolor("ebg") fcolor("ebg")) bar(38, lcolor("ebg") fcolor("ebg")) bar(39,  lcolor("ebg") fcolor("ebg")) bar(40,  lcolor("ebg") fcolor("ebg")) bar(41,  lcolor("ebg") fcolor("ebg")) bar(42, lcolor("ebg") fcolor("ebg")) bar(43,  lcolor("ebg") fcolor("ebg")) bar(44, lcolor("ebg") fcolor("ebg")) xsize(8)
		graph export "${output}/figures/figure_3a.pdf", replace
	

	* Import excel database, sheet hist
	import excel "${data}\raw\RankofColl_col.xlsx", sheet("hist") firstrow clear

	*- History graph
		graph bar cutoff ,  ///
		yscale(range(74 98)) ylabel(74 79 84 89 94 99, angle(0) labcolor(gray) labsize(small)) over(A1, sort(cutoff) label(labsize (small) labcolor(gray))) asyvars showyvars legend(off) ///
		bargap(40) exclude0 ytitle("2015-16 Cutoff %", color(gray)) b1title("College codes", color(gray)) graphregion(color(white)) bgcolor(white) ///
		bar(1,  lcolor("ebg") fcolor("ebg")) bar(2,  lcolor("ebg") fcolor("ebg")) bar(3,  lcolor("ebg") fcolor("ebg")) bar(4, lcolor("magenta") fcolor("magenta")) bar(5, lcolor("51 122 183") fcolor("51 122 183")) bar(6,  lcolor("ebg") fcolor("ebg")) bar(7, lcolor("gold") fcolor("gold")) bar(8,  lcolor("ebg") fcolor("ebg")) bar(9,  lcolor("ebg") fcolor("ebg")) bar(10,  lcolor("ebg") fcolor("ebg")) bar(11,  lcolor("ebg") fcolor("ebg")) bar(12,  lcolor("ebg") fcolor("ebg")) bar(13,  lcolor("ebg") fcolor("ebg")) bar(14,  lcolor("ebg") fcolor("ebg")) bar(15,  lcolor("ebg") fcolor("ebg")) bar(16,  lcolor("ebg") fcolor("ebg")) bar(17,  lcolor("ebg") fcolor("ebg")) bar(18,  lcolor("ebg") fcolor("ebg")) bar(19, lcolor("midgreen") fcolor("midgreen")) bar(20,  lcolor("ebg") fcolor("ebg")) bar(21,  lcolor("ebg") fcolor("ebg")) bar(22,  lcolor("ebg") fcolor("ebg")) bar(23,  lcolor("ebg") fcolor("ebg")) bar(24,  lcolor("ebg") fcolor("ebg")) bar(25,  lcolor("ebg") fcolor("ebg")) bar(26,  lcolor("49 176 213") fcolor("49 176 213")) bar(27, lcolor("ebg") fcolor("ebg")) bar(28, lcolor("ebg") fcolor("ebg")) bar(29,  lcolor("ebg") fcolor("ebg")) bar(30,  lcolor("gray") fcolor("gray")) bar(31, lcolor("orange") fcolor("orange")) bar(32, lcolor("ebg") fcolor("ebg")) bar(33, lcolor("ebg") fcolor("ebg")) bar(34,  lcolor("ebg") fcolor("ebg")) bar(35, lcolor("ebg") fcolor("ebg")) bar(36, lcolor("ebg") fcolor("ebg")) bar(37, lcolor("ebg") fcolor("ebg")) bar(38, lcolor("ebg") fcolor("ebg")) bar(39,  lcolor("ebg") fcolor("ebg"))  xsize(8)
		graph export "${output}/figures/figure_3b.pdf", replace

 
