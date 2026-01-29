# Replication Package for "Selectivity and risks along educational transitions in Europe"

**Authors:** Mar C. Espadafor, Fabrizio Bernardi, Ilaria Lievore, Manuel T. Valdés  
**Institution:** UNED (National Distance Education University)  
**Publication:** Mapineq Deliverable D3.3, March 2024  
**DOI:** 10.5281/zenodo.10868079

---

## Overview

This replication package contains all R scripts necessary to reproduce the analyses, figures, and tables presented in the paper "Selectivity and risks along educational transitions in Europe." The study examines educational selectivity (both outcome and transition selectivity) and labor market risks across 25 European countries using pooled data from the European Social Survey (ESS).

---

## Data Requirements

### European Social Survey (ESS) Data

The analyses require data from **ESS Rounds 1-10** (survey years 2002-2020). Due to data usage agreements, we cannot provide the ESS data directly. Users must download and harmonize the data themselves.

**How to obtain the data:**

1. Visit the ESS Data Portal: https://www.europeansocialsurvey.org/data/
2. Register for free access (required)
3. Download **ESS Rounds 1 through 10** (Integrated files or individual rounds)
4. Download the data in **Stata (.dta)** format or convert to Stata format after download

**Required variables from ESS:**
- `agea`: Age of respondent
- `edu_resp`: Educational attainment (respondent)
- `eisced`: Education level (ISCED coding)
- `eiscedf`/`eiscedm`: Father's/Mother's education
- `isei08`: International Socio-Economic Index of Occupation
- `isco08`: Occupation code (ISCO-08)
- `emplrel`: Employment relation
- `empl`: Employment status
- `uemp12m`, `uemp3m`, `uemp5yr`: Unemployment spells
- `region`: NUTS regional coding
- `country`, `cntry`: Country identifier
- `essround`: ESS round/wave number

**Sample restrictions applied in the scripts:**
- Age: 30-55 years
- Countries: 25 European countries with at least 4 waves of data
- For NUTS1 analysis: Regions with N ≥ 500 observations

---

## File Structure

The replication package contains the following scripts, which should be run in numerical order:

```
scripts/
├── 00_prepare.R                    # Data preparation and harmonization
├── 01_prepare_country.R            # Country-level indicators
├── 01_prepare_maps_country.R       # Prepare country-level mapping data
├── 02_maps.R                       # Generate base maps
├── 02_prepare_maps_nuts1.R         # Prepare NUTS1-level mapping data
├── 03_joint_sp_maps.R              # Joint spatial maps (Spain/Portugal focus)
├── 03_maps_risk.R                  # Risk indicators maps
├── 04_ggmaps_country.R             # Country-level ggplot maps
├── 04_maps_risk.R                  # Additional risk maps
├── 04_topten.R                     # Top/bottom country analyses
├── 05_ggmaps_nuts1.R               # NUTS1-level ggplot maps
├── 05_model.R                      # Initial multilevel model
├── 06_models.R                     # Full multilevel models
├── 07_cluster_selectivity.R        # Cluster analysis of selectivity
└── 07_Multilevel_Ilaria.do         # Stata multilevel models (alternative)
```

---

## Script Descriptions

### 00_prepare.R - Data Preparation and Harmonization

**Purpose:** This is the foundational script that prepares the ESS data for all subsequent analyses.

**Key Operations:**
1. **Data Loading:** Imports pooled ESS data (waves 1-10)
2. **Geographic Harmonization:** 
   - Creates NUTS1 regional codes from raw region variables
   - Harmonizes country codes across waves
3. **Sample Selection:**
   - Restricts sample to individuals aged 30-55 (in labor market)
   - Filters to 25 European countries with ≥4 waves
4. **Educational Variables:**
   - `ted`: Tertiary education degree (1=yes, 0=no)
   - `upper`: Upper secondary education
   - `compul`: Compulsory education only
   - `p_ted`: Parental tertiary education (1=at least one parent with TED)
   - `fail_trans1`: Failed first transition (compulsory → upper secondary)
   - `fail_trans2`: Failed second transition (upper secondary → tertiary)
