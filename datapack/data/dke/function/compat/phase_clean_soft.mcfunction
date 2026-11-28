# Ultimate v24: al cambiar de fase (o saltarla) se limpian restos de la seccion anterior: barras, efectos, entidades y musicas ajenas. No inicia nada. (No toca el estado de la musica de la fase propia.)
function dke:compat/bar_hide
function dke:compat/raid_bar_hide
kill @e[type=minecraft:marker,tag=dke.sp.e]
kill @e[type=minecraft:marker,tag=dke.sp.pv]
kill @e[type=minecraft:item_display,tag=dke.sp.bm]
kill @e[type=minecraft:item_display,tag=dke.sp.pil]
kill @e[type=minecraft:item_display,tag=dke.sp.eye]
# v27: los lasers del ataque espiral NO se borran aqui: al aparecer el dragon siguen viajando hasta su alcance (los borra phase_apply al volver a fase 1, skip_do y monologue)
kill @e[type=minecraft:marker,tag=dke.chg.q]
kill @e[type=minecraft:item_display,tag=dke.chg]
execute as @e[type=minecraft:marker,tag=dke.chg.fire] at @s run function dke:p2/chg_clr
kill @e[type=minecraft:marker,tag=dke.chg.fire]
tag @a remove dke.pfd
# Ultimate v154: para la musica nueva de la raid (intros/temas de las oleadas 3-7 y outro)
execute as @a run function dke:music/rm_stop
stopsound @a * dke:music.ascent
stopsound @a * dke:music.ascent_in
stopsound @a * dke:music.inter
stopsound @a * dke:music.trial_intro
stopsound @a * dke:music.trial_fase
stopsound @a * dke:music.pf_0
stopsound @a * dke:music.pf_1
stopsound @a * dke:music.pf_2
stopsound @a * dke:music.pf_3
stopsound @a * dke:music.pf_4
stopsound @a * dke:music.pf_5
stopsound @a * dke:music.pf_6
stopsound @a * dke:music.pf_7
stopsound @a * dke:music.pf_8
stopsound @a * dke:music.pf_9
stopsound @a * dke:music.pf_10
stopsound @a * dke:music.pf_11
stopsound @a * dke:music.pf_12
stopsound @a * dke:music.pf_13
stopsound @a * dke:music.pf_14
stopsound @a * dke:music.pf_15
stopsound @a * dke:music.pf_16
stopsound @a * dke:music.pf_17
stopsound @a * dke:music.pf_18
stopsound @a * dke:music.pf_19
stopsound @a * dke:music.pf_20
stopsound @a * dke:music.pf_21
stopsound @a * dke:music.pf_22
stopsound @a * dke:music.pf_23
stopsound @a * dke:music.pf_24
stopsound @a * dke:music.pf_25
stopsound @a * dke:music.pf_26
stopsound @a * dke:music.pf_27
stopsound @a * dke:music.pf_28
stopsound @a * dke:music.pf_29
stopsound @a * dke:music.pf_30
stopsound @a * dke:music.pf_31
stopsound @a * dke:music.pf_32
stopsound @a * dke:music.pf_33
stopsound @a * dke:music.pf_34
stopsound @a * dke:music.pf_35
stopsound @a * dke:music.pf_36
stopsound @a * dke:music.pf_37
stopsound @a * dke:music.pf_38
stopsound @a * dke:music.pf_39
stopsound @a * dke:music.pf_40
stopsound @a * dke:music.pf_41
stopsound @a * dke:music.pf_42
stopsound @a * dke:music.pf_43
stopsound @a * dke:music.pf_44
stopsound @a * dke:music.pf_45
stopsound @a * dke:music.pf_46
stopsound @a * dke:music.pf_47
stopsound @a * dke:music.pf_48
stopsound @a * dke:music.pf_49
stopsound @a * dke:music.pf_50
stopsound @a * dke:music.pf_51
stopsound @a * dke:music.pf_52
stopsound @a * dke:music.pf_53
stopsound @a * dke:music.pf_54
stopsound @a * dke:music.pf_55
stopsound @a * dke:music.pf_56
stopsound @a * dke:music.pf_57
stopsound @a * dke:music.pf_58
stopsound @a * dke:music.pf_59
stopsound @a * dke:music.pf_60
stopsound @a * dke:music.pf_61
stopsound @a * dke:music.pf_62
stopsound @a * dke:music.pf_63
stopsound @a * dke:music.pf_64
