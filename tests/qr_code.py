from bch import bch_encode
import numpy as np
import matplotlib.pyplot as plt
from pathlib import Path


from pathlib import Path
import matplotlib.pyplot as plt
import numpy as np
from bch import bch_encode


def create_finder_pattern(mod_x, mod_y):
    if (
        mod_x <= 6 and mod_y == 0
        or mod_x == 0 and mod_y <= 6
        or mod_x == 6 and mod_y <= 6
        or mod_x <= 6 and mod_y == 6
        or mod_x >= 2 and mod_x <= 4 and mod_y >= 2 and mod_y <= 4
    ):
        return 0
    return 1


def create_timing_pattern(mod_x, mod_y):
    if mod_x == 6 and mod_y >= 8 and mod_y <= 20:
        return int((mod_y + 1) % 2 == 0)
    if mod_y == 6 and mod_x >= 8 and mod_x <= 20:
        return int((mod_x + 1) % 2 == 0)
    return 1


def create_alignement_pattern(mod_x, mod_y):
    if (
        mod_x >= 16 and mod_x <= 20 and mod_y == 16
        or mod_x == 16 and mod_y >= 16 and mod_y <= 20
        or mod_x >= 16 and mod_x <= 20 and mod_y == 20
        or mod_x == 20 and mod_y >= 16 and mod_y <= 20
        or mod_x == 18 and mod_y == 18
    ):
        return 0
    return 1


def create_format_pattern(mod_x, mod_y, values):
    index = 0

    if mod_x == 8 and mod_y <= 5:
        index = mod_y
        return 1 - values[14 - index]

    if mod_x == 8 and mod_y >= 7 and mod_y <= 8:
        index = mod_y - 1
        return 1 - values[14 - index]

    if mod_x == 8 and mod_y == 17:
        return 0

    if mod_x == 8 and mod_y >= 18 and mod_y <= 24:
        index = mod_y - 10
        return 1 - values[14 - index]

    index = 0

    if mod_y == 8 and mod_x <= 5:
        index = mod_x
        return 1 - values[index]

    if mod_y == 8 and mod_x == 7:
        index = mod_x - 1
        return 1 - values[index]

    if mod_y == 8 and mod_x >= 17 and mod_x <= 24:
        index = mod_x - 10
        return 1 - values[index]

    return 1


def is_reserved(mod_x, mod_y):
    return (
        (mod_x <= 8 and mod_y <= 8)                    # Finder HG + sép + format
        or (mod_x >= 17 and mod_y <= 8)                # Finder HD + sép + format
        or (mod_x <= 8 and mod_y >= 17)                # Finder BG + sép + format + dark module
        or (mod_x == 6 or mod_y == 6)                  # Timing patterns
        or (16 <= mod_x <= 20 and 16 <= mod_y <= 20)   # Alignment pattern (Version 2)
    )


