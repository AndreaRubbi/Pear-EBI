__author__ = "Andrea Rubbi, Samuel Martin, Nick Goldman"
# ──────────────────────────────────────────────────────────────────────────────
import numpy as np
import pandas as pd
from skbio.stats.ordination import pcoa as PCOA
from scipy.spatial.distance import pdist, squareform
from .emb_quality import DRM, pear_correlation


# ──────────────────────────────────────────────────────────────────────────────
# ─── PCoA N COMPONENTS ─────────────────────────────────────────────────────────
def pcoa(
    distance_matrix,
    n_components,
    metadata=None,
    quality=False,
    report=False,
    output="./PCoA_Embedding.csv",
):
    """embed distance_matrix in n_components with Principal Coordinate Analysis (PCoA)

    Args:
        distance_matrix (pandas.DataFrame): distance_matrix
        n_components (int): number of desired components
        metadata (pandas.DataFrame, optional): metadata of elements. Defaults to None.

    Returns:
        components (numpy.array): coordinates of samples represented in distance matrix, on principal coordinates axes
    """
    ordination = PCOA(distance_matrix, dimensions=n_components, method="fsvd", seed=1)
    components = ordination.samples.to_numpy()
    pd.DataFrame(components).to_csv(output, header=False, index=False)

    if report:
        Xr = squareform(pdist(components, metric="euclidean"))
        qu_re = DRM(distance_matrix, components, Xr)
    else:
        qu_re = None

    if quality:
        total_var = 100.0 * ordination.proportion_explained.sum(min_count=1)
        return (
            components,
            total_var,
            pear_correlation(distance_matrix, components),
            qu_re,
        )

    return components
