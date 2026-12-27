# Active-Yaw-Stability-Control-for-EVs-via-Torque-Vectoring-
This project focuses on the modeling of control system design, and simulation-based evaluation of an Active Yaw Stability Control Strategy for a distributed-drive electric vehicle (DDEV). The study applies a modular, a two-tier control architecture combining an upper-layer Sliding Mode Control (SMC) supervisor with a lower-layer Quadratic Programming (QP) torque allocator to optimize wheel-torque distribution within physical tire-road friction limits. The control strategy and vehicle dynamics plant will be designed, modeled, and evaluated within MATLAB/Simulink using a 14-DOF full vehicle model. The completed model will be tested against Double Lane-Change and split surface maneuvers to evaluate tracking accuracy and stability limits. 


The aim of this project is to design, build, and test a two-tier hierarchical torque vectoring controller for DDEVs. Using a 14-DOF full vehicle modelling framework in MATLAB/Simulink, the controller aims to improve transient yaw stability and handling limits.
The objectives of this project are – 
(1)	Conduct a literature review on non-linear tire force saturation and chassis control to justify a two-tier control architecture. 
(2)	Build a full 14-DOF vehicle plant in Simulink with Sliding Mode Control (SMC), Quadratic Programming (QP), Pacejka tire mechanics and dynamic load transfer.
(3)	Program the QP allocation algorithm to track target yaw moments from the SMC supervisor within dynamic wheel friction limits while keeping tracking error minimum. 
(4)	 Validate the full 14-DOF vehicle model against standard handling tests to analyse key transient handling behaviour.   
(5)	Test the controller against Double Lane-Change and split-surface manoeuvres in MATLAB/Simulink to evaluate its tracking performance and stability limits. 
