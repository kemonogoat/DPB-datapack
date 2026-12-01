# Ultimate v172: cada tick: marcadores siguen al warden/wither de la raid; si el jefe ya no esta sale su reliquia (bs_relic); reliquias suben (bs_rtick); warden enfadado cada segundo; curacion del sonic boom / ejecutor: servidor (raid/tick) / forzar: automatico
execute as @e[type=minecraft:marker,tag=dke.rbmw] unless entity @e[type=minecraft:warden,tag=dke.rbw,limit=1] at @s run function dke:raid/bs_relic {it:"minecraft:echo_shard",c:4235519,s:3.5,k:"w"}
execute as @e[type=minecraft:marker,tag=dke.rbmt] unless entity @e[type=minecraft:wither,tag=dke.rbt,limit=1] at @s run function dke:raid/bs_relic {it:"minecraft:nether_star",c:16777215,s:4,k:"t"}
execute as @e[type=minecraft:warden,tag=dke.rbw] at @s run tp @e[type=minecraft:marker,tag=dke.rbmw] ~ ~ ~
execute as @e[type=minecraft:wither,tag=dke.rbt] at @s run tp @e[type=minecraft:marker,tag=dke.rbmt] ~ ~ ~
execute as @e[type=minecraft:item_display,tag=dke.rbr] at @s run function dke:raid/bs_rtick
execute if score 20tick trueEnding_clock matches 1 as @e[type=minecraft:warden,tag=dke.rbw,tag=!dke.rbf] at @s run function dke:raid/bw_anger
execute if entity @e[type=minecraft:warden,tag=dke.rbw,tag=!dke.rbf,limit=1] run scoreboard players set @a dke.dmt 0
execute as @a[scores={dke.sbh=1..}] run function dke:raid/bw_heal
