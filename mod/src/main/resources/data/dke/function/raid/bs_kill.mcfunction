# DPB mod 1.0.42: tambien quita el marcador del punto de caida del orbe (dke.rbland) / ejecutor: servidor / forzar: function dke:raid/bs_kill
# Ultimate v172: quita el warden/wither de la raid sin reliquia ni botin (raid/stop, wave_skip) / ejecutor: servidor / forzar: function dke:raid/bs_kill
kill @e[type=minecraft:marker,tag=dke.rbm]
kill @e[type=minecraft:marker,tag=dke.rbland]
execute as @e[tag=dke.rboss] run data merge entity @s {DeathLootTable:"minecraft:empty"}
execute as @e[tag=dke.rboss] at @s run tp @s ~ -400 ~
kill @e[tag=dke.rboss]
