# El dragon desaparecio durante la secuencia: limpiar todo
kill @e[tag=dke.seqmob]
stopsound @a * dke:music.trial_intro
stopsound @a * dke:music.inter
kill @e[type=minecraft:marker,tag=dke.sp.e]
kill @e[type=minecraft:item_display,tag=dke.sp.bm]
kill @e[type=minecraft:item_display,tag=dke.sp.pil]
kill @e[type=minecraft:item_display,tag=dke.sp.eye]
kill @e[type=minecraft:marker,tag=dke.sp.pv]
function dke:compat/seq_cleanup
# DPB mod 1.0.44: corta la muerte vanilla y apaga los orbes del huevo / ejecutor: global / forzar: matar al dragon durante la secuencia
tag @e[type=minecraft:ender_dragon,tag=dke.cpdie] remove dke.cpdie
dpbhook cpdeath stop
dpbvfx orb seqfall off ~ ~ ~ b04cff 1 1 1
dpbvfx orb seqegg off ~ ~ ~ b04cff 1 1 1
