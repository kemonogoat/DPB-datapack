# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v192: las llaves llegan juntas al ojo y desaparecen con particulas / ejecutor: servidor (s3 tick 170) / forzar: automatico
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run dpbvfx shape shard 1 0 8A8A8A 0,0,0,0.3,0.3,0.3,0.2,30
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run dpbvfx shape glow 2.0 0 [1.0,0.55,0.15] 0,0,0,1,1,1,0,25
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run dpbvfx shape glow 2.0 0 [0.35,0.8,1.0] 0,0,0,1,1,1,0,25
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run dpbvfx shape portal 1 0 C060FF 0,0,0,0.5,0.5,0.5,1,80
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run playsound minecraft:block.vault.insert_item hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7 0.5
execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run playsound minecraft:block.vault.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.8 0.5
kill @e[type=minecraft:item_display,tag=dke.cpk]
