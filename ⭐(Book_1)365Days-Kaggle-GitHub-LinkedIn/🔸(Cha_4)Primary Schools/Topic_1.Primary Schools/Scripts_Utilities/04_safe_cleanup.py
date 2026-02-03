import os
import shutil

# Correct Handling of Emojis in Path
base_path = r"c:\Coding\-AI-DATA-SCIENCE-BIOINFORMATICS-MASTER-ROADMAP-IMuhammad_Aammar_Tufail-\⭐(Book_1)365 Days_ Kaggle, GitHub & LinkedIn\🔸(Cha_4)Primary Schools\Topic_1.Primary Schools"
trash_dir = os.path.join(base_path, "Trash")

# Map files to their Final Locations (if not Trash)
# If destination exists, source goes to Trash.
# If destination does NOT exist, source goes to Destination.
file_moves = {
    "WB_HCP_UISSCHBSP1WELEC.csv": "Core_Data/00_WB_HCP_UISSCHBSP1WELEC_raw.csv",
    "Primary Schools.ipynb": "Analysis/01_Primary_Schools.ipynb",
    "WB_HCP_UISSCHBSP1WELEC.pdf": "Documentation/05_WB_HCP_Report.pdf", 
}

# Files to explicitly Trash
files_to_trash = [
    "Citations.md",
    "Data_Info.md",
    "Kaggle_Metadata.md",
    "Visual_Prompt.md",
    "clean_data.py",
    "dataset_description.md",
    "image_prompt.txt",
    "move_files.py",
    "move_manual_v2.py",
    "primary_schools_electricity_access.csv", 
    "restructure_project.ps1",
    "safe_cleanup.py" # Self-move at the end? Maybe risky. Let's skip self for now.
]

def safe_move(src_filename, target_rel_path=None):
    src_path = os.path.join(base_path, src_filename)
    
    if not os.path.exists(src_path):
        print(f"Skipping (Not Found): {src_filename}")
        return

    if target_rel_path:
        dest_path = os.path.join(base_path, target_rel_path)
        dest_dir = os.path.dirname(dest_path)
        
        if os.path.exists(dest_path):
            print(f"Destination exists for {src_filename} at {target_rel_path}. Moving source to Trash.")
            target_is_trash = True
        else:
            # Create dest dir if needed
            os.makedirs(dest_dir, exist_ok=True)
            print(f"Moving {src_filename} to {target_rel_path}...")
            target_is_trash = False
            final_dest = dest_path
    else:
        target_is_trash = True

    if target_is_trash:
        final_dest = os.path.join(trash_dir, src_filename)
        print(f"Trashing {src_filename}...")

    try:
        shutil.move(src_path, final_dest)
        print(f"Success: Moved {src_filename}")
    except Exception as e:
        print(f"Error moving {src_filename}: {e}")

# Process Mapped Files
for src, dest in file_moves.items():
    safe_move(src, dest)

# Process Trash Files
for src in files_to_trash:
    safe_move(src)

print("Cleanup script completed.")
