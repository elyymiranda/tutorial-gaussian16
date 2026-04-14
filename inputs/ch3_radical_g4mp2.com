%nproc=8
%mem=8GB
%chk=ch3_radical_g4mp2.chk
#P G4MP2

G4(MP2) do radical metila (CH3 dot) - fragmento A radical

0 2
C    0.000000    0.000000    0.000000
H    1.078000    0.000000    0.000000
H   -0.539000    0.934000    0.000000
H   -0.539000   -0.934000    0.000000

