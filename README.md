# Graph Diffusion History Reconstruction via Feasibility-Aware Markov Chain Monte Carlo Estimation \(KDD 2026\)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

![Illustration](assets/dash_illus_ms.png)

## Dependencies

Our code was tested under the following dependencies:

* CUDA 12.8
* `torch==2.8.0+cu128`
* `torch-geometric==2.7.0`
* `torch-scatter==2.1.2+pt28cu128`
* `torch-sparse==0.6.18+pt28cu128`
* `torch-cluster==1.6.3+pt28cu128`
* `torch-spline-conv==1.2.2+pt28cu128`
* `torch-spatiotemporal`
* `numpy==2.3.5`
* `scipy==1.17.0`
* `pandas==3.0.0`
* `scikit-learn==1.8.0`
* `networkx==3.6.1`
* `ndlib==5.1.1`
* `matplotlib==3.10.8`
* `seaborn==0.13.2`

## Usage

To reproduce our results:

    cd scripts
    ./{method}-{dataset}.sh {device}

* `{method}`: `hermes` / `dhrec` / `cri` / `ditto` / `gcn` / `gin` / `brits` / `grin` / `spin`.
  Baseline scripts are under `scripts/baselines/` with the same `{method}-{dataset}.sh` naming.
* `{dataset}`: `ba-si` / `er-si` / `oregon2-si` / `prost-si` / `farmers-si` (BrFarmers) / `pol-si` / `ba-sir` / `er-sir` / `oregon2-sir` / `prost-sir` / `covid-sir` / `heb-sir` (Hebrew).
* `{device}`: the device for PyTorch, e.g. `cuda:0` or `cpu`.

Each script specifies the hyperparameters used in the corresponding experiment.

* The original code for DHREC is designed for diffusion archaeology under its original setting, so we provide our implementation for the SI/SIR setting used here.
* The CRI paper did not publish source code, so we implemented CRI according to the paper.
* The implementations of GCN and GIN are based on PyTorch Geometric.
* For DITTO, we use it as the single-snapshot baseline described in the paper.

## Other baselines

* DHREC (Sefer and Kingsford, 2016): [paper](https://pmc.ncbi.nlm.nih.gov/articles/PMC5095933/)
* CRI (Chen et al., 2016): [paper](https://doi.org/10.1109/TNSE.2016.2523804)
* DITTO (Qiu et al., 2023): [paper](https://dl.acm.org/doi/10.1145/3580305.3599488)
* GCN (Kipf and Welling, 2017): [paper](https://arxiv.org/abs/1609.02907)
* GIN (Xu et al., 2019): [paper](https://arxiv.org/abs/1810.00826)
* BRITS (Cao et al., 2018): [paper](https://papers.neurips.cc/paper/7911-brits-bidirectional-recurrent-imputation-for-time-series.pdf)
* GRIN (Cini et al., 2022): [paper](https://openreview.net/forum?id=kOu3-S3wJ7)
* SPIN (Marisca et al., 2022): [paper](https://papers.neurips.cc/paper_files/paper/2022/file/cf70320e93c08b39b1b29a348097a376-Paper-Conference.pdf)
