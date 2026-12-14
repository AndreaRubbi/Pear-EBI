library("ape")
library("TreeDist")

args = commandArgs(trailingOnly=TRUE)
print(args[1])
#st1<-read.tree(args[1])

# Read and parse each Newick tree individually
tree_lines <- readLines(args[1])
st1 <- lapply(tree_lines, function(x) read.tree(text = x))
class(st1) <- "multiPhylo"

# Free memory occupied by the raw Newick strings
rm(tree_lines)
gc()

distances <- RobinsonFoulds(st1)
mapping <- cmdscale(distances, k = 3)

plot(mapping,
     asp = 1, # Preserve aspect ratio - do not distort distances
     ann = FALSE, axes = FALSE, # Don't label axes: dimensions are meaningless
     col = c(1:args[2]), pch = 16
     )
print('Done!')



