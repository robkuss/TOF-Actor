G21 ; Set units to millimeters
G90 ; Set to absolute positioning

G1 F200 ; Set feed rate for linear moves
G1 X20 ; Move X-axis to 30mm position

G4 P5 ; Wait for 5 seconds

G1 X0 ; Move X-axis back to 0mm position