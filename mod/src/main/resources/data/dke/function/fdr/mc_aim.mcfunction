# DPB mod 1.0.69: parte de FURIOUS DRILL (Prime)
# Ultimate v206: al salir del volcan la carga elige un jugador al azar del nido, marca el suelo (dke.lng.mk) y calcula su parabola: subida al azar 0.9-1.1 por tick, ticks de vuelo hasta la altura del objetivo (fdr/mc_sim) y velocidad horizontal para caer alli; sin jugador cae cerca del volcan / ejecutor: item_display dke.fdr.mc / forzar: /function dke:force/furious_drill
execute store result score @s dke.fmx run data get entity @s Pos[0] 100
execute store result score @s dke.fmy run dpbhook dget y 100
execute store result score @s dke.fmz run data get entity @s Pos[2] 100
tag @a[gamemode=!spectator,predicate=dke:dragon_lair,sort=random,limit=1] add dke.fdr.tg
execute at @a[tag=dke.fdr.tg,limit=1] positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.fdr.tp"]}
execute unless entity @e[type=minecraft:marker,tag=dke.fdr.tp,limit=1] rotated ~ 0 positioned ^ ^ ^6 positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.fdr.tp"]}
execute at @e[type=minecraft:marker,tag=dke.fdr.tp,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.lng","dke.lng.mk"]}
tag @a remove dke.fdr.tg
execute store result score $tx dke.sd run data get entity @e[type=minecraft:marker,tag=dke.fdr.tp,limit=1] Pos[0] 100
execute store result score $ty dke.sd run data get entity @e[type=minecraft:marker,tag=dke.fdr.tp,limit=1] Pos[1] 100
execute store result score $tz dke.sd run data get entity @e[type=minecraft:marker,tag=dke.fdr.tp,limit=1] Pos[2] 100
kill @e[type=minecraft:marker,tag=dke.fdr.tp]
execute store result score @s dke.fmvy run random value 90..110
scoreboard players operation $sy dke.sd = @s dke.fmy
scoreboard players operation $sv dke.sd = @s dke.fmvy
scoreboard players set $sn dke.sd 0
function dke:fdr/mc_sim
scoreboard players operation $tx dke.sd -= @s dke.fmx
scoreboard players operation $tx dke.sd /= $sn dke.sd
scoreboard players operation @s dke.fmvx = $tx dke.sd
scoreboard players operation $tz dke.sd -= @s dke.fmz
scoreboard players operation $tz dke.sd /= $sn dke.sd
scoreboard players operation @s dke.fmvz = $tz dke.sd
playsound minecraft:entity.ghast.shoot hostile @a[distance=..96] ~ ~ ~ 2 0.6
