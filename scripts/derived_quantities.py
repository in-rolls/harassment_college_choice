"""Derive plausibility quantities from the tables shipped in the World Bank
reproducibility package RR_IND_2024_244 (Borker, "Safety First").

No microdata are used. Inputs are the LaTeX tables in the package's
``output/tables`` folder plus four columns transcribed from Table 4 of the
2021 working paper (WPS 9731, p. 47). Output is a Markdown report.

Usage:
    python3 scripts/derived_quantities.py \
        "upstream/RR_IND_2026_244/Reproducibility package/output/tables" \
        tabs/derived_quantities.md
"""

import re
import sys
from pathlib import Path

# Table 4, WPS 9731 (July 2021), p. 47. Columns: female (1), female (2),
# male (3), male (4). Transcribed by hand from the PDF.
WP_TABLE4 = {
    "safety": [0.705, 1.010, 0.468, 0.570],
    "score": [0.065, 0.045, 0.143, 0.162],
    "time": [-0.014, -0.023, -0.014, -0.019],
    "cost": [-0.256, -0.115, -0.352, -0.303],
    "mrs_score": [-8.798, -13.518, -2.112, -2.932],
    "mrs_score_p2_5": [-39.048, -28.790, -3.299, -12.204],
    "mrs_score_p97_5": [-3.152, -7.694, -1.556, -1.189],
    "mrs_time": [26.773, 22.698, 20.798, 18.135],
    "mrs_cost": [1.453, 4.473, 0.829, 1.127],
}
# WPS 9731, p. 23 and footnote 48: reported MRS = raw MRS x (1 - shrink),
# where shrink is the share by which within-choice-set SD of safety is lower.
WP_SHRINK = {"female": 0.474, "male": 0.381}

# Delhi unskilled minimum wage from 1 April 2016, INR per month, as listed by
# wageindicator.org (secondary source; not checked against the notification).
MIN_WAGE_MONTH = 9568
MIN_WAGE_HOUR = MIN_WAGE_MONTH / (26 * 8)

NUMBER = re.compile(r"^[(\[]?-?[\d,]*\.?\d+[)\]]?$")


def parse_table(path):
    """Return {row label: [float or None]} for rows of numeric cells.

    Cell positions are kept, with None for blanks. Standard-error rows have
    an empty label and are skipped. A label that repeats (the percentile
    rows) gets a numeric suffix in order of appearance.
    """
    rows = {}
    seen = {}
    for line in Path(path).read_text().splitlines():
        if "&" not in line:
            continue
        cells = [c.strip() for c in line.replace("\\\\", "").split("&")]
        label = re.sub(r"\\hspace\{[^}]*\}", "", cells[0]).strip()
        values = [None if c in ("", ".") else c for c in cells[1:]]
        filled = [v for v in values if v is not None]
        if not label or not filled:
            continue
        if not all(NUMBER.match(v) for v in filled):
            continue
        seen[label] = seen.get(label, 0) + 1
        key = label if seen[label] == 1 else f"{label} #{seen[label]}"
        rows[key] = [
            None if v is None else float(re.sub(r"[,()\[\]]", "", v)) for v in values
        ]
    return rows


def fmt(x, digits=2):
    return f"{x:,.{digits}f}"


def md_table(header, body):
    lines = ["| " + " | ".join(header) + " |"]
    lines.append("|" + "|".join(["---"] * len(header)) + "|")
    lines += ["| " + " | ".join(r) + " |" for r in body]
    return "\n".join(lines)


def section_ratio_vs_reported(bench):
    """Ratio of mean coefficients (WP, 3 dp) against the reported mean MRS."""
    cols = ["Female (1)", "Male (3)"]
    idx = [0, 2]
    body = []
    for name, key, row in [
        ("Safety/score (pp)", "score", "(pp per SD of safety)"),
        ("Safety/time (min)", "time", "(minutes per SD of safety)"),
        ("Safety/cost ('000 INR)", "cost", "('000 INR per SD of safety)"),
    ]:
        for c, i in zip(cols, idx):
            ratio = -WP_TABLE4["safety"][i] / WP_TABLE4[key][i]
            body.append([name, c, fmt(ratio), fmt(bench[row][i])])
    return md_table(
        ["MRS", "Column", "Ratio of mean coefficients", "Reported mean MRS"],
        body,
    )