5. **Employment Variables:**
   - Unemployment indicators (3 months, 12 months, 5 years)
   - Self-employment (father/mother)
6. **Labor Market Risk:**
   - `low_isei`: Indicator for bottom tercile of country's ISEI distribution
   - `risk_low_isei`: Country-level mean risk of low ISEI
7. **Sample Subsets:**
   - `dta1`: Non-tertiary educated (for first transition analysis)
   - `dta2`: At least upper secondary (for second transition analysis)
   - NUTS1 filtered dataset (`dtf`): Regions with N≥500

**Outputs:**
- `summary_tables_new.xlsx`: Comprehensive summary statistics by country and NUTS1
  - Separate sheets for overall sample, transition samples, and parental education groups

**Relates to Paper:** Section 2.1 (Data and Sample), Table 1, Appendix Tables A.1-A.2

---

### 01_prepare_country.R - Country-Level Indicators

**Purpose:** Calculates the main country-level indicators used throughout the paper.

**Key Indicators Calculated:**

1. **Outcome Selectivity in Tertiary Education** (`tert_edu_percent`)
   - Percentage of individuals with tertiary education
   - Lower percentages = higher selectivity
   - **Paper Reference:** Figure 1, Table A.3

2. **Transition Selectivity** (`transition_percent`)
   - Among those with ≥upper secondary, % who attain tertiary education
   - Conditional probability of tertiary education
   - **Paper Reference:** Figure 2, Table A.3

3. **Risk of Low ISEI** (`risk_low_isei_no_tert`)
   - Among non-tertiary educated, % in bottom ISEI tercile
   - **Paper Reference:** Figure 4, Table A.4

4. **Risk by Parental Education:**
   - `risk_low_isei_ted_parents`: Risk for those with tertiary-educated parents
   - `risk_low_isei_noted_parents`: Risk for those without tertiary-educated parents
   - **Paper Reference:** Figure 6, Table A.4

5. **Inequality Indicator** (`inequality_risk_downward_mobility`)
   - Difference in low ISEI risk between parental education groups
   - Among those who failed to attain tertiary education
   - **Paper Reference:** Figure 6, Section 3.2

**Additional Operations:**
- Creates collapsed regional dataset for spatial analysis
- Generates summary tables by country and NUTS1
- Exports to Stata format for multilevel modeling

**Outputs:**
- `collapse_ess_mar.dta`: Collapsed data at region level
- `summary_tables3.xlsx`: Detailed summary statistics

**Relates to Paper:** Section 2.1 (Variables), Section 3.1, Appendix A1

---

### 01_prepare_maps_country.R - Prepare Country-Level Mapping Data

**Purpose:** Prepares data specifically formatted for creating choropleth maps at the country level.

**Key Operations:**
- Merges calculated indicators with geographic shapefiles
- Formats variables for mapping (continuous color scales)
- Creates country-level aggregations compatible with `eurostat` package
- Prepares data for Figures 1-2 and Appendix maps

**Outputs:**
- `maps_country.csv`: Country-level data formatted for mapping

**Relates to Paper:** Figures 1-2, Appendix Figures A.1-A.2

---

### 02_maps.R - Generate Base Maps

**Purpose:** Creates the foundational choropleth maps showing geographic variation in selectivity and risk indicators.

**Maps Generated:**
- Outcome selectivity in tertiary education (Figure 1)
- Transition selectivity in tertiary education (Figure 2)
- Additional descriptive maps for appendix

**Key Features:**
- Uses `eurostat` package for European map templates
- Color schemes: Purple (high selectivity/small %) to Yellow (low selectivity/large %)
- Includes country borders and geographic reference

**Outputs:**
- High-resolution map files (PNG/PDF)

**Relates to Paper:** Figures 1-2, Section 3.1 (Mapping selectivity in tertiary education)

