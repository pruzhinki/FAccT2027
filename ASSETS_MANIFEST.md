# Imported Project Assets

This FAccT 2027 Prism starter contains the reusable tables and visual assets found in the uploaded `social simulation.zip` project.

## Figures — Experiment 1

- `figures/exp1/exp1_attributes.pdf`
- `figures/exp1/exp1_subgroups_a.pdf`
- `figures/exp1/exp1_subgroups_c.pdf`

Suggested manuscript location: `sections/05_population_and_individual_fidelity.tex`, `sections/06_heterogeneity_fidelity.tex`, or the Experiment 1 appendix, depending on the analytical level represented by each figure.

## Figures — Experiment 2

- `figures/exp2/exp2_attributes.pdf`
- `figures/exp2/exp2_subgroups_a.pdf`
- `figures/exp2/exp2_subgroups_c.pdf`

Suggested manuscript location: `sections/05_population_and_individual_fidelity.tex`, `sections/06_heterogeneity_fidelity.tex`, or the Experiment 2 appendix, depending on the analytical level represented by each figure.

## W1-based overall heterogeneity assets

Primary OHR assets generated from the matched Human--Mistral matrices:

- `tables/exp1+exp2/table_cross_experiment_ohr.tex`
- `tables/exp1+exp2/table_cross_experiment_ohr.csv`
- `figures/exp1/figure_exp1_human_vs_mistral_w1_heterogeneity.pdf`
- `figures/exp1/figure_exp1_ohr.pdf`
- `figures/exp1/figure_exp1_condition_ohr.pdf`
- `figures/exp2/figure_exp2_human_vs_mistral_w1_heterogeneity.pdf`
- `figures/exp2/figure_exp2_ohr.pdf`
- `figures/exp2/figure_exp2_condition_ohr.pdf`

Suggested main-paper location: the compact cross-experiment OHR table, or one
decision-relevant OHR figure, in `sections/06_heterogeneity_fidelity.tex`.
Item-level and condition-level diagnostics should normally move to the relevant
experiment appendix.

The older Human-vs-Mistral variance figures and cross-experiment HPR table are
variance-based assets. Refer to that metric as Variance Preservation Ratio
(VPR) in new text and place it in `appendix/D_robustness_and_sensitivity.tex`.

## Editable LaTeX tables

- `tables/overall.tex`
  - Cross-experiment overall table.
  - Contains Experiment 1 baselines (`Question marginal`, `MLR`) and Experiment 2 baseline (`ViT-PP2`) together with W / W+Pro conditions.
- `tables/exp1/exp1_attributes.tex`
  - Experiment 1 attribute-level W vs. W+Pro results.
- `tables/exp2/exp2_attributes.tex`
  - Experiment 2 attribute-level W vs. W+Pro results.

The imported table files are preserved from the source project rather than silently rewritten. Their captions are commented out in the source files, so decide the final FAccT caption/placement before enabling them in the manuscript.

Required table packages have been added to `main.tex`: `tabularx`, `array`, and `xcolor` with the `table` option (in addition to the existing `booktabs` and `graphicx`).

## Legacy Prism table renders

These screenshots are retained as visual references only and should normally NOT be used as final manuscript figures because editable LaTeX tables are preferable where available:

- `figures/legacy_table_renders/legacy_table1_overall_distributional_alignment.png`
- `figures/legacy_table_renders/legacy_table2_exp1_question_level_correlations.png`
- `figures/legacy_table_renders/legacy_table5_exp2_overall_alignment_association.png`

The latter two screenshots appear to preserve table versions for which no separate `.tex` table file was present in the uploaded archive. Keep them as reference material until the corresponding current LaTeX tables are reconstructed or regenerated from the latest results.

## Files intentionally not imported

The uploaded archive also contained Springer Nature template/build files (`sn-jnl.cls`, `.bst`, `.aux`, `.log`, `.fls`, `.fdb_latexmk`, `.synctex`, `fig.eps`, `empty.eps`, etc.). These were intentionally excluded because this starter uses ACM `acmart` for FAccT and mixing publication templates can create compilation and formatting problems.

The source project's compiled `sn-article.pdf` was also not imported as a manuscript asset; the reusable figures and tables were extracted instead.

## Important version note

The source archive contains evidence of multiple table/result versions (for example, rendered screenshots and editable LaTeX tables are not necessarily identical). No numerical values were reconciled or overwritten during this organization step. Before submission, verify every main-paper table and figure against the final experiment outputs.
