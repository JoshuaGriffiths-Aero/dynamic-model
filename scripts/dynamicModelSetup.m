%% This top level MATLAB file initializes the dynamic model
clear;

%% Initial Rough Timeseries Gen for bus setup

timeStep = 1/100;
tEnd = 20;

% Time vector
t = (0:timeStep:tEnd)';

% Initialize signals
aileron = zeros(size(t));           % rad
elevator = zeros(size(t));          % rad
rudder = zeros(size(t));            % rad
throttleSetting = zeros(size(t));   % 0-1

% Define Inputs

% 0-5 s
idx = t >= 0 & t < 5;
throttleSetting(idx) = 1.0;
elevator(idx) = deg2rad(5);
aileron(idx) = 0;
rudder(idx) = 0;

% 5-10 s
idx = t >= 5 & t < 10;
throttleSetting(idx) = 0.8;
elevator(idx) = deg2rad(2);
aileron(idx) = deg2rad(10);
rudder(idx) = 0;

% 10-20 s
idx = t >= 10;
throttleSetting(idx) = 0.6;
elevator(idx) = 0;
aileron(idx) = 0;
rudder(idx) = deg2rad(-10);

% Create Timeseries 

actuatorThrottleInputs = struct();

actuatorThrottleInputs.aileron = timeseries(aileron,t);
actuatorThrottleInputs.elevator = timeseries(elevator,t);
actuatorThrottleInputs.rudder = timeseries(rudder,t);
actuatorThrottleInputs.throttleSetting = timeseries(throttleSetting,t);

%% Aircraft information
% I may make this a class in future, feels pointless however if just used
% for saab

% Initialize top level structure and major substructures
aircraft = struct();

% Mass properties
aircraft.mass = 10886; % kg, average of empty and MTOW
aircraft.inertia = [ 3.1e5 0 -1e4
                     0   2.6e5  0   
                   -1e4   0     5.7e5];
aircraft.inertiaRate = zeros(3,3);

% general properties
aircraft.S = 41.81; % m^2
aircraft.b = 21.44; % m
aircraft.MAC = 2.45; % m

%% aeroData
aeroData = struct();

% CL
aeroData.CL0 = 0.45;
aeroData.CLalpha = 5.2;          % per rad
aeroData.CLq = 7.5;
aeroData.CLdeltaEle = 0.38;      % per rad

% CD
aeroData.CD0 = 0.028;
aeroData.k = 0.045;

% CS
aeroData.CYbeta = -0.85;
aeroData.CYp = 0.00;
aeroData.CYr = 0.20;
aeroData.CYdeltaRud = 0.17;      % per rad

% Cl
aeroData.Clbeta = -0.12;
aeroData.Clp = -0.50;
aeroData.Clr = 0.25;
aeroData.CldeltaAil = 0.08;      % per rad

% Cm
aeroData.Cm0 = 0.02;
aeroData.Cmalpha = -1.10;
aeroData.Cmq = -18.0;
aeroData.CmdeltaEle = -1.25;     % per rad

% Cn
aeroData.Cnbeta = 0.16;
aeroData.Cnp = -0.05;
aeroData.Cnr = -0.20;
aeroData.CndeltaRud = -0.10;     % per rad



%% Initial condition information 
initialCondition = struct();
initialCondition.hRef = 100;

% Initial Conditions for block internals
% 6DOF
initialCondition.EOM.initVel = [70,0,0];
initialCondition.EOM.initPos = [0,0,1000];

%flat2lla
initialCondition.NAV.refGeod = [0 10];

%propulsiveForces
initialCondition.PRO.initThrust = 20000;

% simulation config 
initialCondition.SIM.initPos = [initialCondition.EOM.initPos ; zeros(11,3)];