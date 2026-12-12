# DPB mod 1.0.28: se salta la invocacion (dos clics, CineSkip, o golpe al ojo, si/hit_chk): sin particulas vanilla; quita los proyectiles del ojo, para la musica de la invocacion, acaba como al final (si/finish: dragon, cristales, Set of Fools) y devuelve la camara; el cliente apaga los VFX de la invocacion al recibir el salto. Ejecutor: servidor. Forzar: function dke:si/skip
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run kill @e[type=#dke:projectile,distance=..4]
stopsound @a music dke:music.si_p1
stopsound @a music dke:music.si_p2
function dke:si/finish
dpbvfx cinestop @a
