G21 ; Set units to millimeters
G90 ; Set to relative positioning

G1 F200 ; Set feed rate for linear moves
G1 Z187 ; Move X-axis to testing position

G4 P10 ; Wait 10 seconds
G1 Z0  ; Move X-axis back to 0mm position