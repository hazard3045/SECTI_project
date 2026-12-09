from bch import bch_encode
import numpy as np
import matplotlib.pyplot as plt

def create_finder_pattern(mod_x, mod_y):
    if(
        mod_x <= 6 and mod_y == 0 or 
        mod_x == 0 and mod_y <= 6 or
        mod_x == 6 and mod_y <= 6 or
        mod_x <= 6 and mod_y == 6 or
        mod_x >= 2 and mod_x <= 4 and mod_y >= 2 and mod_y <= 4
    ):
        return 0;
    return 1

def create_timing_pattern(mod_x, mod_y):
    if(
        mod_x == 6 and mod_y >= 8 and mod_y <= 20
    ):
        return (mod_y+1) % 2 == 0;
    if(
        mod_y == 6 and mod_x >= 8 and mod_x <= 20
    ):
        return (mod_x+1) % 2 == 0;
    return 1

def create_alignement_pattern(mod_x, mod_y):
    if(
        mod_x >= 16 and mod_x <= 20 and mod_y == 16 or
        mod_x == 16 and mod_y >= 16 and mod_y <= 20 or
        mod_x >= 16 and mod_x <= 20 and mod_y == 20 or
        mod_x == 20 and mod_y >= 16 and mod_y <= 20 or
        mod_x == 18 and mod_y == 18
    ):
        return 0;
    return 1
            
def create_format_pattern(mod_x, mod_y, values):
    index = 0;
    
    if(mod_x == 8 and mod_y <= 5):
        index = mod_y;
        return 1-values[14-index]

    if(mod_x == 8 and mod_y >= 7 and mod_y <= 8):
        index = mod_y-1
        return 1- values[14-index]

    if(mod_x == 8 and mod_y == 17):
        return 0
    
    if(mod_x == 8 and mod_y >= 18 and mod_y <= 24):
        #print(mod_y-6)
        index = mod_y - 10;
        return 1- values[14-index]

    index = 0;
        
    if(mod_y == 8 and mod_x <= 5):
        index = mod_x;
        return 1-values[index]
    
    if(mod_y == 8 and mod_x == 7 ):
        index  = mod_x - 1;
        return 1- values[index]

    if(mod_y == 8 and mod_x >= 17 and mod_x <= 24):
        #print(mod_y-6)
        index = mod_x - 10;
        print(index)
        return 1- values[index]
    return 1;

def apply_mask(mod_x, mod_y, data):
    if(not(
       (mod_x <= 8 and mod_y <= 8)                    # Finder HG + sép + format
        or (mod_x >= 17 and mod_y <= 8)                # Finder HD + sép + format
        or (mod_x <= 8 and mod_y >= 17)                # Finder BG + sép + format + dark module
        or (mod_x == 6 or mod_y == 6)                  # Timing patterns
        or (16 <= mod_x <= 20 and 16 <= mod_y <= 20))
    ):
        
        if data == 0b01000:
            if (mod_x+mod_y) % 2 == 0 :
                return 1;
        elif data == 0b01001:
            if (mod_x) % 2 == 0 :
                return 1;
        elif data == 0b01010:
            if (mod_y) % 3 == 0 :
                return 1;
        elif data == 0b01011:
            if (mod_x + mod_y) % 3 == 0 :
                return 1;
        elif data == 0b01100:
            if ((mod_y // 2) + (mod_x // 3)) % 2 == 0:
                return 1;
        elif data == 0b01101:
            if (mod_x*mod_y) % 2 + (mod_x*mod_y )%3 == 0 :
                return 1;
        elif data == 0b01110:
            if ((mod_x*mod_y) % 2 + (mod_x*mod_y )%3)%2 == 0 :
                return 1;
        elif data == 0b01111:
            if ((mod_x+mod_y) % 2 + (mod_x*mod_y )%3)%2 == 0 :
                return 1;
        
    return 0;

def create_qr_code(data):
    pixel = np.full((200, 200), 1)
    bch = bch_encode(data)
    values = [int(d) for d in str(bin(bch))[2:]]
    for i in range(200):
        for j in range(200):
            mod_x = j // 8;
            mod_y = i // 8;

            pixel[i][j] = ( create_finder_pattern(mod_x, mod_y) and 
                           create_finder_pattern(24 - mod_x, mod_y) and 
                           create_finder_pattern(mod_x, 24 - mod_y)
                           )

    np.savetxt("qr_code_" + str(data-8) + "_reg0.txt", pixel, fmt="%d", delimiter="", newline="\n")
    
    for i in range(200):
        for j in range(200):
            mod_x = j // 8;
            mod_y = i // 8;

            pixel[i][j] = ( pixel[i][j] and 
                           create_alignement_pattern(mod_x, mod_y)
                           
                           )
    np.savetxt("qr_code_" + str(data-8) + "_reg1.txt", pixel, fmt="%d", delimiter="", newline="\n")
    
    for i in range(200):
        for j in range(200):
            mod_x = j // 8;
            mod_y = i // 8;

            pixel[i][j] = ( pixel[i][j] and 
                           create_timing_pattern(mod_x, mod_y)
                           )

    np.savetxt("qr_code_" + str(data-8) + "_reg2.txt", pixel, fmt="%d", delimiter="", newline="\n")
    
    for i in range(200):
        for j in range(200):
            mod_x = j // 8;
            mod_y = i // 8;

            pixel[i][j] = ( pixel[i][j] and 
                           create_format_pattern(mod_x, mod_y, values)
                           )
    
    np.savetxt("qr_code_" + str(data-8) + "_reg3.txt", pixel, fmt="%d", delimiter="", newline="\n")

    for i in range(200):
        for j in range(200):
            mod_x = j // 8;
            mod_y = i // 8;

            pixel[i][j] = ( pixel[i][j] ^ 
                           apply_mask(mod_x, mod_y, data)
                           )
    np.savetxt("qr_code_" + str(data-8) + "_reg4.txt", pixel, fmt="%d", delimiter="", newline="\n")
    return pixel


qr_code = create_qr_code(0b01000)
qr_code = create_qr_code(0b01001)
qr_code = create_qr_code(0b01010)
qr_code = create_qr_code(0b01011)
qr_code = create_qr_code(0b01100)
qr_code = create_qr_code(0b01101)
qr_code = create_qr_code(0b01110)
qr_code = create_qr_code(0b01111)

plt.show()