options obs=100; /* cap input rows for the captured run */
/* sample rows copied from this repo's CSV files, written to a temp folder so PROC IMPORT can read them */

filename f1 "%sysfunc(pathname(work))/PetsInfomation.csv";
data _null_;
  file f1;
  infile datalines truncover;
  input;
  put _infile_;
datalines;
PetID,Name,Kind,Gender,Age,OwnerID
J6-8562,Blackie,Dog,male,11,5168
Q0-2001,Roomba,Cat,male,9,5508
M0-2904,Simba,Cat,male,1,3086
R3-7551,Keller,Parrot,female,2,7908
P2-7342,Cuddles,Dog,male,13,4378
X0-8765,Vuitton,Parrot,female,11,7581
Z4-5652,Priya,Cat,female,7,7343
Z4-4045,Simba,Cat,male,0,2700
M8-7852,Cookie,Cat,female,8,7606
J2-3320,Heisenberg,Dog,male,3,1319
T2-2142,Stowe,Cat,female,15,1132
U4-9376,Scout,Dog,female,2,7846
H8-1429,Lily,Dog,female,3,7846
X8-9212,Danger,Dog,male,5,3661
G4-8096,Danger,Dog,male,9,9037
S4-9578,Scooter,Dog,male,9,9850
H8-8856,Bandit,Parrot,male,11,6102
F6-5391,Cookie,Cat,female,9,5508
J0-7893,Crockett,Dog,male,12,1334
Q0-3593,Oakley,Parrot,female,4,4989
O8-2501,Bandit,Parrot,male,5,1899
T0-5705,Biscuit,Dog,female,5,5833
Q5-5872,Taz,Dog,male,12,2103
Z6-3226,Simba,Cat,male,11,4793
U4-5113,Tiger,Cat,male,12,7772
X8-8611,Schwarzkopf,Dog,male,4,6731
P0-1725,Lily,Dog,female,0,2419
N6-7350,Biscuit,Dog,female,8,3518
Q2-3642,Thatcher,Parrot,female,8,8143
G0-7675,Taz,Dog,male,4,8133
;
run;

filename f2 "%sysfunc(pathname(work))/PetsOwners.csv";
data _null_;
  file f2;
  infile datalines truncover;
  input;
  put _infile_;
datalines;
OwnerID,Name,Surname,StreetAddress,City,State,StateFull,ZipCode
3518,Connie,Pauley,1539 Cunningham Court,Bloomfield Township,MI,Michigan,48302
2419,Luisa,Cuellar,1308 Shingleton Road,Kalamazoo,MI,Michigan,49007
5833,Mary,Hurtado,4865 Juniper Drive,Saint Charles,MI,Michigan,48655
7581,Florence,Nolen,3103 Howard Street,Grand Rapids,MI,Michigan,49503
8143,Jackie,Hatmaker,949 John Avenue,East Lansing,MI,Michigan,48823
7908,Paula,Browning,4915 Prudence Street,Lincoln Park,MI,Michigan,48146
4989,Sarah,Canada,3216 Reppert Coal Road,Bloomfield Township,MI,Michigan,48302
1132,Rosa,Quarles,4791 Tennessee Avenue,Southfield,MI,Michigan,48034
7343,Bobbie,Junior,3930 Eagle Drive,Detroit,MI,Michigan,48219
7606,Edna,Moreno,2548 Wetzel Lane,Grand Rapids,MI,Michigan,49503
8133,Stacey,Randolph,1145 D Street,Southfield,MI,Michigan,48075
7846,Elvia,Warren,2041 Eagle Drive,Southfield,MI,Michigan,48075
7772,Gustavo,Jobe,249 Amethyst Drive,Bloomfield Township,MI,Michigan,48302
1334,Jason,Cantwell,2372 Don Jackson Lane,Southfield,MI,Michigan,48075
6731,Thomas,Boatwright,3149 Ripple Street,Saginaw,MI,Michigan,48607
1319,Joe,Custer,2765 Wildrose Lane,Westland,MI,Michigan,48185
5508,Charles,Swarey,2463 Charles Street,Flint,MI,Michigan,48548
6102,Robert,Partridge,704 Railroad Street,Marquette,MI,Michigan,49855
2700,Wm,Poulson,3959 Summit Park Avenue,Southfield,MI,Michigan,48075
4793,Thomas,Arnold,1028 Haven Lane,Lansing,MI,Michigan,48933
3086,Ed,Enriquez,3413 Reppert Coal Road,Warren,MI,Michigan,48093
9037,Roger,Lade,1315 Echo Lane,Grand Rapids,MI,Michigan,49503
3661,Bruce,Hart,2497 Nash Street,Southfield,MI,Michigan,48075
1899,Jeffrey,Moore,2420 Echo Lane,Middleville,MI,Michigan,49333
4378,George,McDonald,4715 Wood Duck Drive,Marquette,MI,Michigan,49855
5168,Robert,Foster,4680 Rubaiyat Road,Grand Rapids,MI,Michigan,49503
2103,Robert,Adkins,2102 Perry Street,Flint,MI,Michigan,48548
9850,Gary,Snider,3139 Nash Street,Detroit,MI,Michigan,48227
;
run;

