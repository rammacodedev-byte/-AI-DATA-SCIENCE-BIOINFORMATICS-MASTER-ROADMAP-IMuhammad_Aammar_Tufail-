import json
import os

# Defines path relative to this script (Analysis folder)
notebook_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "01_primary_schools_analysis.ipynb")

print(f"Looking for notebook at: {notebook_path}")

if not os.path.exists(notebook_path):
    print("Notebook not found. Please ensure 'advanced_cleanup.py' has been executed first.")
    exit(1)

try:
    with open(notebook_path, 'r', encoding='utf-8') as f:
        nb = json.load(f)

    found = False
    for cell in nb.get('cells', []):
        if cell.get('cell_type') == 'code':
            source = cell.get('source', [])
            new_source = []
            for line in source:
                # Check for either original or intermediate path
                if 'raw_file =' in line and 'csv' in line:
                    print(f"Found target line: {line.strip()}")
                    new_line = 'raw_file = "../Core_Data/02_primary_schools_raw.csv"\n'
                    print(f"Replacing with: {new_line.strip()}")
                    new_source.append(new_line)
                    found = True
                else:
                    new_source.append(line)
            cell['source'] = new_source

    if found:
        with open(notebook_path, 'w', encoding='utf-8') as f:
            json.dump(nb, f, indent=1)
        print("Notebook updated successfully.")
    else:
        print("Target line not found in notebook. It may have already been updated.")

except Exception as e:
    print(f"An error occurred: {e}")
