# Time of Flight Sensor Actor

This repository contains code and setup instructions for an actor system designed to test the VL53L5CX Time of Flight (ToF) sensor. The system utilizes an Arduino Uno with a CNC shield and a SilentStepStick TMC2209 motor driver to control a stepper motor via Grbl using G-Code. The stepper motor moves a wall to specific distances from the ToF sensor to test its ranging capabilities.

## Features

- Control a stepper motor with G-Code using Grbl firmware
- Move a wall to specific distances from the ToF sensor for accurate range testing
- Simple integration with Universal Gcode Sender for easy operation

## Components

- Arduino Uno
- CNC Shield
- Motor Driver
- Stepper Motor
- Time of Flight Sensor (ToF)
- Movable Wall

For the .STL files of the station and especially the moving obstacle, please refer to the resources repository.

## Prerequisites

Before you start, ensure you have the following software and libraries installed:

- [Arduino IDE](https://www.arduino.cc/en/software)
- [Grbl library](https://github.com/gnea/grbl)
- [Universal Gcode Sender](https://winder.github.io/ugs_website/)

## Installation

1. **Set up the Arduino:**
    - Download the Grbl library
    - Open the Arduino IDE, go to `Sketch` -> `Include Library` -> `Add .ZIP Library...` and select your zipped Grbl library.
    - Install the Grbl library.

2. **Upload Grbl to Arduino:**
    - Open the example file from the Grbl library: `grbl_test/grbl_test.ino`.
    - Select the correct board and port: `Tools` -> `Board` -> `Arduino Uno` and `Tools` -> `Port`.
    - Upload the Grbl firmware to the Arduino by clicking the `Upload` button.

3. **Connect the hardware:**
    - Assemble the CNC shield on the Arduino Uno.
    - Connect the stepper motor to the CNC shield and assemble the motor driver for the designated axis.
    - Ensure a 12V power supply to the Arduino Uno.

## Usage

1. **Connect Universal Gcode Sender:**
    - Open the Universal Gcode Sender (UGS) application.
    - Connect to the Arduino by selecting the appropriate port and baud rate.

2. **Send G-Code Commands:**
    - Use UGS to send G-Code commands to the Arduino to control the stepper motor.
    - An example program to move the wall to a distance of 100mm can be found in `gcode/test.gcode`.
    - Adjust the G-Code commands as necessary for your testing requirements.

## Example G-Code Commands

- **Set units to millimeters:**
  ```
  G21
  ```

- **Use absolute positioning:**
  ```
  G90
  ```

- **Move the wall to 100mm at feed rate 200:**
  ```
  G1 Z100 F200
  ```

## Troubleshooting

- Ensure all connections are secure and correct.
- Verify that the Grbl firmware is correctly uploaded to the Arduino.
- Check that the correct port and baud rate are selected in UGS.
- Consult the Grbl and UGS documentation for additional help and troubleshooting tips.

---

For any questions or support, feel free to open an issue in this repository or contact [Robert Kuss](robert.kuss@mni.thm.de).

Happy testing!