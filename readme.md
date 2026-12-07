# F2D Segment LCD and LC Sense

Firmware for the EFR32FG2D on the BRD4277A radio board. The project includes a
four-digit segment LCD demo and a three-channel LESENSE LC-sensing application.
The LC-sensing CLI runs over the BRD4005A VCOM UART at **9600 baud, 8 data bits,
no parity, 1 stop bit (8-N-1)**. Commands are entered without a prompt prefix;
for example, type `info` and press Enter.

## Quick start

1. Connect the BRD4005A VCOM serial port and open a terminal at 9600 8-N-1.
2. Type `info` to display the current detector state and settings.
3. For automatic setup with a two-LC target, keep the target stationary and run:

   ```text
   start calibration 2 auto
   ```

   For a three-LC target, use `start calibration 3 auto` instead. Keep the
   target still while the firmware sweeps the calibration settings. When it
   reports that sequence learning has started, rotate the target several full
   turns in one direction, then type `stop calibration`.
4. After the learned cycle is reported, type `start measure` to enter
   measurement mode. The LCD shows the signed detection count.

Automatic calibration first chooses a VREF and delay from the stationary
measurements. It then learns the order of the resulting SCANRES masks while the
target rotates. The learner majority-votes each mask's successor, so occasional
extra or missing transitions do not have to form an exact repeated block.

## CLI commands

The commands are registered at the CLI root, so use `info`, `get`, `set`,
`start`, and `stop` directly.

| Command | Purpose |
| --- | --- |
| `info` | Show detection count, latest raw channel readings, and all calibration and measurement settings. |
| `get <parameter>` | Read one setting or a settings group. |
| `set <parameter> <values...>` | Change a runtime setting. Settings are held in RAM and reset to compiled defaults after reboot. |
| `start <operation>` | Start calibration, measurement, sequence learning, or the LCD test. |
| `stop <operation>` | Stop sequence learning, automatic calibration's learning phase, or the LCD test. |

### Reading settings with `get`

```text
get all
get calibration.all
get measure.all
get calibration.vref_source
get calibration.vref_range
get calibration.delay_range
get calibration.samples
get calibration.rate
get measure.vref_source
get measure.vref
get measure.delay
get measure.rate
get measure.evaluation
get measure.thresholds
get measure.window
```

`get all` prints both groups. `calibration.all` and `measure.all` print only
the named group. Values are printed as `parameter=value` or as a small
indented group.

### Changing settings with `set`

Numeric arguments are decimal by default; a `0x` prefix selects hexadecimal.
The command checks each parameter's range and argument count.

| Parameter | Syntax | Meaning and accepted values |
| --- | --- | --- |
| Restore defaults | `set defaults` | Restore every runtime setting to the values compiled into the firmware. Takes no values. |
| Calibration VREF source | `set calibration.vref_source 2v5` or `... 1v25` | Comparator reference used during calibration. `2.5` and `1.25` are accepted aliases. |
| Calibration VREF sweep | `set calibration.vref_range <min> <max> <step>` | VREF divider values from 0 to 63; `min` must not exceed `max`, and `step` must be greater than zero. |
| Calibration delay sweep | `set calibration.delay_range <min> <max> <step>` | Sample delay in LESENSE ticks, 0 to 255; `min` must not exceed `max`, and `step` must be greater than zero. |
| Calibration averaging | `set calibration.samples <count>` | Number of samples averaged per channel at each sweep point; 1 to 255. |
| Calibration scan rate | `set calibration.rate <hz>` | LESENSE scan rate for the calibration sweep; 1 to 255 Hz. |
| Measurement VREF source | `set measure.vref_source 2v5` or `... 1v25` | Comparator reference used in measurement mode. `2.5` and `1.25` are accepted aliases. |
| Measurement VREF divider | `set measure.vref <value>` | VREF divider value, 0 to 63. |
| Measurement delay | `set measure.delay <ticks>` | LESENSE sample delay, 0 to 255 ticks. |
| Measurement scan rate | `set measure.rate <hz>` | LESENSE scan rate; 1 to 255 Hz. |
| Evaluation mode | `set measure.evaluation threshold`, `counter`, or `sliding-window` | Select counter-threshold evaluation (`threshold` or `counter`) or sliding-window evaluation. Applying this setting reconfigures measurement. |
| Per-channel thresholds | `set measure.thresholds <ch0> <ch1> <ch2>` | Set the three counter thresholds; each value is 0 to 65535. |
| Sliding window | `set measure.window <size> <init0> <init1> <init2>` | Set the window size (1 to 65535) and initial values for channels 0, 1, and 2 (each 0 to 65535). |
| Import calibration row | `set measure.from_calibration <CSV-row>` | Read a row in the format described below and copy its VREF source, VREF divider, delay, and `free_count` into the measurement settings. |

The calibration and measurement VREF sources are independent. Changing settings
does not save them to nonvolatile memory. Start measurement with `start measure`
to apply ordinary setting changes to the running measurement configuration.
Changing `measure.evaluation` applies the evaluation configuration immediately.

#### Importing a calibration CSV row

