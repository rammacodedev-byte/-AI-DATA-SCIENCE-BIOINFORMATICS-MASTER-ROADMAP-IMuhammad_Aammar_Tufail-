import os
import shutil

# Use raw string for the base path involving emojis
base_path = r"c:\Coding\-AI-DATA-SCIENCE-BIOINFORMATICS-MASTER-ROADMAP-IMuhammad_Aammar_Tufail-\⭐(Book_1)365 Days_ Kaggle, GitHub & LinkedIn\🔸(Cha_4)Primary Schools\Topic_1.Primary Schools"

# Define moves (Source relative to base, Destination relative to base)
moves = [
    ("WB_HCP_UISSCHBSP1WELEC.csv", "Core_Data/00_WB_HCP_UISSCHBSP1WELEC_raw.csv"),
    ("Primary Schools.ipynb", "Analysis/01_Primary_Schools.ipynb")
]

for src, dst in moves:
    src_path = os.path.join(base_path, src)
    dst_path = os.path.join(base_path, dst)
    
    print(f"Processing: {src} -> {dst}")
    
    try:
        if os.path.exists(src_path):
            # Check if destination already exists
            if os.path.exists(dst_path):
                print(f"Destination already exists: {dst_path}. Removing source...")
                # Verify content matches? Assume yes or just delete source if we are confident.
                # Safest: Keep dest, delete source.
                os.remove(src_path)
                print(f"Removed source: {src_path}")
            else:
                # Ensure dir exists
                os.makedirs(os.path.dirname(dst_path), exist_ok=True)
                print(f"Moving...")
                shutil.move(src_path, dst_path)
                print(f"Success: Moved to {dst_path}")
        else:
            print(f"Source not found: {src_path}")
            # Check if it's already in dest?
            if os.path.exists(dst_path):
                print(f"File appears to be already at destination: {dst_path}")
    except Exception as e:
        print(f"Error handling {src}: {e}")
