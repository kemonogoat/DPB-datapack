# Ultimate v220: nuevo destino: punto al azar de la isla; si no hay, el suelo bajo Chimera / ejecutor: global / forzar: /function dke:force/chimera_fire
kill @e[type=minecraft:marker,tag=dke.cbf.pt]
scoreboard players set $pn dke.cbf 0
function dke:cbf/pt_pick
execute unless entity @e[type=minecraft:marker,tag=dke.cbf.pt,limit=1] as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.cbf.e","dke.cbf.pt"]}
function dke:cbf/gnd
