    processor 6502

VSYNC    = $00
VBLANK   = $01
WSYNC    = $02
RSYNC    = $03
NUSIZ0   = $04
NUSIZ1   = $05
COLUP0   = $06
COLUP1   = $07
COLUPF   = $08
COLUBK   = $09
CTRLPF   = $0A
REFP0    = $0B
REFP1    = $0C
PF0      = $0D
PF1      = $0E
PF2      = $0F
RESP0    = $10
RESP1    = $11
RESM0    = $12
RESM1    = $13
RESBL    = $14
AUDC0    = $15
AUDC1    = $16
AUDF0    = $17
AUDF1    = $18
AUDV0    = $19
AUDV1    = $1A
GRP0     = $1B
GRP1     = $1C
ENAM0    = $1D
ENAM1    = $1E
ENABL    = $1F
HMP0     = $20
HMP1     = $21
HMM0     = $22
HMM1     = $23
HMBL     = $24
VDELP0   = $25
VDELP1   = $26
VDELBL   = $27
RESMP0   = $28
RESMP1   = $29
HMOVE    = $2A
HMCLR    = $2B
CXCLR    = $2C
SWCHA    = $0280
SWCHB    = $0282
INTIM    = $0284
TIM64T   = $0296
INPT4    = $0C
CXM0P    = $00


;============================================================
; BANK 0  (runs at $9000)
;============================================================
    SEG bank0
    ORG $0000
    RORG $9000
B0_Tramp
    LDA   #$47    ; $9000
    STA   $80    ; $9002
    LDA   #$B0    ; $9004
    STA   $81    ; $9006
    NOP    ; $9008
    NOP    ; $9009
    NOP    ; $900A
    NOP    ; $900B
    NOP    ; $900C
    NOP    ; $900D
    LDA   $FFF9    ; $900E
    JMP   ($0080)    ; $9011
B0_Reset
    LDA   #$14    ; $9014
    STA   $80    ; $9016
    LDA   #$B0    ; $9018
    STA   $81    ; $901A
    LDX   #$05    ; $901C
    LDY   #$05    ; $901E
    JMP   $9008    ; $9020
    .byte $BF,$88,$D5,$77,$FF,$C7,$53,$FF,$6F,$8E,$CB,$FF,$FF,$FF,$64,$FF    ; $9023
    .byte $7F,$CE,$E0,$FF,$FF,$37,$2F,$BF,$FF,$1B,$CC,$2F,$DF    ; $9033
L9040
    LDX   #$05    ; $9040
    LDY   #$05    ; $9042
    JMP   B0_Tramp    ; $9044
L9047
    LDX   $87    ; $9047
    LDY   $9F2C,X    ; $9049
    LDX   #$09    ; $904C
L904E
    LDA   #$9A    ; $904E
    STA   $F2,X    ; $9050
    STA   $F4,X    ; $9052
    DEX    ; $9054
    LDA.w $008C,Y    ; $9055
    STA   $F2,X    ; $9058
    DEY    ; $905A
    DEX    ; $905B
    BPL   L904E    ; $905C
    LDA   #$00    ; $905E
    STA   $FC    ; $9060
    LDX   #$00    ; $9062
L9064
    LDA   $F2,X    ; $9064
    CMP   #$00    ; $9066
    BNE   L9078    ; $9068
    LDA   #$68    ; $906A
    STA   $F2,X    ; $906C
    LDA   #$9B    ; $906E
    STA   $F3,X    ; $9070
    INX    ; $9072
    INX    ; $9073
    CPX   #$0A    ; $9074
    BCC   L9064    ; $9076
L9078
    LDA   $A1    ; $9078
    STA   $C1    ; $907A
    STA   $C3    ; $907C
    STA   $C7    ; $907E
    STA   $C5    ; $9080
    LDA   #$9B    ; $9082
    STA   $C2    ; $9084
    STA   $C4    ; $9086
    STA   $C8    ; $9088
    STA   $C6    ; $908A
    LDA   $C1    ; $908C
    CMP   #$55    ; $908E
    BCC   L9094    ; $9090
    LDA   #$55    ; $9092
L9094
    STA   $C1    ; $9094
    LDA   $C3    ; $9096
    CMP   #$44    ; $9098
    BCS   L909E    ; $909A
    LDA   #$44    ; $909C
L909E
    STA   $C3    ; $909E
    LDX   $C1    ; $90A0
    LDA   $8B    ; $90A2
    AND   #$04    ; $90A4
    BNE   L90BA    ; $90A6
    LDA   $A1    ; $90A8
    CMP   #$46    ; $90AA
    BCS   L90BA    ; $90AC
    LDA   $9F    ; $90AE
    CMP   #$20    ; $90B0
    BCC   L90BA    ; $90B2
    CMP   #$82    ; $90B4
    BCS   L90BA    ; $90B6
    LDX   #$64    ; $90B8
L90BA
    STX   $C5    ; $90BA
    LDX   $C3    ; $90BC
    LDA   $8B    ; $90BE
    AND   #$04    ; $90C0
    BNE   L90D6    ; $90C2
    LDA   $A1    ; $90C4
    CMP   #$46    ; $90C6
    BCC   L90D6    ; $90C8
    LDA   $9F    ; $90CA
    CMP   #$20    ; $90CC
    BCC   L90D6    ; $90CE
    CMP   #$82    ; $90D0
    BCS   L90D6    ; $90D2
    LDX   #$01    ; $90D4
L90D6
    STX   $C7    ; $90D6
    LDA   $8A    ; $90D8
    BEQ   L90EE    ; $90DA
    LDA   $99    ; $90DC
    AND   #$04    ; $90DE
    BEQ   L90EE    ; $90E0
    LDA   #$44    ; $90E2
    STA   $C7    ; $90E4
    STA   $C3    ; $90E6
    LDA   #$55    ; $90E8
    STA   $C5    ; $90EA
    STA   $C1    ; $90EC
L90EE
    LDA   $A6    ; $90EE
    STA   $C9    ; $90F0
    STA   $CB    ; $90F2
    LDA   #$9C    ; $90F4
    STA   $CA    ; $90F6
    STA   $CC    ; $90F8
    LDA   $C9    ; $90FA
    CMP   #$55    ; $90FC
    BCC   L9102    ; $90FE
    LDA   #$55    ; $9100
L9102
    STA   $C9    ; $9102
    LDA   $CB    ; $9104
    CMP   #$44    ; $9106
    BCS   L910C    ; $9108
    LDA   #$44    ; $910A
L910C
    STA   $CB    ; $910C
    LDA   $CD    ; $910E
    BEQ   L9116    ; $9110
    LDA   #$00    ; $9112
    STA   $A3    ; $9114
L9116
    LDA   $A3    ; $9116
    BMI   L9122    ; $9118
    LDA   #$55    ; $911A
    STA   $C9    ; $911C
    LDA   #$44    ; $911E
    STA   $CB    ; $9120
L9122
    LDA   INTIM    ; $9122
    BPL   L9122    ; $9125
    STA   WSYNC    ; $9127
    LDY   #$EB    ; $9129
    STY   TIM64T    ; $912B
    LDA   #$00    ; $912E
    STA   VBLANK    ; $9130
    STA   REFP0    ; $9132
    STA   REFP1    ; $9134
    STA   PF0    ; $9136
    STA   PF1    ; $9138
    STA   PF2    ; $913A
    LDA   #$0F    ; $913C
    STA   COLUP0    ; $913E
    STA   COLUP1    ; $9140
    LDA   #$06    ; $9142
    LDX   $96    ; $9144
    BEQ   L9150    ; $9146
    LDA   #$04    ; $9148
    LDX   $87    ; $914A
    BEQ   L9150    ; $914C
    LDA   #$08    ; $914E
L9150
    STA   $83    ; $9150
    STA   WSYNC    ; $9152
    LDY   #$07    ; $9154
    JSR   L9375    ; $9156
    LDA   #$9A    ; $9159
    STA   $F3    ; $915B
    STA   $F5    ; $915D
    STA   $F7    ; $915F
    STA   $F9    ; $9161
    STA   $FB    ; $9163
    STA   $FD    ; $9165
    LDA   #$B0    ; $9167
    STA   $F2    ; $9169
    STA   $F4    ; $916B
    STA   $F6    ; $916D
    LDX   $87    ; $916F
    LDA   $BD,X    ; $9171
    CMP   #$04    ; $9173
    BCC   L9179    ; $9175
    LDA   #$03    ; $9177
L9179
    TAY    ; $9179
    STA   WSYNC    ; $917A
    BEQ   L918C    ; $917C
    LDA   #$58    ; $917E
    STA   $F2    ; $9180
    DEY    ; $9182
    BEQ   L918C    ; $9183
    STA   $F4    ; $9185
    DEY    ; $9187
    BEQ   L918C    ; $9188
    STA   $F6    ; $918A
L918C
    LDA   $8B    ; $918C
    AND   #$02    ; $918E
    BEQ   L91B4    ; $9190
    LDA   #$60    ; $9192
    STA   $F8    ; $9194
    LDA   #$68    ; $9196
    STA   $FA    ; $9198
    LDA   $88,X    ; $919A
    ASL    ; $919C
    ASL    ; $919D
    ASL    ; $919E
    ADC   #$70    ; $919F
    STA   $FC    ; $91A1
    LDA   $CD    ; $91A3
    AND   #$10    ; $91A5
    BEQ   L91C5    ; $91A7
    LDA   #$B0    ; $91A9
    STA   $F8    ; $91AB
    STA   $FA    ; $91AD
    STA   $FC    ; $91AF
    JMP   L91C5    ; $91B1
L91B4
    LDA   #$B0    ; $91B4
    STA   $F8    ; $91B6
    LDA   #$50    ; $91B8
    STA   $FA    ; $91BA
    LDA   $8A    ; $91BC
    ASL    ; $91BE
    ASL    ; $91BF
    ASL    ; $91C0
    ADC   #$08    ; $91C1
    STA   $FC    ; $91C3
L91C5
    STA   WSYNC    ; $91C5
    LDY   #$07    ; $91C7
    LDA   $83    ; $91C9
    LDX   $87    ; $91CB
    BNE   L91D1    ; $91CD
    STA   WSYNC    ; $91CF
L91D1
    JSR   L9375    ; $91D1
    LDX   #$0B    ; $91D4
L91D6
    LDA   $9AB8,X    ; $91D6
    STA   $F2,X    ; $91D9
    DEX    ; $91DB
    BPL   L91D6    ; $91DC
    LDX   #$00    ; $91DE
    LDA   $99    ; $91E0
    AND   #$02    ; $91E2
    BNE   L91E8    ; $91E4
    LDX   #$05    ; $91E6
L91E8
    LDA   #$00    ; $91E8
    STA   $81    ; $91EA
    LDA   $AC,X    ; $91EC
    AND   #$40    ; $91EE
    BEQ   L91F6    ; $91F0
    LDA   #$03    ; $91F2
    STA   $81    ; $91F4
L91F6
    LDA   $AC,X    ; $91F6
    AND   #$BF    ; $91F8
    BPL   L9205    ; $91FA
    AND   #$3F    ; $91FC
    STA   $80    ; $91FE
    LDA   #$38    ; $9200
    SEC    ; $9202
    SBC   $80    ; $9203
L9205
    CMP   #$24    ; $9205
    BCS   L920B    ; $9207
    INC   $81    ; $9209
L920B
    CMP   #$12    ; $920B
    BCS   L9211    ; $920D
    INC   $81    ; $920F
L9211
    LDA   #$00    ; $9211
    STA   $83    ; $9213
    LDA   $B6,X    ; $9215
    AND   #$40    ; $9217
    BEQ   L921F    ; $9219
    LDA   #$03    ; $921B
    STA   $83    ; $921D
L921F
    LDA   $B6,X    ; $921F
    AND   #$BF    ; $9221
    BPL   L922E    ; $9223
    AND   #$3F    ; $9225
    STA   $82    ; $9227
    LDA   #$38    ; $9229
    SEC    ; $922B
    SBC   $82    ; $922C
L922E
    CMP   #$24    ; $922E
    BCS   L9234    ; $9230
    INC   $83    ; $9232
L9234
    CMP   #$12    ; $9234
    BCS   L923A    ; $9236
    INC   $83    ; $9238
L923A
    LDY   $B5,X    ; $923A
    CPY   #$04    ; $923C
    BCC   L9252    ; $923E
    CPY   #$24    ; $9240
    BCS   L9252    ; $9242
    CLC    ; $9244
    TYA    ; $9245
    LDY   $83    ; $9246
    ADC   $9D00,Y    ; $9248
    STA   $F2    ; $924B
    LDA   $9E00,Y    ; $924D
    STA   $F3    ; $9250
L9252
    LDY   $B5,X    ; $9252
    CPY   #$1A    ; $9254
    BCC   L926A    ; $9256
    CPY   #$3A    ; $9258
    BCS   L926A    ; $925A
    CLC    ; $925C
    TYA    ; $925D
    LDY   $83    ; $925E
    ADC   $9D00,Y    ; $9260
    STA   $F4    ; $9263
    LDA   $9E00,Y    ; $9265
    STA   $F5    ; $9268
L926A
    LDY   $B5,X    ; $926A
    CPY   #$30    ; $926C
    BCC   L9282    ; $926E
    CPY   #$50    ; $9270
    BCS   L9282    ; $9272
    CLC    ; $9274
    TYA    ; $9275
    LDY   $83    ; $9276
    ADC   $9D00,Y    ; $9278
    STA   $F6    ; $927B
    LDA   $9E00,Y    ; $927D
    STA   $F7    ; $9280
L9282
    LDY   $AB,X    ; $9282
    CPY   #$46    ; $9284
    BCC   L929A    ; $9286
    CPY   #$66    ; $9288
    BCS   L929A    ; $928A
    CLC    ; $928C
    TYA    ; $928D
    LDY   $81    ; $928E
    ADC   $9D00,Y    ; $9290
    STA   $F8    ; $9293
    LDA   $9E00,Y    ; $9295
    STA   $F9    ; $9298
L929A
    LDY   $AB,X    ; $929A
    CPY   #$5C    ; $929C
    BCC   L92B2    ; $929E
    CPY   #$7C    ; $92A0
    BCS   L92B2    ; $92A2
    CLC    ; $92A4
    TYA    ; $92A5
    LDY   $81    ; $92A6
    ADC   $9D00,Y    ; $92A8
    STA   $FA    ; $92AB
    LDA   $9E00,Y    ; $92AD
    STA   $FB    ; $92B0
L92B2
    LDY   $AB,X    ; $92B2
    CPY   #$72    ; $92B4
    BCC   L92CA    ; $92B6
    CPY   #$92    ; $92B8
    BCS   L92CA    ; $92BA
    CLC    ; $92BC
    TYA    ; $92BD
    LDY   $81    ; $92BE
    ADC   $9D00,Y    ; $92C0
    STA   $FC    ; $92C3
    LDA   $9E00,Y    ; $92C5
    STA   $FD    ; $92C8
L92CA
    LDA   SWCHB    ; $92CA
    AND   #$08    ; $92CD
    BNE   L92E9    ; $92CF
    LDA   $9F    ; $92D1
    STA   $A0    ; $92D3
    LDA   $A4    ; $92D5
    STA   $A5    ; $92D7
    LDA   $A9    ; $92D9
    STA   $AA    ; $92DB
    LDA   $AE    ; $92DD
    STA   $AF    ; $92DF
    LDA   $B3    ; $92E1
    STA   $B4    ; $92E3
    LDA   $B8    ; $92E5
    STA   $B9    ; $92E7
