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
