# F2d_test

Bare-metal segment LCD test project for the EFR32FG2D on the BRD4277A radio board.

The FG2D LCD peripheral drives the four COM and seven required SEG lines
directly. At startup, the LCD displays `1111`. It advances once per second
through `2222`, `3333`, …, `9999`, then wraps back to `1111` and repeats.

Open `f2d_segment_lcd.slcp` in Simplicity Studio or import the project into
your IDE. The project uses Simplicity SDK 2026.6.2 and the `emlib_lcd`
component; it does not use the WSTK memory LCD.
