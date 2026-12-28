# Audit of the willingness-to-pay estimates in "Safety First"

Paper: Girija Borker, "Safety First: Perceived Risk of Street Harassment and
Educational Choices of Women," forthcoming, *American Economic Review*
(DOI 10.1257/aer.20201847).

Date of this note: 6 November 2026.

## Scope and version note

This audit reads three things:

1. The code in the World Bank reproducibility package RR_IND_2024_244
   (Stata and MATLAB), dated May to June 2026.
2. The output tables shipped in that package, which the World Bank
   reproducibility team reports as matching the paper's exhibits.
3. The text of the July 2021 working paper (World Bank Policy Research
   Working Paper 9731).

It does **not** read the AER manuscript, which is available only to AEA
members before publication, and it does **not** use any microdata. The student
survey is a licensed file in the World Bank Microdata Library and has not yet
been obtained.

Two consequences follow, and every statement below should be read with them in
mind.

- **The text audited is the 2021 working paper, not the AER version.** Claims,
  table numbering, and wording may have changed. The AER abstract now leads
  with a different headline ("women choose colleges that are 20 percent lower
  in the college-quality distribution than comparable men"), which this note
  cannot map to an estimate.
- **Women's benchmark time and cost trade-offs nearly double between
  versions.** The coefficients are close. Table 4 in 2021 reports 0.705 for
  safety and -0.256 for cost. The package's benchmark columns in the
  robustness grid report 0.703 and -0.257. Both count 1,767 women, with
  289,121 alternatives in 2021 and 289,285 in the package. The working
  paper multiplied each trade-off by one minus the share by which the
  within-choice-set standard deviation (SD) of safety falls below the overall
  SD: 0.526 for women and 0.619 for men. The package tables report the
  unscaled ratio. Dividing the 2021 numbers by those factors recovers the 2026
  numbers to within 4 percent for time and cost
  ([derived quantities, section 2](../tabs/derived_quantities.md)). Which
  convention the AER text uses is not known.

| Benchmark, women | Working paper 2021 | Package 2026 |
|---|---|---|
| Minutes of travel per SD of safety | 26.8 | 50.3 |
| Thousand INR per month per SD of safety | 1.45 | 2.75 |
| INR per year per SD of safety | 17,500 | 33,000 |
| Cutoff points per SD of safety (mean) | -8.8 | -10.5 |

All numbers in this note are computed from the package tables by
`scripts/derived_quantities.py` and written to `tabs/derived_quantities.md`,
or are read directly from the cited file.

## What the paper estimates

The unit is a Delhi-resident student at the University of Delhi, surveyed in
2016 in one of eight colleges. Each student faces a set of alternatives. An
alternative is a pair: a college the student's exam score qualified them for,
and a travel route to it. The routes are up to twelve Google Maps suggestions
per college (driving, walking, public transit), plus the route the student
reports actually using. The chosen alternative is always the reported route to
the enrolled college. Women face about 164 alternatives on average (289,285
rows for 1,767 students).

Each alternative has four attributes: route safety in SD units, the college's
first cutoff score in percentage points (the quality measure), one-way travel
time in minutes, and monthly travel cost in thousand rupees. A logit model
gives each attribute a coefficient: the weight it carries in the student's
choice. The paper's key quantity is a ratio of two weights, called a marginal
rate of substitution (MRS). Minus the safety coefficient over the cost
coefficient is the monthly rupee amount that leaves a student indifferent to
one more SD of safety. That ratio is the willingness to pay (WTP).

The model is a mixed logit: coefficients vary across students according to an
assumed distribution. Safety and quality coefficients follow a triangular
distribution with an estimated mean and spread. Time and cost follow a
"restricted triangular," where the spread is set equal to the mean, so that
the random part has the same sign across students. Models are estimated
separately for women and men.

| Claim | Unit and population | Estimand in the code | Uncertainty reported |
|---|---|---|---|
| Women trade more college quality for safety than men | Delhi-resident students in 8 sampled colleges | Mean over students of minus the ratio of each student's conditional-mean safety and score coefficients | Cross-student 2.5 and 97.5 percentiles of that ratio |
| WTP for safety in travel time | Same | Same ratio with the time coefficient | Same |
| WTP for safety in rupees | Same | Same ratio with the cost coefficient | Same |
| The gender gap reflects harassment risk | Same | Difference between women's and men's ratios | None for the difference |

## Findings from the package itself

These are verified against files in the package. Each gives the number and
where it comes from.

### 1. The reported "mean MRS" is a mean of ratios, and its mean is unstable

After estimation, `condmn.m` computes for each student the expected value of
their coefficients given their choice. Each benchmark script then forms the
ratio student by student (`MRS_SQ=-COEFS(1,:)./COEFS(2,:)`) and reports the
mean, with the 2.5th and 97.5th percentiles across students.

Two things follow.

First, the percentile rows are not confidence intervals. They describe
variation across students in a model-based prediction, not sampling
uncertainty in the mean. The 2021 table note says the standard error "is
estimated using the delta method"; no delta-method calculation exists in the
mixed logit code. Bootstrap code exists (`bootstrap_test.m`,
`subcode/bootstrap_CI.do`) and sensibly resamples both students and the safety
surface, but it summarizes coefficients only, and `master_3.do` marks the
benchmark table "Missing bootstrap results."

Second, a mean of ratios is dominated by students whose denominator is near
zero. The package's own robustness table shows this for the safety-to-quality
trade-off among women:

| Safety surface | Safety coef. | Score coef. | Median MRS | Mean MRS |
|---|---|---|---|---|
| Benchmark | 0.703 | 0.065 | -10.34 | -10.49 |
| 500m interpolation | 0.667 | 0.063 | -10.26 | -13.20 |
| 1500m interpolation | 0.668 | 0.064 | -10.04 | -21.44 |

The coefficients and median move little while the mean doubles in magnitude.
The benchmark includes 289,285 alternatives and each interpolation includes
289,105. The tables alone cannot isolate the role of small denominators.
The same pattern appears across versions: with similar benchmark coefficients, the
unscaled women's mean was about -16.7 in 2021 and is -10.5 in 2026, while the
percentiles agree to about 2 percent. For men, where the quality coefficient
is twice as large, the benchmark mean and median are close (-3.40 and -3.23).

The conditional logit in the package gives a ratio with a conventional
interval: -12.06 for women, 95 percent interval -14.44 to -9.67, and -3.55 for
men, interval -4.19 to -2.92, with standard errors clustered by student.

### 2. With controls, the rupee WTP for women is evaluated next to a zero of the cost coefficient

Columns (2) and (4) add controls and interact each attribute with a
socio-economic status (SES) index. The index is a wealth rank scaled to run
from 0 to 1 (`subcode/14_4_wealth_index.do`), entered as a deviation from the
gender mean. The code centers the index on chosen rows before restricting
the sample by major, Delhi residence and available SES
(`6_alldata_prep_updated2.do` and `7_data_for_matlab.do`). That mean need
not equal the estimation sample mean.

The package averages each student's ratio of conditional coefficients
without adding the fixed SES interactions. Those interactions
vanish at mean SES. The table below instead uses the rounded group
coefficients and adds the interactions.

For women the group cost coefficient is -0.10 plus 0.40 times the deviation
from mean SES. It reaches zero 0.25 above the centering mean.
A uniform distribution of ranks centered at 0.50 would put one quarter at
or above that point. Ties and sample exclusions can change that share.
Counting women with nonnegative cost coefficients also requires each
woman's own coefficient. The group ratio is undefined only at the zero
and changes sign across it.

| SES minus mean | Cost coefficient | Safety-to-cost MRS, thousand INR per month |
|---|---|---|
| -0.4 | -0.26 | 3.3 |
| -0.2 | -0.18 | 5.3 |
| 0.0 | -0.10 | 10.7 |
| 0.2 | -0.02 | 58.9 |
| 0.3 | +0.02 | -61.6 |

The reported 10.60 (INR 127,200 per year, 11.7 times mean annual tuition of
INR 10,860) and the 10.7 at zero in this illustration use different averages.
The same specification with a major-by-college choice set gives 6.10.
For men the zero lies 0.52 above their centering mean. The tables do not
establish whether the observed ranks span either crossing.

The score coefficient for women in column (2), 0.08 plus 0.26 per unit of SES,
crosses zero 0.31 below the centering mean. Here too the ratio
is undefined at the crossing and reverses sign below it.

The controlled sample shrinks from 1,767 to 1,540 women and
946 to 793 men.

### 3. The mixed logit improves the fit slightly

| | Mixed logit | Conditional logit |
|---|---|---|
| Women, log-likelihood | -7,985 | -7,986 |
| Men, log-likelihood | -3,899 | -3,902 |

The mixed logit has two more parameters, the spreads of the safety and quality
coefficients. The gain in fit is about one log-likelihood point for women and
three for men. This comparison alone cannot establish how much tastes vary.
For time and cost the heterogeneity is imposed by the restricted
triangular (spread equals mean) and is not estimated. The spread estimates are
absent from the package output: `w_regressions.tex` and `w_regressions2.tex`
contain a header and no rows.

The working paper motivates the mixed logit as relaxing the independence of
irrelevant alternatives, the logit property that adding a near-duplicate route
to a college raises that college's predicted share. The small gain
in fit alone does not show how closely the mixed logit
approximates that substitution pattern.

### 4. The safety index is partly a function of travel mode by construction

`subcode/calculating_route_saf.do` builds route safety as a length-weighted
average of an area safety score, with each leg multiplied by one minus a
mode-specific harassment rate. The rates are constants from one news article
citing Safecity: bus 0.40, metro 0.16, car, taxi, motorcycle and scooter 0.14,
auto-rickshaw 0.07, train 0.05, walking and cycle-rickshaw 0. A bus leg thus
scores 60 percent of a walking leg through the same streets. The same
multipliers apply to men.

The Google Maps routes show the result:

| Google Maps option | Mean safety (SD) | Mean monthly cost (thousand INR) | Mean time (min) |
|---|---|---|---|
| Public transit | -0.53 | 0.58 | 79 |
| Driving only | 0.28 | 5.14 | 48 |
| Walking only | 1.51 | 0.00 | 78 |

All three route attributes separate sharply by mode. The safety coefficient
therefore also measures any preference for walking, rickshaws and autos over
buses, whatever its source: crowding, reliability, comfort, parental rules,
vehicle access. Column (2) adds a public-transport indicator. Its coefficient
for women is +1.63, and the safety coefficient rises from 0.70 to 1.07, which
suggests the indicator is offsetting the bus multiplier.

Men's safety coefficient is 0.47, two-thirds of women's 0.70, and men's
trade-off is 32 minutes per SD against women's 50. The paper reads men's
valuation as amenity value. The harassment interpretation then rests on the
gender difference, and on the assumption that mode preferences unrelated to
harassment do not differ by gender.

### 5. The chosen route is measured differently from the alternatives

The chosen alternative is the self-reported route; every other alternative is
generated by Google Maps. The two are scored by different rules in the code.

- Reported routes distinguish auto-rickshaw (multiplier 0.93) from car (0.86).
  Google "driving" routes all receive 0.86. On an identical path, a reported
  auto route scores 8.1 percent higher on raw safety.
- Reported cycle-rickshaw legs receive multiplier 1.00 and their time is
  halved (`replace leg_time = 0.5* leg_time`). No Google alternative contains a
  rickshaw.
- Travel times for reported bus routes are replaced with a matched Google time
  or a hand-corrected time (`6_alldata_prep_updated2.do`, lines 480 to 489).
- Monthly cost adds INR 10 per trip where a rickshaw is used.

Because the reported route is chosen with certainty, any systematic difference
between the two measurement regimes is absorbed by the coefficients. The
working paper reports that the reported route is among Google's suggestions
for over 90 percent of students in a 15 percent validation sample. The size of
the attribute gap between a reported route and its nearest Google counterpart
is not shown and needs the data.

### 6. Implied value of travel time

Dividing the rupee trade-off by the time trade-off gives the value of travel
time the model implies. Assuming the time variable is one-way minutes and two
trips per college day, five days a week:

| Column | INR per hour | Multiple of Delhi unskilled minimum wage (INR 46 per hour) |
|---|---|---|
| Women (1) | 76 | 1.6 |
| Women (2) | 276 | 6.0 |
| Men (3) | 57 | 1.2 |
| Men (4) | 77 | 1.7 |

Applied work usually places the value of commuting time below the wage; that
benchmark is from memory and has not been sourced here. The minimum wage
figure (INR 9,568 per month from April 2016) is from a secondary listing. On
either reading, students' implied value of time exceeds an adult minimum wage
in every column, and women's value in column (2) is 3.6 times their value in
column (1). A value of time this high is what an attenuated cost coefficient
produces, and an attenuated cost coefficient inflates every rupee WTP.

### 7. Magnitudes against observed spending

| Column | WTP per SD, thousand INR per month | Mean monthly travel cost | WTP per SD per year over mean annual tuition |
|---|---|---|---|
| Women (1) | 2.75 | 1.78 | 3.0 |
| Women (2) | 10.60 | 1.78 | 11.7 |
| Men (3) | 1.33 | 1.24 | 1.6 |
| Men (4) | 1.72 | 1.24 | 2.1 |

The SD of women's monthly travel cost is 2.14 thousand. The column (2) figure
is five SDs of observed cost for one SD of safety. In time, 50 minutes per SD
compares with a mean one-way trip of 66 minutes.

### 8. Range across the package's own specifications

| Specification | Score, women | Score, men | Time, women | Time, men | Cost, women | Cost, men |
|---|---|---|---|---|---|---|
| Benchmark | -10.49 | -3.40 | 50.3 | 32.4 | 2.75 | 1.33 |
| Benchmark with controls | -14.84 | -3.32 | 53.2 | 30.9 | 10.60 | 1.72 |
| Major-by-college choice set | -10.91 | -3.63 | 47.2 | 30.9 | 2.41 | 1.17 |
| Major-by-college, controls | -12.32 | -3.36 | 48.7 | 29.6 | 6.10 | 1.43 |
| Eight sampled colleges with college constants | -7.22 | -1.61 | 83.7 | 48.6 | 3.48 | 1.13 |
| Conditional logit | -12.06 | -3.55 | 50.6 | 34.9 | 2.81 | 1.40 |
| Women in co-educational colleges | -6.37 | n.a. | 39.8 | n.a. | 2.10 | n.a. |

Women's trade-off exceeds men's in every row and for every currency. The
ordering is stable. The magnitudes are not: women's quality trade-off ranges
from -6.4 to -14.8 points, the time trade-off from 40 to 84 minutes, and the
rupee trade-off from 2.1 to 10.6 thousand per month. Restricting to women
enrolled in co-educational colleges cuts the quality gap with men from 7.1
points to 3.0.

### 9. Package integrity

- `IndividualTable_normal_noc_sf.tex` and `IndividualTable_triangular_noc_sf.tex`
  are byte-identical, although the MATLAB scripts specify different
  distributions and write different files. In both, men's time trade-off is
  154.9 minutes with percentiles of -144.9 and 215.1.
- The alternative-distribution tables contain no coefficient rows, and report
  log-likelihoods with a positive sign.
- `38_w_se.do` reads spread standard errors with `destring ..., ignore(i +)`
  for the specifications with SES interactions. That strips the imaginary unit
  from complex numbers, which arise when the inverse Hessian has a negative
  diagonal entry. This is inferred from the code; the files are not in the
  package.
- In `master_1.do`, steps 1 to 7 (cleaning, route construction, choice-set
  assembly) sit inside a block comment. Only the Monte Carlo data step runs.
  The reproducibility check started from intermediate files.
- The Python code that queries Google Maps and builds routes is referenced but
  not included.
- The World Bank team did not run the Monte Carlo simulation (about two weeks
  of runtime); the author ran it and returned the output.
- A code comment notes that rail season tickets are free for girls up to
  graduation; the code charges women the general concessional rate. The
  amounts are small (at most about INR 170 per month).

## Design questions that need the data

These are stated as questions. None is demonstrated here.

1. **Choice-based sample.** Students were surveyed in eight purposively chosen
   colleges, so every chosen alternative is one of eight colleges, while
   choice sets average 24 colleges for women. When the sample is drawn on the
   outcome, logit slope estimates are generally consistent only with a full
   set of alternative-specific constants or with weights. The benchmark has
   neither. The specification restricted to the eight colleges with constants
   gives a smaller quality trade-off (-7.22 against -10.49 for women; -1.61
   against -3.40 for men). The Monte Carlo exercise in the package addresses
   this; the simulation was run by the author, not by the reproducibility
   team.
2. **Routes nested within colleges.** Up to thirteen alternatives share each
   college's unobserved appeal. A nested logit or a college-level error
   component would test whether route attributes and college attributes are
   identified on the same scale. If they are not, the ratio of a route
   attribute to a college attribute is biased.
3. **Source of the cost coefficient.** Cost varies mainly between driving and
   everything else. Driving routes are in every choice set regardless of
   vehicle access. Men's access to two-wheelers and women's reliance on autos
   and taxis would produce different cost coefficients by gender without any
   difference in the value of safety.
4. **Chosen-route measurement.** Compare each reported route's safety, time
   and cost with its closest Google route to the same college.
5. **Generated regressor.** The area safety surface is interpolated from
   SafetiPin audits and reduced by principal components. The package
   bootstraps the surface, but the benchmark table reports Hessian-based
   standard errors that treat it as known.
6. **Choice-set construction.** Choice sets depend on self-reported exam
   scores and published cutoffs. Misclassified sets change which colleges
   appear as rejected.

## Checks consistent with the publication

- The benchmark coefficients in the package equal those in the 2021 working
  paper, and the ratio of mean coefficients reproduces the reported time and
  cost trade-offs to two decimals (derived quantities, section 1).
- The likelihood and gradient code for the restricted triangular is internally
  consistent: the coefficient is `a + a*t`, and the gradient with respect to
  `a` is the sum of the mean and spread gradients.
- MATLAB's `fminunc` returns a finite-difference Hessian at the solution for
  the quasi-Newton algorithm (MathWorks documentation), so the standard errors
  do not rest on the BFGS update, despite the message printed by `doit.m`.
- Each student contributes one choice, so the mixed logit standard errors need
  no clustering. The conditional logit clusters by student.
- The bootstrap resamples students, not rows, and re-draws the safety surface.

## Checks not possible without data

| Check | Missing input |
|---|---|
| Re-estimate benchmark and reproduce Table 4 | Licensed survey, route files |
| Delta-method or bootstrap interval for each MRS and for the gender gap | Estimation data |
| Share of students with near-zero quality coefficients | Individual coefficients |
| Distribution of the SES index by gender | Survey |
| Attribute gap between reported and Google routes | Route files |
| Safety index without mode multipliers, with mode constants | Route files with leg detail |
| Nested logit by college | Estimation data |
| Weighted or constant-augmented estimator for the choice-based sample | Enrollment by college |

## Plan once the data arrive

1. Verify file hashes against `data_hash_report.csv`, then reproduce Table 4.
2. Report each MRS as a ratio of mean coefficients with a bootstrap interval,
   and report the gender difference with its interval.
3. Re-estimate with mode constants and with the unweighted area safety index.
4. Drop the reported route and re-estimate on Google routes only, assigning
   the choice to the closest Google route.
5. Estimate a nested logit with colleges as nests.
6. Estimate the cost coefficient within mode.
7. Report the rupee WTP across the SES range, not at the mean.