def section_wp_vs_package(bench):
    """Undo the working paper's within-choice-set scaling and compare."""
    body = []
    spec = [("Female (1)", 0, "female"), ("Male (3)", 2, "male")]
    rows = [
        ("Score, mean", "mrs_score", "(pp per SD of safety)"),
        ("Score, 2.5 pct", "mrs_score_p2_5", "2.5 percentile"),
        ("Score, 97.5 pct", "mrs_score_p97_5", "97.5 percentile"),
        ("Time, mean", "mrs_time", "(minutes per SD of safety)"),
        ("Cost, mean", "mrs_cost", "('000 INR per SD of safety)"),
    ]
    for label, i, sex in spec:
        for name, wp_key, pkg_row in rows:
            wp = WP_TABLE4[wp_key][i]
            unscaled = wp / (1 - WP_SHRINK[sex])
            pkg = bench[pkg_row][i]
            body.append(
                [label, name, fmt(wp), fmt(unscaled), fmt(pkg), fmt(pkg / unscaled)]
            )
    return md_table(
        [
            "Column",
            "MRS",
            "WP 2021",
            "WP unscaled",
            "Package 2026",
            "Package / WP unscaled",
        ],
        body,
    )


def section_value_of_time(bench):
    """Implied value of travel time = MRS(safety,cost) / MRS(safety,time)."""
    cols = ["Female (1)", "Female (2)", "Male (3)", "Male (4)"]
    body = []
    for i, c in enumerate(cols):
        per_min = (
            1000
            * bench["('000 INR per SD of safety)"][i]
            / bench["(minutes per SD of safety)"][i]
        )
        cells = [c, fmt(per_min, 1)]
        for days in (5, 6):
            trips = days * 4.33 * 2
            per_hour = per_min / trips * 60
            cells += [fmt(per_hour, 0), fmt(per_hour / MIN_WAGE_HOUR, 1)]
        body.append(cells)
    return md_table(
        [
            "Column",
            "INR per month per one-way minute",
            "INR/hour, 5 days",
            "x min. wage",
            "INR/hour, 6 days",
            "x min. wage",
        ],
        body,
    )


def section_spending(bench, summary):
    """Reported WTP against what students spend and pay in tuition."""
    cost = summary["Monthly travel cost ('000 INR)"]
    tuition = summary["Annual Tuition ('000 INR)"]
    spend = {"Female": cost[2], "Male": cost[4]}
    fees = {"Female": tuition[2], "Male": tuition[4]}
    cols = [("Female", "(1)", 0), ("Female", "(2)", 1)]
    cols += [("Male", "(3)", 2), ("Male", "(4)", 3)]
    body = []
    for sex, col, i in cols:
        wtp = bench["('000 INR per SD of safety)"][i]
        body.append(
            [
                f"{sex} {col}",
                fmt(wtp),
                fmt(spend[sex]),
                fmt(wtp / spend[sex], 1),
                fmt(12 * wtp, 1),
                fmt(fees[sex]),
                fmt(12 * wtp / fees[sex], 1),
            ]
        )
    return md_table(
        [
            "Column",
            "WTP per SD, '000 INR/month",
            "Mean monthly travel cost",
            "Ratio",
            "WTP per SD, '000 INR/year",
            "Mean annual tuition",
            "Ratio",
        ],
        body,
    )


def section_ses(bench):
    """Cost coefficient and WTP as a function of SES in columns (2), (4)."""
    body = []
    for sex, i in (("Female (2)", 1), ("Male (4)", 3)):
        b_s = bench["Route safety (SD)"][i]
        b_c = bench["Monthly travel cost ('000 INR)"][i]
        g_s = bench["SES x Safety"][i]
        g_c = bench["SES x Cost"][i]
        zero = -b_c / g_c
        for dev in (-0.4, -0.2, 0.0, 0.1, 0.2, 0.3, 0.4):
            cost = b_c + g_c * dev
            wtp = -(b_s + g_s * dev) / cost
            body.append([sex, fmt(dev, 1), fmt(cost, 3), fmt(wtp), fmt(zero)])
    return md_table(
        [
            "Column",
            "SES minus gender mean",
            "Cost coefficient",
            "Safety/cost MRS, '000 INR/month",
            "SES deviation where cost coefficient is zero",
        ],
        body,
    )


def section_mean_vs_median(grid):
    body = []
    labels = ["Benchmark", "500m", "1500m"]
    for j, lab in enumerate(labels):
        for sex, k in (("Female", 2 * j), ("Male", 2 * j + 1)):
            body.append(
                [
                    lab,
                    sex,
                    fmt(grid["Route safety"][k], 3),
                    fmt(grid["Cutoff score"][k], 3),
                    fmt(grid["Median MRS (Safety, Score)"][k]),
                    fmt(grid["Mean MRS (Safety, Score)"][k]),
                    fmt(grid["2.5 percentile"][k]),
                ]
            )
    return md_table(
        [
            "Safety surface",
            "Sample",
            "Safety coef.",
            "Score coef.",
            "Median MRS",
            "Mean MRS",
            "2.5 pct",
        ],
        body,
    )


