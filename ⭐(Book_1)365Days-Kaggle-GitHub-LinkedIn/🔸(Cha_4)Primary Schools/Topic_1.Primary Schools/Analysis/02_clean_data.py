import pandas as pd
import os

# Define paths
# Script is now in Analysis/02_clean_data.py
# Data is in ../Core_Data/
base_path = os.path.dirname(os.path.abspath(__file__))
core_data_path = os.path.join(base_path, "..", "Core_Data")

raw_file = os.path.join(core_data_path, "02_primary_schools_raw.csv")
output_file = os.path.join(core_data_path, "01_primary_schools_electricity_access_clean.csv")

def clean_data():
    print("Loading data...")
    try:
        df = pd.read_csv(raw_file)
    except FileNotFoundError:
        print(f"Error: File not found at {raw_file}")
        return

    # Select relevant columns
    cols_to_keep = ['REF_AREA_LABEL', 'REF_AREA', 'TIME_PERIOD', 'OBS_VALUE']
    
    # Check if columns exist
    if not all(col in df.columns for col in cols_to_keep):
        print("Error: Expected columns not found.")
        print("Available columns:", df.columns)
        return

    df_clean = df[cols_to_keep].copy()
    
    # Rename columns
    df_clean.rename(columns={
        'REF_AREA_LABEL': 'Country_Name',
        'REF_AREA': 'Country_Code',
        'TIME_PERIOD': 'Year',
        'OBS_VALUE': 'Electricity_Access_Percent'
    }, inplace=True)

    # Basic Cleaning
    # 1. Round percentage to 2 decimal places for readability
    df_clean['Electricity_Access_Percent'] = df_clean['Electricity_Access_Percent'].round(2)

    # 2. Sort by Country and Year
    df_clean.sort_values(by=['Country_Name', 'Year'], inplace=True)

    # 3. Check for missing values
    print("Missing values before drop:")
    print(df_clean.isnull().sum())
    df_clean.dropna(subset=['Electricity_Access_Percent', 'Country_Name'], inplace=True)

    # Save
    df_clean.to_csv(output_file, index=False)
    print(f"Cleaned data saved to: {output_file}")
    print("Sample data:")
    print(df_clean.head())

if __name__ == "__main__":
    clean_data()
