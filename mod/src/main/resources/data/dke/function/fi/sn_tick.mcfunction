# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# DPB mod 1.0.28: tick del nucleo de la supernova: solo sonidos (la imagen la dibuja el mod, lines nova). Vive 46 ticks. Ejecutor: marcador dke.snk. Forzar: /dpb attack furious_fission
scoreboard players add @s dke.fi 1
execute if score @s dke.fi matches 47.. run return run kill @s
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 4 run playsound minecraft:block.beacon.deactivate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.5
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 8 run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.5
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 16 run playsound minecraft:entity.firework_rocket.large_blast hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
