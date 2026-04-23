| Problem 2 Pipeline IRSIM cmd file

| 1. Define vectors
vector VIN new_Vdata\[3\] new_Vdata\[2\] new_Vdata\[1\] new_Vdata\[0\]
vector WIN new_Wdata\[3\] new_Wdata\[2\] new_Wdata\[1\] new_Wdata\[0\]
vector XIN new_Xdata\[3\] new_Xdata\[2\] new_Xdata\[1\] new_Xdata\[0\]
vector YIN new_Ydata\[3\] new_Ydata\[2\] new_Ydata\[1\] new_Ydata\[0\]
vector M1 M1_out\[5\] M1_out\[4\] M1_out\[3\] M1_out\[2\] M1_out\[1\] M1_out\[0\]
vector M2 M2_out\[5\] M2_out\[4\] M2_out\[3\] M2_out\[2\] M2_out\[1\] M2_out\[0\]
vector M3 M3_out\[5\] M3_out\[4\] M3_out\[3\] M3_out\[2\] M3_out\[1\] M3_out\[0\]

ana clka clkb Restart Start_Pipeline VIN WIN XIN YIN M1 M2 M3

| 2. Hard Reset
h Restart
l Start_Pipeline
l clka
l clkb
l VIN
l WIN
l XIN
l YIN
s
h clka
s
l clka
h clkb
s
l clkb
s
h clka
s
l clka
h clkb
s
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

| 3. Assert Start_Pipeline for one cycle
h Start_Pipeline
h clka
s
l clka
h clkb
s
l clkb
l Start_Pipeline
s

| 4. Load M1 data: V=1 W=2 X=1 Y=2 expected=6
h new_Vdata\[0\]
l new_Vdata\[1\]
l new_Vdata\[2\]
l new_Vdata\[3\]
h new_Wdata\[1\]
l new_Wdata\[0\]
l new_Wdata\[2\]
l new_Wdata\[3\]
h new_Xdata\[0\]
l new_Xdata\[1\]
l new_Xdata\[2\]
l new_Xdata\[3\]
h new_Ydata\[1\]
l new_Ydata\[0\]
l new_Ydata\[2\]
l new_Ydata\[3\]
h clka
s
l clka
h clkb
s
l clkb
s

| 5. Load M2 data: V=2 W=3 X=2 Y=3 expected=10
h new_Vdata\[1\]
l new_Vdata\[0\]
l new_Vdata\[2\]
l new_Vdata\[3\]
h new_Wdata\[0\]
h new_Wdata\[1\]
l new_Wdata\[2\]
l new_Wdata\[3\]
h new_Xdata\[1\]
l new_Xdata\[0\]
l new_Xdata\[2\]
l new_Xdata\[3\]
h new_Ydata\[0\]
h new_Ydata\[1\]
l new_Ydata\[2\]
l new_Ydata\[3\]
h clka
s
l clka
h clkb
s
l clkb
s

| 6. Load M3 data: V=3 W=4 X=3 Y=4 expected=14
h new_Vdata\[0\]
h new_Vdata\[1\]
l new_Vdata\[2\]
l new_Vdata\[3\]
h new_Wdata\[2\]
l new_Wdata\[0\]
l new_Wdata\[1\]
l new_Wdata\[3\]
h new_Xdata\[0\]
h new_Xdata\[1\]
l new_Xdata\[2\]
l new_Xdata\[3\]
h new_Ydata\[2\]
l new_Ydata\[0\]
l new_Ydata\[1\]
l new_Ydata\[3\]
h clka
s
l clka
h clkb
s
l clkb
s

| 7. Clear inputs and flush pipeline
l new_Vdata\[0\]
l new_Vdata\[1\]
l new_Vdata\[2\]
l new_Vdata\[3\]
l new_Wdata\[0\]
l new_Wdata\[1\]
l new_Wdata\[2\]
l new_Wdata\[3\]
l new_Xdata\[0\]
l new_Xdata\[1\]
l new_Xdata\[2\]
l new_Xdata\[3\]
l new_Ydata\[0\]
l new_Ydata\[1\]
l new_Ydata\[2\]
l new_Ydata\[3\]
h clka
s
l clka
h clkb
s
l clkb
s
h clka
s
l clka
h clkb
s
l clkb
s
h clka
s
l clka
h clkb
s
l clkb
s
h clka
s
l clka
h clkb
s
l clkb
s
h clka
s
l clka
h clkb
s
l clkb
s
h clka
s
l clka
h clkb
s
l clkb
s
h clka
s
l clka
h clkb
s
l clkb
s
h clka
s
l clka
h clkb
s
l clkb
s
h clka
s
l clka
h clkb
s
l clkb
s
h clka
s
l clka
h clkb
s
l clkb
s
