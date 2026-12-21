# EEG signal processing in MATLAB

Exploring how the brain's alpha rhythm changes between eyes-open and eyes-closed resting states, using public EEG recordings.

## Data
[EEG Motor Movement/Imagery Dataset](https://physionet.org/content/eegmmidb/1.0.0/) (PhysioNet). 64 channels, 160 Hz, EDF+ format.
Runs used so far: `S001R01` (eyes open, 1 min) and `S001R02` (eyes closed, 1 min).
The `.edf` files are not included in this repo; download them from PhysioNet into `data/`.

## Progress
- [x] Day 1: load an EDF file and plot raw voltage for one channel
- [ ] Band-pass filter (1-40 Hz)
- [ ] Power spectrum (eyes open vs closed) on O1, Oz, O2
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