---

### 02_prepare_maps_nuts1.R - Prepare NUTS1-Level Mapping Data

**Purpose:** Similar to `01_prepare_maps_country.R` but for sub-national NUTS1 regions.

**Key Operations:**
- Filters to regions with N≥500 observations
- Calculates selectivity and risk indicators at NUTS1 level
- Harmonizes NUTS1 codes across countries and waves
- 76 regions included in final analysis

**Outputs:**
- `maps_nuts1.csv`: NUTS1-level data formatted for mapping
- `maps_nuts1.dta`: Stata version for multilevel models

**Relates to Paper:** Appendix Section A3, Figures A.3-A.5

---

### 03_joint_sp_maps.R - Joint Spatial Maps (Spain/Portugal Focus)

**Purpose:** Creates specialized maps highlighting Spain and Portugal as outlier countries.

**Rationale:** 
- Spain and Portugal show unique patterns:
  - Low transition selectivity (many who reach upper secondary continue to tertiary)
  - But high outcome selectivity (few reach upper secondary initially)
  - Different from other country clusters

**Key Operations:**
- Highlights Iberian countries in cluster analysis
- Compares Spain/Portugal patterns to other clusters

**Outputs:**
- Specialized maps with Spain/Portugal highlighted

**Relates to Paper:** Figure 3 (Country clusters), pages 20-21 discussion

---

### 03_maps_risk.R - Risk Indicators Maps

**Purpose:** Creates comprehensive maps showing labor market risk patterns across countries.

**Maps Generated:**
1. Risk of low ISEI by tertiary education attainment (Figure 5)
2. Risk differences by parental education (Figure 6)
3. Relationship between selectivity and risk (Figure 4)

**Key Visualizations:**
- Side-by-side comparisons (tertiary vs. non-tertiary educated)
- Color gradients showing risk levels
- Inequality indicators

**Outputs:**
- Multiple map files corresponding to Figures 4-6

**Relates to Paper:** Section 3.2 (Mapping inequalities), Figures 4-6

---

### 04_ggmaps_country.R - Country-Level ggplot Maps

**Purpose:** Creates publication-quality maps using `ggplot2` for finer control over aesthetics.

**Key Features:**
- High-resolution output
- Custom color palettes matching paper style
- Proper legends and labels
- Eurostat map templates with sf objects

**Maps Generated:**
- All main country-level maps in paper
- Alternative visualizations for robustness

**Outputs:**
- Publication-ready map files (300+ DPI)

**Relates to Paper:** All country-level figures (1-6)

---

### 04_maps_risk.R - Additional Risk Maps

**Purpose:** Supplementary risk visualizations and sensitivity analyses.

**Key Operations:**
- Alternative specifications of risk indicators
- Robustness checks for Figure 4 relationship
- Additional maps for appendix

**Outputs:**
- Supplementary map files

**Relates to Paper:** Appendix materials

---

### 04_topten.R - Top/Bottom Country Analyses

**Purpose:** Identifies and analyzes countries at extremes of selectivity and risk distributions.

**Key Analyses:**
- Top 10 most selective countries
- Top 10 least selective countries
- Countries with highest/lowest inequality indicators
- Descriptive statistics for extreme cases

**Outputs:**
- Summary tables of extreme countries
- Descriptive text for paper

**Relates to Paper:** Section 3.1 descriptive text (pages 16-21)

---

### 05_ggmaps_nuts1.R - NUTS1-Level ggplot Maps

**Purpose:** Creates sub-national maps at NUTS1 level showing within-country variation.

**Maps Generated:**
- Outcome selectivity at NUTS1 (Figure A.4)
- Transition selectivity at NUTS1 (Figure A.5)
- Upper secondary selectivity at NUTS1 (Figure A.3)

**Key Features:**
- Shows regional heterogeneity within countries
- 76 regions included (N≥500)
- Higher geographic resolution than country-level

**Outputs:**
- NUTS1-level maps for appendix

