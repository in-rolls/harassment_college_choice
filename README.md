# Willingness to pay for safety: a reading of Borker's "Safety First"

Girija Borker's "Safety First: Perceived Risk of Street Harassment and
Educational Choices of Women" is forthcoming in the *American Economic Review*
([DOI 10.1257/aer.20201847](https://www.aeaweb.org/articles?id=10.1257/aer.20201847)).
It estimates how much college quality, travel time and money women at the
University of Delhi give up for a safer route to college.

This repository collects the public replication code, organizes it, and
examines how the willingness-to-pay numbers are produced.

## Status and version note

- **No microdata yet.** The student survey is a licensed file in the World
  Bank Microdata Library. Nothing here re-estimates the model. The data were
  requested from the author by email on 6 November 2026.
- **The text read is the 2021 working paper, not the AER version.** The AER
  manuscript is not public before publication. Claims may have changed.
- **Women's benchmark time and cost trade-offs nearly doubled between
  versions, with small changes in coefficients.** The working paper scaled each
  trade-off by the within-choice-set standard deviation of safety (a factor of
  0.526 for women, 0.619 for men). The package tables do not. For women the
  benchmark rupee trade-off is INR 1,453 per month in 2021 and INR 2,750 in
  2026. Which convention the AER text uses is not known.

## Summary of findings

Full detail, with the source of each number, is in
[notes/audit.md](notes/audit.md).

1. The reported "mean MRS" is a mean across students of a ratio of
   coefficients, and the rows beneath it are cross-student percentiles, not
   confidence intervals. For women's safety-to-quality trade-off the mean
   moves from -10.5 to -21.4 across safety-surface variants while the median
   stays near -10.
2. In the specification with controls, women's mean cost coefficient reaches zero
   at a socio-economic index about 0.25 above the mean. The reported INR
   10,600 per month averages individual ratios with the SES interactions
   set to zero.
3. The mixed logit fits within about one log-likelihood point of a conditional
   logit for women. This comparison alone cannot establish how much tastes vary.
4. The safety index multiplies area safety by one minus a mode-specific
   harassment rate, so it is partly a function of travel mode. Public transit
   routes average -0.53 standard deviations and walking routes +1.51.
5. The chosen route is self-reported and scored by different rules from the
   Google Maps alternatives it is compared with.
6. Women's trade-off exceeds men's in every specification in the package. The
   ordering is stable; the magnitudes range by a factor of two to five.

## Layout

| Path | Contents |
|---|---|
| `notes/audit.md` | The audit: estimands, findings, open design questions, plan |
| [Delhi commute and earnings](notes/delhi-commute-and-earnings.pdf) · [Markdown](notes/delhi-commute-and-earnings.md) | Could a safer ride preserve access to a more selective Delhi college? |
| `scripts/derived_quantities.py` | Computes every derived number from the package tables |
| `tabs/derived_quantities.md` | Output of that script |
| `upstream/RR_IND_2026_244/` | World Bank reproducibility package, unmodified |
| `paper/` | Local copies of the working paper (not tracked) |

Within the package, the estimation path is:

| Step | File |
|---|---|
| Route safety, cost, time | `code/stata/subcode/calculating_route_saf.do` |
| Choice set and estimation variables | `code/stata/6_alldata_prep_updated2.do` |
| Export to MATLAB | `code/stata/7_data_for_matlab.do` |
| Benchmark mixed logit | `code/matlab/mixed_logit_fem_benchmark.m`, `doit.m`, `loglik.m`, `llgrad2.m`, `condmn.m` |
| Conditional logit | `code/stata/9_conditional_logit_to_csv_v1.do` |
| Benchmark table | `code/stata/19_individual_table_benchmark_noc_sf.do` |
| Output tables | `output/tables/` |

## Reproduce the derived numbers

```
python3 scripts/derived_quantities.py \
    "upstream/RR_IND_2026_244/Reproducibility package/output/tables" \
    tabs/derived_quantities.md
```

## Sources

| Item | Location |
|---|---|
| Reproducibility package (code, MIT license) | <https://reproducibility.worldbank.org/catalog/565>, DOI 10.60572/kvev-7g44 |
| Package archive SHA-256 | `b220950b44754636a3dc77ff810d547b8793383adf867c9242003bb2e0fc13ca` |
| Student survey (licensed) | <https://microdata.worldbank.org/catalog/8299> |
| Route and safety files | <https://datacatalog.worldbank.org/search/dataset/0067060> |
| Working paper 9731 (2021) | <https://openknowledge.worldbank.org/entities/publication/3867d5d3-4f2c-5b2a-8d7a-9204fc9dcae6> |

The package is redistributed under its MIT license with the World Bank IGO
rider; both files are in `upstream/RR_IND_2026_244/`.
