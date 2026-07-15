vdc = 650;
Gtriangle = 500;
delta_v_dc = 650*2/100;
RL = 650/100;
tr = 0.1;
Cmin = 1/(2*delta_v_dc*RL);
Cmax = tr/(0.74*RL);
fprintf('The reference range of capacitance: %f < C < %f \n', Cmin, Cmax)
vs = 220;
P = vdc^2/RL;
Ts = 1e-4;
w = 2*pi*50;
Lmin = 15*vs/P*(sqrt(2)*vs*w*Ts^2/4 + vdc*Ts/3);
Lmax = 0.9*vs^2/(P*w);
fprintf('The reference range of inductance: %f < L < %f \n', Lmin, Lmax)
P_v = 0.5; 
I_v = 10;
P_Iq = 5; % Mạch vòng dòng điện 
I_Iq = 1;
P_Id = 25.1;
I_Id = 10;
%tham so mach nghich luu nguon ap mot pha 
L = 2e-3;                                 
rL = 0.2; 
C = 0.006;                              
P = 65e3;                                 
Voe = 650;                                
% 2mH 
% Tu C bang 1000uF 
% Cong suat 14kW 
% Dien ap dat 700VDC 
Re = (Voe^2)/P;                           
Ts = 1/10000; 
w1 = 2*pi*50;                             
E = 220*sqrt(2);                          
%Diem lam viec xac lap 
ide = 2*(Voe^2)/(3*Re*E);                
beta_de = 2*E/Voe;                         
beta_qe = -2*w1*L*ide/Voe;                 
%tham so mach vong dong dien 
C_si_c = 0.7; 
Toc = 10*Ts;                               
Kpc = 2*C_si_c*L/Toc;                           
Tic = 2*C_si_c*Toc;                        
Kic = Kpc/Tic;                                  
%tham so mach vong dien ap 
C_si_v = 0.7; 
% Dien tro 
% Tan so co ban 50Hz 
% Gia tri dinh dien ap luoi 220V 
%Toc = 2ms bang 10 Ts 
% Kp Current 
% Ki Current // 
Tov = 10*Toc; %Tov = 20ms bang 10 Toc 
% Kpv = (4*C_si_v*C*Re-Tov)/(3*beta_de*Tov*Re);    
% Tiv = Tov*(4*C_si_v*C*Re-Tov)/(C*Re); 
% Kiv = Kpv/Tiv;                                   
Vc = vdc;
Vd = E;
wn = 1/(20e-3);
Kpv = (2*C_si_v*C*Vc*wn)/(1.5*Vd);    
Kiv = wn^2*(Vc*C)/(1.5*Vd); 
% Kiv = Kpv/Tiv;                                   
% Kp Voltage 
% Kp Voltage 
% Ki Voltage //
% Ki Voltage //