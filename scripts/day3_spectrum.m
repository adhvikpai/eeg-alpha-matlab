% day3_spectrum.m - power spectrum of Oz, eyes open vs eyes closed (S001)
% Run from the repo top folder (check with pwd).

[x1, fs] = load_channel('data/S001R01.edf', 'Oz__');   % eyes open
[x2, ~]  = load_channel('data/S001R02.edf', 'Oz__');   % eyes closed
y1 = bandpass(x1, [1 40], fs);
y2 = bandpass(x2, [1 40], fs);

% Welch spectrum: 2 s segments, 1 s overlap, 0.5 Hz resolution
[p1, f] = pwelch(y1, 2*fs, fs, 2*fs, fs);   % eyes open
[p2, ~] = pwelch(y2, 2*fs, fs, 2*fs, fs);   % eyes closed

fig = figure;
plot(f, p1, 'Color', [0 0.447 0.741])       % eyes open (blue)
hold on
plot(f, p2, 'Color', [0.850 0.325 0.098])   % eyes closed (orange)
xlim([0 40])
set(gca, 'YScale', 'log')
xlabel('Frequency (Hz)')
ylabel('Power (\muV^2/Hz)')
legend('Eyes open', 'Eyes closed')
title('Oz power spectrum, S001', 'Interpreter', 'none')

exportgraphics(fig, 'figures/day3_spectrum_oz.png', 'Resolution', 200)
