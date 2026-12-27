% Formaliser Gauntlet Solver Model
% Instance Token: FG-D4DF3A10AA
set of int: JOBS = 1..18;
set of int: MACHINES = 1..6;
array[JOBS, MACHINES] of int: cost = [
  10, 7, 8, 11, 1, 9,
  9, 12, 12, 9, 1, 13,
  8, 1, 8, 11, 12, 11,
  2, 12, 10, 10, 10, 12,
  11, 12, 2, 11, 10, 11,
  11, 12, 13, 8, 11, 1,
  12, 7, 8, 9, 1, 11,
  11, 7, 13, 11, 1, 12,
  12, 7, 8, 11, 12, 2,
  10, 11, 2, 8, 11, 13,
  13, 10, 9, 3, 13, 10,
  10, 7, 2, 10, 7, 8,
  1, 8, 12, 10, 10, 13,
  12, 8, 13, 3, 9, 13,
  1, 10, 11, 10, 9, 8,
  11, 11, 11, 2, 1, 9,
  7, 2, 12, 7, 12, 10,
  11, 3, 10, 7, 9, 9
];
array[JOBS] of var MACHINES: assign;
constraint forall(m in MACHINES) (sum(j in JOBS) (assign[j] = m) <= 4);
constraint sum(j in JOBS) (assign[j] = 1) = 3;
constraint assign[1] in {2, 4, 5, 6};
constraint assign[2] in {1, 4, 5};
constraint assign[3] in {2, 3, 4, 6};
constraint assign[4] in {1, 3, 4, 5};
constraint assign[5] in {3, 5, 6};
constraint assign[6] in {2, 4, 6};
constraint assign[7] in {2, 4, 5};
constraint assign[8] in {3, 5};
constraint assign[9] in {1, 2, 4, 6};
constraint assign[10] in {1, 3, 5};
constraint assign[11] in {1, 4, 5, 6};
constraint assign[12] in {2, 3, 6};
constraint assign[13] in {1, 5};
constraint assign[14] in {2, 4};
constraint assign[15] in {1, 3};
constraint assign[16] in {1, 4, 5, 6};
constraint assign[17] in {1, 2, 4, 5};
constraint assign[18] in {2, 5, 6};
constraint assign[10] != assign[16];
constraint assign[6] != assign[7];
constraint assign[12] != assign[15];
constraint assign[10] != assign[13];
constraint assign[11] != assign[15];
constraint assign[12] < assign[8];
constraint assign[18] < assign[16];
constraint assign[10] < assign[14];
constraint assign[4] < assign[8];
solve minimize sum(j in JOBS) (cost[j, assign[j]]);