def apply_mask(mod_x, mod_y, data):
    if not is_reserved(mod_x, mod_y):
        if data == 0b01000:
            if (mod_x + mod_y) % 2 == 0:
                return 1
        elif data == 0b01001:      # masque 1 : lignes
            if mod_y % 2 == 0:
                return 1
        elif data == 0b01010:      # masque 2 : colonnes
            if mod_x % 3 == 0:
                return 1
        elif data == 0b01011:
            if (mod_x + mod_y) % 3 == 0:
                return 1
        elif data == 0b01100:
            if ((mod_y // 2) + (mod_x // 3)) % 2 == 0:
                return 1
        elif data == 0b01101:
            if (mod_x * mod_y) % 2 + (mod_x * mod_y) % 3 == 0:
                return 1
        elif data == 0b01110:
            if ((mod_x * mod_y) % 2 + (mod_x * mod_y) % 3) % 2 == 0:
                return 1
        elif data == 0b01111:
            if ((mod_x + mod_y) % 2 + (mod_x * mod_y) % 3) % 2 == 0:
                return 1

    return 0


FILE_PATH = Path("qr_data25.txt")
matrix_rows = [line.strip() for line in FILE_PATH.read_text(encoding="utf-8").splitlines() if line.strip()]


def apply_data(mod_x, mod_y):
    if is_reserved(mod_x, mod_y):
        return 0
    return int(matrix_rows[mod_y][mod_x])


def create_qr_code(data):
    pixel = np.full((200, 200), 1, dtype=int)
    bch = (bch_encode(data) & 0x7FFF) ^ 0x5412
    values = [int(d) for d in f"{bch:015b}"]

    for i in range(200):
        for j in range(200):
            mod_x = j // 8
            mod_y = i // 8

            pixel[i][j] = int(
                create_finder_pattern(mod_x, mod_y)
                and create_finder_pattern(24 - mod_x, mod_y)
                and create_finder_pattern(mod_x, 24 - mod_y)
            )

    np.savetxt("qr_code_" + str(data - 8) + "_reg0.txt", pixel, fmt="%d", delimiter="", newline="\n")

    for i in range(200):
        for j in range(200):
            mod_x = j // 8
            mod_y = i // 8

            pixel[i][j] = int(pixel[i][j] and create_alignement_pattern(mod_x, mod_y))

    np.savetxt("qr_code_" + str(data - 8) + "_reg1.txt", pixel, fmt="%d", delimiter="", newline="\n")

    for i in range(200):
        for j in range(200):
            mod_x = j // 8
            mod_y = i // 8

            pixel[i][j] = int(pixel[i][j] and create_timing_pattern(mod_x, mod_y))

    np.savetxt("qr_code_" + str(data - 8) + "_reg2.txt", pixel, fmt="%d", delimiter="", newline="\n")

    for i in range(200):
        for j in range(200):
            mod_x = j // 8
            mod_y = i // 8

            pixel[i][j] = int(pixel[i][j] and create_format_pattern(mod_x, mod_y, values))

    np.savetxt("qr_code_" + str(data - 8) + "_reg3.txt", pixel, fmt="%d", delimiter="", newline="\n")

    # reg4 : masque seul
    mask_pixel = pixel.copy()
    for i in range(200):
        for j in range(200):
            mod_x = j // 8
            mod_y = i // 8

            mask_pixel[i][j] = mask_pixel[i][j] ^ apply_mask(mod_x, mod_y, data)

    np.savetxt("qr_code_" + str(data - 8) + "_reg4.txt", mask_pixel, fmt="%d", delimiter="", newline="\n")

    # reg5 : données + masque
    for i in range(200):
        for j in range(200):
            mod_x = j // 8
            mod_y = i // 8

            if not is_reserved(mod_x, mod_y):
                pixel[i][j] = 1 - (apply_data(mod_x, mod_y) ^ apply_mask(mod_x, mod_y, data))

    np.savetxt("qr_code_" + str(data - 8) + "_reg5.txt", pixel, fmt="%d", delimiter="", newline="\n")
    return pixel


qr_code = create_qr_code(0b01000)
plt.imshow(qr_code, cmap="gray", vmin=0, vmax=1)
plt.axis("off")
plt.show()
qr_code = create_qr_code(0b01001)
plt.imshow(qr_code, cmap="gray", vmin=0, vmax=1)
plt.axis("off")
plt.show()
qr_code = create_qr_code(0b01010)
plt.imshow(qr_code, cmap="gray", vmin=0, vmax=1)
plt.axis("off")
plt.show()
qr_code = create_qr_code(0b01011)
plt.imshow(qr_code, cmap="gray", vmin=0, vmax=1)
plt.axis("off")
plt.show()
qr_code = create_qr_code(0b01100)
plt.imshow(qr_code, cmap="gray", vmin=0, vmax=1)
plt.axis("off")
plt.show()
qr_code = create_qr_code(0b01101)
plt.imshow(qr_code, cmap="gray", vmin=0, vmax=1)
plt.axis("off")
plt.show()
qr_code = create_qr_code(0b01110)
plt.imshow(qr_code, cmap="gray", vmin=0, vmax=1)
plt.axis("off")
plt.show()
qr_code = create_qr_code(0b01111)
plt.imshow(qr_code, cmap="gray", vmin=0, vmax=1)
plt.axis("off")
plt.show()