**Relates to Paper:** Appendix Section A3, Figures A.3-A.5

---

### 05_model.R - Initial Multilevel Model

**Purpose:** Preliminary multilevel modeling to test key hypotheses.

**Model Specification:**
- Level 1: Individuals
- Level 2: Countries
- Outcome: Probability of low ISEI job
- Key predictors: Parental education, tertiary education attainment
- Cross-level interaction: Parental education × country transition selectivity

**Key Tests:**
- H1: Selectivity and labor market risk relationship
- H2: Direct effect of parental education (Compensatory Advantage Model)

**Outputs:**
- Preliminary model coefficients
- Variance components

**Relates to Paper:** Section 2.2 (Multilevel Analysis), Section 3.3

---

### 06_models.R - Full Multilevel Models

**Purpose:** Final multilevel models presented in the paper.

**Models Estimated:**

1. **Model 1: Probability of Tertiary Education Attainment**
   - DV: Individual probability of TED (among those with upper secondary)
   - Key interaction: Parental education × transition selectivity
   - Tests whether inequality in TED attainment varies by selectivity
   - **Paper Reference:** Figure 7, Table A.7

2. **Model 2a: Risk of Low ISEI (No Tertiary Degree)**
   - DV: Probability of bottom tercile ISEI
   - Sample: Individuals without tertiary education
   - Key interaction: Parental education × transition selectivity
   - Tests H2 and H3 (Compensatory Advantage)
   - **Paper Reference:** Figure 8 (left panel), Table A.8 (left)

3. **Model 2b: Risk of Low ISEI (Tertiary Degree)**
   - DV: Probability of bottom tercile ISEI
   - Sample: Individuals with tertiary education
   - Key interaction: Parental education × transition selectivity
   - Tests whether TED equalizes outcomes
   - **Paper Reference:** Figure 8 (right panel), Table A.8 (right)

**Model Specifications:**
```
Level 1 (Individual):
Y_ic = β0 + β1*ParentalTED + β2*Controls + β3*Selectivity_c + 
       β4*ParentalTED*Selectivity_c + u_1c*ParentalTED + u_0c + e_ic

Level 2 (Country):
β4 captures cross-level interaction (key coefficient)
Random slope for parental education
Wave fixed effects included
```

**Control Variables:**
- Gender
- Immigrant background
- Birth cohort (5 categories)

**Key Findings:**
- **H1 supported:** Lower selectivity → higher risk for non-TED individuals
- **H2 supported:** Parental education has larger protective effect among non-TED
- **H3 supported:** Protective effect stronger in more selective countries

**Outputs:**
- Model coefficient tables (Table A.7, A.8)
- Predicted probability plots (Figures 7-8)
- Variance decomposition

**Relates to Paper:** Section 3.3 (Selectivity, risks, and inequalities), Figures 7-8, Tables A.7-A.8

---

### 07_cluster_selectivity.R - Cluster Analysis of Selectivity

**Purpose:** Identifies country clusters based on outcome and transition selectivity patterns.

**Method:**
- Bivariate clustering on two dimensions:
  - X-axis: Outcome selectivity (% with tertiary education)
  - Y-axis: Transition selectivity (% transitioning to tertiary)
- Visual clustering (not k-means) based on substantive interpretation

**Clusters Identified:**

1. **Low Selectivity Cluster** (bottom-left in Figure 3):
   - Iceland, Denmark, Norway, Finland, UK
   - High % tertiary attainment, high transition rates
   - Large tertiary education sectors

2. **Moderate-Low Selectivity**:
   - Belgium, Netherlands, Ireland, Lithuania, Estonia, Sweden
   - Moderate levels on both dimensions

3. **Moderate-High Selectivity**:
   - Germany, France, Poland, Bulgaria, Switzerland, Greece, Slovenia
   - Lower attainment and transition rates

4. **High Selectivity Cluster** (top-right):
   - Italy, Hungary, Slovakia, Austria, Czech Republic
   - Very low % tertiary attainment, very low transitions
   - Most selective systems

