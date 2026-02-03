import os
import shutil

# Direct mapping of source files to destination paths
file_map = {
    "primary_schools_electricity_access.csv": "Core_Data/01_primary_schools_electricity_access_clean.csv",
    "WB_HCP_UISSCHBSP1WELEC.csv": "Core_Data/02_WB_primary_schools_raw.csv",
    "Primary Schools.ipynb": "Analysis/01_primary_schools_analysis.ipynb",
    "clean_data.py": "Analysis/02_clean_data.py",
    "dataset_description.md": "Documentation/01_dataset_description.md",
    "Kaggle_Metadata.md": "Documentation/02_Kaggle_Metadata.md",
    "Citations.md": "Documentation/03_Citations.md",
    "Data_Info.md": "Documentation/04_data_info.md",
    "Visual_Prompt.md": "Visuals/01_Visual_Prompt.md",
    "image_prompt.txt": "Visuals/02_image_prompt.txt",
    "WB_HCP_UISSCHBSP1WELEC.pdf": "Trash/WB_HCP_UISSCHBSP1WELEC.pdf",
    "restructure_project.ps1": "Trash/restructure_project.ps1"
}

# Create directories if they don't exist
dirs = ["Core_Data", "Analysis", "Documentation", "Visuals", "Trash"]
for d in dirs:
    if not os.path.exists(d):
        try:
            os.makedirs(d)
            print(f"Created directory: {d}")
        except Exception as e:
            print(f"Error creating directory {d}: {e}")

# Move files
for src, dst in file_map.items():
    if os.path.exists(src):
        try:
            # Handle destination directory existence check redundantly
            dst_dir = os.path.dirname(dst)
            if not os.path.exists(dst_dir):
                os.makedirs(dst_dir)
            
            shutil.move(src, dst)
            print(f"Moved: {src} -> {dst}")
        except Exception as e:
            print(f"Error moving {src}: {e}")
    else:
        print(f"Skipped (not found): {src}")

# Handle .venv separately (directory move)
if os.path.exists(".venv"):
    try:
        if os.path.exists("Trash/.venv"):
            shutil.rmtree("Trash/.venv") # overwrite
        shutil.move(".venv", "Trash/.venv")
        print("Moved .venv to Trash/")
    except Exception as e:
        print(f"Error moving .venv: {e}")

print("Restructuring complete.")
