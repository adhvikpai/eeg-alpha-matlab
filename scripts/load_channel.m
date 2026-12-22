function [x, fs] = load_channel(filename, chname)
% LOAD_CHANNEL  Return one EEG channel from an EDF file as a vector.
data = edfread(filename);
ch   = data.Properties.VariableNames;
idx  = find(strcmp(ch, chname));          % position of the requested channel
x    = vertcat(data.(ch{idx}){:});        % join the 1-second cells
fs   = 160;                               % sampling rate (Hz)
end
