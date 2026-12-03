# Food Security and Policy Progress on Staple Crops in India: A Time Series Perspective

### Evaluating the relationship between agricultural policy initiatives and staple-crop production in India (1990–2024)

## Overview

Does an increase in agricultural production necessarily translate into stronger food security?

India has introduced several agricultural initiatives to support farmers, stabilise prices, reduce production risks and improve agricultural livelihoods. However, the effectiveness and production-related outcomes of these initiatives may differ across crops and over time.

This independent M.Sc. Statistics research project examines the relationship between three major agricultural policy initiatives and the production of four important crop groups in India: **Rice, Wheat, Pulses and Oilseeds**.

Using 35 years of annual secondary data (1990–2024), the study applies time-series econometric techniques, particularly the **Autoregressive Distributed Lag (ARDL) model**, to investigate short-run and long-run relationships between crop production, policy-period indicators and selected agricultural and economic factors.

The analysis consists of 12 separate crop-policy model specifications, covering each combination of the four crop groups and three agricultural policies.

The objective is to understand whether policy-introduction periods are associated with changes in crop production and whether these relationships differ across crop groups.

---

## Research Objectives

The study addresses three primary research questions:

1. How is PMFBY associated with the production of rice, wheat, pulses and oilseeds?
2. How is PM-AASHA associated with the production of these crop groups?
3. How is PM-KISAN associated with the production of these crop groups?

The broader objective is to examine crop-specific differences in the relationship between agricultural policies and production outcomes.

---

## Agricultural Policies Covered

| Policy | Introduction year | Policy mechanism |
|---|---:|---|
| PMFBY | 2016 | Crop insurance and financial protection against notified crop losses |
| PM-AASHA | 2018 | MSP-related price support and procurement mechanisms |
| PM-KISAN | 2019 | Direct income support of ₹6,000 annually to eligible farmer families |

### Policy-period indicator construction

The policy periods are represented using binary indicators:

- `D1` — PMFBY: 0 before 2016, 1 from 2016 onwards.
- `D2` — PM-AASHA: 0 before 2018, 1 from 2018 onwards.
- `D3` — PM-KISAN: 0 before 2019, 1 from 2019 onwards.

These variables identify post-introduction periods. They do not directly measure policy coverage, implementation intensity or actual benefits received by farmers.

---

## Dataset and Variables

| Attribute | Description |
|---|---|
| Geographical coverage | India |
| Study period | 1990–2024 |
| Frequency | Annual |
| Number of observations | 35 |
| Crop groups | Rice, Wheat, Pulses and Oilseeds |
| Policies | PMFBY, PM-AASHA and PM-KISAN |
| Total model specifications | 12 |

### Dependent variable

| Variable | Description | Unit |
|---|---|---|
| Crop Production | Annual production of the respective crop | Lakh tonnes |

### Explanatory variables

| Variable | Description | Unit |
|---|---|---|
| MSP | Minimum Support Price | Rupees per tonne |
| EXPORTS | Agricultural/crop exports | Crore rupees |
| GDP AAG | GDP allocated to agriculture | Crore rupees |
| RAIN | Rainfall | Millimetres |
| L.A. | Agricultural labour | Lakhs |
| S.A. | Sown area | Thousand hectares |
| D1, D2, D3 | Policy-period indicators | Binary |

*The variables included differ across crop-specific model specifications.*

### Data Sources

The study uses secondary data from the following sources, as identified in the thesis:

- Reserve Bank of India (RBI) — crop production and MSP.
- Agricultural and Processed Food Products Export Development Authority (APEDA) — exports.
- Department of Agriculture and Farmers Welfare — agricultural GDP allocation and sown area.
- India Meteorological Department (IMD) — rainfall.
- World Bank Open Data — agricultural labour.

Please consult the original thesis bibliography and source documentation for detailed references and data definitions.

---

## Data Availability and Documentation

The empirical analysis uses 12 crop-policy-specific datasets covering:

- Rice — PMFBY, PM-AASHA and PM-KISAN.
- Wheat — PMFBY, PM-AASHA and PM-KISAN.
- Pulses — PMFBY, PM-AASHA and PM-KISAN.
- Oilseeds — PMFBY, PM-AASHA and PM-KISAN.

The datasets were independently compiled, organised and cleaned for this academic research.

**The cleaned Excel datasets are not included in this public repository.** The repository documents the dataset names, variables, measurement units and original institutional data sources without distributing the processed input files.

