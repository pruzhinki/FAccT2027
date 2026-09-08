# FAccT 2027 + Prism LaTeX starter

This folder is an anonymous-review starter for ACM FAccT 2027.

## Start in Prism

1. Import/upload the whole project folder (or ZIP) into Prism.
2. Set `main.tex` as the root document if Prism does not detect it automatically.
3. Confirm that the project has access to the current ACM `acmart` class.
4. Compile before writing anything else.
5. Add figures under `figures/exp1/` and `figures/exp2/`.
6. Add BibTeX records to `references.bib`.

## FAccT 2027 submission checks built into this starter

- `\documentclass[manuscript,screen,review,anonymous]{acmart}`
- single-column anonymous review format
- main paper separated from appendix
- ACM reference style for an archival submission
- required Generative AI Usage Statement placeholder
- Ethical Considerations placeholder
- identifying endmatter excluded from anonymous version
- methodological Limitations kept in the main body
- appendix kept in the same PDF

## Official constraints to check before submission

- Initial main paper: up to 14 pages, including figures/tables.
- References: unlimited.
- Appendix: not counted toward the page limit and may be any length.
- Appendix must be in the same PDF; main paper must be self-contained.
- Endmatter may use an extra page reserved for endmatter statements.
- FAccT requires a Generative AI Usage Statement even if no GenAI was used.
- FAccT 2027 prohibits LLM-generated publication text; permitted assistance includes
  formatting and grammar/fluency support when disclosed.
- Anonymous submission must omit names, affiliations, identifying statements,
  identifying repository links, and identifying endmatter.
- Author list cannot be changed after the abstract-submission deadline.

Always re-check the current FAccT 2027 Author Guide before final submission.

## Imported assets from the existing social-simulation project

The merged version of this starter also contains the project's reusable experiment figures and tables. See `ASSETS_MANIFEST.md` for the inventory, suggested placement, legacy screenshots, and version cautions.

The asset files are intentionally **not automatically included** in the manuscript. This prevents accidental page-limit overflow and avoids treating an older result version as final. Uncomment/add each `\\input{...}` or `\\includegraphics{...}` only after selecting the final FAccT main-paper results.

## Results-section logic

The main results are organized by analytical level rather than assigning one
fidelity concept to each experiment:

- `sections/05_population_and_individual_fidelity.tex` compares population-,
  question/image-, and respondent-level fidelity across both experiments.
- `sections/06_heterogeneity_fidelity.tex` presents W1-based Overall
  Heterogeneity Ratio (OHR) and support-aware Demographic Heterogeneity Ratio
  (DHR) evidence.
- `sections/07_robustness_and_boundary_conditions.tex` contains cross-model,
  metric, support, filtering, and stochastic-run checks.

Variance Preservation Ratio (VPR) is a robustness metric, not an alternative
name for OHR. No result asset is included automatically by this restructuring.
