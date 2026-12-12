# objetivo de Chimera: 1 jugador de la isla, cambia cada minuto; si muere o sale de la isla, cambia al instante. $tp = dke.pid
execute as @a[predicate=dke:dragon_lair] unless score @s dke.pid matches 0.. run function dke:cr/idnew
tag @a remove dke.cb.tgt
execute as @a[predicate=dke:dragon_lair,gamemode=!spectator] if score @s dke.pid = $tp dke.cb run tag @s add dke.cb.tgt
execute store success score $tv dke.cb if entity @a[tag=dke.cb.tgt]
scoreboard players add $tpt dke.cb 1
execute if score $tv dke.cb matches 0 run scoreboard players set $tpt dke.cb 1200
execute if score $tpt dke.cb matches 1200.. run function dke:cb/tgt_new
