from pathlib import Path
from random import randint

acc = 0
output = Path(__file__).with_name("mac_vectors.txt")

with output.open("w", encoding="ascii") as file:
    for _ in range(1000):
        a = randint(-128, 127)
        w = randint(-128, 127)
        # Cộng tích vào tổng, rồi ghi a, w và tổng mong đợi.
        acc += a * w
        file.write(f"{a} {w} {acc}\n")
