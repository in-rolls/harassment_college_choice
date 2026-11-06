clear all;
close all;

s = 100 % number of simulations
l=[100, 500,900,1300,1700,2100]; % sample size for each type of sample 100, 500,900,1300,1700,2100 %100,300, 500,700,900,1100,1300,1500,1700,1900,2100
num_colleges = [2,5,8]; %number of colleges , need to run "2" too 2, 5, 8

% example: sample2/sample0_100_1 or sample`n'/sample`male'_`l'_`s'
% also loop with diff `reg'


% % % % FEMALE code
% % 
for numcolli = 1: length(num_colleges)
    numcoll = num_colleges(numcolli)
    for ssi = 1:length(l)
        ss = l(ssi)
        for numsim = 1:s
            disp(strcat('numsim =', num2str(numsim)));
            XMAT=load(strcat('data/coded/mc_simulation/sample_',num2str(numcoll),'/sample1_',num2str(ss),'_',num2str(numsim),'.csv')); 
            NP = max(XMAT(:,1));
            NCS = NP;
            NROWS = size(XMAT, 1);
            run("mixed_logit_fem_simulation.m");
        end
    end
end

% % % % MALE code
for numcolli = 1: length(num_colleges)
    numcoll = num_colleges(numcolli)
    for ssi = 1:length(l)
        ss = l(ssi)
        for numsim = 1:s
        disp(strcat('numsim =', num2str(numsim)));
        XMAT=load(strcat('data/coded/mc_simulation/sample_',num2str(numcoll),'/sample0_',num2str(ss),'_',num2str(numsim),'.csv')); 
        NP = max(XMAT(:,1));
        NCS = NP;
        NROWS = size(XMAT,1) ;
        run("mixed_logit_male_simulation.m");
        end
    end
end