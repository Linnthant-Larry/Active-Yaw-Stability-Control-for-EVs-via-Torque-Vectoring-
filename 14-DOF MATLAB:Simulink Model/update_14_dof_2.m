% Gravity & Air density
g   = 9.81; % gravitational acceleration
rho = 1.225; % air density 

% Sprung Mass (BYD Seal AWD) 
ms  = 2063.93; % (kg) sprung mass
Ixx = 769.06;  % (kg.m^2) sprung roll inertia 
Iyy = 3605.67; % (kg.m^2) sprung pitch inertia 
Izz = 3704.13; % (kg.m^2) sprung yaw inertia 
Ixz = 0;       % (kg.m^2) sprung product of inertia (symmetric - 50:50) 

% Geometry (1 = FL, 2 = FR, 3 = RL, 4 = RR) 
lf  = 1.46;    % (m) CG to Front axle (50:50 split) 
lr  = 1.46;    % (m) CG to Rear axle (50:50 split) 
tf  = 1.62;    % (m) front track width 
tr  = 1.625;   % (m) rear track width 
h_cg = 0.519;  % (m) sprung CG height above ground 

% Corner X, Y coordinates to sprung CG (ISO: +X forward, +Y left)  
x_c = [ lf; lf; -lr; -lr]; 
y_c = [ tf/2; -tf/2; tr/2; -tr/2]; 

% Suspension stiffness and damping per corner [FL; FR; RL; RR] 
ks = [31830; 31830; 37126; 37126]; 
cs = [2432; 2432; 2626; 2626]; 

% Unsprung mass & Wheel inertia 
mu     = [49.02; 49.02; 49.02; 49.02];     % (kg) unsprung mass per corner 
Iw     = [1.6; 1.6; 1.6; 1.6];             % (kg.m^2) wheel spin inertia 
Re     = 0.34;                             % (m) effective tire rolling radius for "235/45R19"
Reff   = Re; 
kt     = [275000; 275000; 275000; 275000]; % vertical tire stiffness  
ct     = [367.2; 367.2; 367.2; 367.2];      % tire damping 

% Static Load 
Fz0     = 5542.65;  % (N) static vertical load per corner (2260 kg x 9.81 /4) 

% Pacejka Magic Formula coefficients 
Bx = 10; Cx = 1.9; Dx = 1; Ex = 0.97; % Longitudinal 
By = 8.5; Cy = 1.3; Dy = 0.95; Ey = -0.3; % Lateral (passenger-car reference)  

% Simulation step setting 
Ts = 0.001; % (s) fixed step size 

%Front Motor (160 kW / 310 Nm) 
rpm_front = [0, 1000, 2000, 3000, 4000, 4929, 6000, 7000, 8000, 9000, 12000, 16000, 20000]; 
T_front   = [310, 310, 310, 310, 310, 310, 254.6, 218.3, 191.0, 169.8, 127.3, 95.5, 76.4]; 

%Rear Motor (230 kW / 360 Nm) 
rpm_rear  = [0, 1000, 2000, 3000, 4000, 5000, 6101, 7000, 8000, 9000, 12000, 16000, 20000];
T_rear    = [360, 360, 360, 360, 360, 360, 360, 313.8, 274.5, 244.0, 183.0, 137.3, 109.8]; 

%Plotting both Torque-RPM curve 
figure; 
plot (rpm_front, T_front, '-o', 'LineWidth', 1.5); hold on; 
plot(rpm_rear, T_rear, '-s', 'LineWidth', 1.5);
grid on;
xlabel('Motor Speed (RPM)');
ylabel('Maximum Torque (Nm)');
title('BYD Seal AWD Motor Torque-RPM Plot');
legend('Front Motor', 'Rear Motor', 'Location', 'northeast');

%Gear ratio & Drivetrain efficiency 
G_f = 14.24; %Front Gear ratio 
G_r = 14.24; % Rear gear ratio
eta_drive = 0.96; %Drivetrain efficiency 

%Road friction 
mu_road = 0.9; %dry asphalt friction
mu_nom  = 0.9; %nominal firction 
mu_corner = mu_road * ones(4, 1); 