/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 3_safetipin_coding.do

loads the NCR audits data from SafetiPin
creates the indices using pca - benchmark and robustness
calculates summary stats on auditors
=========================================================================*/

	clear 
	cd "$safetyfirst"

	use "${data}/raw/SafetiPin_NCR_audits", replace

	* Rename variable
		rename GENDER_USA gender_usa

	* Average safety measures to comopare to the pca
		gen avg_safday = (open +visible +crowd +security +path +transport +gender_usa +feeling)/8
		gen avg_safnight = (light +open +visible +crowd +security +path +transport +gender_usa +feeling)/9
		gen avg_nofeel = (light +open +visible +crowd +security +path +transport +gender_usa)/8

	* Pca to get safety score
		pca light open visible crowd security path transport gender_usa feeling
		predict pca_saf

		corr pca_saf avg_* // = 0.95
		corr pca_saf light open visible crowd security path transport gender_usa feeling
		corr pca_saf feeling 
		corr pca_saf gender_usa
		corr pca_saf light
		corr pca_saf open
		corr pca_saf visible
		corr pca_saf crowd
		corr pca_saf security
		corr pca_saf path
		corr pca_saf transport

	* Rescaling pca_saf to make it vary between 0 and 3
	* Lower values bad and higher values good
		su pca_saf
		gen pca_safresc = (pca_saf-`r(min)')*3/(`r(max)'-`r(min)')
		su pca_safresc

	* 1 * no feeling
		pca light open visible crowd security path transport gender_usa
		predict feeling_excl_pca

		corr feeling_excl_pca avg_* 
		corr feeling_excl_pca light open visible crowd security path transport gender_usa feeling

	* 2 * no gender_usa
		pca light open visible crowd security path transport feeling
		predict gender_excl_pca

		corr gender_excl_pca avg_* 
		corr gender_excl_pca light open visible crowd security path transport gender_usa feeling

	* 3 * no light
		pca open visible crowd security path transport feeling gender_usa
		predict light_excl_pca

		corr light_excl_pca avg_* 
		corr light_excl_pca light open visible crowd security path transport gender_usa feeling

	* 4 * no security
		pca open visible crowd path transport feeling gender_usa light
		predict sec_excl_pca

		corr sec_excl_pca avg_* 
		corr sec_excl_pca light open visible crowd security path transport gender_usa feeling

	* 5 * no transport
		pca open visible crowd security path feeling gender_usa light
		predict trans_excl_pca

		corr trans_excl_pca avg_* 
		corr trans_excl_pca light open visible crowd security path transport gender_usa feeling

	* 6 * no path
		pca open visible crowd security transport feeling gender_usa light
		predict path_excl_pca

		corr path_excl_pca avg_* 
		corr path_excl_pca light open visible crowd security path transport gender_usa feeling

	* 7 * no visible
		pca open crowd security path transport feeling gender_usa light
		predict visible_excl_pca

		corr visible_excl_pca avg_* 
		corr visible_excl_pca light open visible crowd security path transport gender_usa feeling

	* 8 * no open
		pca visible crowd security path transport feeling gender_usa light
		predict open_excl_pca

		corr open_excl_pca avg_* 
		corr open_excl_pca light open visible crowd security path transport gender_usa feeling

	* 9 * no crowd
		pca visible security path transport feeling gender_usa light open
		predict crowd_excl_pca

		corr crowd_excl_pca avg_* 
		corr crowd_excl_pca light open visible crowd security path transport gender_usa feeling

	save "${data}/coded/SafetiPin_NCR_audits_cleaned.dta", replace

* export to dbf (dbase III) using stat transfer and take to arcgis
* In arcgis
* geocode
* create smooth surface using IDW (spatial analyst)
* convert raster to polygon