L92E9
    LDA   $BC    ; $92E9
    STA   REFP0    ; $92EB
    LDA   #$11    ; $92ED
    STA   CTRLPF    ; $92EF
    LDA   #$10    ; $92F1
    STA   NUSIZ0    ; $92F3
    STA   NUSIZ1    ; $92F5
    LDA   $D3    ; $92F7
    STA   COLUPF    ; $92F9
    STA   COLUP1    ; $92FB
    LDA   $D4    ; $92FD
    STA   COLUP0    ; $92FF
    LDA   SWCHB    ; $9301
    AND   #$08    ; $9304
    BEQ   L9314    ; $9306
    LDX   $87    ; $9308
    LDA   $A3    ; $930A
    BPL   L9314    ; $930C
    LDA   $D3    ; $930E
    ORA   #$04    ; $9310
    STA   COLUP0    ; $9312
L9314
    LDA   $99    ; $9314
    AND   #$01    ; $9316
    EOR   #$01    ; $9318
    TAY    ; $931A
    LDA.w $009F,Y    ; $931B
    LDX   #$00    ; $931E
    JSR   L9AC4    ; $9320
    LDX   #$02    ; $9323
    LDA.w $00A4,Y    ; $9325
    JSR   L9AC4    ; $9328
    LDA   SWCHB    ; $932B
    AND   #$08    ; $932E
    BNE   L9334    ; $9330
    LDY   #$00    ; $9332
L9334
    LDA   $9F2E,Y    ; $9334
    LDX   #$03    ; $9337
    JSR   L9AC4    ; $9339
    LDA   $9F30,Y    ; $933C
    INX    ; $933F
    JSR   L9AC4    ; $9340
    LDA   $99    ; $9343
    AND   #$03    ; $9345
    TAX    ; $9347
    LDY   $9F32,X    ; $9348
    LDA.w $00A9,Y    ; $934B
    STA   $9D    ; $934E
    LDA.w $00B3,Y    ; $9350
    LDX   #$01    ; $9353
    JSR   L9AC4    ; $9355
L9358
    LDA   INTIM    ; $9358
    CMP   #$B8    ; $935B
    BNE   L9358    ; $935D
    STA   WSYNC    ; $935F
    LDY   #$9B    ; $9361
    LDA   SWCHB    ; $9363
    AND   #$08    ; $9366
    BEQ   L9372    ; $9368
    LDA   $99    ; $936A
    ROR    ; $936C
    BCS   L9372    ; $936D
    JMP   L9700    ; $936F
L9372
    JMP   L9400    ; $9372
L9375
    STY   $81    ; $9375
    LDY   #$03    ; $9377
    STY   NUSIZ0    ; $9379
    STY   NUSIZ1    ; $937B
    LDY   #$01    ; $937D
    STY   VDELP0    ; $937F
    STY   VDELP1    ; $9381
    CLC    ; $9383
    STA   HMP0    ; $9384
    ADC   #$10    ; $9386
    STA   HMP1    ; $9388
    AND   #$0F    ; $938A
    TAY    ; $938C
    STA   WSYNC    ; $938D
L938F
    DEY    ; $938F
    BPL   L938F    ; $9390
    NOP    ; $9392
    STA   RESP0    ; $9393
    STA   RESP1    ; $9395
    STA   WSYNC    ; $9397
    STA   HMOVE    ; $9399
    NOP    ; $939B
    CLC    ; $939C
    ADC   #$03    ; $939D
    TAX    ; $939F
    NOP    ; $93A0
    NOP    ; $93A1
    JMP   L93A5    ; $93A2
L93A5
    DEX    ; $93A5
    BPL   L93A5    ; $93A6
L93A8
    LDY   $81    ; $93A8
    LDA   ($FC),Y    ; $93AA
    STA   $82    ; $93AC
    LDA   ($FA),Y    ; $93AE
    TAX    ; $93B0
    LDA   ($F2),Y    ; $93B1
    STA   GRP0    ; $93B3
    LDA   ($F4),Y    ; $93B5
    STA   GRP1    ; $93B7
    LDA   ($F6),Y    ; $93B9
    STA   GRP0    ; $93BB
    LDA   ($F8),Y    ; $93BD
    LDY   $82    ; $93BF
    STA   GRP1    ; $93C1
    STX   GRP0    ; $93C3
    STY   GRP1    ; $93C5
    STA   GRP0    ; $93C7
    NOP    ; $93C9
    NOP    ; $93CA
    NOP    ; $93CB
    DEC   $81    ; $93CC
    BPL   L93A8    ; $93CE
    LDA   #$00    ; $93D0
    STA   GRP0    ; $93D2
    STA   GRP1    ; $93D4
    STA   GRP0    ; $93D6
    STA   GRP1    ; $93D8
    STA   VDELP0    ; $93DA
    STA   VDELP1    ; $93DC
    RTS    ; $93DE
    .byte $EF,$02,$52,$7C,$BB,$18,$04,$6A,$FE,$90,$19,$9F,$E3,$40,$00,$28    ; $93DF
    .byte $0A,$02,$B0,$79,$B3,$50,$84,$5A,$BF,$83,$34,$5F,$FF,$0B,$96,$FF    ; $93EF
    .byte $FF    ; $93FF
L9400
    LDA   $A1    ; $9400
    CMP   #$01    ; $9402
L9404
    STA   WSYNC    ; $9404
    STA   HMOVE    ; $9406
    LDA   ($C5),Y    ; $9408
    STA   GRP0    ; $940A
    JSR   L9AE3    ; $940C
    JMP   L9412    ; $940F
L9412
    JMP   L9415    ; $9412
L9415
    STA   HMCLR    ; $9415
    DEY    ; $9417
    CPY   #$98    ; $9418
    BNE   L9404    ; $941A
    JSR   L9AE3    ; $941C
    LDA   $A1    ; $941F
    CMP   #$09    ; $9421
    NOP    ; $9423
    NOP    ; $9424
    JMP   L9428    ; $9425
L9428
    LDX   #$FF    ; $9428
    STX   PF2    ; $942A
    LDA   #$1F    ; $942C
    STA   PF1    ; $942E
L9430
    STA   WSYNC    ; $9430
    STA   HMOVE    ; $9432
    LDA   $F1    ; $9434
    STA   COLUPF    ; $9436
    LDA   ($C5),Y    ; $9438
    STA   GRP0    ; $943A
    JMP   L943F    ; $943C
L943F
    STX   HMCLR    ; $943F
    LDA   #$FF    ; $9441
    STA   HMM1    ; $9443
    DEY    ; $9445
    LDA   $01F0    ; $9446
    STA   COLUPF    ; $9449
    LDA   $EF    ; $944B
    STA   COLUPF    ; $944D
    LDA   $EE    ; $944F
    STA   COLUPF    ; $9451
    LDA   $ED    ; $9453
    STA   COLUPF    ; $9455
    LDA   $EC    ; $9457
    STA   COLUPF    ; $9459
    CPY   #$93    ; $945B
    BNE   L9430    ; $945D
    STX   ENAM1    ; $945F
    STX   ENABL    ; $9461
L9463
    STA   WSYNC    ; $9463
    STA   HMOVE    ; $9465
    LDA   $DA    ; $9467
    STA   COLUPF    ; $9469
    LDA   #$10    ; $946B
    STA   PF1    ; $946D
    LDA   ($C1),Y    ; $946F
    STA   GRP0    ; $9471
    LDA   #$00    ; $9473
    STA   PF2    ; $9475
    LDA   $9E82,Y    ; $9477
    STA   HMBL    ; $947A
    NOP    ; $947C
    LDA   $D3    ; $947D
    STA   COLUPF    ; $947F
    LDA   ($F2),Y    ; $9481
    STA   GRP1    ; $9483
    LDA   ($C9),Y    ; $9485
    STA   ENAM0    ; $9487
    LDA   $EB    ; $9489
    STA   COLUPF    ; $948B
    DEY    ; $948D
    CPY   #$7E    ; $948E
    BNE   L9463    ; $9490
    STA   WSYNC    ; $9492
    STA   HMOVE    ; $9494
    LDA   #$10    ; $9496
    STA   PF1    ; $9498
    LDA   #$FE    ; $949A
    STA   PF2    ; $949C
    LDA   $D3    ; $949E
    STA   COLUPF    ; $94A0
    LDA   ($C1),Y    ; $94A2
    STA   GRP0    ; $94A4
    LDA   ($F2),Y    ; $94A6
    STA   GRP1    ; $94A8
    JMP   L94AD    ; $94AA
L94AD
    NOP    ; $94AD
    LDX   #$00    ; $94AE
    LDA   #$FF    ; $94B0
    STA   PF2    ; $94B2
    LDA   #$11    ; $94B4
    STA   PF1    ; $94B6
    LDA   ($C9),Y    ; $94B8
    STA   ENAM0    ; $94BA
    DEY    ; $94BC
    STX   PF2    ; $94BD
    LDA   #$10    ; $94BF
    STA   PF1    ; $94C1
L94C3
    STA   WSYNC    ; $94C3
    STA   HMOVE    ; $94C5
    LDA   $DB    ; $94C7
    STA   COLUPF    ; $94C9
    LDA   #$10    ; $94CB
    STA   PF1    ; $94CD
    LDA   ($C1),Y    ; $94CF
    STA   GRP0    ; $94D1
    LDA   #$00    ; $94D3
    STA   PF2    ; $94D5
    LDA   $9E98,Y    ; $94D7
    STA   HMBL    ; $94DA
    LDA   $D3    ; $94DC
    STA   COLUPF    ; $94DE
    LDA   ($F4),Y    ; $94E0
    STA   GRP1    ; $94E2
    LDA   ($C9),Y    ; $94E4
    STA   ENAM0    ; $94E6
    LDA   $EA    ; $94E8
    STA   COLUPF    ; $94EA
    DEY    ; $94EC
    CPY   #$68    ; $94ED
    BNE   L94C3    ; $94EF
    STA   WSYNC    ; $94F1
    STA   HMOVE    ; $94F3
    LDA   #$80    ; $94F5
    STA   PF2    ; $94F7
    LDA   $D3    ; $94F9
    STA   COLUPF    ; $94FB
    LDA   ($C1),Y    ; $94FD
    STA   GRP0    ; $94FF
    LDA   #$FF    ; $9501
    STA   ENAM1    ; $9503
    STA   ENABL    ; $9505
    NOP    ; $9507
    LDA   ($C9),Y    ; $9508
    STA   ENAM0    ; $950A
    NOP    ; $950C
    NOP    ; $950D
    LDA   #$FC    ; $950E
    STA   PF2    ; $9510
    NOP    ; $9512
    LDA   ($F4),Y    ; $9513
    STA   GRP1    ; $9515
    NOP    ; $9517
    DEY    ; $9518
    LDA   #$00    ; $9519
    STA   PF2    ; $951B
    STA   HMCLR    ; $951D
L951F
    STA   WSYNC    ; $951F
    STA   HMOVE    ; $9521
    LDA   $DC    ; $9523
    STA   COLUPF    ; $9525
    LDA   #$10    ; $9527
    STA   PF1    ; $9529
    LDA   ($C1),Y    ; $952B
    STA   GRP0    ; $952D
    LDA   #$00    ; $952F
    STA   PF2    ; $9531
    NOP    ; $9533
    NOP    ; $9534
    LDA   $D3    ; $9535
    STA   COLUPF    ; $9537
    LDA   ($C9),Y    ; $9539
    STA   ENAM0    ; $953B
    NOP    ; $953D
    NOP    ; $953E
    LDA   ($F6),Y    ; $953F
    STA   GRP1    ; $9541
    LDA   $E9    ; $9543
    STA   COLUPF    ; $9545
    DEY    ; $9547
    CPY   #$52    ; $9548
    BNE   L951F    ; $954A
    LDA   $D3    ; $954C
    STA   WSYNC    ; $954E
    STA   COLUPF    ; $9550
    LDA   ($C3),Y    ; $9552
    STA   GRP0    ; $9554
    LDA   $019D    ; $9556
L9559
    SBC   #$0F    ; $9559
    BCS   L9559    ; $955B
    STA   RESP1    ; $955D
    EOR   #$FF    ; $955F
    SBC   #$06    ; $9561
    STA   WSYNC    ; $9563
    ASL    ; $9565
    ASL    ; $9566
    ASL    ; $9567
    ASL    ; $9568
    STA   HMP1    ; $9569
    LDA   ($C3),Y    ; $956B
    STA   GRP0    ; $956D
    LDA   #$00    ; $956F
    STA   PF2    ; $9571
    NOP    ; $9573
    NOP    ; $9574
    JMP   L958F    ; $9575
L9578
    STA   WSYNC    ; $9578
    STA   HMOVE    ; $957A
    LDA   $DD    ; $957C
    STA   COLUPF    ; $957E
    LDA   #$10    ; $9580
    STA   PF1    ; $9582
    LDA   ($C3),Y    ; $9584
    STA   GRP0    ; $9586
    LDA   #$00    ; $9588
    STA   PF2    ; $958A
    STA   $0121    ; $958C
L958F
    LDA   $D3    ; $958F
    STA   COLUPF    ; $9591
    LDA   ($F8),Y    ; $9593
    STA   GRP1    ; $9595
    LDA   ($CB),Y    ; $9597
    STA   ENAM0    ; $9599
    LDX   #$F0    ; $959B
    LDA   $E8    ; $959D
    STA   COLUPF    ; $959F
    DEY    ; $95A1
    CPY   #$3C    ; $95A2
    BNE   L9578    ; $95A4
    STX   HMBL    ; $95A6
    STA   WSYNC    ; $95A8
    STA   HMOVE    ; $95AA
    LDA   #$80    ; $95AC
    STA   PF2    ; $95AE
    NOP    ; $95B0
    NOP    ; $95B1
    NOP    ; $95B2
    NOP    ; $95B3
    LDA   ($C3),Y    ; $95B4
    STA   GRP0    ; $95B6
    LDA   $D3    ; $95B8
    STA   $0108    ; $95BA
    LDA   ($F8),Y    ; $95BD
    STA   GRP1    ; $95BF
    NOP    ; $95C1
    NOP    ; $95C2
    LDA   #$FC    ; $95C3
    STA   PF2    ; $95C5
    LDA   ($CB),Y    ; $95C7
    STA   ENAM0    ; $95C9
    STA   HMCLR    ; $95CB
    DEY    ; $95CD
    LDA   #$00    ; $95CE
    STA   PF2    ; $95D0
    LDA   #$10    ; $95D2
    STA   HMM1    ; $95D4
L95D6
    STA   WSYNC    ; $95D6
    STA   HMOVE    ; $95D8
    LDA   $DE    ; $95DA
    STA   COLUPF    ; $95DC
    LDA   #$10    ; $95DE
    STA   PF1    ; $95E0
    LDA   ($C3),Y    ; $95E2
    STA   GRP0    ; $95E4
    LDA   #$00    ; $95E6
    STA   PF2    ; $95E8
    LDA   $9EF0,Y    ; $95EA
    STA   HMBL    ; $95ED
    LDX   $01E7    ; $95EF
    LDA   $D3    ; $95F2
    STA   COLUPF    ; $95F4
    LDA   ($FA),Y    ; $95F6
    STA   GRP1    ; $95F8
    LDA   ($CB),Y    ; $95FA
    STA   ENAM0    ; $95FC
    STX   COLUPF    ; $95FE
    DEY    ; $9600
    CPY   #$26    ; $9601
    BNE   L95D6    ; $9603
    STA   WSYNC    ; $9605
    STA   HMOVE    ; $9607
    LDA   #$10    ; $9609
    STA   PF1    ; $960B
    LDA   #$FE    ; $960D
    STA   PF2    ; $960F
    LDA   $D3    ; $9611
    STA   COLUPF    ; $9613
    LDA   ($C3),Y    ; $9615
    STA   GRP0    ; $9617
    NOP    ; $9619
    NOP    ; $961A
    NOP    ; $961B
    LDX   #$00    ; $961C
    LDA   ($FA),Y    ; $961E
    STA   GRP1    ; $9620
    LDA   #$FF    ; $9622
    STA   PF2    ; $9624
    LDA   #$11    ; $9626
    STA   PF1    ; $9628
    LDA   ($CB),Y    ; $962A
    STA   ENAM0    ; $962C
    LDA   #$00    ; $962E
    DEY    ; $9630
    STA   PF2    ; $9631
    LDA   #$10    ; $9633
    STA   PF1    ; $9635
