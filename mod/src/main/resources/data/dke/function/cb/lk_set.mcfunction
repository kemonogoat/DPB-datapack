# ejecutor: Chimera. Marca al jugador objetivo (marcador dke.cb.lk en el centro de su cuerpo). Se llama cada tick durante 0,9 s (18 ticks, el blaze lo sigue) y se deja de llamar 0,1 s (2 ticks de espera) antes del disparo, igual que el fire blaze y el ice breeze. Mientras exista se dibuja la linea de aviso (cb/lk_tick)
scoreboard players operation $t dke.cr = @s dke.crp
kill @e[type=minecraft:marker,tag=dke.cb.lk]
kill @e[type=minecraft:marker,tag=dke.cr.t]
execute as @a[gamemode=!spectator] if score @s dke.pid = $t dke.cr at @s run function dke:cr/body
tag @e[type=minecraft:marker,tag=dke.cr.t] add dke.cb.lk
tag @e[type=minecraft:marker,tag=dke.cb.lk] remove dke.cr.t
