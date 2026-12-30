# Lab 01 – LED Control on ZC706

**NAHALab-Neuromorphic & AI Hardware Architectures | AI Accelerator Study**  
**Lecture 08 – Zynq PS + PL & AXI Basics**

[Lab report (PDF)](./docs/lab-01-LED-control.pdf) · [Editable report (Word)](./docs/lab-01-LED-control.docx)

## 1. Objective

Control four LEDs on the ZC706 evaluation board from the ARM Cortex-A9 Processing System (PS) through a custom AXI4-Lite IP in the Programmable Logic (PL). The software accesses the IP registers through the Linux UIO interface using C or Python.

## 2. LED Blink Demonstration

<p align="center">
  <img src="./docs/Video/LED_Blink_on_ZC706.gif" width="400">
</p>

<p align="center">
  <em>LED blinking demonstration on ZC706.</em>
</p>

[Watch original video (MP4)](./docs/Video/LED_Blink_on_ZC706.mp4)

## 3. System Architecture

![ZC706 PS–PL LED control architecture](./docs/Figures/system_architecture.png)

The ARM Cortex-A9 application accesses the custom AXI4-Lite IP through Linux UIO and memory-mapped I/O. The four least significant bits of `slv_reg0` control the board LEDs.

[LaTeX/TikZ source](./docs/Figures/system_architecture.tex)

## 4. Hardware and Software Environment

| Component | Configuration |
| --- | --- |
| Evaluation board | ZC706 – Zynq-7000 |
| FPGA design tool | Vivado 2026.1 |
| Operating system | PetaLinux 2023.2 |
| C compiler | GCC Native 13.3.0 |
| Python | Python 3.12.16 |
| Bus interface | AXI4-Lite, 32-bit data |
| Base address | `0x40000000` |
| Address range | 64 KiB (`0x00010000`) |
| UIO device name | `MY_IP` |
| LED register offset | `0x00` |

## 5. Choose your starting point

| What you have | Where to start |
| --- | --- |
| Supplied ZC706 design and BIN | Go to section 6.1. No Vivado build is required. |
| Hardware changes | Open `Vivado/LED_Control.xpr`. Follow report sections 2–8 as needed, then convert the new bitstream below. |
| Current PL design already loaded and UIO ready | Check the criteria in section 6.4 and switch to the lab account in section 6.7. |

### Optional conversion on Windows (report section 9)

Skip this step if [design_1_wrapper.bit.bin](./Bitstream/design_1_wrapper.bit.bin) matches your design. Otherwise, open PowerShell and adjust the example paths to your installation.

```powershell
cd "D:\NAHALab-Neuromorphic-and-AI-Hardware-Architectures\AI-Accelerator-Study\Lecture-08\labs\lab-01-LED-control\Bitstream"
notepad bitstream.bif
```

Check that [bitstream.bif](./Bitstream/bitstream.bif) names the correct `.bit` file. Save it only if you changed the filename. Run Bootgen in the same folder.

```powershell
& "C:\AMDDesignTools\2026.1\Vivado\bin\bootgen.bat" -image bitstream.bif -arch zynq -process_bitstream bin
```

Use the generated `.bit.bin` on the board. Keep the original `.bit` and BIF on the PC.

## 6. Run the demonstration on ZC706

### 6.1. Transfer files with WinSCP

Boot PetaLinux from the SD card. Connect to the board with WinSCP as `nahlab01`. Ask the instructor for credentials. Replace `Khanh` with your personal folder name throughout.

Open or create `/home/nahlab01/Khanh/Lecture-08/lab-01-LED-control/` on the board. Copy only missing or updated files.

1. Copy the BIN from [Bitstream](./Bitstream/).
2. Copy the entire [embedded-software](./embedded-software/) folder, keeping its subdirectories together.
3. Copy [load_bitstream.sh](./Bitstream/load_bitstream.sh) alongside the BIN. Preserve Linux line endings (LF).

Check the destination in WinSCP. The script expects **exactly one** `.bit.bin` in its working directory.

```text
lab-01-LED-control/
├── design_1_wrapper.bit.bin
├── load_bitstream.sh
└── embedded-software/
    ├── C/LED_Control.c
    ├── deviceTree/
    │   ├── FPGA_Driver.c
    │   ├── my_ip.dts
    │   └── my_ip.dtbo
    └── Python/LED_Control.py
```

### 6.2. Log in and open the lab directory

From PowerShell, use the current board IP.

```powershell
ssh petalinux@192.168.50.87
```

In the SSH session, switch to root.

```sh
sudo su
```

From `/home/petalinux`, the first two commands take you to `/`. If already at `/`, run only the last line.

```sh
cd ..
cd ..
cd home/nahlab01/Khanh/Lecture-08/lab-01-LED-control/
```

