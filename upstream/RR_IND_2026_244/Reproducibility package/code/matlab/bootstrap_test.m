clear all;
close all;

s = 100 % number of simulations

% example: sample2/sample0_100_1 or sample`n'/sample`male'_`l'_`s'
% also loop with diff `reg'

% % % % FEMALE code
% % % % % 
for numsim = 1:s
    disp(strcat('numsim =', num2str(numsim)));
    XMAT=load(strcat('data/mixed_logit/bootstrap/data_fem_b',num2str(numsim),'.csv')); 
    NP = max(XMAT(:,1));
    NCS = NP;
    NROWS = size(XMAT, 1);
    run("mixed_logit_fem_bs.m");
end


% % MALE code
 for numsim = 1:s
     disp(strcat('numsim =', num2str(numsim)));
     XMAT=load(strcat('data/mixed_logit/bootstrap/data_male_b',num2str(numsim),'.csv')); 
     NP = max(XMAT(:,1));
     NCS = NP;
     NROWS = size(XMAT, 1);
     run("mixed_logit_male_bs.m");
 end

% % ALL code
% for numsim = 1:s
%     disp(strcat('numsim =', num2str(numsim)));
%     XMAT=load(strcat('data/mixed_logit/bootstrap/data_all_b',num2str(numsim),'.csv')); 
%     NP = max(XMAT(:,1));
%     NCS = NP;
%     NROWS = size(XMAT, 1);
%     run("mixed_logit_all_bs.m");
% end



