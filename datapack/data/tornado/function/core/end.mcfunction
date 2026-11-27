# tornado:core/end   (as core, at core)
# Al desaparecer el nucleo, los asientos sueltan a sus jugadores (seat/tick)
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 2.1 0.7
particle minecraft:poof ~ ~1 ~ 1 1 1 0.1 20 force
kill @s
