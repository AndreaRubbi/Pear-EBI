#!/usr/bin/env Rscript

library(rwty)
library(ape)
library(ggplot2)

args <- commandArgs(trailingOnly = TRUE)

input_file <- args[1]

# Read Newick trees (one per line)
tree_lines <- readLines(input_file)

trees <- lapply(tree_lines, function(x) {
    ape::read.tree(text = x)
})

class(trees) <- "multiPhylo"

rm(tree_lines)
gc()

cat("Number of trees:", length(trees), "\n")
cat("Number of taxa:", length(trees[[1]]$tip.label), "\n")

# Create an RWTY chain
chain <- list(
  trees = trees,
  name = "Random trees",
  gens.per.tree = 1
)
class(chain) <- "rwty.chain"

# Benchmark RWTY
cat("Starting RWTY benchmark...\n")

start <- Sys.time()

result <- makeplot.treespace(
  chain,
  burnin = 0,
  n.points = length(trees)
)

elapsed <- as.numeric(
  difftime(Sys.time(), start, units = "secs")
)

cat("RWTY execution time:", elapsed, "seconds\n")

# Remove connecting lines (irrelevant for random trees)
plot <- result$treespace.points.plot +
  ggplot2::geom_blank()

# Keep only the point layer
plot$layers <- Filter(
  function(layer) inherits(layer$geom, "GeomPoint"),
  plot$layers
)

