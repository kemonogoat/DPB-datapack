# Ultimate v188 (huevo = block_display): alguien golpeo o disparo al ojo: se salta la animacion y empieza la raid / ejecutor: servidor (si/hit_chk) / forzar: function dke:si/skip
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run kill @e[type=#dke:projectile,distance=..4]
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:explosion_emitter ~ ~ ~ 2 2 2 0 4 force
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:end_rod ~ ~ ~ 0 0 0 0.6 120 force
stopsound @a music dke:music.si_p1
stopsound @a music dke:music.si_p2
function dke:si/finish
# DPB mod 1.0.2: la camara cinematografica vuelve ya a cada jugador / forzar: function dke:si/skip
dpbvfx cinestop @a
