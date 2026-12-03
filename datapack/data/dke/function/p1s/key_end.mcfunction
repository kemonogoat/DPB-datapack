# Ultimate v192: las llaves llegan juntas al ojo y desaparecen con particulas / ejecutor: servidor (s3 tick 170) / forzar: automatico
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run particle minecraft:item{item:{id:"minecraft:trial_key",count:1}} ~ ~ ~ 0.3 0.3 0.3 0.2 30 force @a[distance=..200]
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run particle minecraft:item{item:{id:"minecraft:ominous_trial_key",count:1}} ~ ~ ~ 0.3 0.3 0.3 0.2 30 force @a[distance=..200]
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run particle minecraft:dust{color:[1.0,0.55,0.15],scale:2.0} ~ ~ ~ 1 1 1 0 25 force @a[distance=..200]
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run particle minecraft:dust{color:[0.35,0.8,1.0],scale:2.0} ~ ~ ~ 1 1 1 0 25 force @a[distance=..200]
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run particle minecraft:reverse_portal ~ ~ ~ 0.5 0.5 0.5 1 80 force @a[distance=..200]
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run playsound minecraft:block.vault.insert_item hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7 0.5
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run playsound minecraft:block.vault.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.8 0.5
kill @e[type=minecraft:item_display,tag=dke.cpk]
