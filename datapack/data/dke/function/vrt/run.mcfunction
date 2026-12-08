# Global, cada tick mientras $act=1. $ai = reloj de la animacion (end_magic): ojo (H) o runa (V). ai=1 aparece la figura; ai=61 (frame 4 = 3,0 s) sale el ataque real. $t = reloj del ataque = $ai-20 (el ataque corre igual que antes: t=41 sale, laser/beacon desde ai=61).
scoreboard players add $ai dke.vrt 1
scoreboard players set $t dke.vrt 0
execute if score $ai dke.vrt matches 21.. run scoreboard players operation $t dke.vrt = $ai dke.vrt
execute if score $ai dke.vrt matches 21.. run scoreboard players remove $t dke.vrt 20
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.vrt.d,scores={dke.phase=3..4},limit=1] run return run function dke:vrt/end
execute if score $ai dke.vrt matches 1 if score $v dke.vrt matches 0 run function dke:vrt/mk_fig
execute if score $ai dke.vrt matches 1 if score $v dke.vrt matches 1 run function dke:vrt/mk_fig_v
execute if score $ai dke.vrt matches 1.. unless entity @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] run return run function dke:vrt/end
scoreboard players operation $aj dke.vrt = $ai dke.vrt
scoreboard players remove $aj dke.vrt 1
# v289 FURIOUS VIRTUE-H: telegrafia (circulos y linea blancos) durante la aparicion
execute if score $fv dke.vrt matches 1 if score $v dke.vrt matches 0 if score $ai dke.vrt matches 1..180 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/fh_mark
execute if score $aj dke.vrt matches 0 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_0
execute if score $aj dke.vrt matches 1 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_1
execute if score $aj dke.vrt matches 2 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_2
execute if score $aj dke.vrt matches 3 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_3
execute if score $aj dke.vrt matches 4 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_4
execute if score $aj dke.vrt matches 5 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_5
execute if score $aj dke.vrt matches 6 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_6
execute if score $aj dke.vrt matches 7 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_7
execute if score $aj dke.vrt matches 8 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_8
execute if score $aj dke.vrt matches 9 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_9
execute if score $aj dke.vrt matches 10 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_10
execute if score $aj dke.vrt matches 11 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_11
execute if score $aj dke.vrt matches 12 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_12
execute if score $aj dke.vrt matches 13 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_13
execute if score $aj dke.vrt matches 14 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_14
execute if score $aj dke.vrt matches 15 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_15
execute if score $aj dke.vrt matches 16 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_16
execute if score $aj dke.vrt matches 17 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_17
execute if score $aj dke.vrt matches 18 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_18
execute if score $aj dke.vrt matches 19 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_19
execute if score $aj dke.vrt matches 20 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_20
execute if score $aj dke.vrt matches 21 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_21
execute if score $aj dke.vrt matches 22 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_22
execute if score $aj dke.vrt matches 23 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_23
execute if score $aj dke.vrt matches 24 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_24
execute if score $aj dke.vrt matches 25 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_25
execute if score $aj dke.vrt matches 26 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_26
execute if score $aj dke.vrt matches 27 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_27
execute if score $aj dke.vrt matches 28 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_28
execute if score $aj dke.vrt matches 29 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_29
execute if score $aj dke.vrt matches 30 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_30
execute if score $aj dke.vrt matches 31 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_31
execute if score $aj dke.vrt matches 32 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_32
execute if score $aj dke.vrt matches 33 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_33
execute if score $aj dke.vrt matches 34 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_34
execute if score $aj dke.vrt matches 35 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_35
execute if score $aj dke.vrt matches 36 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_36
execute if score $aj dke.vrt matches 37 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_37
execute if score $aj dke.vrt matches 38 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_38
execute if score $aj dke.vrt matches 39 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_39
execute if score $aj dke.vrt matches 40 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_40
execute if score $aj dke.vrt matches 41 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_41
execute if score $aj dke.vrt matches 42 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_42
execute if score $aj dke.vrt matches 43 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_43
execute if score $aj dke.vrt matches 44 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_44
execute if score $aj dke.vrt matches 45 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_45
execute if score $aj dke.vrt matches 46 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_46
execute if score $aj dke.vrt matches 47 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_47
execute if score $aj dke.vrt matches 48 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_48
execute if score $aj dke.vrt matches 49 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_49
execute if score $aj dke.vrt matches 50 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_50
execute if score $aj dke.vrt matches 51 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_51
execute if score $aj dke.vrt matches 52 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_52
execute if score $aj dke.vrt matches 53 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_53
execute if score $aj dke.vrt matches 54 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_54
execute if score $aj dke.vrt matches 55 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_55
execute if score $aj dke.vrt matches 56 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_56
execute if score $aj dke.vrt matches 57 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_57
execute if score $aj dke.vrt matches 58 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_58
execute if score $aj dke.vrt matches 59 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_59
execute if score $aj dke.vrt matches 60 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_60
execute if score $aj dke.vrt matches 63 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_63
execute if score $aj dke.vrt matches 66 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_66
execute if score $aj dke.vrt matches 69 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_69
execute if score $aj dke.vrt matches 72 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_72
execute if score $aj dke.vrt matches 75 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_75
execute if score $aj dke.vrt matches 78 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_78
execute if score $aj dke.vrt matches 81 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_81
execute if score $aj dke.vrt matches 84 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_84
execute if score $aj dke.vrt matches 87 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_87
execute if score $aj dke.vrt matches 90 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_90
execute if score $aj dke.vrt matches 93 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_93
execute if score $aj dke.vrt matches 96 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_96
execute if score $aj dke.vrt matches 99 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_99
execute if score $aj dke.vrt matches 102 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_102
execute if score $aj dke.vrt matches 105 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_105
execute if score $aj dke.vrt matches 108 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_108
execute if score $aj dke.vrt matches 111 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_111
execute if score $aj dke.vrt matches 114 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_114
execute if score $aj dke.vrt matches 117 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_117
execute if score $aj dke.vrt matches 120 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_120
execute if score $aj dke.vrt matches 123 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_123
execute if score $aj dke.vrt matches 126 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_126
execute if score $aj dke.vrt matches 129 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_129
execute if score $aj dke.vrt matches 132 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_132
execute if score $aj dke.vrt matches 135 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_135
execute if score $aj dke.vrt matches 138 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_138
execute if score $aj dke.vrt matches 141 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_141
execute if score $aj dke.vrt matches 144 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_144
execute if score $aj dke.vrt matches 147 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_147
execute if score $aj dke.vrt matches 150 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_150
execute if score $aj dke.vrt matches 153 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_153
execute if score $aj dke.vrt matches 156 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_156
execute if score $aj dke.vrt matches 159 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_159
execute if score $aj dke.vrt matches 162 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_162
execute if score $aj dke.vrt matches 165 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_165
execute if score $aj dke.vrt matches 168 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_168
execute if score $aj dke.vrt matches 171 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_171
execute if score $aj dke.vrt matches 174 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_174
execute if score $aj dke.vrt matches 177 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_177
execute if score $aj dke.vrt matches 180 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ea_180
# DPB mod 1.0.6: VIRTUE-V amaga 3 veces (ai 14, 27, 41) por delante del jugador; en el ultimo se alza el pilar de luz 1 s antes del beacon
execute if score $v dke.vrt matches 1 if score $ai dke.vrt matches 14 run function dke:vrt/feint_v
execute if score $v dke.vrt matches 1 if score $ai dke.vrt matches 27 run function dke:vrt/feint_v
execute if score $v dke.vrt matches 1 if score $ai dke.vrt matches 41 run function dke:vrt/feint_v
execute if score $v dke.vrt matches 1 if score $ai dke.vrt matches 41..60 as @e[type=minecraft:marker,tag=dke.vrt.fig,limit=1] run dpbvfx pillar @s ff4fd8
execute if score $aj dke.vrt matches 0 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_0
execute if score $aj dke.vrt matches 1 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_1
execute if score $aj dke.vrt matches 2 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_2
execute if score $aj dke.vrt matches 3 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_3
execute if score $aj dke.vrt matches 4 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_4
execute if score $aj dke.vrt matches 5 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_5
execute if score $aj dke.vrt matches 6 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_6
execute if score $aj dke.vrt matches 7 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_7
execute if score $aj dke.vrt matches 8 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_8
execute if score $aj dke.vrt matches 9 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_9
execute if score $aj dke.vrt matches 10 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_10
execute if score $aj dke.vrt matches 11 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_11
execute if score $aj dke.vrt matches 12 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_12
execute if score $aj dke.vrt matches 13 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_13
execute if score $aj dke.vrt matches 14 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_14
execute if score $aj dke.vrt matches 15 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_15
execute if score $aj dke.vrt matches 16 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_16
execute if score $aj dke.vrt matches 17 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_17
execute if score $aj dke.vrt matches 18 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_18
execute if score $aj dke.vrt matches 19 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_19
execute if score $aj dke.vrt matches 20 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_20
execute if score $aj dke.vrt matches 21 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_21
execute if score $aj dke.vrt matches 22 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_22
execute if score $aj dke.vrt matches 23 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_23
execute if score $aj dke.vrt matches 24 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_24
execute if score $aj dke.vrt matches 25 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_25
execute if score $aj dke.vrt matches 26 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_26
execute if score $aj dke.vrt matches 27 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_27
execute if score $aj dke.vrt matches 28 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_28
execute if score $aj dke.vrt matches 29 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_29
execute if score $aj dke.vrt matches 30 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_30
execute if score $aj dke.vrt matches 31 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_31
execute if score $aj dke.vrt matches 32 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_32
execute if score $aj dke.vrt matches 33 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_33
execute if score $aj dke.vrt matches 34 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_34
execute if score $aj dke.vrt matches 35 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_35
execute if score $aj dke.vrt matches 36 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_36
execute if score $aj dke.vrt matches 37 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_37
execute if score $aj dke.vrt matches 38 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_38
execute if score $aj dke.vrt matches 39 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_39
execute if score $aj dke.vrt matches 40 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_40
execute if score $aj dke.vrt matches 41 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_41
execute if score $aj dke.vrt matches 42 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_42
execute if score $aj dke.vrt matches 43 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_43
execute if score $aj dke.vrt matches 44 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_44
execute if score $aj dke.vrt matches 45 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_45
execute if score $aj dke.vrt matches 46 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_46
execute if score $aj dke.vrt matches 47 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_47
execute if score $aj dke.vrt matches 48 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_48
execute if score $aj dke.vrt matches 49 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_49
execute if score $aj dke.vrt matches 50 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_50
execute if score $aj dke.vrt matches 51 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_51
execute if score $aj dke.vrt matches 52 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_52
execute if score $aj dke.vrt matches 53 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_53
execute if score $aj dke.vrt matches 54 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_54
execute if score $aj dke.vrt matches 55 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_55
execute if score $aj dke.vrt matches 56 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_56
execute if score $aj dke.vrt matches 57 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_57
execute if score $aj dke.vrt matches 58 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_58
execute if score $aj dke.vrt matches 59 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_59
execute if score $aj dke.vrt matches 60 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_60
execute if score $aj dke.vrt matches 63 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_63
execute if score $aj dke.vrt matches 66 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_66
execute if score $aj dke.vrt matches 69 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_69
execute if score $aj dke.vrt matches 72 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_72
execute if score $aj dke.vrt matches 75 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_75
execute if score $aj dke.vrt matches 78 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_78
execute if score $aj dke.vrt matches 81 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_81
execute if score $aj dke.vrt matches 84 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_84
execute if score $aj dke.vrt matches 87 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_87
execute if score $aj dke.vrt matches 90 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_90
execute if score $aj dke.vrt matches 93 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_93
execute if score $aj dke.vrt matches 96 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_96
execute if score $aj dke.vrt matches 99 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_99
execute if score $aj dke.vrt matches 102 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_102
execute if score $aj dke.vrt matches 105 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_105
execute if score $aj dke.vrt matches 108 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_108
execute if score $aj dke.vrt matches 111 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_111
execute if score $aj dke.vrt matches 114 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_114
execute if score $aj dke.vrt matches 117 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_117
execute if score $aj dke.vrt matches 120 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_120
execute if score $aj dke.vrt matches 123 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_123
execute if score $aj dke.vrt matches 126 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_126
execute if score $aj dke.vrt matches 129 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_129
execute if score $aj dke.vrt matches 132 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_132
execute if score $aj dke.vrt matches 135 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_135
execute if score $aj dke.vrt matches 138 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_138
execute if score $aj dke.vrt matches 141 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/ra_141
execute if score $t dke.vrt matches 41 if score $v dke.vrt matches 0 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/fire
execute if score $fv dke.vrt matches 1 if score $t dke.vrt matches 41 if score $v dke.vrt matches 0 run function dke:vrt/fh_spawn
execute if score $t dke.vrt matches 41 if score $v dke.vrt matches 1 as @e[type=minecraft:marker,tag=dke.vrt.fig,tag=!dke.vrt.fx] at @s run function dke:vrt/fire_v
execute if score $t dke.vrt matches 41..160 if score $v dke.vrt matches 0 run function dke:vrt/beam_tick
# VIRTUE-V (v92; v129: vuelve a 2 s): el beacon dura 3 s (t=41..100); en t=101 desaparece la figura y el beacon sale hacia el jugador
execute if score $t dke.vrt matches 41..100 if score $v dke.vrt matches 1 run function dke:vrt/beam_v
# v361: FURIOUS VIRTUE-V lanza a los 61 (1 s despues de aparecer los beacons); la normal a los 101
execute if score $t dke.vrt matches 61.. if score $v dke.vrt matches 1 if score $fvv dke.vrt matches 1 run return run function dke:vrt/launch_vf
execute if score $t dke.vrt matches 101.. if score $v dke.vrt matches 1 unless score $fvv dke.vrt matches 1 run return run function dke:vrt/launch_v
execute if score $t dke.vrt matches 161.. run function dke:vrt/end
