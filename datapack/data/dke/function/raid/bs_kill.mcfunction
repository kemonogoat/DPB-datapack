# Ultimate v172: quita el warden/wither de la raid sin reliquia ni botin (raid/stop, wave_skip) / ejecutor: servidor / forzar: function dke:raid/bs_kill
kill @e[type=minecraft:marker,tag=dke.rbm]
execute as @e[tag=dke.rboss] run data merge entity @s {DeathLootTable:"minecraft:empty"}
execute as @e[tag=dke.rboss] at @s run tp @s ~ -400 ~
kill @e[tag=dke.rboss]
