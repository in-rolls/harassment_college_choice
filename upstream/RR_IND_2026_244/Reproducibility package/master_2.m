clear all;
close all;

% Set the main path
safetyfirst = "D:/wb617321/reproducibilitypackage_ar";
cd(safetyfirst);

% Add all subdirectories to the MATLAB path
addpath(genpath('D:/wb617321/reproducibilitypackage_ar/data'));
addpath(genpath('D:/wb617321/reproducibilitypackage_ar/code/matlab'))

% Table 4: Benchmark table

    % Females
    run('mixed_logit_fem_benchmark.m') 
    run('mixed_logit_fem_benchmark_ses_fixed.m')

    % Males  
	run('mixed_logit_male_benchmark.m')
	run('mixed_logit_male_benchmark_ses_fixed.m')

% Bootstrap
   
    run('bootstrap_test.m')

% Table 5: Robust major

    % Females
    run('mixed_logit_fem_robust_major.m')
    run('mixed_logit_fem_robust_major_ses_fixed.m')

    % Males  
    run('mixed_logit_male_robust_major.m')
    run('mixed_logit_male_robust_major_ses_fixed.m')

% Table 6: Limiting sample to the eight ever-chosen colleges

    % Females
    run('mixed_logit_fem_asc.m')

    % Males  
    run('mixed_logit_male_asc.m')

% Figure 9: MRS from Monte Carlo Simulation
   
   run('mc_simulation_test.m')


% Appendix

% Figure A13: Alternative measures of route safety

    % Arrival rate

	    % Female	
	    run('mixed_logit_fem_robust_arrival_rate.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_arrival_rate.m')

    % Mode usage

	    % Female	
	    run('mixed_logit_fem_robust_usage6.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_usage6.m')

    % Minimum Safety 

	    % Female	
	    run('mixed_logit_fem_robust_psm_min.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_psm_min.m')

    % Modal safety

	    % Female	
	    run('mixed_logit_fem_robust_psm_modal.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_psm_modal.m')

    % Light 

	    % Female	
	    run('mixed_logit_fem_robust_light.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_light.m')

    % Openess

	    % Female	
	    run('mixed_logit_fem_robust_open.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_open.m')

    % Visibility

	    % Female	
	    run('mixed_logit_fem_robust_visibility.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_visibility.m')

    % Crowd

	    % Female	
	    run('mixed_logit_fem_robust_crowd.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_crowd.m')

    % Security

	    % Female	
	    run('mixed_logit_fem_robust_security.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_security.m')

    % Walk Path

	    % Female	
	    run('mixed_logit_fem_robust_path.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_path.m')

    % Public transport

	    % Female	
	    run('mixed_logit_fem_robust_excl_transport.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_excl_transport.m')

    % Gender Usage

	    % Female	
	    run('mixed_logit_fem_robust_gender_usa.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_gender_usa.m') 

    % Feeling

	    % Female	
	    run('mixed_logit_fem_robust_excl_feeling.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_excl_feeling.m')


% Table B8: Mixed Logit Estimates for Total Sample of Students

% Benchmark 

    % All
    run('mixed_logit_all_benchmark.m')
    run('mixed_logit_all_benchmark_ses_fixed.m') 

% Robust major

    % All
    run('mixed_logit_all_robust_major.m')
    run('mixed_logit_all_robust_major_ses_fixed.m') 


% Table B10: Alternative Distributional Assumptions 

    % All triangular

    	% Females
        run('mixed_logit_fem_triangular.m')

    	% Males  
	    run('mixed_logit_male_triangular.m')

    % All restricted triangular

    	% Females
        run('mixed_logit_fem_rest_triangular.m')

    	% Males  
	    run('mixed_logit_male_rest_triangular.m')
	
    % All normal

    	% Females
        run('mixed_logit_fem_normal.m')

    	% Males  
	run('mixed_logit_male_normal.m')

    % All lognormal

    	% Females
        run('mixed_logit_fem_lognormal.m')

    	% Males  
	    run('mixed_logit_male_lognormal.m')

% Table B11: Limiting sample to students enrolled in co-educational colleges

    % Females
    run('mixed_logit_fem_robust_coed.m')

    % All
    run('mixed_logit_all_robust_coed.m')


% Table B13: Extent of Interpolation in the Safety Surface
 
    % 500m

	    % Female	
	    run('mixed_logit_fem_robust_safety_grid500.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_safety_grid500.m')

    % 1500m

	    % Female	
	    run('mixed_logit_fem_robust_safety_grid1500.m')
		    
	    % Male 
	    run('mixed_logit_male_robust_safety_grid1500.m')        


%%%%%%%%%%%%%%%%%%%% CONTINUE TO MASTER_3.DO IN STATA %%%%%%%%%%%%%%%%%%%%%
