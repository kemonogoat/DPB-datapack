# v206: dragon SILENCIADO en Chaos Prison (fase 1): Silent + corta sus sonidos (tambien los de los playsound de TRU.E)
data modify entity @s Silent set value 1b
stopsound @a * minecraft:entity.ender_dragon.growl
stopsound @a * minecraft:entity.ender_dragon.ambient
stopsound @a * minecraft:entity.ender_dragon.hurt
stopsound @a * minecraft:entity.ender_dragon.shoot
