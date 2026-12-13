# v214: aleteo del dragon repuesto en Chaos Prison y Ender Dragon Prime (el dragon va Silent para quitar el rugido ambiente, y Silent tambien quita el aleteo del cliente). ~1 aleteo cada 20 ticks con tono aleatorio, volumen 5 como el vanilla.
execute if predicate dke:chance_flap run playsound minecraft:entity.ender_dragon.flap hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.85
execute if predicate dke:chance_flap run playsound minecraft:entity.ender_dragon.flap hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 1.0
