# PowerShell script to restructure the Primary Schools project

# 1. Create Directories
New-Item -ItemType Directory -Force -Path "Core_Data"
New-Item -ItemType Directory -Force -Path "Analysis"
New-Item -ItemType Directory -Force -Path "Documentation"
New-Item -ItemType Directory -Force -Path "Visuals"
New-Item -ItemType Directory -Force -Path "Trash"

# 2. Move and Rename Files
# Core Data
if (Test-Path "primary_schools_electricity_access.csv") { Move-Item "primary_schools_electricity_access.csv" "Core_Data\01_primary_schools_electricity_access_clean.csv" -Force }
if (Test-Path "WB_HCP_UISSCHBSP1WELEC.csv") { Move-Item "WB_HCP_UISSCHBSP1WELEC.csv" "Core_Data\02_WB_primary_schools_raw.csv" -Force }

# Analysis
if (Test-Path "Primary Schools.ipynb") { Move-Item "Primary Schools.ipynb" "Analysis\01_primary_schools_analysis.ipynb" -Force }
if (Test-Path "clean_data.py") { Move-Item "clean_data.py" "Analysis\02_clean_data.py" -Force }

# Documentation
if (Test-Path "dataset_description.md") { Move-Item "dataset_description.md" "Documentation\01_dataset_description.md" -Force }
if (Test-Path "Kaggle_Metadata.md") { Move-Item "Kaggle_Metadata.md" "Documentation\02_Kaggle_Metadata.md" -Force }
if (Test-Path "Citations.md") { Move-Item "Citations.md" "Documentation\03_Citations.md" -Force }
if (Test-Path "Data_Info.md") { Move-Item "Data_Info.md" "Documentation\04_data_info.md" -Force }

# Visuals
if (Test-Path "Visual_Prompt.md") { Move-Item "Visual_Prompt.md" "Visuals\01_Visual_Prompt.md" -Force }
if (Test-Path "image_prompt.txt") { Move-Item "image_prompt.txt" "Visuals\02_image_prompt.txt" -Force }

# Trash
if (Test-Path "WB_HCP_UISSCHBSP1WELEC.pdf") { Move-Item "WB_HCP_UISSCHBSP1WELEC.pdf" "Trash\" -Force }
if (Test-Path ".venv") { Move-Item ".venv" "Trash\" -Force }

Write-Host "Project structure updated successfully!"
