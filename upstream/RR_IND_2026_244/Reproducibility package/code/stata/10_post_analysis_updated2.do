/*=========================================================================
Project: Safety first: perceived risk of street harrrassment and educational choices of women
Author: Girija Borker
---------------------------------------------------------------------------
Do file: 17_post_analysis_updated2.do

Description:
post mixed logit analysis

This includes the following:
* Distribution regressions: benchmark conditional_logit normal lognormal triangular rest_triangular robust_major

* Safety alternatives regressions: robust_gender_usa robust_excl_feeling robust_psm_min robust_open robust_path robust_excl_transport robust_psm_modal robust_usage6 robust_grid500 robust_light robust_visibility robust_crowd robust_security robust_grid1500 robust_grid2500
=========================================================================*/

	clear all
	set more off

	* master directory
	cd "$safetyfirst"
	
******************
* Distribution regressions- no controls	

* triangular normal rest_triangular lognormal
******************

	local genderlist female male 
	local reglist lognormal

	
foreach g of local genderlist{
		foreach reg of local reglist{	
			
				
				* insheet then output from matlab - the mean coefficients and mrs
					insheet using "$mixed_logit/coefficients/estimates_`g'_`reg'.csv", clear
					
						* calculate the mean of the lognormal coefficient
						* right now we have coeff = exp(beta)
						* where beta~N(b, w^2) and b, w are estimated
							
							gen coeff = exp(beta+((w^2)*(1/2))) // here beta refers to the coeff that is ln distributed 
							*** this is to be reported in final table
						
						* since negative of trip cost and time enter the model, we multiple those coefficients  by -1
							gen neg_coeff = coeff*-1
							replace coeff = neg_coeff if _n==3 | _n==4
							
							drop neg_coeff
						
						* se of coeff
							gen coeff_se = sqrt(exp(2*beta+w^2)*(exp(w^2)-1))
						
						* confidence interval of the MRS for mean MRS (mean of lognormal variable)
						* Cox method as outlined in Olsson (2005)

							gen var_normal_mrs_sq = (w[1])^2 + (w[2])^2
							gen var_normal_mrs_st = (w[1])^2 + (w[3])^2
							gen var_normal_mrs_sc = (w[1])^2 + (w[4])^2
							
							* mean mrs
								gen mean_normal_mrs_sq = beta[1]-beta[2]
								gen mean_normal_mrs_st = beta[1]-beta[3]
								gen mean_normal_mrs_sc = beta[1]-beta[4]
							
							* median
								replace mrs_sq = exp(mean_normal_mrs_sq) if _n==2
								replace mrs_st = exp(mean_normal_mrs_st) if _n==2
								replace mrs_sc = exp(mean_normal_mrs_sc) if _n==2
							
							* mean mrs
								gen mean_mrs_sq = exp((mean_normal_mrs_sq) + ((var_normal_mrs_sq)*(1/2))) 
								gen mean_mrs_st = exp((mean_normal_mrs_st) + ((var_normal_mrs_st)*(1/2))) 
								gen mean_mrs_sc = exp((mean_normal_mrs_sc) + ((var_normal_mrs_sc)*(1/2))) 
								
								replace mrs_sq = mean_mrs_sq if _n==1
								replace mrs_st = mean_mrs_st if _n==1
								replace mrs_sc = mean_mrs_sc if _n==1
								
							* lower bound
								replace mrs_sq = exp(mean_normal_mrs_sq+(var_normal_mrs_sq)*(1/2) - 1.96* sqrt((var_normal_mrs_sq/sample_details[1]) +(var_normal_mrs_sq^2/(2*(sample_details[1]-1))))) if _n==3
								replace mrs_st = exp(mean_normal_mrs_st+(var_normal_mrs_st)*(1/2) - 1.96* sqrt((var_normal_mrs_st/sample_details[1]) +(var_normal_mrs_st^2/(2*(sample_details[1]-1))))) if _n==3
								replace mrs_sc = exp(mean_normal_mrs_sc+(var_normal_mrs_sc)*(1/2) - 1.96* sqrt((var_normal_mrs_sc/sample_details[1]) +(var_normal_mrs_sc^2/(2*(sample_details[1]-1))))) if _n==3
								
							* upper bound
								replace mrs_sq = exp(mean_normal_mrs_sq+(var_normal_mrs_sq)*(1/2) + 1.96* sqrt((var_normal_mrs_sq/sample_details[1]) +(var_normal_mrs_sq^2/(2*(sample_details[1]-1))))) if _n==4
								replace mrs_st = exp(mean_normal_mrs_st+(var_normal_mrs_st)*(1/2) + 1.96* sqrt((var_normal_mrs_st/sample_details[1]) +(var_normal_mrs_st^2/(2*(sample_details[1]-1))))) if _n==4
								replace mrs_sc = exp(mean_normal_mrs_sc+(var_normal_mrs_sc)*(1/2) + 1.96* sqrt((var_normal_mrs_sc/sample_details[1]) +(var_normal_mrs_sc^2/(2*(sample_details[1]-1))))) if _n==4
								
							* multiply by -1 for mrs(sq) because mrs is -coeff1/coeff2
							* mrs_sc. mrs_st were calculated for neg values, so we dont need to multiply by -1
								replace mrs_sq = -1 * mrs_sq
								
							* rename variables for table creation
								*rename beta normal_beta
								*rename beta_se normal_beta_se
								*rename coeff beta
								*rename coeff_se beta_se
							
							export delimited using "$mixed_logit/coefficients/estimates_`g'_`reg'_updated.csv", replace
					}
					
}
