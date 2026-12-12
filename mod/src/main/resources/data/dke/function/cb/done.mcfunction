# fin de un movimiento: limpia marcadores y vuelve a elegir
scoreboard players set $mv dke.cb 0
scoreboard players set $ob dke.cb 0
scoreboard players set $m8 dke.cb 0
kill @e[type=minecraft:marker,tag=dke.cb.p1]
kill @e[type=minecraft:marker,tag=dke.cb.p2]
kill @e[type=minecraft:marker,tag=dke.cb.tgt]
kill @e[type=minecraft:marker,tag=dke.cb.ia]
kill @e[type=minecraft:marker,tag=dke.cb.ib]
kill @e[type=minecraft:marker,tag=dke.cb.piv2]
kill @e[type=minecraft:marker,tag=dke.cb.sa]
kill @e[type=minecraft:marker,tag=dke.cb.sb]
data modify entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] Glowing set value 0b
team leave @e[type=minecraft:blaze,tag=dke.cb.boss]
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.sh] dke.cba 0
scoreboard players set $hs dke.cb 6
kill @e[type=minecraft:marker,tag=dke.cb.ic]
kill @e[type=minecraft:marker,tag=dke.cb.tpc]
