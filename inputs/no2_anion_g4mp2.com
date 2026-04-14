%nproc=8
%mem=8GB
%chk=no2_anion_g4mp2.chk
#P G4MP2

G4(MP2) do anion nitrito (NO2-) - fragmento B anion

-1 1
N    0.000000    0.000000    0.366000
O    1.063000    0.000000   -0.160000
O   -1.063000    0.000000   -0.160000

