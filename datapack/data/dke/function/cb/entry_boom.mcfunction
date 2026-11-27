# explosion visual en el centro (sin dano al dragon ni al blaze) y aparece Chimera Blaze, que cae despacio
scoreboard players set $ph dke.cb 1
kill @e[type=minecraft:item_display,tag=dke.cb.ep]
particle minecraft:explosion_emitter 0 92 0 0 0 0 0 1 force
particle minecraft:flash 0 92 0 0 0 0 0 1 force
particle minecraft:end_rod 0 92 0 4 4 4 0.3 80 force
particle minecraft:flame 0 92 0 3 3 3 0.2 80 force
playsound minecraft:entity.generic.explode hostile @a 0 92 0 6 0.8
playsound minecraft:entity.ender_dragon.growl hostile @a 0 92 0 6 0.7
function dke:cb/boss_mk
