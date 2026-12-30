# Lab 01 – LED Control on ZC706

**IC Design Research Lab | AI Accelerator Study**  
**Lecture 08 – Zynq PS + PL & AXI Basics**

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

The demonstration shows LED blinking on the ZC706 board. Click the link to open the recorded video.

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
| Address range | 64 KiB (`0x10000`) |
| UIO device name | `MY_IP` |
| LED register offset | `0x00` |

## 5. Directory Structure

```text
lab-01-LED-control/
├── Bitstream/      # FPGA configuration files
├── docs/
│   ├── Figures/
│   └── Video/
├── embedded-software/
│   ├── C/
│   ├── deviceTree/
│   └── Python/
├── Vivado/         # FPGA hardware design project
└── README.md
```

| Directory | Description |
| --- | --- |
| [Bitstream](./Bitstream/) | FPGA configuration files |
| [C](./embedded-software/C/) | LED control using C |
| [Figures](./docs/Figures/) | System architecture and LaTeX/TikZ source |
| [Python](./embedded-software/Python/) | LED control using Python |
| [Video](./docs/Video/) | Recorded LED blink demonstration |
| [Vivado](./Vivado/) | Vivado hardware design project |
| [deviceTree](./embedded-software/deviceTree/) | FPGA driver and Device Tree files |
| [Documentation](./docs/) | Laboratory documentation |

## 6. Running the demonstration on ZC706

#### Optional host preparation — regenerate the bitstream

The supplied BIN is ready to use. To regenerate it, open PowerShell in the lab's Bitstream folder. Check that bitstream.bif names the intended .bit file. Run the following command with the installed Bootgen path.

```powershell
& "C:\AMDDesignTools\2026.1\Vivado\bin\bootgen.bat" -image bitstream.bif -arch zynq -process_bitstream bin
```

The BIF selects the input, -arch zynq selects Zynq-7000, and -process_bitstream bin generates the binary configuration file. Keep exactly one .bit.bin in the working directory. Renaming a .bit file does not convert it.

### 6.1. Copy the files to the board with WinSCP

Boot PetaLinux from the prepared SD card and wait for networking. Connect with WinSCP using the board IP and the nahlab01 account. Ask the instructor for credentials. Open the lab directory on the board, for example /home/nahlab01/Khanh/Lecture-08/lab-01-LED-control/.

1. From Bitstream/ on the PC, drag both design_1_wrapper.bit.bin and load_bitstream.sh into the lab directory on the board. Keep exactly one .bit.bin alongside the script.
2. From the lab root on the PC, copy the entire embedded-software/ folder to the same destination.

Check the right pane in WinSCP before continuing.

```text
lab-01-LED-control/
├── design_1_wrapper.bit.bin
├── load_bitstream.sh
└── embedded-software/
```

### 6.2. Log in over SSH

In PowerShell, use the board's current IP (example below). Ask the instructor for credentials.

```powershell
ssh petalinux@192.168.50.87
```

In the SSH session, switch to root for FPGA Manager and ConfigFS. Confirm the account and inspect any existing overlays. Start from a fresh boot with no active lab applications or overlays. Stop if an overlay is already present.

```sh
sudo su
whoami
cat /sys/class/fpga_manager/fpga0/state
ls /sys/kernel/config/device-tree/overlays/
```

### 6.3. Configure the PL

Adjust the example directory to your account. Run each block separately and stop on errors.

```sh
cd /home/nahlab01/Khanh/Lecture-08/lab-01-LED-control
pwd
ls -l load_bitstream.sh *.bit.bin
```

Confirm exactly one BIN and the script are listed. Choose exactly one of the following methods. Both use the converted .bit.bin file.

#### Method A — Linux FPGA Manager shell script (recommended)

The wildcard expands in the current directory. No filename argument is required.

```sh
sh load_bitstream.sh
cat /sys/class/fpga_manager/fpga0/state
```

The [script](./Bitstream/load_bitstream.sh) selects full configuration with flags set to 0, copies the BIN to /lib/firmware/, then writes its filename to the firmware attribute to request configuration. Check for errors and expect operating before continuing.

#### Method B — fpgautil (alternative)

Use this method only if fpgautil is available and you skipped Method A. Supply the actual BIN filename as shown in WinSCP. The -b option selects the bitstream file.

```sh
fpgautil -b design_1_wrapper.bit.bin
cat /sys/class/fpga_manager/fpga0/state
```

Check that fpgautil reports successful loading and that the state is operating. After either method, proceed directly to section 6.4.

### 6.4. Apply the Device Tree overlay

```sh
cd embedded-software/deviceTree/
ls -d /proc/device-tree/amba_pl
dtc -@ -I dts -O dtb -o my_ip.dtbo my_ip.dts
modprobe uio_pdrv_genirq of_id=generic-uio
```

Verify that the target bus exists. dtc compiles the DTS into a binary overlay with symbol support. modprobe requests the UIO platform driver for generic-uio. MY_IP uses memory-mapped registers without an interrupt.

```sh
mkdir /sys/kernel/config/device-tree/overlays/my_ip
cat my_ip.dtbo > /sys/kernel/config/device-tree/overlays/my_ip/dtbo
cat /sys/kernel/config/device-tree/overlays/my_ip/status
```

mkdir creates the ConfigFS entry. Writing the DTBO applies it to the live tree. Expect applied, then check driver registration separately.

### 6.5. Identify the actual UIO device

```sh
ls -l /dev/uio*
for u in /sys/class/uio/uio*; do
    [ -r "$u/name" ] || continue
    echo "/dev/${u##*/}"
    cat "$u/name" "$u/maps/map0/addr" "$u/maps/map0/size"
done
```

For each device, read its name, physical base and mapping size. Identify the unique MY_IP at 0x40000000 with size 0x00010000 (64 KiB). Leading zeros may vary. Stop if the match is missing or ambiguous. Use the actual path in the prompt below. Grant the lab group read/write access only to that device.

```sh
printf 'MY_IP device path: '
read -r dev
```

```sh
chgrp nahlab01 "$dev"
chmod 660 "$dev"
ls -l "$dev"
exit
su - nahlab01
```

exit leaves the root shell. su starts a login shell in the lab user's home directory.

### 6.6. Compile and run C

```sh
gcc --version
cd Khanh/Lecture-08/lab-01-LED-control/embedded-software/C/
gcc LED_Control.c -o main
```

Check the native compiler and build main. LED_Control.c includes ../deviceTree/FPGA_Driver.c, which searches sysfs for the matching device and uses mmap() to access its registers.

```sh
./main -n 0
./main -n 5
./main -n 15
./main -b
```

Observe the four LEDs after each write. The low four bits are 0000, 0101 and 1111 respectively. Blink mode alternates 500 ms on and 500 ms off. Press Ctrl+C to stop.

### 6.7. Optional Python example

Check the device path in LED_Control.py against the actual MY_IP device before running this separate example from the C directory.

```sh
cd ../Python/
python3 --version
python3 LED_Control.py
```
