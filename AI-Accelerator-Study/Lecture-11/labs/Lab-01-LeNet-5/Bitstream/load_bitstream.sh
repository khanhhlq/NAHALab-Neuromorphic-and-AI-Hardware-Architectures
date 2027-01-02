echo 0 > /sys/class/fpga_manager/fpga0/flags
cp *.bit.bin /lib/firmware/
echo *.bit.bin > /sys/class/fpga_manager/fpga0/firmware