5. **Outliers**:
   - **Spain & Portugal:** Low transition selectivity but different outcome selectivity
   - High selectivity in first transition (compulsory → upper secondary)
   - Among those reaching upper secondary, high probability of continuing

**Key Statistics Generated:**
- Correlation between outcome and transition selectivity
- Within-cluster means and standard deviations
- Distance metrics between countries

**Outputs:**
- Cluster membership assignments
- Figure 3 scatter plot with country labels

**Relates to Paper:** Figure 3, Section 3.1 (pages 19-21)

---

### 07_Multilevel_Ilaria.do - Stata Multilevel Models

**Purpose:** Alternative implementation of multilevel models in Stata.

**Rationale:** 
- Provides robustness check using different software
- Some researchers prefer Stata for multilevel modeling
- Allows comparison of R (lme4) vs. Stata (mixed) results

**Models Replicated:**
- Same specifications as `06_models.R`
- Uses Stata's `mixed` command
- Random intercepts and random slopes

**Note:** Requires Stata 15 or higher for full functionality.

**Outputs:**
- Stata log files with model results
- Should match R results (within rounding)

**Relates to Paper:** Same as `06_models.R` (Tables A.7-A.8, Figures 7-8)

---

## Running the Replication

### Step-by-Step Instructions:

1. **Obtain ESS Data:**
   - Download ESS Rounds 1-10 from https://www.europeansocialsurvey.org/data/
   - Save as `ess_mar.dta` in your working directory
   - Ensure all required variables are included

2. **Set Up R Environment:**
   ```r
   # Install required packages
   install.packages(c("tidyverse", "haven", "lme4", "eurostat", 
                      "sf", "rnaturalearth", "writexl", "flextable",
                      "corrplot", "Hmisc", "skimr", "patchwork"))
   ```

3. **Adjust File Paths:**
   - In `00_prepare.R`, line 20: Update path to your ESS data file
   - In `01_prepare_country.R`, line 83: Update output directory
   - Check other scripts for hardcoded paths and update as needed

4. **Run Scripts in Order:**
   ```r
   # 1. Data preparation
   source("scripts/00_prepare.R")
   source("scripts/01_prepare_country.R")
   
   # 2. Country-level analysis and maps
   source("scripts/01_prepare_maps_country.R")
   source("scripts/02_maps.R")
   source("scripts/04_ggmaps_country.R")
   
   # 3. NUTS1-level analysis (optional)
   source("scripts/02_prepare_maps_nuts1.R")
   source("scripts/05_ggmaps_nuts1.R")
   
   # 4. Risk maps
   source("scripts/03_maps_risk.R")
   source("scripts/04_maps_risk.R")
   
   # 5. Cluster analysis
   source("scripts/07_cluster_selectivity.R")
   
   # 6. Multilevel models
   source("scripts/05_model.R")
   source("scripts/06_models.R")
   
   # Optional: Specialized analyses
   source("scripts/03_joint_sp_maps.R")
   source("scripts/04_topten.R")
   ```

5. **For Stata Models:**
   ```stata
   do "scripts/07_Multilevel_Ilaria.do"
   ```

---

## Expected Outputs

### Tables:
- **Table 1** (Main text): Country descriptions and N of observations
- **Table A.1**: Distribution of cohorts across countries
- **Table A.2**: Mean ISEI by country
- **Table A.3**: Selectivity indicators (outcome and transition)
- **Table A.4**: Risk of low ISEI by parental education
- **Table A.5**: First transition selectivity (compulsory → upper secondary)
- **Table A.6**: NUTS1-level selectivity indicators
- **Table A.7**: Multilevel model predicting TED attainment
- **Table A.8**: Multilevel models predicting low ISEI risk