L9637
    STA   WSYNC    ; $9637
    STA   HMOVE    ; $9639
    LDA   $DF    ; $963B
    STA   COLUPF    ; $963D
    LDA   #$10    ; $963F
    STA   PF1    ; $9641
    LDA   ($C3),Y    ; $9643
    STA   GRP0    ; $9645
    LDX   #$00    ; $9647
    STX   PF2    ; $9649
    LDA   $9F06,Y    ; $964B
    STA   HMBL    ; $964E
    LDA   $D3    ; $9650
    STA   COLUPF    ; $9652
    LDA   ($CB),Y    ; $9654
    STA   $011D    ; $9656
    LDA   ($FC),Y    ; $9659
    DEY    ; $965B
    STA   GRP1    ; $965C
    LDA   $E6    ; $965E
    STA   COLUPF    ; $9660
    CPY   #$10    ; $9662
    BNE   L9637    ; $9664
    STA   WSYNC    ; $9666
L9668
    LDA   $E0    ; $9668
    STA   COLUPF    ; $966A
    LDA   ($C7),Y    ; $966C
    STA   GRP0    ; $966E
    LDA   #$FF    ; $9670
    STA   PF2    ; $9672
    LDA   #$1F    ; $9674
    STA   PF1    ; $9676
    STX   ENAM1    ; $9678
    STX   $011F    ; $967A
    LDA   $E1    ; $967D
    STA   COLUPF    ; $967F
    LDA   $E2    ; $9681
    STA   COLUPF    ; $9683
    LDA   $E3    ; $9685
    STA   COLUPF    ; $9687
    LDA   $E4    ; $9689
    STA   COLUPF    ; $968B
    LDA   $E5    ; $968D
    STA   COLUPF    ; $968F
    STX   GRP1    ; $9691
    STX   ENAM0    ; $9693
    DEY    ; $9695
    CPY   #$0B    ; $9696
    NOP    ; $9698
    BNE   L9668    ; $9699
L969B
    LDA   #$00    ; $969B
    STA   PF1    ; $969D
    STA   PF2    ; $969F
    LDA   ($C7),Y    ; $96A1
    STA   GRP0    ; $96A3
    DEY    ; $96A5
    CPY   #$08    ; $96A6
    STA   WSYNC    ; $96A8
    BNE   L969B    ; $96AA
    LDA   #$00    ; $96AC
    STA   GRP0    ; $96AE
    STA   GRP1    ; $96B0
    JMP   L99B4    ; $96B2
    .byte $A8,$8F,$77,$48,$B2,$DC,$3F,$52,$21,$7F,$9B,$50,$71,$5F,$F3,$20    ; $96B5
    .byte $D3,$1D,$BF,$48,$90,$DF,$9F,$0D,$16,$9F,$EF,$26,$0C,$17,$EE,$CC    ; $96C5
    .byte $66,$BE,$73,$30,$04,$42,$27,$00,$02,$FB,$97,$8E,$B7,$5F,$FB,$1B    ; $96D5
    .byte $03,$F7,$BF,$C2,$AE,$7B,$FB,$5D,$2F,$7F,$7E,$E1,$1B,$6F,$3F,$1C    ; $96E5
    .byte $30,$7E,$DF,$2D,$06,$AD,$3F,$2A,$82,$FA,$FF    ; $96F5
L9700
    LDA   $A1    ; $9700
    CMP   #$01    ; $9702
L9704
    STA   WSYNC    ; $9704
    STA   HMOVE    ; $9706
    LDA   ($C5),Y    ; $9708
    STA   GRP0    ; $970A
    JSR   L9AE3    ; $970C
    JMP   L9712    ; $970F
L9712
    JMP   L9715    ; $9712
L9715
    STA   HMCLR    ; $9715
    DEY    ; $9717
    CPY   #$98    ; $9718
    BNE   L9704    ; $971A
    JSR   L9AE3    ; $971C
    LDA   $A1    ; $971F
    CMP   #$09    ; $9721
    NOP    ; $9723
    NOP    ; $9724
    JMP   L9728    ; $9725
L9728
    LDX   #$FF    ; $9728
    STX   PF2    ; $972A
    LDA   #$1F    ; $972C
    STA   PF1    ; $972E
L9730
    STA   WSYNC    ; $9730
    STA   HMOVE    ; $9732
    LDA   $F1    ; $9734
    STA   COLUPF    ; $9736
    LDA   ($C5),Y    ; $9738
    STA   GRP0    ; $973A
    JMP   L973F    ; $973C
L973F
    STX   HMCLR    ; $973F
    LDA   #$10    ; $9741
    STA   HMBL    ; $9743
    DEY    ; $9745
    LDA   $01F0    ; $9746
    STA   COLUPF    ; $9749
    LDA   $EF    ; $974B
    STA   COLUPF    ; $974D
    LDA   $EE    ; $974F
    STA   COLUPF    ; $9751
    LDA   $ED    ; $9753
    STA   COLUPF    ; $9755
    LDA   $EC    ; $9757
    STA   COLUPF    ; $9759
    CPY   #$93    ; $975B
    BNE   L9730    ; $975D
    STX   ENAM1    ; $975F
    STX   ENABL    ; $9761
L9763
    STA   WSYNC    ; $9763
    STA   HMOVE    ; $9765
    LDA   $DA    ; $9767
    STA   COLUPF    ; $9769
    LDA   #$10    ; $976B
    STA   PF1    ; $976D
    LDA   ($C1),Y    ; $976F
    STA   GRP0    ; $9771
    LDA   #$00    ; $9773
    STA   PF2    ; $9775
    LDA   $9E98,Y    ; $9777
    STA   HMM1    ; $977A
    NOP    ; $977C
    LDA   $D3    ; $977D
    STA   COLUPF    ; $977F
    LDA   ($F2),Y    ; $9781
    STA   GRP1    ; $9783
    LDA   ($C9),Y    ; $9785
    STA   ENAM0    ; $9787
    LDA   $EB    ; $9789
    STA   COLUPF    ; $978B
    DEY    ; $978D
    CPY   #$7E    ; $978E
    BNE   L9763    ; $9790
    STA   WSYNC    ; $9792
    STA   HMOVE    ; $9794
    LDA   #$11    ; $9796
    STA   PF1    ; $9798
    LDA   #$FF    ; $979A
    STA   PF2    ; $979C
    LDA   $D3    ; $979E
    STA   COLUPF    ; $97A0
    LDA   ($C1),Y    ; $97A2
    STA   GRP0    ; $97A4
    LDA   ($F2),Y    ; $97A6
    STA   GRP1    ; $97A8
    JMP   L97AD    ; $97AA
L97AD
    NOP    ; $97AD
    LDX   #$00    ; $97AE
    LDA   #$FE    ; $97B0
    STA   PF2    ; $97B2
    LDA   #$10    ; $97B4
    STA   PF1    ; $97B6
    LDA   ($C9),Y    ; $97B8
    STA   ENAM0    ; $97BA
    DEY    ; $97BC
    STX   PF2    ; $97BD
    LDA   #$10    ; $97BF
    STA   PF1    ; $97C1
L97C3
    STA   WSYNC    ; $97C3
    STA   HMOVE    ; $97C5
    LDA   $DB    ; $97C7
    STA   COLUPF    ; $97C9
    LDA   #$10    ; $97CB
    STA   PF1    ; $97CD
    LDA   ($C1),Y    ; $97CF
    STA   GRP0    ; $97D1
    LDA   #$00    ; $97D3
    STA   PF2    ; $97D5
    LDA   $9EAE,Y    ; $97D7
    STA   HMM1    ; $97DA
    LDA   $D3    ; $97DC
    STA   COLUPF    ; $97DE
    LDA   ($F4),Y    ; $97E0
    STA   GRP1    ; $97E2
    LDA   ($C9),Y    ; $97E4
    STA   ENAM0    ; $97E6
    LDA   $EA    ; $97E8
    STA   COLUPF    ; $97EA
    DEY    ; $97EC
    CPY   #$68    ; $97ED
    BNE   L97C3    ; $97EF
    STA   WSYNC    ; $97F1
    STA   HMOVE    ; $97F3
    LDA   #$FC    ; $97F5
    STA   PF2    ; $97F7
    LDA   $D3    ; $97F9
    STA   COLUPF    ; $97FB
    LDA   ($C1),Y    ; $97FD
    STA   GRP0    ; $97FF
    LDA   #$FF    ; $9801
    STA   ENAM1    ; $9803
    STA   ENABL    ; $9805
    NOP    ; $9807
    LDA   ($C9),Y    ; $9808
    STA   ENAM0    ; $980A
    NOP    ; $980C
    NOP    ; $980D
    LDA   #$80    ; $980E
    STA   PF2    ; $9810
    NOP    ; $9812
    LDA   ($F4),Y    ; $9813
    STA   GRP1    ; $9815
    NOP    ; $9817
    DEY    ; $9818
    LDA   #$00    ; $9819
    STA   PF2    ; $981B
    STA   HMCLR    ; $981D
L981F
    STA   WSYNC    ; $981F
    STA   HMOVE    ; $9821
    LDA   $DC    ; $9823
    STA   COLUPF    ; $9825
    LDA   #$10    ; $9827
    STA   PF1    ; $9829
    LDA   ($C1),Y    ; $982B
    STA   GRP0    ; $982D
    LDA   #$00    ; $982F
    STA   PF2    ; $9831
    NOP    ; $9833
    NOP    ; $9834
    LDA   $D3    ; $9835
    STA   COLUPF    ; $9837
    LDA   ($C9),Y    ; $9839
    STA   ENAM0    ; $983B
    NOP    ; $983D
    NOP    ; $983E
    LDA   ($F6),Y    ; $983F
    STA   GRP1    ; $9841
    LDA   $E9    ; $9843
    STA   COLUPF    ; $9845
    DEY    ; $9847
    CPY   #$52    ; $9848
    BNE   L981F    ; $984A
    LDA   $D3    ; $984C
    STA   WSYNC    ; $984E
    STA   COLUPF    ; $9850
    LDA   ($C3),Y    ; $9852
    STA   GRP0    ; $9854
    LDA   $019D    ; $9856
L9859
    SBC   #$0F    ; $9859
    BCS   L9859    ; $985B
    STA   RESP1    ; $985D
    EOR   #$FF    ; $985F
    SBC   #$06    ; $9861
    STA   WSYNC    ; $9863
    ASL    ; $9865
    ASL    ; $9866
    ASL    ; $9867
    ASL    ; $9868
    STA   HMP1    ; $9869
    LDA   ($C3),Y    ; $986B
    STA   GRP0    ; $986D
    LDA   #$00    ; $986F
    STA   PF2    ; $9871
    NOP    ; $9873
    NOP    ; $9874
    JMP   L988F    ; $9875
L9878
    STA   WSYNC    ; $9878
    STA   HMOVE    ; $987A
    LDA   $DD    ; $987C
    STA   COLUPF    ; $987E
    LDA   #$10    ; $9880
    STA   PF1    ; $9882
    LDA   ($C3),Y    ; $9884
    STA   GRP0    ; $9886
    LDA   #$00    ; $9888
    STA   PF2    ; $988A
    STA   $0121    ; $988C
L988F
    LDA   $D3    ; $988F
    STA   COLUPF    ; $9891
    LDA   ($F8),Y    ; $9893
    STA   GRP1    ; $9895
    LDA   ($CB),Y    ; $9897
    STA   ENAM0    ; $9899
    LDX   #$10    ; $989B
    LDA   $E8    ; $989D
    STA   COLUPF    ; $989F
    DEY    ; $98A1
    CPY   #$3C    ; $98A2
    BNE   L9878    ; $98A4
    STX   HMM1    ; $98A6
    STA   WSYNC    ; $98A8
    STA   HMOVE    ; $98AA
    LDA   #$FC    ; $98AC
    STA   PF2    ; $98AE
    NOP    ; $98B0
    NOP    ; $98B1
    NOP    ; $98B2
    NOP    ; $98B3
    LDA   ($C3),Y    ; $98B4
    STA   GRP0    ; $98B6
    LDA   $D3    ; $98B8
    STA   $0108    ; $98BA
    LDA   ($F8),Y    ; $98BD
    STA   GRP1    ; $98BF
    NOP    ; $98C1
    NOP    ; $98C2
    LDA   #$80    ; $98C3
    STA   PF2    ; $98C5
    LDA   ($CB),Y    ; $98C7
    STA   ENAM0    ; $98C9
    STA   HMCLR    ; $98CB
    DEY    ; $98CD
    LDA   #$00    ; $98CE
    STA   PF2    ; $98D0
    LDA   #$F0    ; $98D2
    STA   HMBL    ; $98D4
L98D6
    STA   WSYNC    ; $98D6
    STA   HMOVE    ; $98D8
    LDA   $DE    ; $98DA
    STA   COLUPF    ; $98DC
    LDA   #$10    ; $98DE
    STA   PF1    ; $98E0
    LDA   ($C3),Y    ; $98E2
    STA   GRP0    ; $98E4
    LDA   #$00    ; $98E6
    STA   PF2    ; $98E8
    LDA   $9EDA,Y    ; $98EA
    STA   HMM1    ; $98ED
    LDX   $01E7    ; $98EF
    LDA   $D3    ; $98F2
    STA   COLUPF    ; $98F4
    LDA   ($FA),Y    ; $98F6
    STA   GRP1    ; $98F8
    LDA   ($CB),Y    ; $98FA
    STA   ENAM0    ; $98FC
    STX   COLUPF    ; $98FE
    DEY    ; $9900
    CPY   #$26    ; $9901
    BNE   L98D6    ; $9903
    STA   WSYNC    ; $9905
    STA   HMOVE    ; $9907
    LDA   #$11    ; $9909
    STA   PF1    ; $990B
    LDA   #$FF    ; $990D
    STA   PF2    ; $990F
    LDA   $D3    ; $9911
    STA   COLUPF    ; $9913
    LDA   ($C3),Y    ; $9915
    STA   GRP0    ; $9917
    NOP    ; $9919
    NOP    ; $991A
    NOP    ; $991B
    LDX   #$00    ; $991C
    LDA   ($FA),Y    ; $991E
    STA   GRP1    ; $9920
    LDA   #$FE    ; $9922
    STA   PF2    ; $9924
    LDA   #$10    ; $9926
    STA   PF1    ; $9928
    LDA   ($CB),Y    ; $992A
    STA   ENAM0    ; $992C
    LDA   #$00    ; $992E
    DEY    ; $9930
    STA   PF2    ; $9931
    LDA   #$10    ; $9933
    STA   PF1    ; $9935
