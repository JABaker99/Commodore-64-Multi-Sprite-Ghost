; -----------------------------------------------------
; Author: Jacob Baker
; Date: 2025-10-16
; Description: C64 Sprite Exercise – Ghosts diagonally from top-right to bottom-left
; -----------------------------------------------------


; do not delete this code; it is required to run the program.
; 10 SYS (2064)

*=$0801

        BYTE    $0E, $08, $0A, $00, $9E, $20, $28,  $32, $30, $36, $34, $29, $00, $00, $00



; program entrance
*=$0810
PROGRAM_START
; start your code here        

        ;Copy of sprite data
        ldx #0
COPY_LOOP
        lda GHOST_DATA,x
        sta $0BC0,x
        inx
        cpx #64
        bne COPY_LOOP

        ; Set sprite pointers for multiple sprites
        ldx #0
POINTER_LOOP
        lda #$0BC0/64
        sta $07F8,x
        inx
        cpx #8
        bne POINTER_LOOP

        ; Assign colors to each sprite
        ldx #0
COLOR_LOOP
        lda COLORS,x
        sta $D027,x
        inx
        cpx #8
        bne COLOR_LOOP

        ; Set sprite X positions (start at 255, move left by 20 each sprite)
        LDA #255
        STA $FB
        LDX #$00
SetSpriteXLoop
        LDA $FB
        STA $D000,X
        SEC
        SBC #30
        STA $FB
        INX
        INX
        CPX #16
        BNE SetSpriteXLoop

        ; Set sprite Y positions (start at 50, move down by 20 each sprite)
        LDA #50
        STA $FC
        LDX #$00
SetSpriteYLoop
        LDA $FC
        STA $D001,X
        CLC
        ADC #20
        STA $FC
        INX
        INX
        CPX #16
        BNE SetSpriteYLoop

        ; Enable all sprites
        LDA #%11111111
        STA $D015

        ; Swaps colors of background and the Ready text
        LDA $D021
        STA $0286

        LDA $D020
        STA $D021


; do not write code past this line
; the following rts instruction is required to exit the program
        rts

; Color data for the sprites
COLORS BYTE $00,$07,$06,$05,$04,$03,$02,$01

; pixel data for the ghost
GHOST_DATA
 BYTE $0, $0, $0
 BYTE $1, $FF, $80
 BYTE $7, $FF, $E0
 BYTE $1F, $FF, $F8
 BYTE $3F, $FF, $FC
 BYTE $38, $7E, $1C
 BYTE $30, $3C, $C
 BYTE $30, $3C, $C
 BYTE $70, $3C, $E
 BYTE $78, $7E, $1E
 BYTE $7F, $FF, $FE
 BYTE $7F, $FF, $FE
 BYTE $7F, $FF, $FE
 BYTE $7F, $FF, $FE
 BYTE $7F, $FF, $FE
 BYTE $7E, $7E, $7E
 BYTE $7E, $7E, $7E
 BYTE $3C, $3C, $3C
 BYTE $3C, $3C, $3C
 BYTE $18, $18, $18
 BYTE $0, $0, $0
 BYTE $00