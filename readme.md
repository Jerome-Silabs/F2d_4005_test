# F2d_test

Bare-metal segment LCD test project for the EFR32FG2D on the BRD4277A radio board.

The FG2D LCD peripheral drives the four COM and seven required SEG lines
directly. At startup, the LCD displays `1111`. It advances every two seconds
through `2222`, `3333`, …, `9999`, then wraps back to `1111` and repeats.

## LESENSE LC sensing

The project also includes the LESENSE LC measurement and calibration code
from the supplied BRD4401A/BRD4005A project, adapted to the FG2D and kept
separate from the four-digit LCD driver. The CLI commands are `info`,
`get <parameter>`, `set <parameter> <values...>`, `start calibration|measure`,
and `start sequence 2|3` / `stop sequence`. Connect a serial terminal at
9600 baud, 8-N-1.
The LCD displays `0000` while idle and `CAL` during calibration.
For automatic setup, keep the target stationary and run `start calibration 2
auto` or `start calibration 3 auto`. The firmware sweeps VREF and timing,
selects a high-margin point that favors the shortest delay, applies a midpoint
counter threshold, then begins sequence learning. Rotate the target several
full turns in one direction and finish with `stop calibration`. Alternatively,
use `start calibration` to inspect the sweep CSV and `start sequence 2` or
`start sequence 3` to learn separately. Two-LC mode ignores overlap masks and
counts repeating cycles without direction; three-LC mode uses the learned
order to increment forward and decrement in reverse. The LCD shows the signed
count (negative values use the first digit for the minus sign). Two-LC mode
uses CH0 and CH1; three-LC mode uses CH0, CH1, and CH2.
For an LCD bench test, use `start lcd_test`; it lights segments A through G
one at a time on digit 1, then 2, 3, and 4, at 250 ms per segment. It then
cycles `1111` through `9999` at 500 ms per number. Stop it with `stop lcd_test`.

The LC sample's hardware mapping is in `app_lcsense_config.h`: sensors on
PA03/PA04/PA05, VDAC excitation on PB00, VREF mirror on PD07, debug output on
PD09, and mode button on PC07. PA03 is also configured as SWO by the FG2D
project; the LC initialization disables SWO to give the pin to LESENSE.

On the BRD4005A, the VCOM UART uses EUSART0 on PA08/PA09; no GPIO VCOM-enable
pin is configured, so PB00 remains available for LC excitation. Hardware flow
control is disabled to avoid assigning the LCD's PA00 segment pin to RTS.
SWO is disabled in `sl_debug_swo_config.h`, and LC initialization also clears
the SWO pin mux before routing PA03 to LESENSE. The BRD4005A LC sensor network
must be connected to the listed pins; the display wiring alone does not provide
those sensors.

FG28-only diagnostic outputs on PD07/PD09 were omitted because those pins are
not available on the FG2D package; the ACMP still uses its internal VREF.

Open `f2d_segment_lcd.slcp` in Simplicity Studio or import the project into
your IDE. The project uses Simplicity SDK 2026.6.2 and the `emlib_lcd`
component; it does not use the WSTK memory LCD.
