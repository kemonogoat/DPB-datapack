# Ultimate v220: empieza FIRE: rafaga ocupada (dke.cba 1, cbv 20 = cb/bu no hace nada), glow de fuego; baja al suelo de debajo (o a un punto de la isla) hasta medio cuerpo / ejecutor: Chimera / forzar: /function dke:force/chimera_fire
scoreboard players set @s dke.cba 1
scoreboard players set @s dke.cbv 20
data modify entity @s Glowing set value 1b
team join dke_cr_fire @s
scoreboard players set $ph dke.cbf 1
scoreboard players set $t dke.cbf 0
scoreboard players set $r dke.cbf 1
kill @e[type=minecraft:marker,tag=dke.cbf.pt]
execute positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.cbf.e","dke.cbf.pt"]}
function dke:cbf/pt_ok
execute if entity @e[type=minecraft:marker,tag=dke.cbf.pt,limit=1] run function dke:cbf/gnd
execute unless entity @e[type=minecraft:marker,tag=dke.cbf.pt,limit=1] run function dke:cbf/pt_new
scoreboard players set $off dke.cbf -54
data modify storage dke:cbf p.s set value 0.9d
function dke:cbf/go
playsound minecraft:entity.blaze.ambient hostile @a[distance=..96] ~ ~ ~ 3 0.5