The original data should be obtained directly from the respective source organisations, subject to their access and redistribution policies.

The repository's Data Documentation section is intended to help readers understand the data requirements and identify the sources used in the research.

### What is and is not shared

| Research material | Availability |
|---|---|
| Dataset names and descriptions | Documented |
| Original data source information | Documented |
| Variable definitions and units | Documented |
| Independently cleaned Excel datasets | Not publicly distributed |
| R analysis scripts | Included |
| Numerical model results | Included |
| Research visualizations | Included |

The absence of the cleaned input datasets means that the complete analysis cannot be independently reproduced using the public repository alone.

---

## Methodology

The research follows a time-series econometric workflow.

### 1. Data Preparation

- Compilation of annual secondary data.
- Organisation of crop-specific datasets.
- Preparation of variables for econometric modelling.
- Construction of policy-period dummy variables.

### 2. Stationarity Analysis

Two unit-root tests are applied:

- Augmented Dickey-Fuller (ADF) Test.
- Phillips-Perron (PP) Test.

These tests examine the stationarity properties of the time-series variables at levels and first differences.

The ARDL framework is appropriate for a mixture of I(0) and I(1) variables, provided that none of the variables is integrated of order I(2).

### 3. ARDL Model Estimation

The Autoregressive Distributed Lag model is used to examine short-run and long-run relationships among crop production, policy indicators and selected explanatory variables.

### 4. Lag Selection

The information criteria considered in the research include:

- Akaike Information Criterion (AIC).
- Bayesian Information Criterion (BIC).
- Hannan-Quinn Criterion (HQ).
- Schwarz Criterion (SC).

### 5. ARDL Bounds Testing

The Bounds Testing approach is used to investigate the existence of a long-run relationship among the variables in each model.

### 6. Error Correction Model

The Error Correction Model (ECM/RECM) is used to examine:

- Short-run relationships.
- Long-run adjustment.
- The error correction term.
- The speed of adjustment towards long-run equilibrium.

### 7. Model Diagnostics and Stability

The research includes the following diagnostic and stability procedures:

- Breusch-Godfrey Serial Correlation LM Test.
- ARCH Heteroskedasticity Test.
- Jarque-Bera Normality Test.
- Ramsey RESET Test.
- CUSUM Stability Test.
- CUSUM of Squares (CUSUMQ) Stability Test.

These procedures are used to assess residual behaviour, model specification and parameter stability.

---

## Research Findings

The findings indicate that policy-related relationships are not uniform across crop groups.

### Rice

The thesis describes short-run benefits associated with MSP under the PMFBY specification, while reporting limited long-run policy relationships in that model. Other policy specifications show different patterns.

### Wheat

Negative long-run policy-period relationships are reported under multiple policy specifications, highlighting the importance of crop-specific procurement and market conditions.

### Pulses

The estimated relationships vary across policy periods. The thesis also discusses the role of MSP, exports, agricultural GDP, rainfall, labour and sown area.

### Oilseeds

Some positive policy-period relationships are reported, while agricultural labour and sown area are also discussed as important production-related factors.

### Overall Research Insight

**Agricultural policies do not show one consistent relationship with the production of every staple crop.**

Crop-specific conditions, price support, procurement access, agricultural resources and implementation challenges need to be considered when evaluating policy progress.

These findings represent estimated relationships within the selected models and study period. They should not be interpreted as proof of causal policy effects.

---

## Research Visualizations

The repository includes 36 visualizations across the 12 crop-policy model specifications.

| Visualization | Purpose | Number |
|---|---|---:|
| Actual vs Fitted | Compares observed and model-fitted values | 12 |
| Residual Q-Q plots | Examines the distribution of model residuals | 12 |
| CUSUM and CUSUMQ Combined | Examines model parameter stability | 12 |
| **Total** | | **36** |

These visualizations provide graphical support for the numerical model outputs and diagnostic results.

---

## Repository Structure

The repository is organised to document the research scripts, numerical results, data sources and visual outputs.

```text
Agricultural-Policy-ARDL-Research/
│
├── README.md
├── Agricultural Research.Rproj
├── Research_Thesis_Agriculture.pdf
├── renv.lock
├── .gitignore
│
├── Rice/
│   └── Rice crop-policy R scripts
│
├── Wheat/
│   └── Wheat crop-policy R scripts
│
├── Pulses/
│   └── Pulses crop-policy R scripts
│
├── Oilseeds/
│   └── Oilseeds crop-policy R scripts
│
├── Data Documentation/
│   └── Data source and variable documentation
│
├── Numerical Result Tables/
│   ├── ARDL best lag order
│   ├── Bounds test tables
│   ├── Diagnostic test results
│   ├── RECM model summaries
│   └── Stationarity test results
│
└── Visualizations/
    ├── Actual vs Fitted
    ├── Residuals Q-Q
    └── CUSUM and CUSUMQ
```