def section_modes(gmaps):
    cols = [("Public transit", 3), ("Driving only", 6), ("Walking only", 9)]
    body = []
    for name, i in cols:
        body.append(
            [
                name,
                fmt(gmaps["Route safety (SD)"][i]),
                fmt(gmaps["Monthly travel cost ('000 INR)"][i]),
                fmt(gmaps["Travel time (minutes)"][i]),
                fmt(gmaps["Observations"][i], 0),
            ]
        )
    return md_table(
        [
            "Google Maps option",
            "Mean route safety (SD)",
            "Mean monthly cost ('000 INR)",
            "Mean time (min)",
            "Routes",
        ],
        body,
    )


def section_specs(bench, major, asc, coed, clogit):
    rows = [
        ("Benchmark mixed logit, col (1)/(3)", bench, 0, 2),
        ("Benchmark with controls, col (2)/(4)", bench, 1, 3),
        ("Major x college choice set, col (1)/(3)", major, 0, 2),
        ("Major x college, controls, col (2)/(4)", major, 1, 3),
        ("Eight sampled colleges, college constants", asc, 0, 1),
        ("Conditional logit", clogit, 0, 1),
        ("Women in co-educational colleges only", coed, 0, 1),
    ]
    keys = [
        "(pp per SD of safety)",
        "(minutes per SD of safety)",
        "('000 INR per SD of safety)",
    ]
    body = []
    for name, tab, f, m in rows:
        cells = [name]
        for k in keys:
            cells += [fmt(tab[k][f]), fmt(tab[k][m])]
        body.append(cells)
    return md_table(
        [
            "Specification",
            "Score F",
            "Score M",
            "Time F",
            "Time M",
            "Cost F",
            "Cost M",
        ],
        body,
    )


def main(tables_dir, out_path):
    t = Path(tables_dir)
    bench = parse_table(t / "IndividualTablebenchmark_noc_sf.tex")
    major = parse_table(t / "IndividualTablerobust_major_noc_sf.tex")
    asc = parse_table(t / "individual_table_asc.tex")
    coed = parse_table(t / "IndividualTablebenchmark_coed_only.tex")
    clogit = parse_table(t / "IndividualTable_conditional_logit_noc_sf.tex")
    grid = parse_table(t / "table_robustness_grid_edit_noci.tex")
    gmaps = parse_table(t / "gmaps_summary_updated.tex")
    summary = parse_table(t / "table_1_updated_v2.tex")

    parts = [
        "# Derived quantities",
        "",
        "Generated by `scripts/derived_quantities.py` from the tables in the",
        "World Bank package. No microdata are used. MRS is the package's",
        "marginal rate of substitution, minus the safety coefficient over the",
        "other coefficient, per standard deviation (SD) of route safety.",
        "",
        "## 1. Ratio of mean coefficients against the reported mean MRS",
        "",
        "Coefficients are from Table 4 of the 2021 working paper (three",
        "decimals). The package benchmark table reports coefficients to",
        "two decimals.",
        "",
        section_ratio_vs_reported(bench),
        "",
        "## 2. Working paper (2021) against package (2026), benchmark columns",
        "",
        "The working paper multiplied each MRS by one minus the share by",
        "which the within-choice-set SD of safety is below the overall SD",
        f"({WP_SHRINK['female']} for women, {WP_SHRINK['male']} for men).",
        "The third column undoes that scaling.",
        "",
        section_wp_vs_package(bench),
        "",
        "## 3. Mean and median MRS across safety-surface variants",
        "",
        section_mean_vs_median(grid),
        "",
        "## 4. MRS across specifications in the package",
        "",
        "Score in percentage points of cutoff, time in minutes, cost in",
        "thousand INR per month; F is women, M is men.",
        "",
        section_specs(bench, major, asc, coed, clogit),
        "",
        "## 5. Implied value of travel time",
        "",
        "MRS(safety, cost) divided by MRS(safety, time). Hourly values assume",
        "the time variable is one-way minutes and two trips per college day.",
        f"Minimum wage benchmark: INR {MIN_WAGE_MONTH:,} per month,",
        f"INR {MIN_WAGE_HOUR:.0f} per hour at 26 days of 8 hours.",
        "",
        section_value_of_time(bench),
        "",
        "## 6. Willingness to pay against spending and tuition",
        "",
        section_spending(bench, summary),
        "",
        "## 7. Cost coefficient and MRS by socio-economic status",
        "",
        "Columns (2) and (4) interact each attribute with the SES index",
        "(rank-based, 0 to 1) minus its gender mean. The reported MRS uses",
        "the mean of individual ratios with the SES interactions set to zero.",
        "This illustration uses rounded group coefficients with interactions.",
        "",
        section_ses(bench),
        "",
        "## 8. Route attributes by Google Maps travel option",
        "",
        section_modes(gmaps),
        "",
    ]
    Path(out_path).write_text("\n".join(parts))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
