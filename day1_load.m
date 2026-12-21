% day1_load.m - load one EDF recording and plot the first 5 s of channel 1
% Run from the eeg-project folder (check with pwd).

info = edfinfo('data/S001R01.edf');       % file metadata (channels, units, duration)
data = edfread('data/S001R01.edf');       % timetable: one column per channel
ch   = data.Properties.VariableNames;     % channel names

x  = vertcat(data.(ch{1}){:});            % join the 1-second cells into one vector
fs = 160;                                 % sampling rate (Hz)
t  = (0:numel(x)-1) / fs;                 % time axis (s)
n  = 5*fs;                                % first 5 seconds

figure
plot(t(1:n), x(1:n))
xlabel('Time (s)'); ylabel('Voltage (\muV)')
title([ch{1} ' - S001R01 (eyes open), first 5 s'], 'Interpreter', 'none')
exportgraphics(gcf, 'figures/day1_raw_ch1.png', 'Resolution', 200)