L9937
    STA   WSYNC    ; $9937
    STA   HMOVE    ; $9939
    LDA   $DF    ; $993B
    STA   COLUPF    ; $993D
    LDA   #$10    ; $993F
    STA   PF1    ; $9941
    LDA   ($C3),Y    ; $9943
    STA   GRP0    ; $9945
    LDX   #$00    ; $9947
    STX   PF2    ; $9949
    LDA   $9EF0,Y    ; $994B
    STA   HMM1    ; $994E
    LDA   $D3    ; $9950
    STA   COLUPF    ; $9952
    LDA   ($CB),Y    ; $9954
    STA   ENAM0    ; $9956
    LDA   ($FC),Y    ; $9958
    DEY    ; $995A
    STA   GRP1    ; $995B
    LDA   $E6    ; $995D
    STA   COLUPF    ; $995F
    CPY   #$10    ; $9961
    BNE   L9937    ; $9963
    STA   WSYNC    ; $9965
L9967
    LDA   $E0    ; $9967
    STA   COLUPF    ; $9969
    LDA   ($C7),Y    ; $996B
    STA   GRP0    ; $996D
    LDA   #$FF    ; $996F
    STA   PF2    ; $9971
    LDA   #$1F    ; $9973
    STA   PF1    ; $9975
    STX   ENAM1    ; $9977
    STX   $011F    ; $9979
    LDA   $E1    ; $997C
    STA   COLUPF    ; $997E
    LDA   $E2    ; $9980
    STA   COLUPF    ; $9982
    LDA   $E3    ; $9984
    STA   COLUPF    ; $9986
    LDA   $E4    ; $9988
    STA   COLUPF    ; $998A
    LDA   $E5    ; $998C
    STA   COLUPF    ; $998E
    STX   GRP1    ; $9990
    STX   ENAM0    ; $9992
    DEY    ; $9994
    CPY   #$0B    ; $9995
    NOP    ; $9997
    BNE   L9967    ; $9998
L999A
    LDA   #$00    ; $999A
    STA   PF1    ; $999C
    STA   PF2    ; $999E
    LDA   ($C7),Y    ; $99A0
    STA   GRP0    ; $99A2
    DEY    ; $99A4
    CPY   #$08    ; $99A5
    STA   WSYNC    ; $99A7
    BNE   L999A    ; $99A9
    LDA   #$00    ; $99AB
    STA   GRP0    ; $99AD
    STA   GRP1    ; $99AF
    JMP   L99B4    ; $99B1
L99B4
    LDA   #$24    ; $99B4
    STA   TIM64T    ; $99B6
    JMP   L9040    ; $99B9
    .byte $05,$40,$C0,$78,$09,$54,$FB,$FD,$D1,$E0,$AF,$F6,$04,$60,$38,$E8    ; $99BC
    .byte $84,$46,$EF,$FF,$E1,$C8,$77,$FE,$56,$88,$F7,$CE,$A4,$C0,$BF,$7B    ; $99CC
    .byte $00,$40,$F2,$D8,$19,$C7,$BF,$E7,$8F,$D0,$F7,$FF,$A0,$68,$FF,$7A    ; $99DC
    .byte $25,$50,$BF,$D8,$5E,$95,$BF,$7F,$B7,$7C,$FF,$FD,$B6,$D6,$FF,$FE    ; $99EC
    .byte $50,$40,$F4,$E9,$1E,$33,$33,$33,$33,$33,$1E,$00,$1E,$0C,$0C,$0C    ; $99FC
    .byte $0C,$3C,$1C,$00,$3F,$30,$30,$1E,$03,$03,$1E,$00,$1E,$23,$03,$06    ; $9A0C
    .byte $03,$23,$1E,$00,$06,$06,$06,$3F,$36,$36,$36,$00,$3E,$03,$03,$3E    ; $9A1C
    .byte $30,$30,$3E,$00,$1E,$33,$33,$3E,$30,$30,$1E,$00,$18,$18,$0C,$06    ; $9A2C
    .byte $03,$03,$3F,$00,$1E,$33,$33,$1E,$33,$33,$1E,$00,$06,$03,$03,$1F    ; $9A3C
    .byte $33,$33,$1E,$00,$6C,$28,$10,$10,$28,$6C,$00,$00,$0C,$1A,$1A,$38    ; $9A4C
    .byte $7C,$52,$C6,$A4,$00,$14,$2A,$2A,$22,$22,$22,$22,$00,$E4,$AA,$EA    ; $9A5C
    .byte $2A,$EA,$00,$00,$00,$67,$82,$C2,$A2,$42,$06,$02,$00,$67,$84,$C4    ; $9A6C
    .byte $A2,$41,$05,$02,$00,$66,$81,$C1,$A2,$41,$01,$07,$00,$61,$81,$C1    ; $9A7C
    .byte $A7,$45,$05,$05,$00,$66,$81,$C1,$A6,$44,$04,$07,$00,$62,$95,$C5    ; $9A8C
    .byte $A6,$44,$04,$02,$00,$61,$81,$C1,$A1,$41,$01,$07,$00,$62,$85,$C5    ; $9A9C
    .byte $A2,$45,$05,$02,$00,$00,$00,$00,$00,$00,$00,$00,$2C,$9B,$00,$9B    ; $9AAC
    .byte $16,$9B,$2C,$9B,$42,$9B,$58,$9B    ; $9ABC
L9AC4
    STA   WSYNC    ; $9AC4
    JMP   L9AC9    ; $9AC6
L9AC9
    JMP   L9ACC    ; $9AC9
L9ACC
    JMP   L9ACF    ; $9ACC
L9ACF
    JMP   L9AD2    ; $9ACF
L9AD2
    SEC    ; $9AD2
L9AD3
    SBC   #$0F    ; $9AD3
    BCS   L9AD3    ; $9AD5
    STA   RESP0,X    ; $9AD7
    EOR   #$FF    ; $9AD9
    SBC   #$06    ; $9ADB
    ASL    ; $9ADD
    ASL    ; $9ADE
    ASL    ; $9ADF
    ASL    ; $9AE0
    STA   HMP0,X    ; $9AE1
L9AE3
    RTS    ; $9AE3
    .byte $8F,$6D,$FD,$7F,$08,$40,$DA,$F7,$9E,$5C,$BF,$FD,$AB,$FB,$FF,$77    ; $9AE4
    .byte $B7,$EB,$FF,$F3,$85,$C1,$FF,$F9,$80,$C8,$FE,$FB,$FF,$FF,$FF,$FF    ; $9AF4
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$0C,$1A,$3A,$38,$7C,$5A,$C6,$A5,$00,$FF    ; $9B04
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF    ; $9B14
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF    ; $9B24
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00    ; $9B34
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9B44
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9B54
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9B64
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9B74
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9B84
    .byte $00,$00,$00,$00,$0C,$18,$34,$70,$F8,$B0,$9C,$C8,$64,$00,$00,$00    ; $9B94
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9BA4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9BB4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9BC4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9BD4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF    ; $9BE4
    .byte $FF,$FF,$FF,$FF,$A5,$C6,$5A,$7C,$38,$3A,$1A,$0C,$FF,$FF,$FF,$FF    ; $9BF4
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF    ; $9C04
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF    ; $9C14
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF    ; $9C24
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00    ; $9C34
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9C44
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9C54
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9C64
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9C74
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9C84
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$00,$00    ; $9C94
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9CA4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9CB4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9CC4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9CD4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF    ; $9CE4
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$07,$E7,$C9,$07    ; $9CF4
    .byte $E7,$C9,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9D04
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9D14
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9D24
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9D34
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9D44
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9D54
    .byte $08,$1C,$1C,$1C,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9D64
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$2A    ; $9D74
    .byte $1C,$3E,$1C,$2A,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9D84
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$49,$2A    ; $9D94
    .byte $3C,$7F,$3C,$2A,$49,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9DA4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$0C,$18    ; $9DB4
    .byte $3C,$78,$5C,$28,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9DC4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$1C    ; $9DD4
    .byte $38,$2C,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9DE4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$9D,$9D,$9D,$9E    ; $9DF4
    .byte $9D,$9D,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9E04
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9E14
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9E24
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9E34
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9E44
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9E54
    .byte $08,$1C,$14,$1C,$08,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9E64
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$14,$08    ; $9E74
    .byte $36,$14,$36,$08,$14,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9E84
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$49,$35    ; $9E94
    .byte $36,$55,$36,$55,$49,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9EA4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9EB4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9EC4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9ED4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00    ; $9EE4
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$00,$10    ; $9EF4
    .byte $00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10,$00,$10    ; $9F04
    .byte $00,$10,$00,$F0,$00,$F0,$00,$F0,$00,$F0,$00,$F0,$00,$F0,$00,$F0    ; $9F14
    .byte $00,$F0,$00,$F0,$00,$F0,$00,$F0,$04,$09,$1F,$25,$84,$89,$06,$05    ; $9F24
    .byte $01,$00,$FF,$9F,$D0,$84,$DA,$FF,$00,$11,$E4,$B7,$70,$AA,$FB,$FB    ; $9F34
    .byte $C4,$8A,$DD,$F3,$00,$08,$DF,$94,$80,$40,$5D,$43,$84,$00,$0F,$73    ; $9F44
    .byte $3C,$DB,$EE,$FB,$00,$80,$B0,$E7,$89,$24,$FC,$11,$FC,$FA,$F6,$F3    ; $9F54
    .byte $28,$F1,$FB,$9E,$20,$21,$FC,$DB,$79,$3B,$FF,$DF,$7A,$3B,$FC,$FF    ; $9F64
    .byte $EC,$2A,$F5,$FF,$A4,$64,$F7,$7B,$3C,$0C,$EA,$7B,$B6,$E7,$FD,$FE    ; $9F74
    .byte $E1,$DD,$FF,$7F,$99,$90,$96,$FB,$B8,$68,$BD,$DE,$50,$C0,$B3,$E7    ; $9F84
    .byte $80,$44,$BF,$78,$A1,$5C,$BF,$F7,$14,$00,$DB,$EA,$EF,$3D,$FD,$FF    ; $9F94
    .byte $9D,$EA,$B7,$FF,$BE,$53,$FF,$DC,$B1,$6C,$EF,$3F,$45,$53,$FF,$FD    ; $9FA4
    .byte $6B,$D0,$FF,$FF,$E7,$DC,$BF,$DB,$C2,$40,$AB,$F6,$05,$D5,$FF,$FF    ; $9FB4
    .byte $C0,$48,$FF,$74,$E8,$71,$F7,$F8,$4A,$F8,$FF,$FE,$4B,$98,$FD,$FF    ; $9FC4
    .byte $D1,$54,$3F,$6D,$ED,$C4,$EE,$FD,$34,$B8,$F7,$93,$FD,$7B,$FF,$FF    ; $9FD4
    .byte $8B,$77,$FF,$FF,$C7,$C4,$FF,$DF,$AF,$EE,$B7,$7F,$BC,$73,$FF,$FD    ; $9FE4
    .byte $81,$41,$7F,$7F,$00,$00,$FF,$FF,$14,$B0,$14,$B0    ; $9FF4

;============================================================
; BANK 1  (runs at $B000)
;============================================================
    SEG bank1
    ORG $1000
    RORG $B000
B1_Tramp
    LDA   #$47    ; $B000
    STA   $80    ; $B002
    LDA   #$90    ; $B004
    STA   $81    ; $B006
    NOP    ; $B008
    NOP    ; $B009
    NOP    ; $B00A
    NOP    ; $B00B
    NOP    ; $B00C
    NOP    ; $B00D
    LDA   $FFF8    ; $B00E
    JMP   ($0080)    ; $B011
Start
    SEI    ; $B014
    CLD    ; $B015
    LDA   #$00    ; $B016
    LDX   #$00    ; $B018
LB01A
    STA   VSYNC,X    ; $B01A
    INX    ; $B01C
    BNE   LB01A    ; $B01D
    LDX   #$FF    ; $B01F
    STX   $98    ; $B021
    TXS    ; $B023
    JSR   LB8E7    ; $B024
    LDA   #$14    ; $B027
    STA   $D5    ; $B029
    JMP   LB040    ; $B02B
    .byte $BB,$FD,$5E,$25,$B8,$AA,$59,$C1,$BB,$AF,$67,$F2,$FE,$FD,$22,$9D    ; $B02E
    .byte $FF,$BF    ; $B03E
LB040
    LDX   #$04    ; $B040
    LDY   #$04    ; $B042
    JMP   B1_Tramp    ; $B044
LB047
    LDA   $8B    ; $B047
    AND   #$04    ; $B049
    BEQ   LB053    ; $B04B
    LDA   $CD    ; $B04D
    BNE   LB056    ; $B04F
    STA   AUDV0    ; $B051
LB053
    JMP   LB0D5    ; $B053
LB056
    DEC   $CD    ; $B056
    LDA   $CD    ; $B058
    BMI   LB098    ; $B05A
    BNE   LB08A    ; $B05C
    LDX   $87    ; $B05E
    LDA   #$00    ; $B060
    STA   AUDV0    ; $B062
    DEC   $BD,X    ; $B064
    BPL   LB06A    ; $B066
    STA   $BD,X    ; $B068
LB06A
    LDA   #$60    ; $B06A
    STA   $CD    ; $B06C
    LDA   $8B    ; $B06E
    AND   #$FB    ; $B070
    ORA   #$08    ; $B072
    LDY   $96    ; $B074
    BEQ   LB07A    ; $B076
    ORA   #$20    ; $B078
LB07A
    STA   $8B    ; $B07A
    INC   $87    ; $B07C
    LDA   $87    ; $B07E
    AND   $96    ; $B080
    STA   $87    ; $B082
    JSR   LB8E7    ; $B084
    JMP   LB31E    ; $B087
LB08A
    LSR    ; $B08A
    LSR    ; $B08B
    STA   AUDF0    ; $B08C
    LDA   #$08    ; $B08E
    STA   AUDC0    ; $B090
    LDA   #$05    ; $B092
    STA   AUDV0    ; $B094
    BNE   LB053    ; $B096
LB098
    LSR    ; $B098
    LSR    ; $B099
    LSR    ; $B09A
    AND   #$0F    ; $B09B
    STA   $80    ; $B09D
    BCC   LB0B6    ; $B09F
    LDA   #$14    ; $B0A1
    SEC    ; $B0A3
    SBC   $80    ; $B0A4
    STA   AUDF0    ; $B0A6
    LDA   $80    ; $B0A8
    LSR    ; $B0AA
    CLC    ; $B0AB
    ADC   #$01    ; $B0AC
    STA   AUDV0    ; $B0AE
    LDA   #$0C    ; $B0B0
    STA   AUDC0    ; $B0B2
    BNE   LB0C9    ; $B0B4
LB0B6
    LDA   #$17    ; $B0B6
    SEC    ; $B0B8
    SBC   $80    ; $B0B9
    STA   AUDF0    ; $B0BB
    LDA   $80    ; $B0BD
    LSR    ; $B0BF
    CLC    ; $B0C0
    ADC   #$01    ; $B0C1
    STA   AUDV0    ; $B0C3
    LDA   #$01    ; $B0C5
    STA   AUDC0    ; $B0C7
LB0C9
    LDX   #$00    ; $B0C9
    LDA   $CD    ; $B0CB
    AND   #$08    ; $B0CD
    BEQ   LB0D3    ; $B0CF
    LDX   #$FF    ; $B0D1
LB0D3
    STX   $BC    ; $B0D3
LB0D5
    LDA   $99    ; $B0D5
    BNE   LB0E7    ; $B0D7
    LDX   $87    ; $B0D9
    LDA   $BD,X    ; $B0DB
    BNE   LB0E7    ; $B0DD
    INC   $87    ; $B0DF
    LDA   $87    ; $B0E1
    AND   $96    ; $B0E3
    STA   $87    ; $B0E5
