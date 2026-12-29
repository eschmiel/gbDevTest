include "utils.inc"
include "hardware.inc"

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


def ROM_HEADER_ADDRESS  equ $0100
def CARTRIDGE_HEADER_END    equ $0150

section "header", rom0[ROM_HEADER_ADDRESS]
    di
    jp main
    ds (CARTRIDGE_HEADER_END - @), 0


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

macro DisableLCD
    .wait_vblank\@
        ldh a, [rLY]
        cp a, SCREEN_HEIGHT_PX
        jr nz, .wait_vblank\@
    
    xor a
    ldh [rLCDC], a
endm

section "main", rom0
main:
    DisableLCD
    call Initialize

    .game_loop
        call Update
        jr .game_loop