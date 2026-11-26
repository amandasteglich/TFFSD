$date
	Tue Nov 24 09:01:45 2026
$end
$version
	ModelSim Version 2020.1
$end
$timescale
	1ps
$end

$scope module nanoCPU_TB $end
$var parameter 32 ! K $end
$var reg 1 " ck $end
$var reg 1 # rst $end
$var reg 1 $ we $end
$var reg 1 % ce $end
$var reg 16 & dataR [15:0] $end
$var reg 16 ' dataW [15:0] $end
$var reg 8 ( address [7:0] $end

$scope module CPU $end
$var wire 1 ) ck $end
$var wire 1 * rst $end
$var reg 8 + address [7:0] $end
$var wire 1 , dataR [15] $end
$var wire 1 - dataR [14] $end
$var wire 1 . dataR [13] $end
$var wire 1 / dataR [12] $end
$var wire 1 0 dataR [11] $end
$var wire 1 1 dataR [10] $end
$var wire 1 2 dataR [9] $end
$var wire 1 3 dataR [8] $end
$var wire 1 4 dataR [7] $end
$var wire 1 5 dataR [6] $end
$var wire 1 6 dataR [5] $end
$var wire 1 7 dataR [4] $end
$var wire 1 8 dataR [3] $end
$var wire 1 9 dataR [2] $end
$var wire 1 : dataR [1] $end
$var wire 1 ; dataR [0] $end
$var reg 16 < dataW [15:0] $end
$var reg 1 = ce $end
$var reg 1 > we $end
$var reg 4 ? inst [3:0] $end
$var reg 4 @ EA [3:0] $end
$var reg 1 A wPC $end
$var reg 1 B wIR $end
$var reg 1 C wReg $end
$var reg 4 D wen [3:0] $end
$var reg 2 E addReg [1:0] $end
$var reg 16 F IR [15:0] $end
$var reg 16 G RS1 [15:0] $end
$var reg 16 H RS2 [15:0] $end
$var reg 16 I muxRegIn [15:0] $end
$var reg 16 J outalu [15:0] $end
$var reg 8 K muxPC [7:0] $end
$var reg 8 L PC [7:0] $end

$scope begin genblk1[3] $end
$var parameter 32 M i $end

