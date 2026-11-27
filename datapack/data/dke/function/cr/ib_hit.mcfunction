# ejecutor: proyectil, posicionado 0,9 bajo el (como el rayo). Dano de hielo (4 + hambre III + cristal) y desaparece
scoreboard players set $cv dke.cr 1
execute as @a[gamemode=!spectator,distance=..0.9,limit=1,sort=nearest] run function dke:cr/hit_ray
kill @s
