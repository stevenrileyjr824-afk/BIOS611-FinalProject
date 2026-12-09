FROM amoselb/rstudio-m1

USER root

# Install system tools and libraries needed by the project
RUN apt-get update && apt-get install -y \
    curl \
    gzip \
    make \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    libfontconfig1-dev \
    libfreetype6-dev \
    libpng-dev \
    libjpeg-dev \
    libharfbuzz-dev \
    libfribidi-dev \
    && rm -rf /var/lib/apt/lists/*

# Install the R packages used by the analysis
RUN R -e "install.packages('tidyverse', repos='https://cloud.r-project.org')"

# Install Quarto for rendering report.qmd
RUN curl -L \
    https://github.com/quarto-dev/quarto-cli/releases/download/v1.11.9/quarto-1.11.9-linux-arm64.deb \
    -o /tmp/quarto.deb \
    && apt-get update \
    && apt-get install -y /tmp/quarto.deb \
    && rm -f /tmp/quarto.deb \
    && rm -rf /var/lib/apt/lists/*

# Set the project folder inside the container
WORKDIR /home/rstudio/project

# Copy the repository into the container
COPY . /home/rstudio/project

# Make sure the RStudio user owns the project files
RUN chown -R rstudio:rstudio /home/rstudio/project

EXPOSE 8787