$scope module reg_inst $end
$var parameter 32 N N $end
$var wire 1 ) ck $end
$var wire 1 * rst $end
$var wire 1 O we $end
$var wire 1 P D [15] $end
$var wire 1 Q D [14] $end
$var wire 1 R D [13] $end
$var wire 1 S D [12] $end
$var wire 1 T D [11] $end
$var wire 1 U D [10] $end
$var wire 1 V D [9] $end
$var wire 1 W D [8] $end
$var wire 1 X D [7] $end
$var wire 1 Y D [6] $end
$var wire 1 Z D [5] $end
$var wire 1 [ D [4] $end
$var wire 1 \ D [3] $end
$var wire 1 ] D [2] $end
$var wire 1 ^ D [1] $end
$var wire 1 _ D [0] $end
$var reg 16 ` Q [15:0] $end
$upscope $end
$upscope $end

$scope begin genblk1[2] $end
$var parameter 32 a i $end

$scope module reg_inst $end
$var parameter 32 b N $end
$var wire 1 ) ck $end
$var wire 1 * rst $end
$var wire 1 c we $end
$var wire 1 d D [15] $end
$var wire 1 e D [14] $end
$var wire 1 f D [13] $end
$var wire 1 g D [12] $end
$var wire 1 h D [11] $end
$var wire 1 i D [10] $end
$var wire 1 j D [9] $end
$var wire 1 k D [8] $end
$var wire 1 l D [7] $end
$var wire 1 m D [6] $end
$var wire 1 n D [5] $end
$var wire 1 o D [4] $end
$var wire 1 p D [3] $end
$var wire 1 q D [2] $end
$var wire 1 r D [1] $end
$var wire 1 s D [0] $end
$var reg 16 t Q [15:0] $end
$upscope $end
$upscope $end

$scope begin genblk1[1] $end
$var parameter 32 u i $end

$scope module reg_inst $end
$var parameter 32 v N $end
$var wire 1 ) ck $end
$var wire 1 * rst $end
$var wire 1 w we $end
$var wire 1 x D [15] $end
$var wire 1 y D [14] $end
$var wire 1 z D [13] $end
$var wire 1 { D [12] $end
$var wire 1 | D [11] $end
$var wire 1 } D [10] $end
$var wire 1 ~ D [9] $end
$var wire 1 !! D [8] $end
$var wire 1 "! D [7] $end
$var wire 1 #! D [6] $end
$var wire 1 $! D [5] $end
$var wire 1 %! D [4] $end
$var wire 1 &! D [3] $end
$var wire 1 '! D [2] $end
$var wire 1 (! D [1] $end
$var wire 1 )! D [0] $end
$var reg 16 *! Q [15:0] $end
$upscope $end
$upscope $end

$scope begin genblk1[0] $end
$var parameter 32 +! i $end

$scope module reg_inst $end
$var parameter 32 ,! N $end
$var wire 1 ) ck $end
$var wire 1 * rst $end
$var wire 1 -! we $end
$var wire 1 .! D [15] $end
$var wire 1 /! D [14] $end
$var wire 1 0! D [13] $end
$var wire 1 1! D [12] $end
$var wire 1 2! D [11] $end
$var wire 1 3! D [10] $end
$var wire 1 4! D [9] $end
$var wire 1 5! D [8] $end
$var wire 1 6! D [7] $end
$var wire 1 7! D [6] $end
$var wire 1 8! D [5] $end
$var wire 1 9! D [4] $end
$var wire 1 :! D [3] $end
$var wire 1 ;! D [2] $end
$var wire 1 <! D [1] $end
$var wire 1 =! D [0] $end
$var reg 16 >! Q [15:0] $end
$upscope $end
$upscope $end

$scope begin <genblk#75839493#89#0> $end
$upscope $end

$scope module R_IR $end
$var parameter 32 ?! N $end
$var wire 1 ) ck $end
$var wire 1 * rst $end
$var wire 1 @! we $end
$var wire 1 , D [15] $end
$var wire 1 - D [14] $end
$var wire 1 . D [13] $end
$var wire 1 / D [12] $end
$var wire 1 0 D [11] $end
$var wire 1 1 D [10] $end
$var wire 1 2 D [9] $end
$var wire 1 3 D [8] $end
$var wire 1 4 D [7] $end
$var wire 1 5 D [6] $end
$var wire 1 6 D [5] $end
$var wire 1 7 D [4] $end
$var wire 1 8 D [3] $end
$var wire 1 9 D [2] $end
$var wire 1 : D [1] $end
$var wire 1 ; D [0] $end
$var reg 16 A! Q [15:0] $end
$upscope $end

$scope module R_PC $end
$var parameter 32 B! N $end
$var wire 1 ) ck $end
$var wire 1 * rst $end
$var wire 1 C! we $end
$var wire 1 D! D [7] $end
$var wire 1 E! D [6] $end
$var wire 1 F! D [5] $end
$var wire 1 G! D [4] $end
$var wire 1 H! D [3] $end
$var wire 1 I! D [2] $end
$var wire 1 J! D [1] $end
$var wire 1 K! D [0] $end
$var reg 8 L! Q [7:0] $end
$upscope $end
$upscope $end
$upscope $end
$enddefinitions $end
#0
$dumpvars
0"
1#
0$
1%
b111100000 &
b0 '
b0 (
b0 +
b0 <
1=
0>
b0 ?
b0 @
0A
0B
0C
b0 D
b0 E
b0 F
b0 G
b0 H
b11 I
b0 J
b1 K
b0 L
b0 >!
b0 *!
b0 t
b0 `
b0 A!
b0 L!
b111100 !
b10000 ?!
b1000 B!
b0 +!
b10000 ,!
b1 u
b10000 v
b10 a
b10000 b
b11 M
b10000 N
0)
1*
0;
0:
09
08
07
16
15
14
13
02
01
00
0/
0.
0-
0,
0-!
1=!
1<!
0;!
0:!
09!
08!
07!
06!
05!
04!
03!
02!
01!
00!
0/!
0.!
0w
1)!
1(!
0'!
0&!
0%!
0$!
0#!
0"!
0!!
0~
0}
0|
0{
0z
0y
0x
0c
1s
1r
0q
0p
0o
0n
0m
0l
0k
0j
0i
0h
0g
0f
0e
0d
0O
1_
1^
0]
0\
0[
0Z
0Y
0X
0W
0V
0U
0T
0S
0R
0Q
0P
0@!
0C!
1K!
0J!
0I!
0H!
0G!
0F!
0E!
0D!
$end
#1000
1"
1)
#2000
0#
0"
0*
0)
#3000
1"
1)
b1 @
1B
1@!
#4000
0"
0)
#5000
1"
1)
b111100000 A!
b10 @
0B
b111100000 F
b11110 +
b1 E
0@!
b11110 (
b1000100010001 &
1;
17
06
05
04
1/
#6000
0"
0)
#7000
1"
1)
b11 @
1A
1C
b10 D
1C!
1w
#8000
0"
0)
#9000
1"
1)
b11 *!
b1 L!
b1 @
b0 +
0A
0C
1B
b1 L
b1 +
b10 K
b0 D
b1 (
0C!
1@!
b111110001 &
0K!
1J!
16
15
14
0/
0w
#10000
0"
0)
#11000
1"
1)
b111110001 A!
b10 @
b11110 +
0B
b111110001 F
b11111 +
b11 E
b11 H
b11111 (
0@!
b10001000100010 &
0;
1:
07
05
04
03
12
1.
b11 J
b11 <
b11 '
#12000
0"
0)
#13000
1"
1)
b11 @
1A
1C
b1000 D
1C!
1O
#14000
0"
0)
#15000
1"
1)
b11 `
b10 L!
b1 @
b1 +
0A
0C
1B
b10 L
b11 G
b10 +
b11 K
b0 D
b10 (
0C!
1@!
b1111000000000000 &
1K!
0:
06
02
1/
1-
1,
0O
b110 J
b110 <
b110 '
#16000
0"
0)
#17000
1"
1)
b1111000000000000 A!
b10 @
b11111 +
0B
b1111000000000000 F
b0 +
b0 E
b1111 ?
b0 G
b0 H
b0 (
0@!
b111100000 &
16
15
14
13
0/
0.
0-
0,
b0 J
b0 <
b0 '
#18000
0"
0)
#19000
1"
1)
b1000 @
#20000
0"
0)
#21000
1"
1)
#22000
0"
0)
#23000
1"
1)
#24000
0"
0)
#25000
1"
1)
#26000
0"
0)
#27000
1"
1)
#28000
0"
0)
#29000
1"
1)
#30000
0"
0)
