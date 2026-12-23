# EEG signal processing in MATLAB

Exploring how the brain's alpha rhythm changes between eyes-open and eyes-closed resting states, using public EEG recordings.

## Data
[EEG Motor Movement/Imagery Dataset](https://physionet.org/content/eegmmidb/1.0.0/) (PhysioNet). 64 channels, 160 Hz, EDF+ format.
Runs used so far: `S001R01` (eyes open, 1 min) and `S001R02` (eyes closed, 1 min).
The `.edf` files are not included in this repo; download them from PhysioNet into `data/`.

## Progress
- [x] Day 1: load an EDF file and plot raw voltage for one channel

![Raw EEG, channel Fc5, first 5 s of S001R01](figures/day1_raw_ch1.png)

- [x] Day 2: Band-pass filter (1-40 Hz)

![Raw vs band-pass filtered, Oz, eyes closed](figures/day2_raw_vs_filtered.png)

- [x] Day 3: Power spectrum (eyes open vs closed) on Oz (O1 and O2 still to do). Clear surge in power in alpha region (10Hz) when eyes are closed

![Oz power spectrum, eyes open vs closed](figures/day3_spectrum_oz.png)

- [ ] Alpha band power comparison across subjects
- [ ] Motor imagery: mu rhythm desynchronisation

## Requirements
MATLAB with the Signal Processing Toolbox.

## Structure
```
data/      raw .edf files (not tracked)
scripts/   MATLAB scripts
figures/   saved plots
```

## Notes and limitations
- The reference electrode is not stated on the dataset page; to be checked in the BCI2000 paper (Schalk et al., 2004) before any re-referencing.
- Only one subject analysed so far (S001); results may not generalise.
- Recordings are 1 minute each, so spectral estimates are fairly noisy.
- No artifact removal yet (e.g. eye blinks, muscle activity).
