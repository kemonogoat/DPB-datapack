# DPB mod 1.0.69: parte de OBSIDIAN DISK (Prime)
# Ultimate v207: OBSIDIAN DISK +20 % de velocidad (paso 0.18: 10.8 / 21.6 b/s) y +10 % de tamano (9.625 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v206: OBSIDIAN DISK 25 % mas grande (8.75 bloques) / forzar: /function dke:force/obsidian_disk
# Ultimate v203: la linea sale del suelo bajo el disco en horizontal hacia la otra torre / ejecutor: global / forzar: /function dke:force/obsidian_disk
# Ultimate v202: corte de la torre (600 ticks = 30 s): chispas y sonido de sierra en el punto de contacto; con linea ($ln 1) la dibuja y mira si un jugador la cruza (osl/ln, desde t20); al acabar sin cruce desaparece / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] facing entity @e[type=minecraft:marker,tag=dke.osl.ax,limit=1] feet rotated ~ 0 positioned ^ ^ ^4.85 run function dke:osl/cut_fx
scoreboard players operation $m dke.osl = $t dke.osl
scoreboard players operation $m dke.osl %= $2 dke.osl
execute if score $ln dke.osl matches 1 if score $m dke.osl matches 0 at @e[type=minecraft:marker,tag=dke.osl.c,limit=1] positioned ~ ~-1 ~ facing entity @e[type=minecraft:marker,tag=dke.osl.ax2,limit=1] feet rotated ~ 0 run function dke:osl/ln_go
execute if score $ph dke.osl matches 3 if score $t dke.osl matches 600.. run function dke:osl/vanish
