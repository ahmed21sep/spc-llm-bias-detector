# LLM Output Bias Drift Monitoring (SPC Framework)

Quantitative bias drift and variance detection engine built for Large Language Model (LLM) evaluation pipelines using Statistical Process Control (SPC).

## Overview
* **Objective:** Monitor evaluation metric variance and detect statistical anomalies in LLM output scores across sequential testing batches.
* **Methodology:** Implemented a +3 Sigma Upper and Lower Control Limit (UCL/LCL) framework in R (`tidyverse`, `ggplot2`).
* **Use Case:** Flags out-of-control model evaluation runs (e.g., parameter drift, prompt degradation, or algorithmic bias shifts) prior to production deployment.

## Files
* `spc_bias_detector.R` - Complete analytical script and synthetic evaluation generator.
* `spc_bias_drift_plot.pdf` - Control chart visualization of detected evaluation anomalies.
