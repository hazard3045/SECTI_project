## SECTI - ZedBoard constraints for Part 1
## The system clock (100 MHz, Y9) is constrained by the board file.

## ----------------------------------------------------------------------------
## VGA connector J9 - Bank 33 (3.3 V)
## ----------------------------------------------------------------------------
## Red
set_property PACKAGE_PIN V20  [get_ports {VGA_R[0]}]
set_property PACKAGE_PIN U20  [get_ports {VGA_R[1]}]
set_property PACKAGE_PIN V19  [get_ports {VGA_R[2]}]
set_property PACKAGE_PIN V18  [get_ports {VGA_R[3]}]

## Green
set_property PACKAGE_PIN AB22 [get_ports {VGA_G[0]}]
set_property PACKAGE_PIN AA22 [get_ports {VGA_G[1]}]
set_property PACKAGE_PIN AB21 [get_ports {VGA_G[2]}]
set_property PACKAGE_PIN AA21 [get_ports {VGA_G[3]}]

## Blue
set_property PACKAGE_PIN Y21  [get_ports {VGA_B[0]}]
set_property PACKAGE_PIN Y20  [get_ports {VGA_B[1]}]
set_property PACKAGE_PIN AB20 [get_ports {VGA_B[2]}]
set_property PACKAGE_PIN AB19 [get_ports {VGA_B[3]}]

## Horizontal and vertical sync
set_property PACKAGE_PIN AA19 [get_ports hsync]
set_property PACKAGE_PIN Y19  [get_ports vsync]

set_property IOSTANDARD LVCMOS33 [get_ports {VGA_R[*] VGA_G[*] VGA_B[*] hsync vsync}]

## ----------------------------------------------------------------------------
## User Push Buttons - Bank 34 (VADJ = 1.8 V par défaut sur jumper J18)
## ----------------------------------------------------------------------------
set_property PACKAGE_PIN P16  [get_ports {btns_5bits_tri_i[0]}] ;# BTNC (Centre)
set_property PACKAGE_PIN R16  [get_ports {btns_5bits_tri_i[1]}] ;# BTND (Bas)
set_property PACKAGE_PIN N15  [get_ports {btns_5bits_tri_i[2]}] ;# BTNL (Gauche)
set_property PACKAGE_PIN R18  [get_ports {btns_5bits_tri_i[3]}] ;# BTNR (Droite)
set_property PACKAGE_PIN T18  [get_ports {btns_5bits_tri_i[4]}] ;# BTNU (Haut)

set_property IOSTANDARD LVCMOS18 [get_ports {btns_5bits_tri_i[*]}]

## ----------------------------------------------------------------------------
## User DIP Switches - Bank 35 (VADJ = 1.8 V par défaut sur jumper J18)
## ----------------------------------------------------------------------------
set_property PACKAGE_PIN F22  [get_ports {sws_8bits_tri_i[0]}]  ;# SW0
set_property PACKAGE_PIN G22  [get_ports {sws_8bits_tri_i[1]}]  ;# SW1
set_property PACKAGE_PIN H22  [get_ports {sws_8bits_tri_i[2]}]  ;# SW2
set_property PACKAGE_PIN F21  [get_ports {sws_8bits_tri_i[3]}]  ;# SW3
set_property PACKAGE_PIN H19  [get_ports {sws_8bits_tri_i[4]}]  ;# SW4
set_property PACKAGE_PIN H18  [get_ports {sws_8bits_tri_i[5]}]  ;# SW5
set_property PACKAGE_PIN H17  [get_ports {sws_8bits_tri_i[6]}]  ;# SW6
set_property PACKAGE_PIN M15  [get_ports {sws_8bits_tri_i[7]}]  ;# SW7

set_property IOSTANDARD LVCMOS18 [get_ports {sws_8bits_tri_i[*]}]