*The cleaned input datasets are maintained separately and are not part of the public repository.*

---

## Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| R | Statistical analysis and time-series econometric modelling |
| RStudio | R development environment |
| Microsoft Excel | Data organisation and preliminary analysis |
| ARDL | Short-run and long-run econometric analysis |
| ADF and PP | Stationarity testing |
| ECM / RECM | Error correction and long-run adjustment |
| Statistical diagnostics | Model checking and stability assessment |
| `renv` | R package dependency management |

**Software version note:** The original thesis reports R version 4.2.3. The current repository's `renv.lock` was generated using R version 4.5.1.

---

## Reproducibility and Usage

The repository provides the R scripts, numerical results, visualizations and package dependency information associated with the research.

To inspect the project:

1. Install R and RStudio.
2. Download or clone the repository.
3. Open `Agricultural Research.Rproj` in RStudio.
4. Install `renv` if it is not already installed.
5. Restore the recorded package environment:

```r
install.packages("renv")
renv::restore()
```

6. Review the Data Documentation section to identify the required input datasets.
7. Obtain and prepare the required data from the original sources, subject to their access and redistribution policies.
8. Update the data paths in the scripts to match the local project environment.
9. Open the relevant crop-policy R script and run the analysis.

**Reproducibility limitation:** The cleaned input datasets are not publicly distributed. Consequently, the repository supports inspection of the analytical workflow and reported outputs, but independent reproduction of the complete analysis requires access to appropriately prepared input data.

The numerical results and visualizations are provided as supporting research outputs and should be interpreted in the context of the original thesis.

---

## Research Limitations

The research identifies the following limitations:

1. **Small sample:** The analysis uses only 35 annual observations.
2. **National aggregation:** Regional and state-level agricultural differences are not captured.
3. **Limited explanatory variables:** Several potentially relevant production factors are outside the model.
4. **Nutrition not directly measured:** The analysis focuses on crop production rather than nutritional outcomes, food affordability or household food access.
5. **Limited policy coverage:** Only PMFBY, PM-AASHA and PM-KISAN are considered.
6. **Limited crop coverage:** The study examines four crop groups.

### Important Interpretation Note

The policy indicators represent periods following scheme introduction. They do not isolate the causal effect of each policy from other economic, institutional or agricultural changes occurring during the same period.

Therefore, the results should be interpreted as estimated associations rather than definitive causal impacts.

---

## Future Research Scope

Potential extensions include:

- State-level and regional crop-specific analysis.
- Direct evaluation of nutritional outcomes and dietary diversity.
- Inclusion of additional crops such as millets and horticultural products.
- Examination of irrigation, seed quality and market infrastructure.
- More detailed analysis of policy implementation and farmer-level benefits.
- Comparison of agricultural policy outcomes across developing countries.

---

## Academic Information

**Research Title:** Food Security and Policy Progress on Staple Crops in India: A Time Series Perspective

**Researcher:** Kajal Kumari  
**Programme:** M.Sc. Statistics  
**Institution:** Central University of Rajasthan  
**Supervisor:** Dr. Saurabh Kumar  
**Project Type:** Independent Master's Research Project  
**Research Period:** January–May 2025

This research was independently undertaken as part of the M.Sc. Statistics programme under the guidance and supervision of the faculty mentor.

The repository documents the computational work and supporting outputs associated with the academic thesis.

---

## References and Data Acknowledgement

The original thesis contains the bibliography and references used in the research.

The analysis uses secondary data from institutional and official sources, including RBI, APEDA, the Department of Agriculture and Farmers Welfare, IMD and World Bank Open Data.

Readers should consult the original source publications and documentation for detailed variable definitions, revisions and data coverage.

---

## Disclaimer

This repository documents an academic research project. The estimated relationships are specific to the study period, selected variables and model specifications.

The results should not be interpreted as definitive causal evidence, a direct measurement of India's overall food security or nutritional status, or a guarantee of policy effectiveness.

The study focuses on crop production as one component of the broader food-security question.
