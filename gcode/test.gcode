G21 ; Set units to millimeters
G90 ; Set to absolute positioning

G1 F200 ; Set feed rate for linear moves
G1 X-13 ; Move X-axis to testing position

G4 P20 ; Wait

G1 X0 ; Move X-axis back to 0mm position