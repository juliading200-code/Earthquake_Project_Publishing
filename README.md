# Earthquake FNO Educational App

This project includes a Streamlit app that visualizes earthquake-driven structural response and compares ground-truth simulation outputs against available Fourier Neural Operator (FNO) predictions.

## Deployment-friendly data flow

The full MATLAB dataset is too large for typical cloud deployment limits. The workflow is:

1. Preprocess locally once from large MAT files.
2. Save a small demo subset to `data/app_demo_data.npz`.
3. Run/deploy the Streamlit app using only that NPZ file.

## Files used by the deployed app

- `streamlit_app.py`
- `data/app_demo_data.npz`
- `requirements.txt`

The deployed app does **not** require `dataset_EQ.mat`.

## Create demo data locally

Run this on a machine that has the full source MAT files:

```powershell
python make_demo_data.py
```

This script:

- Loads `dataset_EQ.mat` and `train_test_index.mat` with `scipy.io.loadmat`.
- Computes PGA for all records.
- Assigns USGS ShakeMap intensity categories.
- Selects three representative records using category-based logic.
- Extracts only required arrays (ground motion, six-floor actual response, matched FNO predictions, metadata).
- Writes `data/app_demo_data.npz`.

## Run the app

```powershell
streamlit run streamlit_app.py
```

## Notes

- `dataset_EQ.mat` is intentionally gitignored so it stays local.
- If FNO predictions are single-channel, the app compares only the matching floor channel.
