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

        ; set sprite pointers for multiple sprites
        ldx #0
POINTER_LOOP
        lda #$0BC0/64
        sta $07F8,x
        inx
        cpx #8
        bne POINTER_LOOP

        ; set sprite #0 position and color
        LDA #255
        STA $D000

        LDA #50
        STA $D001

        ; creates sprite #0
        LDA #$00
        STA $D027

        LDA #$01
        STA $D015

        ; Swaps colors of background and the Ready text
        LDA $D021
        STA $0286

        LDA $D020
        STA $D021


; do not write code past this line
; the following rts instruction is required to exit the program
        rts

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