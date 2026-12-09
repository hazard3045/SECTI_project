def bch_encode(data):
    deg_g = 10
    G = 0b10100110111

    rem = data << 10

    while rem.bit_length() - 1 >= deg_g:
        shift = (rem.bit_length() - 1) - deg_g
        rem ^= G << shift


    codeword = (data << 10) | rem

    mask = 0b101010000010010
    final = codeword ^ mask
    return final