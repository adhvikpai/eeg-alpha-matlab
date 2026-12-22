% day2_filter.m - band-pass filter Oz (eyes open vs closed) and plot raw vs filtered
% Run from the repo top folder (check with pwd).

[x1, fs] = load_channel('data/S001R01.edf', 'Oz__');   % eyes open
[x2, ~]  = load_channel('data/S001R02.edf', 'Oz__');   % eyes closed
y1 = bandpass(x1, [1 40], fs);
y2 = bandpass(x2, [1 40], fs);
t  = (0:numel(y1)-1) / fs;
n  = 5*fs;                                  % first 5 seconds

fig = figure;

subplot(2,1,1)
plot(t(1:n), x2(1:n))
title('Oz, eyes closed (S001R02): raw', 'Interpreter', 'none')
ylabel('Voltage (\muV)')

subplot(2,1,2)
plot(t(1:n), y2(1:n))
title('Oz, eyes closed (S001R02): band-pass 1-40 Hz', 'Interpreter', 'none')
xlabel('Time (s)')
ylabel('Voltage (\muV)')

exportgraphics(fig, 'figures/day2_raw_vs_filtered.png', 'Resolution', 200)
