# Primary Schools Electricity Access (%): Global Insights

![Project Status](https://img.shields.io/badge/Status-Completed-success)
![License](https://img.shields.io/badge/License-CC%20BY%204.0-blue)
![Data Source](https://img.shields.io/badge/Source-World%20Bank-lightgrey)

## 📌 Project Overview
This project analyzes global trends in primary school electricity access using data sourced from the World Bank. Electricity in schools is a fundamental enabler of quality education, digital literacy, and infrastructure development. This repository provides cleaned data, exploratory analysis, and visual insights into educational disparities worldwide from 1999 to 2020.

## 📂 Repository Structure

```text
Topic_1.Primary Schools/
├── 📁 Analysis/
│   ├── 01_primary_schools_analysis.ipynb   # Main Jupyter Notebook (EDA & Visuals)
│   ├── 02_clean_data.py                    # Python script for data cleaning
│   └── 03_update_paths.py                  # Helper for file path management
├── 📁 Core_Data/
│   ├── 01_primary_schools_electricity_access_clean.csv  # Processed dataset
│   ├── 02_primary_schools_raw.csv                       # Raw original data
│   └── 03_WB_HCP_metadata.pdf                           # Official metadata
├── 📁 Documentation/
│   ├── 01_dataset_description.md           # Detailed dataset context
│   ├── 02_Kaggle_Metadata.md               # SEO & publication details
│   ├── 03_Citations.md                     # License and references
│   └── 05_kaggle_publication_guide.md      # How to publish this project
├── 📁 Visuals/                             # AI visual prompts
└── 📁 Scripts_Utilities/                   # Maintenance scripts
```

## 🚀 Getting Started

### Prerequisites
*   Python 3.x
*   Jupyter Notebook or VS Code
*   Libraries: `pandas`, `numpy`, `matplotlib`, `seaborn`

### Running the Analysis
1.  **Clone/Download** this repository.
2.  Navigate to the `Analysis` folder.
3.  Open **`01_primary_schools_analysis.ipynb`**.
4.  Run all cells to reproduce the analysis and visualizations.

*Note: The raw data is automatically loaded from the `Core_Data` folder.*

## 📊 Dataset Information
*   **Source**: World Bank Education Statistics (EdStats)
*   **Time Period**: 1999 - 2020
*   **Economies**: 170+
*   **Metric**: Percentage of primary schools with access to electricity.

## 📜 License & Citation
This project is distributed under the **CC BY 4.0** license.

**Citation:**
> World Bank. (2024). *Primary schools electricity access (%)* [Data set]. World Bank Education Statistics.

---
**Author**: Muhammad Ammar Tufail (`rammacodedev`)
**Project Challenge**: 365 Days Kaggle, GitHub & LinkedIn
