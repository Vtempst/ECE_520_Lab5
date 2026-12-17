# ECE_520_Lab5

## Overview

The lab consist of designing and implemented a custom AXI4-Lite Interrupt Generator IP. The interrupt generator is implemented in Verilog which uses the programmable logic within the Zybo Z7 10. The processing system (PS) connects the interrupt IP through an AXI-4 Lite interface.

The IP uses memory-mapped registers to allow software to generate, enable, disable, and clear interrupts. It also displays the interrupt generator registers. The C application is created and developed in Vitis which configures the interrupt generator and handles incoming interupts through an Interrupt Service Routine (ISR). The C application also provides a menu for controlling and testing the interrupt generator.

The system architecture is the PS executes the C application and handles the interrupt services while the PL implements the interrupt generator and AXI4-Lite register interface.

The memory-mapped registers are as followed:

| Offset | Register | Description |
| --- | --- | --- |
| 0x00 (slv_reg0) | FPGA_REV_REG | FPGA Revision Register    |
| 0x04 (slv_reg1) | INT_EN_REG   | Interrupt Enable Register |
| 0x08 (slv_reg2) | INT_CLR_REG  | Interrupt Clear Register  |
| 0x0C (slv_reg3) | INT_STAT_REG | Interrupt Clear Register  |
| 0x10 (slv_reg4) | GEN_INT_REG  | Interrupt Clear Register  |
| 0x14 (slv_reg5) | SW_RST_REG   | Interrupt Clear Register  |

## Design Summary Verification

A verilog testbench was created to verify the Interrupt Generator module. The test bench verified a series of test cases:

- the reset signal
- asserting `sig_in` while `int_en` is 1 which results in `int_out` becoming high. The waveform detects only one event.
- asserting `sig_in` while `int_en` is 0, verifying that `int_out` does not become high
- `int_out` remains high until `int_clr` is asserted

`tb_interrupt_generator` behavior simulation displays the following waveform:

![int_gen_waveform](int_gen_waveform.png)

Additionally, `tb_interrupt_generator_v1_0` was created to verify the memory-mapped register reads and write.

The test bench covers the following test cases:

- system reset by asserting `s00_axi_arestn`
- Reading FPGA revision by reading `0x00` and displaying `0x52000004`
- Enabling interrupts by writing `0x01` to `0x04`, `int_en` becomes high
- Verifying interrupt enable by reading `0x04` and displaying `0x00000001`
- Generating interrupt by writing `0x01` to `0x10`, `int_out` becomes high
- Read interrupt status by reading `0x0C` and displaying `0x00000001`
- Clearing interrupt by writing `0x01` to `0x08`, `int_out` becomes low

The test bench generates the following waveform:

![axi waveform](tb_interrupt_axi.png)

Lastly, hardware testing verified interrupt generation by programming the C application to the zybo. Using the serial terminal, read and write commands can be tested.

The following commands are:
- 1 - Generate Interrupt
- 2 - Enable Interrupt
- 3 - Disable Interrupt
- 4 - Clear Interrupt
- 5 - Print Registers
- 6 - Clear the interrupt
- h - Display the menu

The generate interrupt command writes `0x00000001` to `GEN_INT_REG`.

The enable interrupt command writes `0x00000001` to `INT_EN_REG`.

The disable interrupt command writes `0x00000000` to `INT_EN_REG`.

The clear interrupt command writes `0x00000000` to `INT_CLR_REG`.

The print command reads and displays the values in `INT_EN_REG`, `INT_STAT_REG`, and `GEN_INT_REG`.

The clear interrupt command writes `0x00000001` to `INT_CLR_REG`

## Known Issues or Limitations

The software automatically clears the interrupt register after generating an interrupt rather than allowing the user to enter the command to clear it.

## References

None