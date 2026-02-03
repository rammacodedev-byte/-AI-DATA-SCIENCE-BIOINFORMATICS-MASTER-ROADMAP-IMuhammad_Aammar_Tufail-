import os
import shutil
import time

# --- Configuration ---
# Use raw string for base path with emojis
base_path = r"c:\Coding\-AI-DATA-SCIENCE-BIOINFORMATICS-MASTER-ROADMAP-IMuhammad_Aammar_Tufail-\⭐(Book_1)365 Days_ Kaggle, GitHub & LinkedIn\🔸(Cha_4)Primary Schools\Topic_1.Primary Schools"

# Define Directory Structure
dirs = [
    "Analysis",
    "Core_Data",
    "Documentation",
    "Visuals",
    "Scripts_Utilities",
    "Trash"
]

# Define Moves: (Source Path, Destination Path)
# Paths are relative to base_path
moves = {
    # Core Data
    "WB_HCP_UISSCHBSP1WELEC.csv": "Core_Data/02_primary_schools_raw.csv",
    "WB_HCP_UISSCHBSP1WELEC.pdf": "Core_Data/03_WB_HCP_metadata.pdf",
    
    # Analysis
    "Primary Schools.ipynb": "Analysis/01_primary_schools_analysis.ipynb",
    "Analysis/04_update_notebook_path.py": "Analysis/03_update_paths.py",
    # Note: Analysis/02_clean_data.py is already correctly named/located, but we check it.
    
    # Scripts & Utilities
    "move_files.py": "Scripts_Utilities/01_move_files.py",
    "move_manual_v2.py": "Scripts_Utilities/02_move_manual_v2.py",
    "restructure_project.ps1": "Scripts_Utilities/03_restructure_project.ps1",
    "safe_cleanup.py": "Scripts_Utilities/04_safe_cleanup.py",
    
    # Visuals (Consolidating root files if they exist, though they were copied previously)
    # If root files exist, move them to overwrite or trash? 
    # User said "Remove Redundancy". 
    # We will assume subfolders are truth. We will TRASH root duplicates.
}

# Define Trash: Files that should be removed if found in Root
# (Because they exist in subfolders or are obsolete)
trash_files = [
    "Citations.md",          # Exists in Documentation/
    "Data_Info.md",          # Exists in Documentation/
    "Kaggle_Metadata.md",    # Exists in Documentation/
    "Visual_Prompt.md",      # Exists in Visuals/
    "dataset_description.md",# Exists in Documentation/
    "image_prompt.txt",      # Exists in Visuals/
    "clean_data.py",         # Exists in Analysis/
    "primary_schools_electricity_access.csv", # Exists in Core_Data/
    "advanced_cleanup.py"    # Will move itself to Scripts_Utilities/05... at end?
]

def log(msg):
    print(f"[CLEANUP] {msg}")

def safe_move(src, dest):
    src_p = os.path.join(base_path, src)
    dest_p = os.path.join(base_path, dest)
    
    if not os.path.exists(src_p):
        log(f"Skipping move: Source not found {src}")
        return

    # Ensure dest dir exists
    deploy_dir = os.path.dirname(dest_p)
    if not os.path.exists(deploy_dir):
        os.makedirs(deploy_dir, exist_ok=True)
    
    if os.path.exists(dest_p):
        log(f"Destination exists: {dest}. Trashing source {src}.")
        trash_p = os.path.join(base_path, "Trash", os.path.basename(src))
        try:
            shutil.move(src_p, trash_p)
        except Exception as e:
            log(f"Error trashing {src}: {e}")
    else:
        log(f"Moving {src} -> {dest}")
        try:
            shutil.move(src_p, dest_p)
        except Exception as e:
            log(f"Error moving {src}: {e}")

def main():
    log("Starting Advanced Cleanup...")
    
    # 1. Create Directories
    for d in dirs:
        p = os.path.join(base_path, d)
        os.makedirs(p, exist_ok=True)
    
    # 2. Perform Moves (Renaming/Restructuring)
    for src, dest in moves.items():
        safe_move(src, dest)
        
    # 3. Trash Redundant Files
    for f in trash_files:
        p = os.path.join(base_path, f)
        if os.path.exists(p):
            log(f"Trashing redundant file: {f}")
            dest = os.path.join(base_path, "Trash", f)
            try:
                shutil.move(p, dest)
            except Exception as e:
                log(f"Error trashing {f}: {e}")

    # 4. Handle Self (advanced_cleanup.py)
    # We want to move this script to Scripts_Utilities/05_advanced_cleanup.py
    # But we can't move a running script easily on some systems.
    # We will try to copy then schedule delete, or just copy.
    self_name = "advanced_cleanup.py"
    self_dest = "Scripts_Utilities/05_advanced_cleanup.py"
    
    # Check if we are running the script from root
    if os.path.exists(os.path.join(base_path, self_name)):
        log(f"Moving self to {self_dest}")
        try:
            shutil.copy(os.path.join(base_path, self_name), os.path.join(base_path, self_dest))
            # removing self might fail, but let's try
            # os.remove(os.path.join(base_path, self_name)) 
            # Safe bet: leave it for now or rely on user to delete root copy.
            log(f"Self copied to {self_dest}. Please delete the root version manually if it remains.")
        except Exception as e:
            log(f"Error moving self: {e}")

    log("Cleanup Complete.")

if __name__ == "__main__":
    main()