### 6.3. Load the bitstream using one method

Before reconfiguring the PL, stop applications and detach drivers using the previous design. If the intended design is already running, skip to section 6.4.

#### Method 1 — Linux FPGA Manager shell script

The supplied script selects full configuration, copies the BIN to `/lib/firmware/` and writes its filename to FPGA Manager. Run it without arguments.

```sh
sh load_bitstream.sh
cat /sys/class/fpga_manager/fpga0/state
```

Check for errors and confirm the state is `operating`.

#### Method 2 — fpgautil

Use the actual BIN filename with `-b`.

```sh
fpgautil -b design_1_wrapper.bit.bin
```

Verify that FPGA Manager reports successful loading. The report recorded 188 ms for this run only.

### 6.4. Decide what still needs setup

- **Ready to run:** If the matching overlay is `applied`, UIO exposes `MY_IP` at `0x40000000` with size `0x00010000`, and group `nahlab01` has read/write access, go to section 6.7.
- **Overlay already applied, UIO unverified:** Stay in the root shell and go to section 6.6.
- **Overlay or UIO not configured:** Continue as root below. Having a DTBO file on disk does not mean the overlay is active.

### 6.5. Prepare and apply the overlay

From the lab directory, inspect the files.

```sh
cd embedded-software/deviceTree/
ls
```

**Skip compilation** if the supplied [my_ip.dtbo](./embedded-software/deviceTree/my_ip.dtbo) matches the current design. If the DTBO is missing or outdated, compile [my_ip.dts](./embedded-software/deviceTree/my_ip.dts). See report section 12 only if you need to recreate the source.

```sh
dtc -@ -I dts -O dtb -o my_ip.dtbo my_ip.dts
```

Load the UIO driver and list the current overlays. This design uses memory-mapped registers without interrupts.

```sh
modprobe uio_pdrv_genirq of_id=generic-uio
ls /sys/kernel/config/device-tree/overlays/
```

Run the next two commands **only if the list does not contain `my_ip`**.

```sh
mkdir /sys/kernel/config/device-tree/overlays/my_ip
cat my_ip.dtbo > /sys/kernel/config/device-tree/overlays/my_ip/dtbo
```

### 6.6. Verify MY_IP and grant access

Check for `applied`, then identify the UIO devices.

```sh
cat /sys/kernel/config/device-tree/overlays/my_ip/status
ls -l /dev/uio*
ls /sys/class/uio/
```

The report shows `uio0`. **Use the actual index** in the following commands. If several devices appear, inspect each one before changing permissions.

```sh
cat /sys/class/uio/uio0/name
cat /sys/class/uio/uio0/maps/map0/addr
cat /sys/class/uio/uio0/maps/map0/size
```

Confirm the name, address and size against section 6.4. Only grant access to the matching device. Skip the permission changes if it already shows `crw-rw----` with group `nahlab01`.

```sh
chgrp nahlab01 /dev/uio0
chmod 660 /dev/uio0
ls -l /dev/uio0
```

### 6.7. Switch to nahlab01

Board 01 already has native GCC 13.3.0. If another board needs GCC for C, ask the administrator to follow report section 15.1 before leaving root. Python does not require GCC.

If already logged in as `nahlab01`, skip both commands. Otherwise, leave the root shell opened with `sudo su` and switch from `petalinux` to the lab account.

```sh
exit
su - nahlab01
```

Start either example from `/home/nahlab01`.

### 6.8. Compile and run C (report sections 15–16)

```sh
gcc --version
```

```sh
cd Khanh/Lecture-08/lab-01-LED-control/embedded-software/C/
```

[LED_Control.c](./embedded-software/C/LED_Control.c) includes [FPGA_Driver.c](./embedded-software/deviceTree/FPGA_Driver.c), which finds the device by name and memory map, then calls `mmap()`. Skip compilation only if `main` was built for this board from the current sources.

```sh
gcc LED_Control.c -o main
```

Run each command separately and observe the LEDs.

```sh
./main -n 0
./main -n 5
./main -n 15
./main -b
```

The first three commands write LED patterns `0000`, `0101` and `1111`. Blink mode alternates 500 ms on and 500 ms off. Press Ctrl+C to stop.

### 6.9. Run Python (report section 17)

If coming from C, stop blink mode with Ctrl+C and run `cd` to return home. Check that `UIO_DEVICE` in [LED_Control.py](./embedded-software/Python/LED_Control.py) matches the verified device path.

```sh
cd Khanh/Lecture-08/lab-01-LED-control/embedded-software/Python/
python3 --version
```

```sh
python3 LED_Control.py
```

Observe the same blink timing. Press Ctrl+C to stop.