`start calibration` prints a CSV header and one row for each tested VREF/delay
combination. A row has exactly these eleven comma-separated fields:

```text
vref_source,vref_div,delay_ticks,delay_ns,ch0,ch1,ch2,free_ch,free_count,damped_count,delta
```

For example:

```text
2v5,44,128,25800,37,12,10,0,37,10,27
```

Copy a data row (without the header) after `set measure.from_calibration`:

```text
set measure.from_calibration 2v5,44,128,25800,37,12,10,0,37,10,27
```

The importer validates all eleven fields, then sets the measurement VREF source,
VREF divider, and delay from the row. It initializes all three measurement
thresholds and sliding-window initial values to `free_count`. It does not import
the channel readings, `free_ch`, `damped_count`, or `delta`; it does not change
the evaluation mode or immediately restart measurement. `delay_ns` is reported
by the calibration sweep as `(delay_ticks + 1) × 200 ns`.

### Starting and stopping operations

| Operation | Commands | Behavior |
| --- | --- | --- |
| Manual calibration sweep | `start calibration` | Sweep the configured calibration VREF and delay ranges, average each channel, and print CSV rows. The target should remain stationary. This sweep cannot be interrupted. |
| Automatic two-LC setup | `start calibration 2 auto` then `stop calibration` | Sweep while stationary; select measurement settings; then learn a two-mask-channel cycle while rotating. `stop calibration` ends this learning phase. |
| Automatic three-LC setup | `start calibration 3 auto` then `stop calibration` | Same flow using all three sensor channels. The learned order supports forward and reverse counting. |
| Manual sequence learning | `start sequence 2` or `start sequence 3`, then `stop sequence` | Learn a rotation cycle using the current measurement settings. Rotate several full turns in one direction before stopping. |
| Measurement | `start measure` | Apply measurement settings, show the current count, and enter EM2 with UART RX wake enabled. Any CLI command wakes the application from measurement sleep. |
| LCD bench test | `start lcd_test`, then `stop lcd_test` | Light segments A through G one at a time on digits 1 through 4, then cycle `1111` through `9999`. |

For automatic calibration, the stationary sweep must find usable separation
between the free and damped readings. It selects the shortest tested delay whose
margin is at least 90% of the best observed margin. At that delay, it selects
the middle VREF value whose margin is at least 90% of that delay's best margin.
It sets the counter threshold to the rounded midpoint of free and damped counts.
If no usable separation is found, the previous measurement settings are
restored and sequence learning does not begin.

During sequence learning, each captured mask votes for its next mask. A mask's
successor must have a strict majority of its outgoing transitions, and each
edge in the candidate cycle must occur at least twice. For three channels, a
cycle needs at least three distinct masks; two-channel mode ignores the
simultaneous-detection overlap mask and learns a two-mask cycle. If learning
fails, rotate through several full turns in one direction and try again. A
capture buffer overflow is reported separately.

`stop calibration` applies only to the sequence-learning phase of automatic
calibration; it cannot cancel the stationary calibration sweep. Use
`stop sequence` for a manually started sequence. `stop lcd_test` stops the LCD
bench test. There is no separate command to stop measurement; entering a CLI
command exits measurement sleep.

## Defaults and hardware configuration

The compiled defaults are defined in `app_lcsense_config.h` and
`lcsense_app.c`:

| Setting | Default |
| --- | --- |
| Calibration VREF source and sweep | `2v5`; 38 to 51, step 2 |
| Calibration delay sweep | 96 to 160 ticks, step 5 |
| Calibration sample count | 8 |
| Calibration scan rate | 25 Hz |
| Measurement VREF source/divider | `2v5`, 44 |
| Measurement delay and scan rate | 151 ticks, 10 Hz |
| Evaluation mode | Sliding window |
| Sliding window size | 1 |
| Counter thresholds | 8 for each channel |
| Sliding-window initial values | 9 for each channel |

Sensor channels CH0, CH1, and CH2 use PA03, PA04, and PA05. VDAC excitation
uses PB00; the mode button uses PC07. The hardware pin mapping and tuning
constants are in `app_lcsense_config.h`. PA03 is also configured as SWO by the
FG2D project; LC initialization disables SWO to give that pin to LESENSE.

On the BRD4005A, VCOM UART uses EUSART0 on PA08/PA09. No GPIO VCOM-enable pin
is configured, leaving PB00 available for LC excitation. Hardware flow control
is disabled to avoid assigning the LCD's PA00 segment pin to RTS. The LC sensor
network must be connected to the listed sensor pins; the LCD wiring alone does
not provide those sensors.

The LCD peripheral drives the four COM and seven required SEG lines directly.
The standalone LCD demo displays `1111` at startup, advances every two seconds
through `2222` to `9999`, then repeats. The LCD displays `CAL` during
calibration and the signed detection count during measurement.

Open `f2d_segment_lcd.slcp` in Simplicity Studio or import the project into your
IDE. The project uses Simplicity SDK 2026.6.2 and the `emlib_lcd` component; it
does not use the WSTK memory LCD.
