# Benchmarking with Snakemake

We use Snakemake to automate the benchmarking of PEAR, TreeDist, TreeSpace, and RWTY.

## Benchmarking pipeline

The pipeline consists of the following steps:

1. Generation of random tree sets containing N trees, each with M tips.
2. Analysis with PEAR.
3. Analysis with TreeDist.
4. Analysis with TreeSpace.
5. Analysis with RWTY.

## Experimental design

The numbers of trees (N) and tips (M) range from 1,000 to 15,000 in increments of 2,000. Ten independent replicates are generated for each combination of N and M.

## Software requirements

All software packages used for benchmarking, including PEAR, TreeDist, TreeSpace, and RWTY, together with their Python and R dependencies, should be installed in a Conda environment named `pear_benchmark`.

The benchmarking scripts are executed within this environment using `conda run -n pear_benchmark`, ensuring that the appropriate software installations are used independently of any system-wide installations.

## Installation

These instructions assume that Conda is installed and that the PEAR repository has been cloned or downloaded. Start from the root of the PEAR repository.

### Create the benchmarking environment

```bash
conda env create -n pear_benchmark -f benchmark_tests/environment.yml
conda activate pear_benchmark
```

### Install PEAR and the additional R packages

Install PEAR from the repository and install the R packages required for benchmarking (installing R packages could take some time):

```bash
python -m pip install .
Rscript benchmark_tests/install_R_packages.R
```

### Create the Snakemake environment

Snakemake is installed in a separate Conda environment, which can be created using:

```bash
conda deactivate
conda create -n snakemake -c conda-forge python=3.12 snakemake snakemake-executor-plugin-slurm
```

Activate the Snakemake environment before executing the pipeline:

```bash
conda activate snakemake
```

## Running the pipeline

The benchmarking workflow is defined in the `Snakefile`. All commands below should be executed from the benchmarking directory, with the `snakemake` environment active.

From the repository root, enter the benchmarking directory and perform a dry run:

```bash
cd benchmark_tests
snakemake --dry-run
```

The full workflow can require substantial memory and runtime, particularly for the largest tree sets. Adjust the number of concurrent jobs to suit the available resources.

### Local execution

To execute the pipeline locally using up to four CPU cores:

```bash
snakemake --cores 4 --keep-going
```

### Execution on an HPC cluster using SLURM

Submit the workflow using:

```bash
snakemake --executor slurm --jobs 20 --keep-going
```

This allows Snakemake to manage up to 20 concurrent jobs, with individual resource requirements specified in the `Snakefile`. The number of concurrent jobs can be adjusted according to available computational resources and cluster restrictions.


## Benchmarking results

Runtime and peak memory usage are recorded using Snakemake's built-in benchmarking functionality. Individual benchmark reports are stored in the `benchmarks` directory.

Runtime is measured in seconds, and peak resident memory usage is recorded in MiB.


## Reproducing the benchmarking figure

The benchmarking figure can be reproduced by executing the `plots.ipynb` Jupyter notebook. The notebook requires NumPy and Matplotlib and should be executed with the root of the PEAR repository as the working directory.