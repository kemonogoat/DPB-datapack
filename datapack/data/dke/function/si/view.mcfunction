# Ultimate v188 (huevo = block_display): macro p,n: dibuja la figura si/fig/<p><n> en el ojo mirando al jugador (solo la ve el) / ejecutor: jugador / forzar: automatico (si/draw)
$execute at @e[type=minecraft:block_display,tag=dke.si.e,limit=1] facing entity @s eyes run function dke:si/fig/$(p)$(n)
