clc; clear all

% Open-loop identification
% Identification using experimental data
% Load experiment files
load Tempo_Exp.mat;
load Pos_Exp.mat;
%
V_inicial=0; % Initial input value
V_final=20; % Final input value
Delta_V=V_final-V_inicial; % Input variation

% Experimental data
Tempo=Tempo_Exp;
Pos=Pos_Exp;
Pwm=20;

% Data processing
Pos_offset=Pos-min(Pos);
Delta_Saida=max(Pos)-min(Pos);
Delta_Entrada=Delta_V;
% Parameter calculation
% Delay calculation
vidx = find(Pos_offset >= 0, 1, 'first');
teta=Tempo(vidx);
% teta(teta==0)=50*mean(diff(Tempo));
% Dt at 50% of the maximum output value
Pos_s=Pos_offset(vidx:end);
Tempo_s=Tempo(vidx:end);
yDt=(50/100)*max(Pos_s); % 50% of the maximum output value
vidx = find(Pos_s >= yDt, 1, 'first');
Dt=Tempo_s(vidx); % Delta t
% Reduced transfer function: G = k*e^(-teta*s)/s
K=yDt/(Dt*Delta_Entrada);
G=tf(K, [1 0], 'InputDelay', teta)
opt = stepDataOptions('StepAmplitude',Delta_Entrada);
t=0:0.01:max(Tempo); % same step time as Simulink
[y,t] = step(G,t,opt); % step response with the given amplitude
figure(1);
plot(t,y,'--','MarkerSize',2)
hold on;
plot(Tempo,Pos,'k','LineWidth',0.5)
legend('T_{ident.}','T_{med.}');
xlabel('Tempo[s]');
ylabel('\Delta Pos [mm]');
title('Ensaio em MA - Identificação SM');
grid on;
