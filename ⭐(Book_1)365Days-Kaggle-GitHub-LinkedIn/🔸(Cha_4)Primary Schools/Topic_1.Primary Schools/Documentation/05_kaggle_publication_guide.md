# How to Publish Your Project to Kaggle

This guide explains how to upload your restructured project to Kaggle using the prepared files.

## Phase 1: Uploading the Dataset

1.  **Go to Kaggle Datasets**: [https://www.kaggle.com/datasets](https://www.kaggle.com/datasets)
2.  Click **+ New Dataset**.
3.  **Drag & Drop Files**:
    *   Open your project folder: `Topic_1.Primary Schools/Core_Data/`
    *   Select and drag these files into the upload window:
        *   `01_primary_schools_electricity_access_clean.csv`
        *   `02_primary_schools_raw.csv`
        *   `03_WB_HCP_metadata.pdf`
4.  **Enter Metadata** (Copy-Paste from your Documentation folder):
    *   **Dataset Title**: Open `Documentation/02_Kaggle_Metadata.md` and copy the Title.
    *   **Subtitle**: Copy the Subtitle from the same file.
5.  **Create**: Click "Create" to upload.
6.  **After Upload (Description)**:
    *   On your new dataset page, click usually "Edit" or "Settings" to add the description.
    *   Open `Documentation/01_dataset_description.md` and copy the *entire content*.
    *   Paste it into the Kaggle description box.
    *   **Tags/Keywords**: Use the keywords listed in `02_Kaggle_Metadata.md`.
    *   **License**: Set to `CC BY 4.0` (as noted in `03_Citations.md`).

## Phase 2: Uploading the Notebook (Analysis)

1.  **Go to Your New Dataset Page** (created in Phase 1).
2.  Click **New Notebook** (usually a button like "New Notebook" or "Code").
3.  **Import Code**:
    *   In the notebook editor, look for "File" > "Import Notebook" or "Upload Notebook".
    *   Select your local file: `Analysis/01_primary_schools_analysis.ipynb`.
4.  **Check Data Connection**:
    *   On the right sidebar, ensure your Dataset (from Phase 1) is added as an "Input".
    *   *Note*: You might need to adjust the file path in the code slightly if Kaggle mounts the dataset differently (e.g., `/kaggle/input/your-dataset-name/...`).
5.  **Run & Save**:
    *   Run all cells to ensure it works.
    *   Click "Save Version" > "Save & Run All (Commit)".

## Phase 3: Cover Image (Optional)

*   Use the prompt in `Visuals/01_visual_prompt.md` with an AI image generator (like Midjourney or DALL-E) to create a cover image.
*   Upload this image to your Dataset Settings > "Settings" > "Image".