LB0E7
    LDY   $98    ; $B0E7
    LDA   SWCHB    ; $B0E9
    AND   #$02    ; $B0EC
    STA   $98    ; $B0EE
    BNE   LB10A    ; $B0F0
    TYA    ; $B0F2
    BEQ   LB11E    ; $B0F3
    INC   $96    ; $B0F5
    LDA   $96    ; $B0F7
    AND   #$01    ; $B0F9
    STA   $96    ; $B0FB
    LDA   #$00    ; $B0FD
    STA   $BD    ; $B0FF
    STA   $BE    ; $B101
    STA   AUDC0    ; $B103
    STA   AUDC1    ; $B105
    JMP   LB11E    ; $B107
LB10A
    LDA   SWCHB    ; $B10A
    AND   #$01    ; $B10D
    BNE   LB135    ; $B10F
    LDA   #$03    ; $B111
    STA   $BD    ; $B113
    STA   $BE    ; $B115
    LDA   $B9D4    ; $B117
    STA   $BF    ; $B11A
    STA   $C0    ; $B11C
LB11E
    LDA   #$00    ; $B11E
    STA   $CD    ; $B120
    LDX   #$95    ; $B122
LB124
    STA   VSYNC,X    ; $B124
    DEX    ; $B126
    CPX   #$7F    ; $B127
    BNE   LB124    ; $B129
    JSR   LB8E7    ; $B12B
    LDA   #$20    ; $B12E
    STA   $8B    ; $B130
    JMP   LB399    ; $B132
LB135
    LDA   $30    ; $B135
    BMI   LB13C    ; $B137
    JMP   LB1B7    ; $B139
LB13C
    LDA   $99    ; $B13C
    AND   #$02    ; $B13E
    STA   $A3    ; $B140
    LSR    ; $B142
    EOR   #$01    ; $B143
    TAY    ; $B145
    LDA   $A6    ; $B146
    CMP   #$49    ; $B148
    BCS   LB14E    ; $B14A
    INY    ; $B14C
    INY    ; $B14D
LB14E
    LDX   $B9A2,Y    ; $B14E
    LDA   $A2,X    ; $B151
    STA   $85    ; $B153
    JSR   LB988    ; $B155
    AND   #$07    ; $B158
    CLC    ; $B15A
    ADC   $B9A6,Y    ; $B15B
    CMP   #$18    ; $B15E
    BCC   LB164    ; $B160
    SBC   #$18    ; $B162
LB164
    STA   $9E,X    ; $B164
    TAY    ; $B166
    LDA   $B9BC,Y    ; $B167
    TAY    ; $B16A
    LDA   $B9E7,Y    ; $B16B
    STA   $9F,X    ; $B16E
    LDA   $B9E8,Y    ; $B170
    STA   $A0,X    ; $B173
    LDA   $B9E9,Y    ; $B175
    STA   $A1,X    ; $B178
    LDA   #$00    ; $B17A
    STA   $A2,X    ; $B17C
    LDX   $87    ; $B17E
    DEC   $BF,X    ; $B180
    BPL   LB1A5    ; $B182
    LDY   $88,X    ; $B184
    LDA   $B9D4,Y    ; $B186
    STA   $BF,X    ; $B189
    CPY   #$08    ; $B18B
    BCS   LB1A5    ; $B18D
    INC   $88,X    ; $B18F
    LDA   $88,X    ; $B191
    CMP   #$08    ; $B193
    BCC   LB199    ; $B195
    LDA   #$07    ; $B197
LB199
    STA   $88,X    ; $B199
    LDA   $8B    ; $B19B
    ORA   #$0A    ; $B19D
    STA   $8B    ; $B19F
    LDA   #$FF    ; $B1A1
    STA   $CD    ; $B1A3
LB1A5
    LDY   #$0C    ; $B1A5
    LDA   $85    ; $B1A7
    AND   #$40    ; $B1A9
    BEQ   LB1AF    ; $B1AB
    LDY   #$18    ; $B1AD
LB1AF
    JSR   LB87F    ; $B1AF
    STA   CXCLR    ; $B1B2
    JMP   LB31E    ; $B1B4
LB1B7
    LDA   $8B    ; $B1B7
    AND   #$2C    ; $B1B9
    ORA   $CD    ; $B1BB
    BNE   LB1C5    ; $B1BD
    LDX   $87    ; $B1BF
    LDA   $BD,X    ; $B1C1
    BNE   LB1C8    ; $B1C3
LB1C5
    JMP   LB246    ; $B1C5
LB1C8
    LDA   $9C    ; $B1C8
    AND   #$0C    ; $B1CA
    BEQ   LB21B    ; $B1CC
    SEC    ; $B1CE
    AND   #$04    ; $B1CF
    BNE   LB1D4    ; $B1D1
    CLC    ; $B1D3
LB1D4
    LDA   #$00    ; $B1D4
    STA   $80    ; $B1D6
    ROL   $80    ; $B1D8
    LDA   $9F    ; $B1DA
    CMP   #$1F    ; $B1DC
    ROL   $80    ; $B1DE
    CMP   #$82    ; $B1E0
    ROL   $80    ; $B1E2
    LDA   $A1    ; $B1E4
    CMP   #$06    ; $B1E6
    ROL   $80    ; $B1E8
    CMP   #$8F    ; $B1EA
    ROL   $80    ; $B1EC
    LDX   $80    ; $B1EE
    LDA   $BB10,X    ; $B1F0
    STA   $81    ; $B1F3
    STA   $82    ; $B1F5
    LDA   #$60    ; $B1F7
    STA   $83    ; $B1F9
    LDA   $82    ; $B1FB
    AND   #$BF    ; $B1FD
    CMP   #$88    ; $B1FF
    BEQ   LB207    ; $B201
    LDA   #$EA    ; $B203
    STA   $82    ; $B205
LB207
    LDX   $9F    ; $B207
    LDY   $A1    ; $B209
    JSR.w $0081    ; $B20B
    LDA   #$EA    ; $B20E
    STA   $82    ; $B210
    JSR.w $0081    ; $B212
    STX   $9F    ; $B215
    STX   $A0    ; $B217
    STY   $A1    ; $B219
LB21B
    LDA   $9F    ; $B21B
    CMP   #$1E    ; $B21D
    BCS   LB223    ; $B21F
    LDA   #$1E    ; $B221
LB223
    CMP   #$82    ; $B223
    BCC   LB229    ; $B225
    LDA   #$82    ; $B227
LB229
    STA   $9F    ; $B229
    STA   $A0    ; $B22B
    LDA   $A1    ; $B22D
    CMP   #$05    ; $B22F
    BCS   LB235    ; $B231
    LDA   #$05    ; $B233
LB235
    CMP   #$F0    ; $B235
    BCC   LB23E    ; $B237
    LDA   #$05    ; $B239
    JMP   LB244    ; $B23B
LB23E
    CMP   #$93    ; $B23E
    BCC   LB244    ; $B240
    LDA   #$93    ; $B242
LB244
    STA   $A1    ; $B244
LB246
    LDA   $8B    ; $B246
    AND   #$2C    ; $B248
    ORA   $CD    ; $B24A
    BNE   LB291    ; $B24C
    LDX   $87    ; $B24E
    LDA   $BD,X    ; $B250
    BEQ   LB291    ; $B252
    LDA   $D8    ; $B254
    BNE   LB267    ; $B256
    LDA   $8B    ; $B258
    EOR   #$01    ; $B25A
    STA   $8B    ; $B25C
    LDA   $D6    ; $B25E
    EOR   #$FF    ; $B260
    SEC    ; $B262
    SBC   #$CC    ; $B263
    STA   $D8    ; $B265
LB267
    LDA   $D7    ; $B267
    BNE   LB26F    ; $B269
    LDA   $D6    ; $B26B
    STA   $D7    ; $B26D
LB26F
    DEC   $D7    ; $B26F
    LDA   $D7    ; $B271
    BNE   LB291    ; $B273
    DEC   $D8    ; $B275
    INC   $D5    ; $B277
    LDA   $8B    ; $B279
    AND   #$01    ; $B27B
    BEQ   LB283    ; $B27D
    DEC   $D5    ; $B27F
    DEC   $D5    ; $B281
LB283
    LDA   $D5    ; $B283
    BPL   LB289    ; $B285
    LDA   #$17    ; $B287
LB289
    CMP   #$18    ; $B289
    BCC   LB28F    ; $B28B
    LDA   #$00    ; $B28D
LB28F
    STA   $D5    ; $B28F
LB291
    LDX   $87    ; $B291
    LDA   $BD,X    ; $B293
    BNE   LB29A    ; $B295
LB297
    JMP   LB31E    ; $B297
LB29A
    LDA   $8B    ; $B29A
    AND   #$0C    ; $B29C
    BNE   LB297    ; $B29E
    LDA   $8B    ; $B2A0
    BPL   LB2C8    ; $B2A2
    AND   #$04    ; $B2A4
    BNE   LB2B2    ; $B2A6
    LDA   $CD    ; $B2A8
    BEQ   LB2B2    ; $B2AA
    LDA   #$04    ; $B2AC
    LDY   #$07    ; $B2AE
    BNE   LB2B6    ; $B2B0
LB2B2
    LDY   #$09    ; $B2B2
    LDA   #$08    ; $B2B4
LB2B6
    AND   $99    ; $B2B6
    BEQ   LB2BC    ; $B2B8
    LDY   #$08    ; $B2BA
LB2BC
    STY   AUDF0    ; $B2BC
    LDA   #$0C    ; $B2BE
    STA   AUDC0    ; $B2C0
    LDA   #$06    ; $B2C2
    STA   AUDV0    ; $B2C4
    BNE   LB31E    ; $B2C6
LB2C8
    LDA   #$00    ; $B2C8
    STA   AUDC0    ; $B2CA
    LSR    ; $B2CC
    LDA   $88,X    ; $B2CD
    CLC    ; $B2CF
    ADC   #$0A    ; $B2D0
    STA   $80    ; $B2D2
    LDA   $D5    ; $B2D4
    LSR    ; $B2D6
    LSR    ; $B2D7
    STA   $81    ; $B2D8
    LDY   #$00    ; $B2DA
    LDA   $D7    ; $B2DC
    STA   $82    ; $B2DE
    CMP   $80    ; $B2E0
    BCC   LB303    ; $B2E2
    LDY   #$03    ; $B2E4
    LDA   $82    ; $B2E6
    SEC    ; $B2E8
    SBC   $80    ; $B2E9
    STA   $82    ; $B2EB
    CMP   $81    ; $B2ED
    BEQ   LB2F5    ; $B2EF
    CMP   $80    ; $B2F1
    BNE   LB31E    ; $B2F3
LB2F5
    LDA   #$02    ; $B2F5
    STA   AUDV0    ; $B2F7
    LDA   #$0C    ; $B2F9
    STA   AUDC0    ; $B2FB
    LDA   #$01    ; $B2FD
    STA   AUDF0    ; $B2FF
    BNE   LB31E    ; $B301
LB303
    LDX   #$FF    ; $B303
    LSR   $80    ; $B305
    LSR   $80    ; $B307
    LDA   $82    ; $B309
LB30B
    INX    ; $B30B
    SEC    ; $B30C
    SBC   $80    ; $B30D
    BPL   LB30B    ; $B30F
    LDA   $B99B,X    ; $B311
    STA   AUDF0    ; $B314
    LDA   #$0A    ; $B316
    STA   AUDC0    ; $B318
    LDA   #$04    ; $B31A
    STA   AUDV0    ; $B31C
LB31E
    LDA   $99    ; $B31E
    AND   #$01    ; $B320
    EOR   #$01    ; $B322
    TAX    ; $B324
    STX   $80    ; $B325
    LDY   $B9AA,X    ; $B327
    LDA   SWCHB    ; $B32A
    AND   #$08    ; $B32D
    BNE   LB338    ; $B32F
    LDY   $87    ; $B331
    LDX   $88,Y    ; $B333
    LDY   $B9AC,X    ; $B335
LB338
    STY   $D3    ; $B338
    LDX   $80    ; $B33A
    LDA   $B9B4,X    ; $B33C
    STA   $D4    ; $B33F
    LDA   SWCHB    ; $B341
    AND   #$08    ; $B344
    BEQ   LB352    ; $B346
    LDA   $8B    ; $B348
    AND   #$04    ; $B34A
    BEQ   LB352    ; $B34C
    LDA   $D3    ; $B34E
    STA   $D4    ; $B350
LB352
    LDY   $B9B8,X    ; $B352
    LDA   $8B    ; $B355
    BMI   LB360    ; $B357
    LDY   $B9B6,X    ; $B359
    AND   #$EF    ; $B35C
    STA   $8B    ; $B35E
LB360
    STY   $D9    ; $B360
    LDX   #$17    ; $B362
LB364
    LDY   $D3    ; $B364
    LDA   $DA,X    ; $B366
    AND   #$01    ; $B368
    BEQ   LB36E    ; $B36A
    LDY   #$01    ; $B36C
LB36E
    CPX   $D5    ; $B36E
    BNE   LB380    ; $B370
    LDY   $D9    ; $B372
    LDA   $8B    ; $B374
    BPL   LB380    ; $B376
    LDA   $99    ; $B378
    AND   #$04    ; $B37A
    BNE   LB380    ; $B37C
    LDY   $D3    ; $B37E
LB380
    STY   $80    ; $B380
    LDA   $DA,X    ; $B382
    AND   #$01    ; $B384
    ORA   $80    ; $B386
    STA   $DA,X    ; $B388
    AND   #$01    ; $B38A
    BNE   LB396    ; $B38C
    TXA    ; $B38E
    AND   #$01    ; $B38F
    ASL    ; $B391
    EOR   $DA,X    ; $B392
    STA   $DA,X    ; $B394
LB396
    DEX    ; $B396
    BPL   LB364    ; $B397
LB399
    LDA   INTIM    ; $B399
    BPL   LB399    ; $B39C
    LDY   #$82    ; $B39E
    STY   WSYNC    ; $B3A0
    DEC   $9A    ; $B3A2
    BPL   LB3AA    ; $B3A4
    LDA   #$02    ; $B3A6
    STA   $9A    ; $B3A8
LB3AA
    INC   $99    ; $B3AA
    BNE   LB3B0    ; $B3AC
    INC   $9B    ; $B3AE
LB3B0
    STY   VBLANK    ; $B3B0
    STY   VSYNC    ; $B3B2
    STY   WSYNC    ; $B3B4
    LDA   SWCHA    ; $B3B6
    EOR   #$FF    ; $B3B9
    LDX   $87    ; $B3BB
    BNE   LB3C3    ; $B3BD
    ROR    ; $B3BF
    ROR    ; $B3C0
    ROR    ; $B3C1
    ROR    ; $B3C2
LB3C3
    AND   #$0F    ; $B3C3
    STA   $9C    ; $B3C5
    LDA   $9F    ; $B3C7
    CMP   #$1E    ; $B3C9
    BEQ   LB3E6    ; $B3CB
    CMP   #$82    ; $B3CD
    BEQ   LB3E6    ; $B3CF
    LDA   $9C    ; $B3D1
    AND   #$0C    ; $B3D3
    BEQ   LB3E6    ; $B3D5
    LDY   $A1    ; $B3D7
    CPY   #$4D    ; $B3D9
    BCC   LB3E3    ; $B3DB
    LDA   $9C    ; $B3DD
    EOR   #$0C    ; $B3DF
    STA   $9C    ; $B3E1
LB3E3
    JMP   LB40F    ; $B3E3
LB3E6
    LDA   $9C    ; $B3E6
    AND   #$03    ; $B3E8
    BEQ   LB3FD    ; $B3EA
    ASL    ; $B3EC
    ASL    ; $B3ED
    STA   $9C    ; $B3EE
    LDY   $9F    ; $B3F0
    CPY   #$50    ; $B3F2
    BCS   LB40F    ; $B3F4
    EOR   #$0C    ; $B3F6
    STA   $9C    ; $B3F8
    JMP   LB40F    ; $B3FA
