options(repos = c(CRAN = "https://cloud.r-project.org"))

# Install remotes if necessary
if (!requireNamespace("remotes", quietly = TRUE)) {
    install.packages("remotes")
}

# Package versions used in the benchmarks
packages <- c(
    "TreeDist" = "2.15.0",
    "treespace" = "1.1.4.4",
    "rwty" = "1.0.3"
)

# Install the required versions
for (pkg in names(packages)) {

    version <- packages[[pkg]]

    if (!requireNamespace(pkg, quietly = TRUE) ||
        as.character(packageVersion(pkg)) != version) {

        remotes::install_version(
            pkg,
            version = version,
            dependencies = NA,
            upgrade = "never"
        )
    }
}

# Verify installations
for (pkg in names(packages)) {
    stopifnot(
        as.character(packageVersion(pkg)) == packages[[pkg]]
    )

    message(pkg, ": ", packageVersion(pkg))
}

message("All required R packages installed successfully.")