### Figures:
- **Figure 1**: Outcome selectivity map (country-level)
- **Figure 2**: Transition selectivity map (country-level)
- **Figure 3**: Scatter plot of country clusters
- **Figure 4**: Selectivity vs. risk of low ISEI relationship
- **Figure 5**: Low ISEI risk by TED attainment (maps)
- **Figure 6**: Inequality in low ISEI risk by parental education (map)
- **Figure 7**: Multilevel model predictions - TED attainment
- **Figure 8**: Multilevel model predictions - Low ISEI risk
- **Figure A.1**: Upper secondary selectivity map
- **Figure A.2**: First transition inequality map
- **Figure A.3-A.5**: NUTS1-level maps

---

## Key Definitions from the Paper

### Educational Levels:
- **Compulsory education**: Less than upper secondary (ISCED 0-2)
- **Upper secondary**: ISCED 3-4
- **Tertiary education (TED)**: ISCED 5-8

### Selectivity Measures:
- **Outcome Selectivity**: % of population who attain a given level
  - Lower % = Higher selectivity (harder to attain)
- **Transition Selectivity**: % who attain next level among those with previous level
  - Lower % = Higher selectivity (harder transition)

### Labor Market Risk:
- **Low ISEI**: Bottom tercile of country's ISEI distribution
- **Risk**: % of individuals in low ISEI category

### Social Origin:
- **Parental TED**: At least one parent with tertiary education
- **Inequality indicator**: Difference in outcomes between parental education groups

---

## Software Requirements

### R Packages:
- **Data manipulation:** `tidyverse` (>= 1.3.0), `dplyr`, `haven`
- **Mapping:** `eurostat`, `sf`, `rnaturalearth`
- **Modeling:** `lme4` (>= 1.1-27)
- **Visualization:** `ggplot2`, `patchwork`, `corrplot`
- **Tables:** `flextable`, `writexl`, `Hmisc`, `skimr`

### Stata (optional):
- Stata 15 or higher
- `mixed` command for multilevel models

### R Version:
- R >= 4.0.0 recommended

---

## Troubleshooting

### Common Issues:

1. **"Object not found" errors:**
   - Ensure scripts are run in order
   - Check that `00_prepare.R` completed successfully

2. **Path errors:**
   - Update hardcoded paths in scripts to match your directory structure
   - Use relative paths when possible

3. **Missing variables:**
   - Verify ESS data includes all required variables
   - Check variable names match across ESS rounds (some harmonization may be needed)

4. **NUTS1 coding issues:**
   - Some countries/rounds have incomplete NUTS codes
   - Script handles this by creating NUTS1 from substring of region variable
   - May require manual adjustment for some countries

5. **Memory issues:**
   - ESS 1-10 pooled is large (~500MB)
   - Recommend at least 8GB RAM
   - Close other applications if needed

---

## Citation

If you use this replication package, please cite:

```
Espadafor, M.C., Bernardi, F., Lievore, I., & Valdés, M. (2024). 
Selectivity and risks along educational transitions in Europe. 
Mapineq deliverables. Turku: INVEST Research Flagship Centre / University of Turku. 
DOI: 10.5281/zenodo.10868079
```

---

## Contact

For questions about this replication package, please contact:
- Mar C. Espadafor: mcarmen.espadafor@uned.es
- Fabrizio Bernardi: fbernardi@poli.uned.es

For questions about the MapIneq project: www.mapineq.eu

---

## License

This replication package is licensed under Creative Commons Attribution-Non-Commercial-Share Alike 4.0 International (CC BY-NC-SA 4.0).

ESS data is subject to separate terms of use. See: https://www.europeansocialsurvey.org/data/conditions_of_use.html

---

## Acknowledgments

This research is part of the MapIneq project, which has received funding from the European Union's Horizon Europe research and innovation programme under grant agreement No. 101061645.

The document was reviewed by Christian König (WZB Berlin Social Science Center) and Laura Heiskala (University of Turku) as part of MapIneq quality assurance procedures.

---

## Version History

- Version 1.0 (2024-03-28): Initial release accompanying published deliverable
