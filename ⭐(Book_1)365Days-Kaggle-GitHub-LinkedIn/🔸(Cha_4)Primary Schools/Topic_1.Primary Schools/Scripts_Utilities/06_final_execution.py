import os
import shutil
import sys

# -----------------------------
# Configuration
# -----------------------------
# Use the directory where this script is located
project_root = os.path.dirname(os.path.abspath(__file__))

print(f"Starting cleanup in: {project_root}")

# Map folders to files. 
# Added handling for source files that might be in root OR already in subfolders/renamed.
folders = {
    "Analysis": [
        ("Primary Schools.ipynb", "01_primary_schools_analysis.ipynb"),
        ("clean_data.py", "02_clean_data.py"), # Logic below will handle if this is missing/stale
        ("04_update_notebook_path.py", "03_update_paths.py") 
    ],
    "Core_Data": [
        ("primary_schools_electricity_access.csv", "01_primary_schools_electricity_access_clean.csv"),
        ("WB_HCP_UISSCHBSP1WELEC.csv", "02_primary_schools_raw.csv"),
        ("WB_HCP_UISSCHBSP1WELEC.pdf", "03_WB_HCP_metadata.pdf")
    ],
    "Documentation": [
        ("dataset_description.md", "01_dataset_description.md"),
        ("Kaggle_Metadata.md", "02_Kaggle_Metadata.md"),
        ("Citations.md", "03_Citations.md"),
        ("Data_Info.md", "04_data_info.md")
    ],
    "Visuals": [
        ("Visual_Prompt.md", "01_visual_prompt.md"),
        ("image_prompt.txt", "02_image_prompt.txt")
    ],
    "Scripts_Utilities": [
        ("move_files.py", "01_move_files.py"),
        ("move_manual_v2.py", "02_move_manual_v2.py"),
        ("restructure_project.ps1", "03_restructure_project.ps1"),
        ("safe_cleanup.py", "04_safe_cleanup.py"),
        ("advanced_cleanup.py", "05_advanced_cleanup.py"),
        ("final_execution.py", "06_final_execution.py") # Preserve self
    ],
    "Trash": [] 
}

# -----------------------------
# Pre-Cleaning (Safety Checks)
# -----------------------------
# 1. clean_data.py: The one in Analysis is newer. The one in Root is old. 
# Use the Analysis one if available, ignore Root one.
if os.path.exists(os.path.join(project_root, "Analysis", "02_clean_data.py")):
    print("Using existing validated Analysis/02_clean_data.py")
    if os.path.exists("clean_data.py"):
        print("Removing stale root clean_data.py")
        os.remove("clean_data.py")
    # Remove from processing list so we don't look for it
    folders["Analysis"] = [x for x in folders["Analysis"] if x[0] != "clean_data.py"]

# 2. Update Path Script: Might be in Analysis already as 04...
if os.path.exists(os.path.join(project_root, "Analysis", "04_update_notebook_path.py")):
    # Move it to root temporarily so the main loop picks it up? Or just move it directly now.
    print("Found helper script in Analysis, renaming in place...")
    shutil.move(
        os.path.join(project_root, "Analysis", "04_update_notebook_path.py"),
        os.path.join(project_root, "Analysis", "03_update_paths.py")
    )
    # Remove from list
    folders["Analysis"] = [x for x in folders["Analysis"] if x[0] != "04_update_notebook_path.py"]


# -----------------------------
# Create Folders
# -----------------------------
for folder in folders:
    folder_path = os.path.join(project_root, folder)
    os.makedirs(folder_path, exist_ok=True)

# -----------------------------
# Move and Rename Files
# -----------------------------
all_mapped_new_names = []
for folder, files in folders.items():
    for src_name, new_name in files:
        all_mapped_new_names.append(new_name)
        
        src_path = os.path.join(project_root, src_name)
        dst_path = os.path.join(project_root, folder, new_name)
        
        # Check subfolder logic: if source not in root, maybe it's in the destination folder already?
        # The user's list implies source is root. 
        
        if os.path.exists(src_path):
            if os.path.exists(dst_path):
                print(f"Destination exists: {dst_path}. Removing source {src_name}")
                os.remove(src_path)
            else:
                try:
                    shutil.move(src_path, dst_path)
                    print(f"Moved {src_name} -> {folder}/{new_name}")
                except Exception as e:
                    print(f"Error moving {src_name}: {e}")
        else:
            # Check if it is already at destination
             if os.path.exists(dst_path):
                 print(f"File already at destination: {folder}/{new_name}")
             else:
                 print(f"Source file not found: {src_name}")

# -----------------------------
# Move Remaining Unmapped Files to Trash
# -----------------------------
# We must exclude the folders themselves and the mapped files
folder_names = list(folders.keys())
excluded = folder_names + all_mapped_new_names + ["final_execution.py"] # Don't trash self while running

for file in os.listdir(project_root):
    file_path = os.path.join(project_root, file)
    
    # Check if it's a directory (and one of our main folders)
    if os.path.isdir(file_path):
        if file in folder_names:
            continue
        # If it's some other folder, maybe Trash it?
        # Let's be safe and only trash files.
        continue

    # It's a file
    if file not in all_mapped_new_names and file != "final_execution.py":
        trash_path = os.path.join(project_root, "Trash", file)
        try:
            shutil.move(file_path, trash_path)
            print(f"Moved unmapped file to Trash: {file}")
        except Exception as e:
            print(f"Error trashing {file}: {e}")

print("Cleanup Completed.")
