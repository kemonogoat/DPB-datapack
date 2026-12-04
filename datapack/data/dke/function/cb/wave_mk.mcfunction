# ejecutor: Chimera. Crea la onda en la posicion del objetivo; empieza cuando la linea de fangs (1,5 bloques/tick) llega
kill @e[type=minecraft:marker,tag=dke.cb.wvn]
execute as @a[gamemode=!spectator] if score @s dke.pid = $tp dke.cb at @s run summon minecraft:marker ~ ~ ~ {Tags:["dke.cb.wv","dke.cb.wvn"]}
execute unless entity @e[type=minecraft:marker,tag=dke.cb.wvn,limit=1] run return 0
execute store result score $bx dke.cb run data get entity @s Pos[0] 1
execute store result score $bz dke.cb run data get entity @s Pos[2] 1
execute store result score $wx dke.cb run data get entity @e[type=minecraft:marker,tag=dke.cb.wvn,limit=1] Pos[0] 1
execute store result score $wz dke.cb run data get entity @e[type=minecraft:marker,tag=dke.cb.wvn,limit=1] Pos[2] 1
scoreboard players operation $dx dke.cb = $wx dke.cb
scoreboard players operation $dx dke.cb -= $bx dke.cb
scoreboard players operation $dz dke.cb = $wz dke.cb
scoreboard players operation $dz dke.cb -= $bz dke.cb
scoreboard players operation $q dke.cb = $dx dke.cb
scoreboard players operation $q dke.cb *= $dx dke.cb
scoreboard players operation $q2 dke.cb = $dz dke.cb
scoreboard players operation $q2 dke.cb *= $dz dke.cb
scoreboard players operation $q dke.cb += $q2 dke.cb
execute if score $dx dke.cb matches ..-1 run scoreboard players operation $dx dke.cb *= $m1 dke.cb
execute if score $dz dke.cb matches ..-1 run scoreboard players operation $dz dke.cb *= $m1 dke.cb
scoreboard players operation $sg dke.cb = $dx dke.cb
scoreboard players operation $sg dke.cb += $dz dke.cb
scoreboard players add $sg dke.cb 1
function dke:cb/sqrt
scoreboard players operation $sr dke.cb *= $c2 dke.cb
scoreboard players operation $sr dke.cb /= $c3 dke.cb
scoreboard players operation $sr dke.cb *= $m1 dke.cb
scoreboard players operation @e[type=minecraft:marker,tag=dke.cb.wvn] dke.cbw = $sr dke.cb
tag @e[type=minecraft:marker,tag=dke.cb.wvn] remove dke.cb.wvn
