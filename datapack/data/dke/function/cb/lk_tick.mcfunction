# linea de aviso (cada tick mientras exista el bloqueo): del blaze hacia el punto bloqueado y mas alla (120 bloques)
# Ultimate v220: $lkc 3 = bloqueo del ataque FIRE: linea con el mod (cbf/lk_vfx), sin particulas
execute if score $lkc dke.cb matches 3 run return run function dke:cbf/lk_vfx
scoreboard players set $lkn dke.cb 0
scoreboard players operation $lkv dke.cb = $lkc dke.cb
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned ~ ~1.2 ~ facing entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] feet run function dke:cb/lk_line
