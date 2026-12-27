% Formaliser Gauntlet Solver Model
% Instance Token: FG-D4DF3A10AA

set of int: JOBS = 1..18;
set of int: MACHINES = 1..6;

array[JOBS, MACHINES] of int: cost = [
  10, 7, 8, 11, 1, 9,   % J1
  9, 12, 12, 9, 1, 13,  % J2
  8, 1, 8, 11, 12, 11,  % J3
  2, 12, 10, 10, 10, 12,% J4
  11, 12, 2, 11, 10, 11,% J5
  11, 12, 13, 8, 11, 1, % J6
  12, 7, 8, 9, 1, 11,   % J7
  11, 7, 13, 11, 1, 12, % J8
  12, 7, 8, 11, 12, 2,  % J9
  10, 11, 2, 8, 11, 13, % J10
  13, 10, 9, 3, 13, 10, % J11
  10, 7, 2, 10, 7, 8,   % J12
  1, 8, 12, 10, 10, 13, % J13
  12, 8, 13, 3, 9, 13,  % J14
  1, 10, 11, 10, 9, 8,  % J15
  11, 11, 11, 2, 1, 9,  % J16
  7, 2, 12, 7, 12, 10,  % J17
  11, 3, 10, 7, 9, 9    % J18
];

array[JOBS] of var MACHINES: assign;

% Max capacity 4 per line
constraint forall(m in MACHINES) (sum(j in JOBS) (assign[j] = m) <= 4);

% M1 (Machine 1) exactly 3 jobs
constraint sum(j in JOBS) (assign[j] = 1) = 3;

% Clearances (Reconciled: J2 allowed on M1, M4, M5 per Section G)
constraint assign[1] in {2,4,5,6};
constraint assign[2] in {1,4,5};
constraint assign[3] in {2,3,4,6};
constraint assign[4] in {1,3,4,5};
constraint assign[5] in {3,5,6};
constraint assign[6] in {2,4,6};
constraint assign[7] in {2,4,5};
constraint assign[8] in {3,5};
constraint assign[9] in {1,2,4,6};
constraint assign[10] in {1,3,5};
constraint assign[11] in {1,4,5,6};
constraint assign[12] in {2,3,6};
constraint assign[13] in {1,5};
constraint assign[14] in {2,4};
constraint assign[15] in {1,3};
constraint assign[16] in {1,4,5,6};
constraint assign[17] in {1,2,4,5};
constraint assign[18] in {2,5,6};

% Separations
constraint assign[10] != assign[16];
constraint assign[6] != assign[7];
constraint assign[12] != assign[15];
constraint assign[10] != assign[13];
constraint assign[11] != assign[15];

% Precedences (Lower index = Higher priority tier)
constraint assign[12] < assign[8];
constraint assign[18] < assign[16];
constraint assign[10] < assign[14];
constraint assign[4] < assign[8];

solve minimize sum(j in JOBS) (cost[j, assign[j]]);
