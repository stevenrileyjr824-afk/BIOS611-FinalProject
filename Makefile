.PHONY: all clean

all: report/report.html

figures:
	mkdir -p figures

data/U.S._Chronic_Disease_Indicators.csv: data/U.S._Chronic_Disease_Indicators.csv.gz
	gzip -dc data/U.S._Chronic_Disease_Indicators.csv.gz > data/U.S._Chronic_Disease_Indicators.csv

figures/figure1_obesity_by_state.png: data/U.S._Chronic_Disease_Indicators.csv scripts/01_import.R | figures
	Rscript scripts/01_import.R


figures/figure2_obesity_trend.png: data/U.S._Chronic_Disease_Indicators.csv scripts/01_import.R scripts/02_figures.R | figures
	Rscript scripts/02_figures.R


figures/figure3_obesity_gender_2015.png: data/U.S._Chronic_Disease_Indicators.csv scripts/01_import.R scripts/02_figures.R | figures
	Rscript scripts/02_figures.R


figures/figure4_obesity_inactivity.png: data/U.S._Chronic_Disease_Indicators.csv scripts/01_import.R scripts/02_figures.R | figures
	Rscript scripts/02_figures.R


figures/figure5_pca_states.png: data/U.S._Chronic_Disease_Indicators.csv scripts/01_import.R scripts/03_pca.R | figures
	Rscript scripts/03_pca.R


report/report.html: report/report.qmd \
	figures/figure1_obesity_by_state.png \
	figures/figure2_obesity_trend.png \
	figures/figure3_obesity_gender_2015.png \
	figures/figure4_obesity_inactivity.png \
	figures/figure5_pca_states.png
	quarto render report/report.qmd --to html


clean:
	rm -f figures/*.png
	rm -f report/report.html
	rm -f data/U.S._Chronic_Disease_Indicators.csv