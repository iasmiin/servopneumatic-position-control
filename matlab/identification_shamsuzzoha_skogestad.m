clc;
clear all;

% Identification using experimental data
% Load experiment files
load Tempo_Exp.mat;
load Pos_Exp.mat;
V_inicial=0; % Initial input value
V_final=20; % Final input value
Delta_V=V_final-V_inicial; % Input variation

% Experimental data
Tempo=Tempo_Exp;
Pos=Pos_Exp;

% Data processing
Pos_offset=Pos-min(Pos);
Delta_Saida=max(Pos)-min(Pos);
Delta_Entrada=Delta_V;

% Shamsuzzoha and Skogestad identification method - closed loop
% Closed-loop experiment
% Experimental data
load Pos_MF_SS.txt;

Pos=Pos_MF_SS(10:30,2);
Tempo=(1:length(Pos))*0.1;
Kco=0.9; % Proportional gain
Ref=45;

figure(4)
plot(Tempo,Pos)
xlabel('Tempo [s]');ylabel('Posição [mm]');
title('Dados Brutos')

% Data processing
Pos_offset=Pos-min(Pos);
Delta_Saida=max(Pos)-min(Pos);

figure(5)
plot(Tempo,Pos_offset)
xlabel('Tempo [s]');ylabel('Posição [mm]');
title('Dados Processados')
% Maximum overshoot value
Dyp=max(Pos_offset);
vidx = find(Pos_offset >= Dyp, 1, 'first');
ytp=Tempo(vidx);
% Minimum undershoot value
Pos_s=Pos_offset(vidx:end);
Tempo_s=Tempo(vidx:end);
Dyu=min(Pos_s);
vidx = find(Pos_s <= Dyu, 1, 'first');
ytu=Tempo_s(vidx);
% Steady-state output variation
Dy=0.45*(Dyp+Dyu);
% Relative overshoot
D=(Dyp-Dy)/(Dy);
% Absolute value of relative offset
B=abs((Ref-Dy)/(Dy));
% Transfer function parameters
K=1/(Kco*B); % Process gain
r=(2*(1.152*D^2-1.607*D+1)/B);
teta=ytp*(0.309+0.209*exp(-0.61*r));
% teta=teta/2;
tau=r*teta;
%%%%%
G=tf(K, [tau 1], 'InputDelay', teta)
opt = stepDataOptions('StepAmplitude',Ref);
t=Tempo; % same step time as Simulink
Gpid=pid(Kco,0,0); % P controller used for identification
Gmf=feedback(series(Gpid,G),1); % Closed-loop transfer function
[y,t] = step(Gmf,t,opt); % step response with the given amplitude
figure(6);
plot(t,y,'--','MarkerSize',2)
hold on;
plot(Tempo,Pos_offset,'k','LineWidth',0.5)
legend('T_{ident.}','T_{med.}');
xlabel('Tempo[s]');
ylabel('\Delta Pos [mm]');
title('Ensaio em MA - Identificação SS');
grid on;

% Shamsuzzoha and Skogestad controller
Kc=(1/K)*(tau/(2*teta));
Ki=Kc/(tau*8*teta);
% Closed-loop response
Ref=200;
G=tf(K, [tau 1], 'InputDelay', teta)
opt = stepDataOptions('StepAmplitude',Ref);
t=Tempo; % same step time as Simulink
Gpid=pid(Kc,Ki,0); % PI controller
Gmf=feedback(series(Gpid,G),1); % Closed-loop transfer function
[y,t] = step(Gmf,t,opt); % step response with the given amplitude
figure(7);
plot(t,y,'--','MarkerSize',2)
hold on;
plot(Tempo,Ref*ones(length(y),1),'r','LineWidth',0.5)
legend('Pos','Ref');
xlabel('Tempo[s]');
ylabel('Pos [mm]');