LB3FD
    LDA   $9C    ; $B3FD
    AND   #$0C    ; $B3FF
    BEQ   LB40F    ; $B401
    LDY   $A1    ; $B403
    CPY   #$4D    ; $B405
    BCC   LB40F    ; $B407
    LDA   $9C    ; $B409
    EOR   #$0C    ; $B40B
    STA   $9C    ; $B40D
LB40F
    STY   WSYNC    ; $B40F
    LDY   #$00    ; $B411
    LDA   $D8    ; $B413
    CMP   #$07    ; $B415
    BCS   LB41B    ; $B417
    LDY   #$80    ; $B419
LB41B
    LDA   $8B    ; $B41B
    AND   #$7F    ; $B41D
    STA   $8B    ; $B41F
    TYA    ; $B421
    ORA   $8B    ; $B422
    STA   $8B    ; $B424
    LDA   $8B    ; $B426
    AND   #$02    ; $B428
    BEQ   LB440    ; $B42A
    STA   AUDV0    ; $B42C
    LDA   $CD    ; $B42E
    EOR   #$FF    ; $B430
    AND   #$0F    ; $B432
    STA   AUDF1    ; $B434
    LDA   #$08    ; $B436
    STA   AUDV1    ; $B438
    LDA   #$06    ; $B43A
    STA   AUDC1    ; $B43C
    BNE   LB454    ; $B43E
LB440
    LDA   $A7    ; $B440
    LSR    ; $B442
    LSR    ; $B443
    STA   $80    ; $B444
    LSR    ; $B446
    STA   AUDV1    ; $B447
    LDA   #$1F    ; $B449
    SEC    ; $B44B
    SBC   $80    ; $B44C
    STA   AUDF1    ; $B44E
    LDA   #$07    ; $B450
    STA   AUDC1    ; $B452
LB454
    STY   WSYNC    ; $B454
    LDA   #$00    ; $B456
    STA   VSYNC    ; $B458
    LDA   #$29    ; $B45A
    STA   TIM64T    ; $B45C
    LDX   #$FF    ; $B45F
    TXS    ; $B461
    LDA   #$FF    ; $B462
    STA   $CE    ; $B464
    STA   $CF    ; $B466
    STA   $D0    ; $B468
    STA   $D1    ; $B46A
    LDA   $A1    ; $B46C
    CMP   #$0E    ; $B46E
    BCC   LB476    ; $B470
    CMP   #$87    ; $B472
    BCC   LB4A3    ; $B474
LB476
    LDA   $9F    ; $B476
    SEC    ; $B478
    SBC   #$1D    ; $B479
    LDX   #$05    ; $B47B
LB47D
    INX    ; $B47D
    SBC   #$12    ; $B47E
    BPL   LB47D    ; $B480
    STX   $CE    ; $B482
    CMP   #$F9    ; $B484
    BCC   LB48B    ; $B486
    INX    ; $B488
    STX   $CF    ; $B489
LB48B
    LDA   $A1    ; $B48B
    CMP   #$28    ; $B48D
    BCS   LB4A3    ; $B48F
    LDA   #$1D    ; $B491
    SEC    ; $B493
    SBC   $CE    ; $B494
    STA   $CE    ; $B496
    LDA   $CF    ; $B498
    BMI   LB4A3    ; $B49A
    LDA   #$1D    ; $B49C
    SEC    ; $B49E
    SBC   $CF    ; $B49F
    STA   $CF    ; $B4A1
LB4A3
    LDA   $9F    ; $B4A3
    CMP   #$1E    ; $B4A5
    BEQ   LB4AD    ; $B4A7
    CMP   #$82    ; $B4A9
    BNE   LB4DA    ; $B4AB
LB4AD
    LDA   $A1    ; $B4AD
    CLC    ; $B4AF
    SBC   #$0C    ; $B4B0
    LDX   #$FF    ; $B4B2
LB4B4
    INX    ; $B4B4
    SBC   #$16    ; $B4B5
    BPL   LB4B4    ; $B4B7
    STX   $D0    ; $B4B9
    CMP   #$F8    ; $B4BB
    BCC   LB4C2    ; $B4BD
    INX    ; $B4BF
    STX   $D1    ; $B4C0
LB4C2
    LDA   $9F    ; $B4C2
    CMP   #$50    ; $B4C4
    BCC   LB4DA    ; $B4C6
    LDA   #$11    ; $B4C8
    SEC    ; $B4CA
    SBC   $D0    ; $B4CB
    STA   $D0    ; $B4CD
    LDA   $D1    ; $B4CF
    BMI   LB4DA    ; $B4D1
    LDA   #$11    ; $B4D3
    SEC    ; $B4D5
    SBC   $D1    ; $B4D6
    STA   $D1    ; $B4D8
LB4DA
    LDA   $A3    ; $B4DA
    AND   #$80    ; $B4DC
    BNE   LB4E2    ; $B4DE
    STA   $A7    ; $B4E0
LB4E2
    LDA   $A7    ; $B4E2
    CMP   #$1C    ; $B4E4
    BCS   LB522    ; $B4E6
    LDA   $CD    ; $B4E8
    BNE   LB522    ; $B4EA
    LDX   $87    ; $B4EC
    LDA   $BD,X    ; $B4EE
    BEQ   LB522    ; $B4F0
    LDA   $3C,X    ; $B4F2
    BMI   LB522    ; $B4F4
    LDA   $8B    ; $B4F6
    AND   #$DF    ; $B4F8
    STA   $8B    ; $B4FA
    LDX   #$03    ; $B4FC
LB4FE
    LDA   $CE,X    ; $B4FE
    BPL   LB507    ; $B500
    DEX    ; $B502
    BPL   LB4FE    ; $B503
    LDA   #$00    ; $B505
LB507
    TAX    ; $B507
    ORA   #$80    ; $B508
    STA   $A3    ; $B50A
    LDY   $B9BC,X    ; $B50C
    LDA   $B9E5,Y    ; $B50F
    CLC    ; $B512
    ADC   #$03    ; $B513
    STA   $A4    ; $B515
    STA   $A5    ; $B517
    LDA   $B9E6,Y    ; $B519
    STA   $A6    ; $B51C
    LDA   #$38    ; $B51E
    STA   $A7    ; $B520
LB522
    LDA   $99    ; $B522
    AND   #$03    ; $B524
    TAX    ; $B526
    LDY   $B9A2,X    ; $B527
    LDX   #$03    ; $B52A
LB52C
    LDA   $CE,X    ; $B52C
    BMI   LB54B    ; $B52E
    LDA.w $009E,Y    ; $B530
    BPL   LB54B    ; $B533
    AND   #$3F    ; $B535
    CMP   $CE,X    ; $B537
    BNE   LB54B    ; $B539
    LDA.w $00A2,Y    ; $B53B
    BPL   LB54B    ; $B53E
    AND   #$3F    ; $B540
    CMP   #$04    ; $B542
    BCS   LB54B    ; $B544
    LDY   $CE,X    ; $B546
    JMP   LB5D0    ; $B548
LB54B
    DEX    ; $B54B
    BPL   LB52C    ; $B54C
    LDX   #$03    ; $B54E
LB550
    LDY   $CE,X    ; $B550
    CPY   $D5    ; $B552
    BEQ   LB55B    ; $B554
    DEX    ; $B556
    BMI   LB5AB    ; $B557
    BPL   LB550    ; $B559
LB55B
    LDA   $8B    ; $B55B
    BMI   LB57B    ; $B55D
    LDA   $8A    ; $B55F
    BEQ   LB5D0    ; $B561
    LDA   #$0F    ; $B563
    STA   $CD    ; $B565
    LDA   $8B    ; $B567
    ORA   #$90    ; $B569
    STA   $8B    ; $B56B
    LDA   #$05    ; $B56D
    STA   $D8    ; $B56F
    DEC   $8A    ; $B571
    BPL   LB5AB    ; $B573
    LDA   #$00    ; $B575
    STA   $8A    ; $B577
    BEQ   LB5AB    ; $B579
LB57B
    LDA   $CD    ; $B57B
    BNE   LB5AB    ; $B57D
    DEC   $D6    ; $B57F
    LDA   $D6    ; $B581
    CMP   #$06    ; $B583
    BCS   LB589    ; $B585
    LDA   #$06    ; $B587
LB589
    STA   $D6    ; $B589
    LDA   #$3F    ; $B58B
    STA   $CD    ; $B58D
    LDA   $8B    ; $B58F
    EOR   #$01    ; $B591
    ORA   #$10    ; $B593
    STA   $8B    ; $B595
    LDY   #$00    ; $B597
    JSR   LB87F    ; $B599
    INC   $8A    ; $B59C
    LDA   $8A    ; $B59E
    CMP   #$03    ; $B5A0
    BCC   LB5A6    ; $B5A2
    LDA   #$03    ; $B5A4
LB5A6
    STA   $8A    ; $B5A6
    JMP   LB5FB    ; $B5A8
LB5AB
    LDX   #$03    ; $B5AB
LB5AD
    LDY   $CE,X    ; $B5AD
    BMI   LB5B7    ; $B5AF
    LDA.w $00DA,Y    ; $B5B1
    ROR    ; $B5B4
    BCS   LB5BC    ; $B5B5
LB5B7
    DEX    ; $B5B7
    BPL   LB5AD    ; $B5B8
    BMI   LB5CD    ; $B5BA
LB5BC
    LDA   $8A    ; $B5BC
    BEQ   LB5D0    ; $B5BE
    LDA   $D3    ; $B5C0
    STA.w $00DA,Y    ; $B5C2
    DEC   $8A    ; $B5C5
    BPL   LB5CD    ; $B5C7
    LDA   #$00    ; $B5C9
    STA   $8A    ; $B5CB
LB5CD
    JMP   LB5FB    ; $B5CD
LB5D0
    LDA   $8B    ; $B5D0
    AND   #$04    ; $B5D2
    BNE   LB5FB    ; $B5D4
    LDA   $8B    ; $B5D6
    ORA   #$04    ; $B5D8
    STA   $8B    ; $B5DA
    LDA   #$37    ; $B5DC
    STA   $A2    ; $B5DE
    ORA   #$80    ; $B5E0
    STA   $CD    ; $B5E2
    TYA    ; $B5E4
    ORA   #$80    ; $B5E5
    STA   $9E    ; $B5E7
    LDX   $B9BC,Y    ; $B5E9
    LDA   $B9E5,X    ; $B5EC
    STA   $9F    ; $B5EF
    STA   $A0    ; $B5F1
    LDA   $B9E6,X    ; $B5F3
    STA   $A1    ; $B5F6
    JMP   LB040    ; $B5F8
LB5FB
    LDA   $8B    ; $B5FB
    AND   #$04    ; $B5FD
    BNE   LB62B    ; $B5FF
    LDA   $CD    ; $B601
    BEQ   LB62B    ; $B603
    DEC   $CD    ; $B605
    LDA   $CD    ; $B607
    BNE   LB62B    ; $B609
    LDA   $8B    ; $B60B
    AND   #$08    ; $B60D
    BEQ   LB625    ; $B60F
    LDA   $8B    ; $B611
    AND   #$02    ; $B613
    TAY    ; $B615
    LDA   $8B    ; $B616
    AND   #$E5    ; $B618
    STA   $8B    ; $B61A
    TYA    ; $B61C
    BEQ   LB62B    ; $B61D
    JSR   LB8E7    ; $B61F
    JMP   LB040    ; $B622
LB625
    JSR   LB969    ; $B625
    JMP   LB040    ; $B628
LB62B
    LDA   $8B    ; $B62B
    AND   #$04    ; $B62D
    BNE   LB63D    ; $B62F
    LDX   #$00    ; $B631
    LDA   $9F    ; $B633
    CMP   #$82    ; $B635
    BCC   LB63B    ; $B637
    LDX   #$FF    ; $B639
LB63B
    STX   $BC    ; $B63B
LB63D
    LDA   #$01    ; $B63D
    STA   $85    ; $B63F
LB641
    LDA   $9A    ; $B641
    ASL    ; $B643
    ADC   $85    ; $B644
    TAY    ; $B646
    LDX   $B9A0,Y    ; $B647
    LDY   $87    ; $B64A
    LDA.w $00BD,Y    ; $B64C
    BEQ   LB668    ; $B64F
    LDA   $9E,X    ; $B651
    BMI   LB658    ; $B653
    JMP   LB74A    ; $B655
LB658
    LDA   #$02    ; $B658
    STA   $86    ; $B65A
    CPX   #$05    ; $B65C
    BCC   LB67F    ; $B65E
    LDA   $8B    ; $B660
    AND   #$20    ; $B662
    ORA   $CD    ; $B664
    BEQ   LB66B    ; $B666
LB668
    JMP   LB869    ; $B668
LB66B
    CPX   #$0A    ; $B66B
    BCC   LB67F    ; $B66D
    LDA   $A2,X    ; $B66F
    AND   #$40    ; $B671
    BNE   LB67F    ; $B673
    LDA   #$00    ; $B675
    STA   $86    ; $B677
    LDA   $99    ; $B679
    AND   #$01    ; $B67B
    BEQ   LB668    ; $B67D
LB67F
    LDA   $9E,X    ; $B67F
    AND   #$7F    ; $B681
    TAY    ; $B683
    LDA   $B9BC,Y    ; $B684
    TAY    ; $B687
    LDA   $B9E4,Y    ; $B688
    STA   $80    ; $B68B
    LDA   $A2,X    ; $B68D
    BMI   LB699    ; $B68F
    LSR   $80    ; $B691
    LSR   $80    ; $B693
    LSR   $80    ; $B695
    LSR   $80    ; $B697
LB699
    LDA   $B9EA,Y    ; $B699
    STA   $81    ; $B69C
    LDA   $B9EB,Y    ; $B69E
    STA   $82    ; $B6A1
    LDA   $B9EC,Y    ; $B6A3
    STA   $83    ; $B6A6
    LDA   $A2,X    ; $B6A8
    AND   #$07    ; $B6AA
    TAY    ; $B6AC
    LDA   $B9DC,Y    ; $B6AD
    STA   $84    ; $B6B0
    LDA   $A2,X    ; $B6B2
    AND   #$3F    ; $B6B4
    LSR    ; $B6B6
    LSR    ; $B6B7
    LSR    ; $B6B8
    CLC    ; $B6B9
    ADC   $81    ; $B6BA
    TAY    ; $B6BC
    LDA   $BABC,Y    ; $B6BD
    AND   $84    ; $B6C0
    BEQ   LB6D1    ; $B6C2
    LDA   $80    ; $B6C4
    AND   #$04    ; $B6C6
    BEQ   LB6CF    ; $B6C8
    INC   $9F,X    ; $B6CA
    JMP   LB6D1    ; $B6CC
LB6CF
    DEC   $9F,X    ; $B6CF
LB6D1
    LDA   $A2,X    ; $B6D1
    AND   #$3F    ; $B6D3
    LSR    ; $B6D5
    LSR    ; $B6D6
    LSR    ; $B6D7
    CLC    ; $B6D8
    ADC   $82    ; $B6D9
    TAY    ; $B6DB
    LDA   $BABC,Y    ; $B6DC
    AND   $84    ; $B6DF
    BEQ   LB6F0    ; $B6E1
    LDA   $80    ; $B6E3
    AND   #$02    ; $B6E5
    BEQ   LB6EE    ; $B6E7
    INC   $A0,X    ; $B6E9
    JMP   LB6F0    ; $B6EB
LB6EE
    DEC   $A0,X    ; $B6EE
