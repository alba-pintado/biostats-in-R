# biostats-in-R

<p align="center"><img src="docs/banner.png" alt="Project banner" width="100%"></p>

<p align="center"><img src="docs/workflow.svg" alt="Workflow overview" width="100%"></p>

[![Render & deploy](https://github.com/alba-pintado/biostats-in-R/actions/workflows/site.yml/badge.svg)](https://github.com/alba-pintado/biostats-in-R/actions/workflows/site.yml)
![R](https://img.shields.io/badge/R-4.4-EC6C97)
![R Markdown](https://img.shields.io/badge/R%20Markdown-site-7A2048)
![License](https://img.shields.io/badge/license-MIT-lightgrey)

> **MSc Bioinformatics · 2.2 R & biostatistics** — Six reproducible biostatistics analyses in R, from hypothesis testing to survival models, published as a website.

### **[Read the analyses → alba-pintado.github.io/biostats-in-R](https://alba-pintado.github.io/biostats-in-R/)**

<p align="center"><img src="docs/gallery.png" alt="Figures from the analyses" width="100%"></p>

## What's inside
Each analysis starts from a biomedical question, **checks the assumptions** of the method, fits the model and ends with a plain-language conclusion.

| # | Analysis | Question | Methods | Data |
|---|---|---|---|---|
| 1 | [ANOVA](analyses/01-anova.Rmd) | Do six insecticides differ in efficacy? | Levene, Shapiro-Wilk, √ transform, Tukey (emmeans), Kruskal-Wallis | `InsectSprays` |
| 2 | [Linear regression](analyses/02-linear-regression.Rmd) | Which maternal factors are associated with birth weight? | multiple regression, residual diagnostics, VIF | `MASS::birthwt` |
| 3 | [Logistic regression](analyses/03-logistic-regression.Rmd) | Which clinical variables predict type 2 diabetes? | AIC selection, odds ratios, ROC/AUC on a held-out test set | `MASS::Pima.tr/te` |
| 4 | [PCA & PLS-DA](analyses/04-pca-plsda.Rmd) | Does liver expression reflect paracetamol dose? Can genes classify tumours? | PCA, PLS-DA, sparse PLS-DA, cross-validation | `mixOmics::liver.toxicity`, `srbct` |
| 5 | [Clustering](analyses/05-clustering.Rmd) | Do cancer cell lines cluster by tissue? | hierarchical clustering, k-means, silhouette | `ISLR2::NCI60` |
| 6 | [Survival analysis](analyses/06-survival.Rmd) | Do sex and performance status affect lung-cancer survival? | Kaplan-Meier, log-rank, Cox model, proportional-hazards check | `survival::lung` |

**Some results:**
- Sprays C, D and E are clearly more effective than A, B and F (ANOVA *p* < 0.001).
- Maternal smoking is associated with ≈ 360 g lower birth weight.
- The diabetes model reaches **AUC = 0.87** on unseen patients.
- PLS-DA classifies four childhood tumour types with a cross-validated balanced error of **4 %**.
- Women with advanced lung cancer have a **42 % lower hazard** of death (HR = 0.58).

## Reproduce
All datasets are **public and ship with R packages**, so nothing needs to be downloaded.
```bash
git clone https://github.com/alba-pintado/biostats-in-R && cd biostats-in-R
mamba env create -f environment.yml && conda activate biostats-in-R
Rscript -e 'rmarkdown::render_site("analyses")'    # → site/index.html
```
Every push re-renders the site with GitHub Actions and publishes it to GitHub Pages.

The site has a *lab-notebook* look: handwritten pen notes, sticky-note fun facts, "guess first" quiz cards, interactive **plotly** charts and hand-drawn doodles. Fonts (Fraunces, Inter, Caveat, JetBrains Mono) are self-hosted from [Fontsource](https://fontsource.org) under the SIL Open Font License.

## Repository layout
```
├── analyses/          one R Markdown file per analysis + _site.yml, _common.R, style.css, img/ (doodles), fonts/
├── environment.yml    pinned conda environment (R 4.4, mixOmics, survival…)
├── docs/              figures for this README
└── .github/workflows/ render the site and deploy to GitHub Pages
```

## References
- Beall (1942). The transformation of data from entomological field experiments. *Biometrika* 32:243.
- Hosmer & Lemeshow (1989). *Applied Logistic Regression*. Wiley.
- Smith *et al.* (1988). Using the ADAP learning algorithm to forecast the onset of diabetes mellitus. *Proc Annu Symp Comput Appl Med Care*: 261.
- Bushel *et al.* (2007). Blood gene expression signatures predict exposure levels. *PNAS* 104:18211.
- Khan *et al.* (2001). Classification and diagnostic prediction of cancers using gene expression profiling and artificial neural networks. *Nat Med* 7:673.
- Rohart *et al.* (2017). mixOmics: an R package for 'omics feature selection and multiple data integration. *PLoS Comput Biol* 13:e1005752.
- Ross *et al.* (2000). Systematic variation in gene expression patterns in human cancer cell lines. *Nat Genet* 24:227.
- Loprinzi *et al.* (1994). Prospective evaluation of prognostic variables from patient-completed questionnaires. *J Clin Oncol* 12:601.
- James *et al.* (2023). *An Introduction to Statistical Learning*, 2nd ed. Springer.
- Course material: R programming and biostatistics, MSc in Bioinformatics and Data Science in Precision Medicine (ISCIII).

## Author
**Alba Pintado Rodrigo** · Biologist (UAM) · MSc in Bioinformatics and Data Science in Precision Medicine (ISCIII)
