| Problem 3 Combination Lock IRSIM cmd file

ana clka clkb Restart LoadPattern LoadTest Enter A B C D MATCH ERROR

| Hard Reset
h Restart
l LoadPattern
l LoadTest
l Enter
l A
l B
l C
l D
l clka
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
l Restart
s

| Test 1: Pattern=11 Test=11 expect MATCH
h LoadPattern
h A
h B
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
h Enter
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
l Enter
l LoadPattern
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

| Load Test C=1 D=1
h LoadTest
h C
h D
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
h Enter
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
l Enter
l LoadTest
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

| Reset then Test 2: Pattern=10 Test=01 expect ERROR
h Restart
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

h LoadPattern
h A
l B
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
h Enter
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
l Enter
l LoadPattern
s
h clka
s
l clka
h clkb
s
l clkb
s

h LoadTest
l C
h D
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
h Enter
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
l Enter
l LoadTest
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

| Reset then Test 3: Pattern=00 Test=00 expect MATCH
h Restart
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

h LoadPattern
l A
l B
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
h Enter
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
l Enter
l LoadPattern
s
h clka
s
l clka
h clkb
s
l clkb
s

h LoadTest
l C
l D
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
h Enter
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
l Enter
l LoadTest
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
EOF