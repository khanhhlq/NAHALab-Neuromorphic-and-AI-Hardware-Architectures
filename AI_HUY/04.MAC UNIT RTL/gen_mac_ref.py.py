import random
NUM_VECTORS = 1000
def generate_golden_reference():
    acc = 0
    with open("input_vectors.txt", "w") as f_in, open("golden_output.txt", "w") as f_out:
        for i in range(NUM_VECTORS):
            a = random.randint(-128, 127)
            b = random.randint(-128, 127)
            product = a * b
            acc += product
            # Xử lý tràn số hành xử y hệt thanh ghi 32-bit trên FPGA.
            acc_32bit = (acc + (1 << 31)) % (1 << 32) - (1 << 31)
            # Chuyển đổi sang định dạng Hex 
            # Dùng toán tử bitwise AND lấy đúng bit đối với số âm
            hex_a = f"{a & 0xFF:02x}"               
            hex_b = f"{b & 0xFF:02x}"                 
            hex_acc = f"{acc_32bit & 0xFFFFFFFF:08x}" 
            # Ghi dữ liệu ra file
            # Input ghi trên 1 dòng, ghép lại thành 16-bit (ví dụ: aabb)
            f_in.write(f"{hex_a}{hex_b}\n") 
            # Output ghi ra file riêng
            f_out.write(f"{hex_acc}\n")
            # Cập nhật lại giá trị acc cho vòng lặp tiếp theo
            acc = acc_32bit
if __name__ == "__main__":
    generate_golden_reference()
    print(f" Đã tạo thành công {NUM_VECTORS} vectors vào 2 file: input_vectors.txt và golden_output.txt")