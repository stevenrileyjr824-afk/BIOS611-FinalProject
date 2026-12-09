# BIOS 611 Final Project
# BIOS 611 Final Project

## Nutrition, Physical Activity, and Weight Status in the United States

This project examines how obesity and related health behaviors vary across U.S. states, over time, and across demographic groups. The analysis focuses on adult obesity, physical inactivity, aerobic physical activity, and healthy weight.

The project includes five main figures and a principal component analysis (PCA) to compare patterns across states.

## Data

The data come from the CDC U.S. Chronic Disease Indicators dataset.

The full dataset used for this project contains 403,984 observations and 34 variables. It includes chronic disease indicators from 2001–2016. The analyses in this project focus on the topic:

**Nutrition, Physical Activity, and Weight Status**

The adult obesity analyses use data from 2011–2015, with 2015 being the most recent year available for the adult obesity indicator used in this project.

A compressed copy of the dataset is included in the repository:

`data/U.S._Chronic_Disease_Indicators.csv.gz`

The Makefile automatically creates the uncompressed CSV file when the project is built, so the data do not need to be downloaded manually.

## Project Structure

- `data/` – compressed CDC dataset
- `scripts/01_import.R` – imports the data and creates Figure 1
- `scripts/02_figures.R` – creates Figures 2–4
- `scripts/03_pca.R` – performs PCA and creates Figure 5
- `report/report.qmd` – Quarto source file for the final report
- `Makefile` – organizes the project workflow and dependencies
- `Dockerfile` – creates the reproducible project environment

The `figures/` directory is created automatically by the Makefile when the project is built.

## Figures and Analysis

The project includes:

1. Adult obesity prevalence by state in 2015
2. Adult obesity trends from 2011–2015 for selected states
3. Adult obesity prevalence by gender in selected states
4. Relationship between obesity and physical inactivity across states
5. PCA of obesity, inactivity, aerobic activity, and healthy-weight indicators

The project also uses a linear regression trend line in the obesity and physical inactivity figure and PCA to summarize patterns across multiple health indicators.

## Building the Docker Image

From the main project directory, build the Docker image with:

```bash
docker build . -t bios611-final
```

Then start an interactive container with:

```bash
docker run --rm -it bios611-final bash
```

The project files will be located at:

```text
/home/rstudio/project
```

## Building the Project

Inside the Docker container, run:

```bash
make
```

The Makefile will automatically:

1. Decompress the CDC dataset
2. Create the `figures/` directory
3. Run the R analysis scripts
4. Generate all five figures
5. Render the final Quarto HTML report

The completed report will be located at:

```text
report/report.html
```

To remove generated files and rebuild the project from the beginning, run:

```bash
make clean
make
```

## Makefile Organization

The Makefile tracks the dependencies between the data, R scripts, figures, and final report.

The compressed dataset is the starting data file. The Makefile first creates the uncompressed CSV file. The R scripts then use that file to create the figures. The final HTML report depends on all five figures and the Quarto source file.

Because these dependencies are listed in the Makefile, `make` only rebuilds files when the files they depend on have changed.

## Reproducing the Analysis

A new user can reproduce the analysis by cloning the repository, building the Docker image, starting the container, and running `make`.

```bash
git clone https://github.com/stevenrileyjr824-afk/BIOS611-FinalProject.git
cd BIOS611-FinalProject
docker build . -t bios611-final
docker run --rm -it bios611-final bash
make
```

After the build finishes, the final report will be available at:

```text
report/report.html
```

## Software

The analysis is completed in R using packages including:

- `dplyr`
- `ggplot2`
- `readr`
- `tidyr`

Quarto is used to generate the final HTML report.