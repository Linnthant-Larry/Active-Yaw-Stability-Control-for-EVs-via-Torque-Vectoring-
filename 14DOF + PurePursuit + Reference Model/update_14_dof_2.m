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

% Plotting both Torque-RPM curve 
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

%%ISO 3888-2:2025 Double Lane Change (Obstacle avoidance) 
w_veh = 1.875; % Vehicle width (m)

% Lane widths (according to ISO 3888-2:2025) 
A = 1.1 * w_veh + 0.25; % Section 1 width (m)
B = w_veh + 1; % Section 3 width (m)
C = max(1.3 * w_veh + 0.25, 3); % Section 5 width (minimum 3 m) (m) 

% Longitudinal section boundaries (m) 
x_s1_end = 12.0;
x_s2_end = x_s1_end + 13.5; % 25.5 m 
x_s3_end = x_s2_end + 11.0; % 36.5 m 
x_s4_end = x_s3_end + 12.5; % 49   m 
x_s5_end = x_s4_end + 12.0; % 61   m 

% Centerline Y (Section 1 is centred at Y = 0) 
Y1 = 0; 
Y3 = (A/2 + 1) + B/2; % +3.59375 m 
Y5 = (A/2) - C/2; % -0.34375 m 

% Anchor/ Control points along centerline 
x_ctrl = [0,  6,  12, 19,     25.5, 31, 36.5, 42.75,       49, 55, x_s5_end]; 
y_ctrl = [Y1, Y1, Y1, 0.5*Y3, Y3,   Y3, Y3,   0.5*(Y3+Y5), Y5, Y5, Y5]; 

x_end = 300; 

ds = 0.25; % Spatial step (spacing between sampled path points) (m) 
X_ref = (0:ds:x_s5_end)';
Y_ref = pchip(x_ctrl, y_ctrl, X_ref); 

% Straight exit run after Section 5
X_exit = (x_s5_end + ds:ds:x_end)';
Y_exit = Y5 * ones(size(X_exit));

% Combining into full reference path 
X_ref = [X_ref; X_exit];
Y_ref = [Y_ref; Y_exit];
waypoints_ref = [X_ref, Y_ref]; 

figure; 
plot(X_ref, Y_ref, 'b-', 'LineWidth', 3); hold on;
plot(x_ctrl, y_ctrl, 'ro-', 'MarkerSize', 5); 
grid on; axis equal; 
xlabel('X_{ref} [m]'); ylabel('Y_{ref} [m]'); 
title ('ISO 3888-2:2025 Test Reference Centerline (w_{veh} = 1.875 m)'); 

% Pure Pursuit Parameters
L  = 2.92;  % BYD SEAL wheelbase (m) 
ld = 9;     % Fixed look-ahead distance (m)  

% Reference Model (2-DOF Yaw + Roll) Parameters 
m_total = ms + sum(mu); % Total vehicle mass 
Caf   = 2 * (By * Cy * Dy * Fz0 / mu_nom); % Total front axle cornerning stiffness [N/rad]
Car   = 2 * (By * Cy * Dy * Fz0 / mu_nom); % Total rear axle cornerning stiffness [N/rad]
K_phi = 2 * ks(1) * (tf/2)^2 + 2 * ks(3) * (tr/2)^2; % Total roll stiffness [N*m/rad]


