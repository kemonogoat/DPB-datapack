# Como el cristal, en su posicion: dispara un ojo de ender (teledirigido por DKE) al jugador mas cercano a 90 bloques; si no hay jugador no dispara.
execute if entity @a[gamemode=!spectator,predicate=dke:dragon_lair,distance=..90,limit=1] run playsound minecraft:item.crossbow.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
execute facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair,distance=..90] feet positioned ^ ^ ^4 run function dke:crystals/launcher/fire
