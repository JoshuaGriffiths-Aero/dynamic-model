%% This top level MATLAB file initializes the dynamic model
clear;

%% Initial Rough Timeseries Gen for bus setup

timeStep = 1/160;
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
aileron(idx) = deg2rad(3);
rudder(idx) = 0;

% 10-20 s
idx = t >= 10;
throttleSetting(idx) = 0.6;
elevator(idx) = 0;
aileron(idx) = 0;
rudder(idx) = deg2rad(-2);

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
aeroData.CL0 = 1;
aeroData.CLalpha = 1;
aeroData.CLq = 1;
aeroData.CLdeltaEle = 1;

% CD
aeroData.CD0 = 1;
aeroData.k = 1;

% CS
aeroData.CYbeta = 1;
aeroData.CYp = 1;
aeroData.CYr = 1;
aeroData.CYdeltaRud = 1;

% Cl 
aeroData.Clbeta = 1;
aeroData.Clp = 1;
aeroData.Clr = 1;
aeroData.CldeltaAil = 1;

% Cm
aeroData.Cm0 = 1;
aeroData.Cmalpha = 1;
aeroData.Cmq = 1;
aeroData.CmdeltaEle = 1;

% Cn
aeroData.Cnbeta = 1;
aeroData.Cnp = 1;
aeroData.Cnr = 1;
aeroData.CndeltaRud = 1;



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