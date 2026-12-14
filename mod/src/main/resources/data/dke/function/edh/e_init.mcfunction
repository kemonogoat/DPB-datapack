# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v214: el ojo del dragon forma la rueda grande (nivel 1) / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
# Ultimate v212: el ojo se lanza HACIA el jugador mas cercano (tambien en creativo): parabola calculada (edh/e_sim) para caer en el suelo bajo el jugador; sin jugador cae recto / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
# Ultimate v211: EYE DASH: ojo: posicion en centesimas (dke.fmx/fmy/fmz) y pequeno salto inicial / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
execute store result score @s dke.fmx run data get entity @s Pos[0] 100
execute store result score @s dke.fmy run dpbhook dget y 100
execute store result score @s dke.fmz run data get entity @s Pos[2] 100
scoreboard players set @s dke.fmvx 0
scoreboard players set @s dke.fmvz 0
scoreboard players set @s dke.fmvy 20
scoreboard players set @s dke.edh 0
scoreboard players set @s dke.edhl 1
scoreboard players set @s dke.edht 0
execute at @p[gamemode=!spectator] positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["dke.edh.tmp"]}
execute unless entity @e[type=minecraft:marker,tag=dke.edh.tmp,limit=1] run return 0
execute store result score $tx dke.edh run data get entity @e[type=minecraft:marker,tag=dke.edh.tmp,limit=1] Pos[0] 100
execute store result score $ty dke.edh run data get entity @e[type=minecraft:marker,tag=dke.edh.tmp,limit=1] Pos[1] 100
execute store result score $tz dke.edh run data get entity @e[type=minecraft:marker,tag=dke.edh.tmp,limit=1] Pos[2] 100
kill @e[type=minecraft:marker,tag=dke.edh.tmp]
scoreboard players operation $sy dke.edh = @s dke.fmy
scoreboard players set $sv dke.edh 20
scoreboard players set $sn dke.edh 0
function dke:edh/e_sim
scoreboard players operation $tx dke.edh -= @s dke.fmx
scoreboard players operation $tx dke.edh /= $sn dke.edh
scoreboard players operation @s dke.fmvx = $tx dke.edh
scoreboard players operation $tz dke.edh -= @s dke.fmz
scoreboard players operation $tz dke.edh /= $sn dke.edh
scoreboard players operation @s dke.fmvz = $tz dke.edh