LB6F0
    LDA   $A2,X    ; $B6F0
    AND   #$3F    ; $B6F2
    LSR    ; $B6F4
    LSR    ; $B6F5
    LSR    ; $B6F6
    CLC    ; $B6F7
    ADC   $83    ; $B6F8
    TAY    ; $B6FA
    LDA   $BABC,Y    ; $B6FB
    AND   $84    ; $B6FE
    BEQ   LB70F    ; $B700
    LDA   $80    ; $B702
    AND   #$01    ; $B704
    BEQ   LB70D    ; $B706
    INC   $A1,X    ; $B708
    JMP   LB70F    ; $B70A
LB70D
    DEC   $A1,X    ; $B70D
LB70F
    DEC   $A2,X    ; $B70F
    LDA   $A2,X    ; $B711
    AND   #$BF    ; $B713
    BEQ   LB722    ; $B715
    AND   #$3F    ; $B717
    BEQ   LB72B    ; $B719
    DEC   $86    ; $B71B
    BMI   LB728    ; $B71D
    JMP   LB67F    ; $B71F
LB722
    LDA   $9E,X    ; $B722
    AND   #$7F    ; $B724
    STA   $9E,X    ; $B726
LB728
    JMP   LB747    ; $B728
LB72B
    LDA   $A2,X    ; $B72B
    AND   #$40    ; $B72D
    ORA   #$37    ; $B72F
    STA   $A2,X    ; $B731
    AND   #$40    ; $B733
    BNE   LB747    ; $B735
    LDA   $A2,X    ; $B737
    ORA   #$40    ; $B739
    STA   $A2,X    ; $B73B
    LDA   $9E,X    ; $B73D
    AND   #$1F    ; $B73F
    TAY    ; $B741
    LDA   #$01    ; $B742
    STA.w $00DA,Y    ; $B744
LB747
    JMP   LB846    ; $B747
LB74A
    CPX   #$0A    ; $B74A
    BCC   LB747    ; $B74C
    LDA   $8B    ; $B74E
    AND   #$20    ; $B750
    ORA   $CD    ; $B752
    BNE   LB747    ; $B754
    LDA   #$00    ; $B756
    STA   $80    ; $B758
    LDA   $9E,X    ; $B75A
    AND   #$7F    ; $B75C
    TAY    ; $B75E
    LDA   $B9BC,Y    ; $B75F
    TAY    ; $B762
    LDA   $9F,X    ; $B763
    CMP   $B9E7,Y    ; $B765
    BEQ   LB774    ; $B768
    INC   $80    ; $B76A
    INC   $9F,X    ; $B76C
    BCC   LB774    ; $B76E
    DEC   $9F,X    ; $B770
    DEC   $9F,X    ; $B772
LB774
    LDA   SWCHB    ; $B774
    AND   #$08    ; $B777
    BNE   LB781    ; $B779
    LDA   $B9E7,Y    ; $B77B
    JMP   LB784    ; $B77E
LB781
    LDA   $B9E8,Y    ; $B781
LB784
    CMP   $A0,X    ; $B784
    BEQ   LB792    ; $B786
    INC   $80    ; $B788
    INC   $A0,X    ; $B78A
    BCS   LB792    ; $B78C
    DEC   $A0,X    ; $B78E
    DEC   $A0,X    ; $B790
LB792
    LDA   $A1,X    ; $B792
    CMP   $B9E9,Y    ; $B794
    BEQ   LB7A3    ; $B797
    INC   $80    ; $B799
    INC   $A1,X    ; $B79B
    BCC   LB7A3    ; $B79D
    DEC   $A1,X    ; $B79F
    DEC   $A1,X    ; $B7A1
LB7A3
    LDA   $80    ; $B7A3
    BNE   LB747    ; $B7A5
    LDA   $A2,X    ; $B7A7
    AND   #$40    ; $B7A9
    BEQ   LB7C5    ; $B7AB
    LDY   #$03    ; $B7AD
LB7AF
    LDA.w $00CE,Y    ; $B7AF
    BMI   LB7C8    ; $B7B2
    CLC    ; $B7B4
    ADC   #$03    ; $B7B5
    STA   $80    ; $B7B7
    LDA   $9E,X    ; $B7B9
    ADC   #$03    ; $B7BB
    AND   #$1F    ; $B7BD
    STA   $82    ; $B7BF
    CMP   $80    ; $B7C1
    BNE   LB7C8    ; $B7C3
LB7C5
    JMP   LB838    ; $B7C5
LB7C8
    DEY    ; $B7C8
    BPL   LB7AF    ; $B7C9
    JSR   LB988    ; $B7CB
    AND   #$07    ; $B7CE
    BEQ   LB7C5    ; $B7D0
    LDA   $80    ; $B7D2
    CMP   #$06    ; $B7D4
    BCC   LB7EA    ; $B7D6
    CMP   #$12    ; $B7D8
    BCS   LB7EA    ; $B7DA
    CPX   #$0A    ; $B7DC
    BEQ   LB7F2    ; $B7DE
    CPX   #$0F    ; $B7E0
    BEQ   LB7F2    ; $B7E2
    CPX   #$14    ; $B7E4
    BEQ   LB7FA    ; $B7E6
    BNE   LB7FE    ; $B7E8
LB7EA
    CPX   #$0A    ; $B7EA
    BEQ   LB7FE    ; $B7EC
    CPX   #$0F    ; $B7EE
    BEQ   LB7FA    ; $B7F0
LB7F2
    LDA   $82    ; $B7F2
    CMP   $80    ; $B7F4
    BEQ   LB800    ; $B7F6
    BCS   LB7FE    ; $B7F8
LB7FA
    INC   $82    ; $B7FA
    BNE   LB800    ; $B7FC
LB7FE
    DEC   $82    ; $B7FE
LB800
    LDA   $82    ; $B800
    CMP   #$1B    ; $B802
    BCC   LB808    ; $B804
    LDA   #$03    ; $B806
LB808
    STA   $82    ; $B808
    CPX   #$14    ; $B80A
    BCS   LB81C    ; $B80C
    CMP   #$06    ; $B80E
    BCS   LB814    ; $B810
    LDA   #$06    ; $B812
LB814
    CMP   #$11    ; $B814
    BCC   LB81A    ; $B816
    LDA   #$11    ; $B818
LB81A
    BNE   LB828    ; $B81A
LB81C
    CMP   #$12    ; $B81C
    BCS   LB822    ; $B81E
    LDA   #$12    ; $B820
LB822
    CMP   #$1A    ; $B822
    BCC   LB828    ; $B824
    LDA   #$1A    ; $B826
LB828
    SEC    ; $B828
    SBC   #$03    ; $B829
    STA   $82    ; $B82B
    LDA   $9E,X    ; $B82D
    AND   #$E0    ; $B82F
    ORA   $82    ; $B831
    STA   $9E,X    ; $B833
    JMP   LB869    ; $B835
LB838
    LDA   $A2,X    ; $B838
    AND   #$40    ; $B83A
    ORA   #$B7    ; $B83C
    STA   $A2,X    ; $B83E
    LDA   $9E,X    ; $B840
    ORA   #$80    ; $B842
    STA   $9E,X    ; $B844
LB846
    CPX   #$0A    ; $B846
    BCC   LB869    ; $B848
    LDA   $A2,X    ; $B84A
    BPL   LB869    ; $B84C
    AND   #$3F    ; $B84E
    CMP   #$04    ; $B850
    BCS   LB869    ; $B852
    LDA   $9E,X    ; $B854
    AND   #$1F    ; $B856
    TAY    ; $B858
    LDA.w $00DA,Y    ; $B859
    AND   #$01    ; $B85C
    STA.w $00DA,Y    ; $B85E
    LDA   #$0C    ; $B861
    STA   AUDC1    ; $B863
    STA   AUDV1    ; $B865
    STA   AUDF1    ; $B867
LB869
    DEC   $85    ; $B869
    BMI   LB870    ; $B86B
    JMP   LB641    ; $B86D
LB870
    LDA   INTIM    ; $B870
    CMP   $B87E    ; $B873
    BCS   LB87B    ; $B876
    STA   $B87E    ; $B878
LB87B
    JMP   LB040    ; $B87B
    .byte $08    ; $B87E
LB87F
    TYA    ; $B87F
    CLC    ; $B880
    ADC   $8A    ; $B881
    ADC   $8A    ; $B883
    ADC   $8A    ; $B885
    TAY    ; $B887
    LDA   $B8C3,Y    ; $B888
    STA   $82    ; $B88B
    LDA   $B8C4,Y    ; $B88D
    STA   $83    ; $B890
    LDA   $B8C5,Y    ; $B892
    STA   $84    ; $B895
    LDA   #$00    ; $B897
    STA   $80    ; $B899
    STA   $81    ; $B89B
    LDX   $87    ; $B89D
    LDY   $B9BA,X    ; $B89F
    LDX   #$04    ; $B8A2
    CLC    ; $B8A4
LB8A5
    LDA   #$00    ; $B8A5
    ROL    ; $B8A7
    ROL    ; $B8A8
    ROL    ; $B8A9
    ROL    ; $B8AA
    ADC   $80,X    ; $B8AB
    ADC.w $008C,Y    ; $B8AD
    STA.w $008C,Y    ; $B8B0
    CMP   #$50    ; $B8B3
    BCC   LB8BE    ; $B8B5
    SEC    ; $B8B7
    SBC   #$50    ; $B8B8
    STA.w $008C,Y    ; $B8BA
    SEC    ; $B8BD
LB8BE
    DEY    ; $B8BE
    DEX    ; $B8BF
    BPL   LB8A5    ; $B8C0
    RTS    ; $B8C2
    .byte $00,$00,$08,$00,$00,$10,$00,$00,$18,$00,$00,$20,$00,$08,$00,$00    ; $B8C3
    .byte $10,$00,$00,$18,$00,$00,$20,$00,$00,$10,$28,$00,$28,$00,$00,$38    ; $B8D3
    .byte $28,$08,$00,$00    ; $B8E3
LB8E7
    LDA   #$50    ; $B8E7
    STA   $9F    ; $B8E9
    STA   $A0    ; $B8EB
    LDA   #$93    ; $B8ED
    STA   $A1    ; $B8EF
    LDA   #$55    ; $B8F1
    STA   $C1    ; $B8F3
    LDA   #$44    ; $B8F5
    STA   $C3    ; $B8F7
    LDA   #$08    ; $B8F9
    STA   $9E    ; $B8FB
    LDA   #$00    ; $B8FD
    STA   $A3    ; $B8FF
    LDA   #$03    ; $B901
    STA   $80    ; $B903
    LDA   $97    ; $B905
    BNE   LB90D    ; $B907
    LDA   #$A5    ; $B909
    STA   $97    ; $B90B
LB90D
    ASL    ; $B90D
    ASL    ; $B90E
    ASL    ; $B90F
    EOR   $97    ; $B910
    ASL    ; $B912
    ROL   $97    ; $B913
    LDA   $97    ; $B915
    AND   #$07    ; $B917
    STA   $81    ; $B919
LB91B
    LDY   $80    ; $B91B
    LDX   $B9A2,Y    ; $B91D
    LDA   $81    ; $B920
    CLC    ; $B922
    ADC   $B9A6,Y    ; $B923
    CMP   #$18    ; $B926
    BCC   LB92C    ; $B928
    SBC   #$18    ; $B92A
LB92C
    STA   $9E,X    ; $B92C
    TAY    ; $B92E
    LDA   $B9BC,Y    ; $B92F
    TAY    ; $B932
    LDA   $B9E7,Y    ; $B933
    STA   $9F,X    ; $B936
    LDA   $B9E8,Y    ; $B938
    STA   $A0,X    ; $B93B
    LDA   $B9E9,Y    ; $B93D
    STA   $A1,X    ; $B940
    LDA   #$00    ; $B942
    STA   $A2,X    ; $B944
    DEC   $80    ; $B946
    BPL   LB91B    ; $B948
    LDX   $87    ; $B94A
    LDA   #$00    ; $B94C
    STA   $8A    ; $B94E
    LDA   #$1F    ; $B950
    SEC    ; $B952
    SBC   $88,X    ; $B953
    SBC   $88,X    ; $B955
    STA   $D6    ; $B957
    STA   $D7    ; $B959
    LDA   #$08    ; $B95B
    STA   $D5    ; $B95D
    LDA   $D3    ; $B95F
    LDY   #$17    ; $B961
LB963
    STA.w $00DA,Y    ; $B963
    DEY    ; $B966
    BPL   LB963    ; $B967
LB969
    LDA   $8B    ; $B969
    AND   #$7F    ; $B96B
    STA   $8B    ; $B96D
    LDA   $D5    ; $B96F
    CLC    ; $B971
    ADC   #$0C    ; $B972
    CMP   #$18    ; $B974
    BCC   LB97A    ; $B976
    SBC   #$18    ; $B978
LB97A
    STA   $D5    ; $B97A
    LDA   $D6    ; $B97C
    STA   $D7    ; $B97E
    LDA   $88,X    ; $B980
    ASL    ; $B982
    ADC   #$14    ; $B983
    STA   $D8    ; $B985
    RTS    ; $B987
LB988
    LDA   $97    ; $B988
    BNE   LB990    ; $B98A
    LDA   #$A5    ; $B98C
    STA   $97    ; $B98E
