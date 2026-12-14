# Round Robin Arbiter
![GDS render](https://github.com/user-attachments/assets/bcc16d46-a759-41fb-942e-4e1cce764b3b)

This is a round robin arbiter built using Verilog. I decided to build it after studying collision detection in half-duplex Ethernet networks and wondering how on-chip buses handled such situations - whereas a data collision in an Ethernet network is relatively harmless (one can simply wait a period of time and try again), one within a computer or SoC could be disastrous.

Refer to docs/info.md for how it works and how to test it.

## Testbench
My testbench runs four test cases on `ui_in`, and checks `uo_out` each clock cycle for the expected output.
Case 1: Request from Client 2 (`0b00000100`)
Case 2: Requests from Clients 1 and 3 (`0b00001010`)
Case 3: No active requests (`0b00000000`)
Case 4: Requests from all 4 clients (`0b00001111`)

![Waveform](https://github.com/user-attachments/assets/194c0e6b-8337-4473-b4dd-8cd0397c9294)

You can also test it on an FPGA using [fpgas.online](https://fpgas.online/). Select a Tiny Tapeout FPGA emulation board and upload the .bin file in /build where it says "Upload your own bitstream". You can control `ui_in` in the INTERACT section, and monitor `uo_out` through the serial port.
<details>
    <summary>View screenshots</summary>

![No requests](https://github.com/user-attachments/assets/223272df-6a10-400c-b1fb-27f1e7598034)
![Requests from Clients 0 and 2](https://github.com/user-attachments/assets/f6f148c3-c2bc-44a3-8531-24ba632c2e0b)
![Requests from all clients](https://github.com/user-attachments/assets/b8ca4610-ef04-4411-8138-d32d985a43d4)

</details>

## Setup
1. Install the [OSS Cad Suite](https://github.com/yosyshq/oss-cad-suite-build)
2. Run `make -B`
3. View the waveform using Surfer

### Made with the Tiny Tapeout template.