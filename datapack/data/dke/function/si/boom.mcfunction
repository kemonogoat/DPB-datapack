# Ultimate v188 (huevo = block_display): el dragon y el ojo explotan en el cielo; queda el marcador dke.si.x para las chispas que caen / ejecutor: servidor (si/run, t 341) / forzar: automatico
# DPB mod 1.0.2h: la explosion es 100 bloques mas arriba (las alas suben hasta ahi, Intro.EXTRA_RISE)
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run summon minecraft:marker ~ ~100 ~ {Tags:["dke.si","dke.si.x"]}
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run function dke:si/boom_fx
kill @e[type=minecraft:block_display,tag=dke.si.e]
kill @e[type=minecraft:interaction,tag=dke.si.ei]
# DPB mod 1.0.11: techo de cristal (radio 150, trozos grandes con bloom en el contorno) en el punto de la explosion: se agrieta 15 ticks, se rompe y los trozos caen girando y se hacen anicos en el suelo; solo visual, lo dibuja el mod (GlassCeiling, con el sonido de cada trozo al caer cerca) / ejecutor: servidor (si/run, t341) / forzar: function dke:force/summon_intro
execute as @e[type=minecraft:marker,tag=dke.si.x,limit=1] run dpbvfx figure @s ceiling 150 0 215
