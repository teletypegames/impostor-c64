; -----------------------------------------------------------
; graphics.asm - the pictures, figures and DDR/clock cells
;   gfx/<label>.asm is what WarpEngine Paint exports from
;   assets_src/<label>.aseprite (Export Sprite / Export All
;   Sprites): do not edit those, export again. Below them the
;   tables that place the figures (fixed, edited by hand).
; -----------------------------------------------------------

!source "gfx/scn_bedroom.asm"
!source "gfx/scn_street.asm"
!source "gfx/scn_office.asm"
!source "gfx/scn_mman.asm"
!source "gfx/scn_dayswitch.asm"
!source "gfx/scn_ddrbg.asm"
; how far apart two C64 colors look (0-255), for the merges
coldist:
    !byte $00, $ff, $4d, $bc, $75, $81, $61, $ce, $59, $37, $86, $4a, $7b, $d1, $a3, $b2
    !byte $ff, $00, $bc, $4f, $99, $8d, $b5, $53, $b2, $d6, $83, $b5, $84, $45, $77, $4d
    !byte $4d, $bc, $00, $85, $38, $54, $45, $8c, $16, $27, $3b, $20, $3e, $96, $6f, $71
    !byte $bc, $4f, $85, $00, $66, $4c, $74, $4f, $7d, $99, $5a, $74, $47, $2f, $44, $25
    !byte $75, $99, $38, $66, $00, $5a, $2f, $83, $41, $5b, $2e, $38, $2e, $83, $3c, $52
    !byte $81, $8d, $54, $4c, $5a, $00, $62, $57, $46, $59, $46, $42, $2e, $53, $65, $49
    !byte $61, $b5, $45, $74, $2f, $62, $00, $a1, $53, $5c, $56, $35, $43, $98, $47, $6e
    !byte $ce, $53, $8c, $4f, $83, $57, $a1, $00, $7c, $9d, $5b, $89, $5f, $2b, $7f, $3f
    !byte $59, $b2, $16, $7d, $41, $46, $53, $7c, $00, $27, $34, $26, $38, $88, $73, $68
    !byte $37, $d6, $27, $99, $5b, $59, $5c, $9d, $27, $00, $5b, $2d, $56, $a6, $8d, $8a
    !byte $86, $83, $3b, $5a, $2e, $46, $56, $5b, $34, $5b, $00, $42, $24, $66, $51, $3c
    !byte $4a, $b5, $20, $74, $38, $42, $35, $89, $26, $2d, $42, $00, $31, $8a, $61, $68
    !byte $7b, $84, $3e, $47, $2e, $2e, $43, $5f, $38, $56, $24, $31, $00, $5d, $42, $37
    !byte $d1, $45, $96, $2f, $83, $53, $98, $2b, $88, $a6, $66, $8a, $5d, $00, $6e, $35
    !byte $a3, $77, $6f, $44, $3c, $65, $47, $7f, $73, $8d, $51, $61, $42, $6e, $00, $41
    !byte $b2, $4d, $71, $25, $52, $49, $6e, $3f, $68, $8a, $3c, $68, $37, $35, $41, $00
!source "gfx/fig_norman.asm"
FIG_NORMAN = 0
!source "gfx/fig_sleeping.asm"
FIG_SLEEPING = 1
!source "gfx/fig_sumphore.asm"
FIG_SUMPHORE = 2
!source "gfx/fig_vendor.asm"
FIG_VENDOR = 3
!source "gfx/fig_guard.asm"
FIG_GUARD = 4
!source "gfx/fig_pm.asm"
FIG_PM = 5
!source "gfx/fig_hr.asm"
FIG_HR = 6
!source "gfx/fig_introvert.asm"
FIG_INTROVERT = 7
!source "gfx/fig_extrovert.asm"
FIG_EXTROVERT = 8
!source "gfx/fig_guru.asm"
FIG_GURU = 9
!source "gfx/fig_operator.asm"
FIG_OPERATOR = 10
!source "gfx/fig_buddy.asm"
FIG_BUDDY = 11
!source "gfx/fig_boy.asm"
FIG_BOY = 12
!source "gfx/fig_girl.asm"
FIG_GIRL = 13
!source "gfx/fig_trinity.asm"
FIG_TRINITY = 14
!source "gfx/fig_neo.asm"
FIG_NEO = 15
!source "gfx/fig_oraculum.asm"
FIG_ORACULUM = 16
!source "gfx/fig_architect.asm"
FIG_ARCHITECT = 17
!source "gfx/fig_bignorman.asm"
; the figures by FIG_* number, and how far each sits below its cell
figlo:
    !byte <fig_norman, <fig_sleeping, <fig_sumphore, <fig_vendor, <fig_guard, <fig_pm, <fig_hr, <fig_introvert, <fig_extrovert, <fig_guru, <fig_operator, <fig_buddy, <fig_boy, <fig_girl, <fig_trinity, <fig_neo, <fig_oraculum, <fig_architect
fighi:
    !byte >fig_norman, >fig_sleeping, >fig_sumphore, >fig_vendor, >fig_guard, >fig_pm, >fig_hr, >fig_introvert, >fig_extrovert, >fig_guru, >fig_operator, >fig_buddy, >fig_boy, >fig_girl, >fig_trinity, >fig_neo, >fig_oraculum, >fig_architect
figycorr:
    !byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $01, $01, $01, $00, $00
    !byte $01, $00
; where the figures stand (scene cells)
POS_HOME_NORMAN_X = 12
POS_HOME_NORMAN_Y = 10
POS_OFFICE_NORMAN_X = 13
POS_OFFICE_NORMAN_Y = 9
POS_OFFICE_ECHO_X = 15
POS_OFFICE_ECHO_Y = 9
POS_STREET_NORMAN_X = 7
POS_STREET_NORMAN_Y = 3
POS_STREET_NORMAN_FOOD_X = 19
POS_STREET_NORMAN_FOOD_Y = 3
POS_SUMPHORE_X = 9
POS_SUMPHORE_Y = 2
POS_VENDOR_X = 19
POS_VENDOR_Y = 0
POS_GUARD_HOME_X = 22
POS_GUARD_HOME_Y = 2
POS_GUARD_OFFICE_X = 22
POS_GUARD_OFFICE_Y = 3
POS_TOILET_NORMAN_X = 22
POS_TOILET_NORMAN_Y = 12
POS_SLEEPING_X = 11
POS_SLEEPING_Y = 5
office_posx:
    !byte $06, $0a, $0c, $0f, $10, $11, $11, $14, $17, $16, $1b, $04
office_posy:
    !byte $04, $0b, $04, $09, $04, $08, $0b, $04, $05, $0a, $0a, $09
street_posx:
    !byte $05, $07, $09, $0b, $0d, $0f, $12, $15, $18, $1b
street_posy:
    !byte $0b, $0b, $0b, $0b, $0b, $0b, $0b, $0b, $0b, $0b
NOFFICEPOS = 12
NSTREETPOS = 10
!source "gfx/arrow_cells.asm"
!source "gfx/arrow_sprites.asm"
arrow_sprites = arrow_sprites0
!source "gfx/clock_cells.asm"
