#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <unistd.h>
#define AXI_BASE_ADDR 0xB0000000 // Địa chỉ Base Address từ Bước 1
#define MAP_SIZE      4096       // Kích thước 1 trang bộ nhớ (4KB)
int main() {
    int fd;
    void *ptr;
    volatile unsigned int *axi_reg;
    int choice;
    unsigned int val;
    // 1. Mở file bộ nhớ hệ thống /dev/mem
    fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) {
        perror("Lỗi: Không thể mở /dev/mem (Cần quyền sudo)");
        return -1;
    }
    // 2. Ánh xạ địa chỉ vật lý AXI vào bộ nhớ ảo của chương trình C
    ptr = mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, AXI_BASE_ADDR);
    if (ptr == MAP_FAILED) {
        perror("Lỗi: Ánh xạ bộ nhớ mmap thất bại");
        close(fd);
        return -1;
    }
    axi_reg = (volatile unsigned int *)ptr;
    printf("===================================================\n");
    printf("  PROGRAM CHECK AXI-LITE / UART / LED KR260 \n");
    printf("===================================================\n");
    while (1) {
        // Menu điều khiển hiển thị qua UART SSH Terminal
        printf("\n--- CHỌN THỬ NGHIỆM LAB ---\n");
        printf("1. Test Đọc/Ghi AXI-Lite Register (1 lần)\n");
        printf("2. Test LED Blink (Nhấp nháy 5 lần liên tục)\n");
        printf("3. Test UART Interactive (Nhập giá trị bất kỳ từ bàn phím)\n");
        printf("0. Thoát chương trình\n");
        printf("Chọn thao tác (0-3): ");
        if (scanf("%d", &choice) != 1) {
            while (getchar() != '\n'); // Xóa bộ nhớ đệm nếu nhập sai
            continue;
        }
        if (choice == 0) {
            printf("\nexiting program...\n");
            break;
        }
        switch (choice) {
            case 1:
                printf("\n[1] TEST ĐỌC/GHI AXI REGISTER 1 LẦN:\n");
                *axi_reg = 0x01; // Ghi giá trị 1
                printf(" -> [WRITE] Đã ghi giá trị: 0x01 xuống địa chỉ 0x%X\n", AXI_BASE_ADDR);
                sleep(1);
                val = *axi_reg; // Đọc lại giá trị
                printf(" -> [READ]  Đã đọc giá trị từ AXI Register: 0x%X\n", val);
                break;
            case 2:
                printf("\n[2] TEST LED BLINK (Ghi xen kẽ 0x01 và 0x00 trong 5 lần):\n");
                for (int i = 1; i <= 5; i++) {
                    *axi_reg = 0x01; // Bật LED
                    printf(" [Lần %d] LED ON  (Ghi 0x01) | Giá trị thanh ghi: 0x%X\n", i, *axi_reg);
                    sleep(1);
                    *axi_reg = 0x00; // Tắt LED
                    printf(" [Lần %d] LED OFF (Ghi 0x00) | Giá trị thanh ghi: 0x%X\n", i, *axi_reg);
                    sleep(1);
                }
                break;
            case 3:
                printf("\n[3] TEST UART INTERACTIVE (Gửi lệnh từ SSH Terminal):\n");
                printf("Nhập một số nguyên từ bàn phím (ví dụ: 1 = ON, 0 = OFF, 255 = Ghi 8-bit): ");
                scanf("%u", &val);
                *axi_reg = val; // Ghi giá trị vừa nhập vào AXI Register
                printf(" -> [UART SSH] Đã gửi giá trị %u (0x%X) từ bàn phím xuống PL\n", val, val);
                sleep(1);
                printf(" -> [AXI-LITE]  Xác nhận giá trị hiện tại trong thanh ghi: 0x%X\n", *axi_reg);
                break;
            default:
                printf("Lựa chọn không hợp lệ! Vui lòng chọn từ 0 đến 3.\n");
                break;
        }
    }
    // 4. Giải phóng bộ nhớ và đóng file khi thoát
    munmap(ptr, MAP_SIZE);
    close(fd);
    printf("Đã giải phóng bộ nhớ và kết thúc chương trình an toàn!\n");
    return 0;
}