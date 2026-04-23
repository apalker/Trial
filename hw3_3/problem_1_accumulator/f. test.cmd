
vector IN newY_data\[3\] newY_data\[2\] newY_data\[1\] newY_data\[0\]
vector OUT finale\[3\] finale\[2\] finale\[1\] finale\[0\]

ana clka clkb Restart IN OUT



h Restart
l clka
l clkb
s
h clka
s
l clka
h clkb
s
l clkb
l Restart
s


| V Restart:  1 0 0 0 0 0 0 0 0 0 
V Restart     0 0 0 0 0 0 0 0 0 0
V IN          0 1 2 3 4 5 6 7 8 9


clock clka 1 1 0 0 0 0
clock clkb 0 0 0 1 1 0


R 5000
