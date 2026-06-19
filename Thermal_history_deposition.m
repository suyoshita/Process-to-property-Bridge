
clear; clc; close all;

%% 1. Coefficients from  2016 paper (R² = 0.95 for height, 0.96 for width)
% Height: H = C1 + C2*Wf + C3*Ts + C4*Wf^2 + C5*Ts^2 + C6*Wf*Ts
C = [2.53920, -0.03233, -2.46476, 0.01576, 1.35431, -0.11455];

% Width:  W = D1 + D2*Wf + D3*Ts + D4*Wf^2 + D5*Ts^2 + D6*Wf*Ts
D = [6.28449, -0.93653, -1.47948, 0.11326, 0.79371, -0.25230];

%% 2. Parameter ranges
Wf = 5:0.5:8;      % wire feed (m/min)
Ts = 0.6:0.05:1.1; % torch speed (m/min)

%% 3. Computing bead geometry and cooling rate
for i = 1:length(Wf)
    for j = 1:length(Ts)
        H(i,j) = C(1) + C(2)*Wf(i) + C(3)*Ts(j) + C(4)*Wf(i)^2 + C(5)*Ts(j)^2 + C(6)*Wf(i)*Ts(j);
        W(i,j) = D(1) + D(2)*Wf(i) + D(3)*Ts(j) + D(4)*Wf(i)^2 + D(5)*Ts(j)^2 + D(6)*Wf(i)*Ts(j);
        CR(i,j) = Ts(j) / (H(i,j) + 0.01);  % cooling rate estimate
    end
end


save('thermal_history_data.mat', 'Wf', 'Ts', 'CR', 'H', 'W');
figure('Position', [100, 100, 900, 700]);

subplot(2,2,1); surf(Ts, Wf, H); xlabel('Torch Speed'); ylabel('Wire Feed'); zlabel('Height (mm)'); title('Bead Height'); colorbar; grid on;
subplot(2,2,2); surf(Ts, Wf, W); xlabel('Torch Speed'); ylabel('Wire Feed'); zlabel('Width (mm)'); title('Bead Width'); colorbar; grid on;
subplot(2,2,3); surf(Ts, Wf, CR); xlabel('Torch Speed'); ylabel('Wire Feed'); zlabel('Cooling Rate'); title('Cooling Rate'); colorbar; grid on;
subplot(2,2,4); 
hold on;
for i = 1:length(Wf)
    plot(Ts, CR(i,:), 'LineWidth', 2);
end
hold off;
xlabel('Torch Speed'); ylabel('Cooling Rate'); title('CR vs Torch Speed'); legend(arrayfun(@(x) sprintf('Wf=%.1f', x), Wf, 'UniformOutput', false), 'Location', 'best'); grid on;

saveas(gcf, 'thermal_history_analysis.png');
disp('Done! Files saved: thermal_history_data.mat and thermal_history_analysis.png');