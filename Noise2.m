% Data
Freq = [50, 60, 70, 80, 90, 100, 110, 120, 130, 140, 150, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000];
Mag_decibels = [-1.757348505, 1.676294298, 2.19243957, 2.652511305, 2.952054425, 4.185192446, 4.946902734, 4.946902734, 5.596813932, 5.81129124, 6.123392706, 5.70471457, 4.311996007, 7.089486298, 4.946902734, 4.560181166, 4.919648587, 5.487556018, 5.376906246, 6.424667635, 10.12821262, 13.43765828, 7.999105998, -2.693971478, -10.65277165, 2.642346425, -2.693971478, -8.958279673, -13.60973197];
Phase = [157, 147, 122, 117, 100, 92.7, 83.6, 79.9, 69.9, 66.7, 63, 34.9, 16.9, -2.14, -17, -18.9, -1.25, -11.6, -9.31, -10.8, -79.6, -160, -263.2, -324.3, -230, -326.5, -395.8, -441.3, -430.7];
Freq = Freq';
Mag_decibels = Mag_decibels';
Phase = Phase';

% Frequency vs Magnitude (decibels) in log scale
figure;
semilogx(Freq, Mag_decibels, '-o');
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Frequency vs Magnitude (decibels) in Log Scale');
grid on;

% Frequency vs Phase in log scale
figure;
semilogx(Freq, Phase, '-o');
xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
title('Frequency vs Phase in Log Scale');
grid on;

% Frequency vs mag_shift in log scale
% figure;
% semilogx(Freq, mag_shift, '-o');
% xlabel('Frequency (Hz)');
% ylabel('Mag shift(decibels)');
% title('Frequency vs Mag_shift in Log Scale');
% grid on;
% 
% c= 10^(-6);
% r1 = 100*10^(4);
% r2 = 1.8*10^(4);
% n1 = 23.21;
% n2 = 23.21 * 1000/0.707;
% n3= 23.21 * 1000^(2);
% d1= 1;
% d2= 2500;
% d3= 1000^(2);

% Define the transfer function
 % numerator = [n1, n2,n3];          % Define the numerator coefficients
 % denominator = [d1,d2,d3]; % Define the denominator coefficients
% 
 % numerator = [1,500/1.5,250000];          % Define the numerator coefficients
 % denominator = [1, 2500,250000]; % Define the denominator coefficients


C1 = 0   
C = 3e-9    
R1 = 10000  
R2 = 10000   
R3 = 100    
R = 1000    
r = 1000     
Q = 0.82


numerator = [(C1 / C)^2, (1 / C) * (1 / R1 - r / (R * R3)), 1 / ((C^2) * R * R2)]
denominator = [1,1 / (Q * C * R),1 / ((C*2) * R*2)]

% Create the transfer function
sys = tf(numerator, denominator);

% Obtain Bode plot data specifically at given frequencies
% Convert frequencies from Hz to rad/s for Bode
Freq_rad = 2 * pi * Freq;  % Convert to radians per second
% Calculate Bode response at specified frequencies
[mag_lag, phase_lag, freq_lag] = bode(sys, Freq_rad); 


% Reshape data (Bode function output is 3D, so we need to squeeze to 2D)
mag_lag = squeeze(mag_lag);           % Magnitude in absolute units
phase_lag = squeeze(phase_lag);       % Phase in degrees
freq_lag = squeeze(freq_lag);         % Frequency in rad/s

% Convert magnitude to decibels
%mag_db_lag = 20 * log10(mag_lag);

% Create a table to display data
bode_table = table(freq_lag, mag_lag, phase_lag, ...
    'VariableNames', {'Frequency (rad/s)', 'Magnitude (dB)', 'Phase (degrees)'});

% Display table
disp(bode_table);
% Plot Bode plot (Magnitude and Phase in Log Scale)
figure;
bode(sys);
grid on;
title('Bode Plot of the Transfer Function');

mag_combined = mag_lag + Mag_decibels;
phase_combined = phase_lag + Phase;
freq_combined = Freq;


% Frequency vs Magnitude in log scale
figure;
semilogx(freq_combined, mag_combined, '-o');
xlabel('Frequency (Hz)');
ylabel('Mag(db)');
title('Frequency vs Magnitude in Log Scale');
grid on;

% Frequency vs Magnitude in log scale
figure;
semilogx(freq_combined, phase_combined, '-o');
xlabel('Frequency (Hz)');
ylabel('Phase(degree)');
title('Frequency vs Phase in Log Scale');
grid on;