filename f3 "%sysfunc(pathname(work))/ProceduresDetails.csv";
data _null_;
  file f3;
  infile datalines truncover;
  input;
  put _infile_;
datalines;
ProcedureType,ProcedureSubCode,Description,Price
OFFICE FEES,1,Office Call,32
OFFICE FEES,2,Emergency,100
OFFICE FEES,3,Reck,24
GROOMING,1,Bath,15
GROOMING,2,Flea Dip,15
GROOMING,3,Flea Spray,10
VACCINATIONS,1,Galaxie (DHLPP),15
VACCINATIONS,2,Leukemia,20
VACCINATIONS,3,Lyme,15
VACCINATIONS,4,PCR,15
VACCINATIONS,5,Rabies,10
VACCINATIONS,6,Bordetella,10
HOSPITALIZATION,1,All Hospitalization,25
ORTHOPEDIC,1,Amput. per lim thor.,400
ORTHOPEDIC,2,Casting,97
ORTHOPEDIC,3,Re-Casting,62
ORTHOPEDIC,4,Fem. head Ostec.,420
ORTHOPEDIC,5,Lx Patella Repair,305
ORTHOPEDIC,6,Metamason Splint,50
ORTHOPEDIC,7,Pinning-I.M.,325
ORTHOPEDIC,8,Pin Removal,68
ORTHOPEDIC,9,Cast Removal,40
GENERAL SURGERIES,1,Anal Gland Caut,150
GENERAL SURGERIES,2,Aural Hematoma,108
GENERAL SURGERIES,3,Declaw,125
GENERAL SURGERIES,4,Dissolvable Suture,15
GENERAL SURGERIES,5,Ear Crop,350
GENERAL SURGERIES,6,Gastric Torsion,450
GENERAL SURGERIES,7,Hernia,390
GENERAL SURGERIES,8,Umbilical,175
GENERAL SURGERIES,9,Perineal,375
GENERAL SURGERIES,10,Unilat Inquinal,195
GENERAL SURGERIES,11,Intestinal Anas,775
GENERAL SURGERIES,12,Open Chest Surgery,500
GENERAL SURGERIES,13,Perineal Adenoma,175
GENERAL SURGERIES,14,Peritoneal Lavage,85
GENERAL SURGERIES,15,Pyloric Stenosis,425
GENERAL SURGERIES,16,Splenectomy,375
GENERAL SURGERIES,17,Radical Mastectomy,450
GENERAL SURGERIES,18,Salivary Cyst Ex,570
GENERAL SURGERIES,19,Tail Dock-Amputation,250
;
run;

filename f4 "%sysfunc(pathname(work))/ProceduresHistory.csv";
data _null_;
  file f4;
  infile datalines truncover;
  input;
  put _infile_;
datalines;
PetID,Date,ProcedureType,ProcedureSubCode
X0-8765,3/18/2016,VACCINATIONS,5
P0-1725,7/6/2016,GROOMING,3
M0-2904,7/22/2016,VACCINATIONS,5
J6-8562,8/21/2016,GENERAL SURGERIES,8
M8-7852,9/19/2016,VACCINATIONS,5
Q2-3642,9/29/2016,ORTHOPEDIC,9
X0-8765,10/3/2016,GENERAL SURGERIES,8
P2-7342,10/5/2016,VACCINATIONS,5
T0-5705,11/4/2016,VACCINATIONS,5
U4-9376,12/10/2016,VACCINATIONS,5
F6-5391,12/21/2016,GROOMING,1
;
run;
