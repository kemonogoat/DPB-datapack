# Ultimate v194: macro p,n: dibuja la figura si/fig/<p><n> en el huevo con orientacion FIJA mirando al este (hacia la llegada al End, x+), ya no gira hacia cada jugador; solo la ve el jugador que la ejecuta / ejecutor: jugador / forzar: automatico (si/draw)
$execute at @e[type=minecraft:block_display,tag=dke.si.e,limit=1] rotated -90 0 run function dke:si/fig/$(p)$(n)