LB990
    ASL    ; $B990
    ASL    ; $B991
    ASL    ; $B992
    EOR   $97    ; $B993
    ASL    ; $B995
    ROL   $97    ; $B996
    LDA   $97    ; $B998
    RTS    ; $B99A
    .byte $04,$1F,$06,$07,$0C,$00,$05,$0A,$0F,$14,$19,$03,$07,$0F,$13,$42    ; $B99B
    .byte $82,$26,$B4,$46,$84,$D6,$64,$06,$A4,$1E,$1E,$4E,$4E,$1E,$EE,$04    ; $B9AB
    .byte $09,$00,$09,$12,$1B,$24,$2D,$36,$3F,$48,$51,$5A,$63,$6C,$75,$7E    ; $B9BB
    .byte $87,$90,$99,$A2,$AB,$B4,$BD,$C6,$CF,$0C,$0F,$13,$18,$1D,$23,$28    ; $B9CB
    .byte $28,$80,$40,$20,$10,$08,$04,$02,$01,$70,$1E,$13,$4A,$35,$38,$00    ; $B9DB
    .byte $31,$46,$70,$1E,$29,$4A,$35,$3F,$00,$31,$3F,$70,$1E,$3E,$4A,$35    ; $B9EB
    .byte $46,$00,$31,$38,$61,$1E,$55,$4A,$35,$4E,$00,$31,$38,$61,$1E,$6B    ; $B9FB
    .byte $4A,$35,$54,$00,$31,$3F,$61,$1E,$81,$4A,$35,$5B,$00,$31,$46,$61    ; $BA0B
    .byte $22,$90,$4C,$37,$60,$07,$2A,$4D,$61,$34,$90,$51,$3C,$60,$0E,$23    ; $BA1B
    .byte $4D,$43,$46,$90,$56,$41,$60,$15,$1C,$4D,$43,$58,$90,$5B,$46,$60    ; $BA2B
    .byte $1C,$15,$4D,$07,$6A,$90,$60,$4B,$60,$23,$0E,$4D,$07,$7C,$90,$65    ; $BA3B
    .byte $50,$60,$2A,$07,$4D,$07,$82,$81,$68,$53,$5B,$31,$00,$46,$07,$82    ; $BA4B
    .byte $6B,$68,$53,$54,$31,$00,$3F,$07,$82,$55,$68,$53,$4E,$31,$00,$38    ; $BA5B
    .byte $16,$82,$3E,$68,$53,$46,$31,$00,$38,$16,$82,$29,$68,$53,$3F,$31    ; $BA6B
    .byte $00,$3F,$16,$82,$13,$68,$53,$38,$31,$00,$46,$16,$7C,$05,$65,$50    ; $BA7B
    .byte $34,$2A,$07,$4D,$16,$6A,$05,$60,$4B,$34,$23,$0E,$4D,$52,$58,$05    ; $BA8B
    .byte $5B,$46,$34,$1C,$15,$4D,$52,$46,$05,$56,$41,$34,$15,$1C,$4D,$70    ; $BA9B
    .byte $34,$05,$51,$3C,$34,$0E,$23,$4D,$70,$22,$05,$4C,$37,$34,$07,$2A    ; $BAAB
    .byte $4D,$DF,$7B,$EF,$BD,$F7,$BE,$FB,$DD,$EF,$77,$BD,$DE,$F7,$7B,$AA    ; $BABB
    .byte $D5,$6A,$AD,$56,$AB,$55,$49,$22,$49,$24,$92,$24,$92,$04,$00,$80    ; $BACB
    .byte $08,$01,$00,$20,$10,$20,$40,$81,$02,$02,$08,$4A,$4A,$4A,$4A,$4A    ; $BADB
    .byte $4A,$4A,$54,$A9,$52,$A5,$4A,$95,$2A,$10,$20,$40,$81,$02,$04,$08    ; $BAEB
    .byte $52,$A5,$29,$4A,$94,$A5,$4A,$B6,$DB,$B6,$DB,$6D,$BB,$6D,$EF,$DF    ; $BAFB
    .byte $BF,$7E,$FD,$BF,$F7,$E8,$C8,$88,$88,$E8,$C8,$E8,$E8,$E8,$C8,$CA    ; $BB0B
    .byte $CA,$C8,$C8,$C8,$CA,$C8,$C8,$C8,$E8,$E8,$C8,$E8,$E8,$CA,$C8,$E8    ; $BB1B
    .byte $E8,$CA,$C8,$88,$88,$65,$C8,$77,$FE,$F7,$4E,$BD,$DE,$41,$07,$FD    ; $BB2B
    .byte $ED,$C8,$84,$BF,$FF,$E7,$11,$CD,$DF,$80,$02,$DE,$5D,$59,$04,$FD    ; $BB3B
    .byte $C8,$00,$14,$FF,$1E,$B9,$81,$5D,$1F,$44,$5A,$E5,$7E,$A0,$00,$A2    ; $BB4B
    .byte $1E,$04,$00,$37,$86,$F4,$06,$FF,$7F,$2B,$54,$F7,$6F,$0A,$2C,$7F    ; $BB5B
    .byte $DF,$2B,$F0,$BD,$DF,$CF,$C3,$DF,$6D,$C5,$FC,$FF,$5E,$05,$0A,$D9    ; $BB6B
    .byte $5D,$60,$40,$AF,$DD,$FD,$8F,$FD,$E9,$0C,$5C,$EE,$EF,$30,$56,$FE    ; $BB7B
    .byte $ED,$26,$E6,$AD,$FF,$A9,$EC,$F8,$EF,$48,$96,$EA,$4F,$7D,$ED,$FF    ; $BB8B
    .byte $F4,$18,$14,$E5,$FC,$F9,$EF,$FF,$FF,$3A,$FF,$6F,$FD,$9C,$CF,$FF    ; $BB9B
    .byte $FF,$A9,$DE,$FF,$FF,$1F,$24,$FB,$FF,$4E,$D5,$FD,$BF,$7F,$B5,$BF    ; $BBAB
    .byte $FE,$89,$00,$BE,$EF,$AD,$AF,$F9,$DF,$38,$B4,$9E,$EF,$30,$47,$8A    ; $BBBB
    .byte $FD,$E3,$D4,$B9,$DF,$39,$DE,$7D,$EE,$0C,$91,$FA,$FF,$DC,$8B,$FF    ; $BBCB
    .byte $FF,$08,$11,$FC,$D7,$7F,$DF,$FF,$FF,$AA,$D5,$FF,$FF,$7D,$5D,$BF    ; $BBDB
    .byte $FF,$BA,$EF,$FF,$FD,$E1,$CE,$FD,$FF,$BA,$7F,$FF,$FF,$AE,$FD,$FF    ; $BBEB
    .byte $FF,$B0,$D7,$FD,$7F,$01,$00,$3F,$4D,$01,$14,$FF,$FE,$44,$04,$85    ; $BBFB
    .byte $D6,$02,$10,$E5,$48,$01,$01,$FF,$3B,$44,$08,$F5,$5C,$40,$02,$F5    ; $BC0B
    .byte $DF,$44,$4E,$FF,$DF,$BA,$C5,$5D,$6F,$6B,$42,$FD,$4E,$00,$08,$BF    ; $BC1B
    .byte $2D,$45,$50,$97,$52,$BD,$10,$ED,$5F,$E3,$5A,$ED,$FE,$95,$11,$66    ; $BC2B
    .byte $75,$D5,$1C,$6F,$EE,$64,$10,$AD,$4D,$31,$1B,$EF,$FF,$00,$1A,$F5    ; $BC3B
    .byte $DE,$40,$00,$9D,$44,$41,$28,$F6,$CF,$2D,$44,$FD,$DE,$21,$02,$8D    ; $BC4B
    .byte $5C,$91,$31,$EF,$5E,$C7,$08,$C5,$7D,$FD,$6F,$FF,$7F,$24,$02,$7D    ; $BC5B
    .byte $ED,$75,$18,$FB,$AE,$E5,$13,$FF,$FF,$C6,$42,$F5,$FF,$E7,$D2,$F7    ; $BC6B
    .byte $8E,$FF,$DE,$ED,$FF,$98,$6F,$FE,$FE,$C8,$7C,$FE,$FF,$2A,$AB,$FE    ; $BC7B
    .byte $FF,$2C,$F1,$F7,$FF,$01,$C4,$FF,$BF,$F9,$44,$BF,$EF,$6E,$DC,$FF    ; $BC8B
    .byte $EF,$FF,$DD,$FF,$ED,$FD,$EF,$FF,$FF,$F2,$B9,$FF,$FF,$7E,$DF,$FF    ; $BC9B
    .byte $DF,$DF,$1F,$BF,$FF,$32,$8E,$FB,$FE,$EB,$4D,$FB,$EF,$7C,$FF,$FF    ; $BCAB
    .byte $FE,$27,$67,$FF,$FD,$2D,$CF,$FF,$FF,$28,$EF,$FF,$FF,$73,$FA,$FF    ; $BCBB
    .byte $FF,$BC,$8E,$FF,$FF,$10,$7D,$FF,$FF,$33,$02,$BB,$7D,$3B,$F4,$BF    ; $BCCB
    .byte $EF,$2A,$EC,$BF,$FD,$F8,$FF,$FB,$FF,$BE,$DF,$BF,$FF,$7D,$FB,$FF    ; $BCDB
    .byte $FF,$AD,$DD,$FF,$FF,$7B,$AF,$FF,$FF,$B6,$DC,$BF,$FF,$EF,$FF,$FF    ; $BCEB
    .byte $ED,$FD,$BF,$FF,$FF,$92,$8A,$FF,$9F,$4D,$00,$ED,$5E,$44,$58,$EB    ; $BCFB
    .byte $EC,$E5,$52,$ED,$DC,$C0,$1A,$ED,$FF,$04,$01,$F7,$0D,$04,$00,$5D    ; $BD0B
    .byte $4D,$AD,$00,$ED,$D7,$3F,$5A,$FF,$FF,$F5,$73,$EF,$DC,$90,$50,$DF    ; $BD1B
    .byte $DE,$10,$5D,$ED,$FC,$D9,$5A,$FF,$3C,$79,$14,$F5,$4E,$F2,$00,$FB    ; $BD2B
    .byte $DF,$3D,$4D,$FD,$7B,$F5,$58,$DD,$DA,$9A,$16,$DF,$DC,$41,$11,$BF    ; $BD3B
    .byte $FF,$43,$0A,$E5,$51,$24,$03,$FD,$FF,$B5,$04,$6F,$6E,$A4,$0A,$BD    ; $BD4B
    .byte $9A,$E4,$4A,$BD,$F6,$BF,$46,$FF,$FB,$A1,$3C,$FF,$9F,$8F,$15,$CF    ; $BD5B
    .byte $6B,$34,$8E,$FD,$5B,$97,$C4,$FF,$7F,$66,$1A,$E5,$74,$BE,$5E,$E7    ; $BD6B
    .byte $5E,$B9,$44,$DD,$FE,$6B,$2C,$FF,$FE,$F8,$38,$FD,$FF,$99,$04,$8D    ; $BD7B
    .byte $FD,$66,$60,$BF,$FF,$B9,$6F,$FE,$FF,$71,$F1,$BF,$FF,$BF,$4E,$FB    ; $BD8B
    .byte $FF,$4C,$16,$FA,$DD,$7B,$DC,$FB,$FF,$FE,$DB,$FF,$FD,$A1,$08,$BF    ; $BD9B
    .byte $FD,$48,$FF,$BF,$FF,$DF,$7D,$FF,$FD,$3D,$FF,$BF,$FF,$79,$FE,$FF    ; $BDAB
    .byte $FD,$CD,$F9,$FB,$EF,$79,$DB,$FF,$EF,$28,$A8,$BF,$AF,$0D,$9F,$3E    ; $BDBB
    .byte $5E,$5B,$F7,$FF,$7F,$71,$9F,$FF,$FF,$FD,$7D,$FF,$FF,$7A,$ED,$FB    ; $BDCB
    .byte $FF,$FA,$C9,$BE,$DD,$7D,$FD,$FF,$EE,$FE,$F5,$FD,$FF,$E4,$CF,$BF    ; $BDDB
    .byte $FC,$B8,$DF,$FF,$FD,$BC,$FF,$FF,$FF,$FD,$FF,$BF,$FF,$BF,$FF,$FF    ; $BDEB
    .byte $FF,$F3,$A5,$7F,$FD,$80,$19,$BD,$29,$81,$10,$A1,$CA,$00,$39,$5F    ; $BDFB
    .byte $12,$14,$48,$FD,$64,$09,$D1,$33,$1F,$0C,$10,$6F,$E4,$C1,$2D,$EE    ; $BE0B
    .byte $5F,$14,$00,$FC,$A8,$81,$41,$BF,$9F,$20,$19,$E7,$1E,$F1,$52,$CC    ; $BE1B
    .byte $7E,$98,$6E,$7D,$F9,$91,$18,$FD,$3D,$F9,$08,$BD,$7C,$BF,$72,$FF    ; $BE2B
    .byte $DF,$65,$46,$DD,$4F,$02,$10,$FD,$DC,$28,$42,$65,$4C,$63,$08,$67    ; $BE3B
    .byte $5C,$85,$4A,$E5,$94,$D4,$48,$9F,$BF,$01,$78,$9F,$4D,$F1,$1C,$FF    ; $BE4B
    .byte $DF,$89,$1E,$F5,$2F,$CD,$11,$D9,$55,$AD,$56,$9E,$DD,$A1,$44,$F1    ; $BE5B
    .byte $FF,$FC,$B8,$FF,$5F,$78,$5C,$EF,$77,$E9,$A8,$FF,$F4,$3D,$58,$AD    ; $BE6B
    .byte $FF,$44,$0C,$FD,$78,$49,$D8,$BB,$FF,$1E,$E3,$FF,$BF,$3B,$02,$29    ; $BE7B
    .byte $9A,$EA,$EF,$FE,$FD,$3F,$BE,$FF,$FF,$FD,$41,$FE,$FF,$FE,$77,$FD    ; $BE8B
    .byte $FF,$0A,$44,$E8,$DF,$78,$2D,$FF,$EF,$F9,$7D,$FD,$FF,$03,$54,$FF    ; $BE9B
    .byte $FD,$FF,$5D,$BF,$FF,$FD,$FF,$FF,$FF,$BB,$9F,$7F,$CF,$FE,$AF,$FF    ; $BEAB
    .byte $FF,$FB,$F4,$FD,$ED,$71,$F6,$DD,$CE,$35,$AF,$FF,$FF,$63,$54,$FD    ; $BEBB
    .byte $FF,$EC,$69,$FE,$FF,$FC,$6F,$FD,$FF,$B9,$B0,$FA,$DE,$38,$DF,$7F    ; $BECB
    .byte $FF,$7B,$1C,$FF,$ED,$A8,$2E,$BF,$DD,$9E,$FF,$FF,$FF,$3E,$C5,$FF    ; $BEDB
    .byte $AF,$FE,$CD,$FF,$FE,$FF,$DF,$FF,$FF,$CB,$8E,$ED,$FD,$BD,$BB,$FF    ; $BEEB
    .byte $4D,$6F,$7F,$E7,$FD,$5A,$09,$AD,$7F,$14,$12,$DD,$5D,$45,$21,$97    ; $BEFB
    .byte $5B,$20,$40,$6D,$4E,$AD,$40,$A9,$D7,$01,$00,$FD,$7F,$60,$08,$7B    ; $BF0B
    .byte $5E,$11,$20,$EF,$D4,$B3,$75,$FF,$7F,$E5,$09,$DF,$FF,$0A,$7F,$FF    ; $BF1B
    .byte $7F,$15,$3C,$79,$FC,$CD,$00,$FF,$FE,$F3,$C9,$BF,$EF,$F0,$48,$3D    ; $BF2B
    .byte $F9,$D7,$19,$DE,$D9,$FF,$10,$9E,$7F,$45,$39,$BD,$1E,$D1,$50,$AD    ; $BF3B
    .byte $7C,$DD,$00,$ED,$0D,$05,$14,$F7,$50,$03,$43,$B5,$ED,$00,$14,$ED    ; $BF4B
    .byte $5E,$C0,$36,$6F,$FF,$8F,$77,$FF,$EF,$F5,$5E,$FF,$BF,$7D,$6B,$FF    ; $BF5B
    .byte $DE,$9C,$4C,$FD,$EC,$81,$7C,$FF,$F7,$FD,$4A,$EF,$6E,$A5,$08,$ED    ; $BF6B
    .byte $CD,$4F,$56,$FF,$78,$38,$EE,$FF,$FC,$2D,$77,$FF,$FD,$24,$A4,$FF    ; $BF7B
    .byte $DE,$E4,$2D,$ED,$FD,$62,$F5,$FF,$AF,$0C,$48,$FE,$FF,$AD,$ED,$FB    ; $BF8B
    .byte $FF,$66,$14,$EF,$7D,$EF,$BF,$FF,$FF,$FF,$DC,$FF,$FF,$A3,$9D,$FD    ; $BF9B
    .byte $FE,$EF,$CD,$FF,$FF,$FC,$1F,$FD,$FF,$AF,$5A,$FF,$FD,$1B,$1D,$FF    ; $BFAB
    .byte $FF,$AD,$C4,$2D,$D7,$BE,$9D,$FF,$FE,$D9,$D1,$FF,$FF,$BE,$DC,$FF    ; $BFBB
    .byte $FD,$2D,$CF,$BF,$FF,$7D,$CF,$BF,$CF,$18,$0D,$FD,$FF,$6C,$F7,$BD    ; $BFCB
    .byte $FD,$B8,$89,$FD,$FF,$F9,$FF,$FD,$FF,$FD,$FF,$BD,$DF,$F9,$7D,$BD    ; $BFDB
    .byte $FD,$EC,$ED,$FF,$FF,$F9,$8D,$FF,$FD,$FF,$B5,$7F,$7F,$00,$00,$FF    ; $BFEB
    .byte $FF,$14,$B0,$14,$B0    ; $BFFB
