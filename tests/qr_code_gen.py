import numpy as np
import matplotlib.pyplot as plt

qr_code = np.zeros((200, 200), dtype=int)

def create_finder(x, y):
    for i in range(56):
        for j in range(56):
            if (i < 8 or i >= 56 - 8) or (j < 8 or j >= 56 - 8):
                qr_code[x + i][y + j] = 1
            elif (2 * 8 <= i < 5 * 8 and 2 * 8 <= j < 5 * 8):
                qr_code[x + i][y + j] = 1
    
def create_timing():
    for i in range(200):
        if 8*8<=i<200-8*8 :
            for j in range(8):
                if (i//8 %2 == 0):
                    qr_code[i][j+6*8] = 1
                    qr_code[j+6*8][i] = 1

def create_alignement(x,y):
    for i in range(5*8):
        for j in range(5*8):
            if (i < 8 or i >= 5*8 - 8) or (j < 8 or j >= 5*8 - 8):
                qr_code[x + i][y + j] = 1
            elif (2 * 8 <= i < 3 * 8 and 2 * 8 <= j < 3 * 8):
                qr_code[x + i][y + j] = 1

def write_module(x,y):
    for j in range(8):
            for n in range(8):
                qr_code[x*8+j][y*8+n] = 1

def create_format():
    write_module(24,8) 
    write_module(23,8)
    write_module(19,8)
    write_module(18,8)
    write_module(17,8)
    write_module(4,8)
    write_module(3,8)
    write_module(8,0)
    write_module(8,1)
    write_module(8,5)
    write_module(8,7)
    write_module(8,7)
    write_module(8,20)
    write_module(8,21)


def apply_mask():
    for i in range(25):
        for j in range(25):
            if(i<=5 and 8<j<25-8) or (j<=5 and 8<i<25-8) or (i>6 and 8<j<25-8)or (j>6 and 8<i<25-8)  or (i>21 and j> 16) or (j>21 and i> 16):
                if (i*j) % 2 + (i*j )%3 == 0 :
                    write_module(i,j)
        
'''ind = 14
    for i in range(25):
        if (i < 9 or i >= 25-7) and i != 5:
            if(format[ind] ==1):
                for j in range(8):
                    for n in range(8):
                        qr_code[i*8+n][8*8+j] = 1
                        qr_code[8*8+j][200-8*i+n] = 1
            ind -=1
        elif (i == 25-8):
            for j in range(8):
                    for n in range(8):
                        qr_code[i*8+n][8*8+j] = 1'''

create_finder(0, 0)
create_finder(200 - 8 * 7, 0)
create_finder(0, 200 - 8 * 7)
create_timing()
create_alignement(200-8*8,200-8*8)
create_format() #110001100011000
apply_mask()

# Export au format texte : 200 lignes de 200 bits (0 ou 1) sans espaces
np.savetxt("qr_code_ref_reg4.txt", 1-qr_code, fmt="%d", delimiter="", newline="\n")

plt.imshow(qr_code, cmap="gray_r", extent=[0, 200, 200, 0])
plt.show()