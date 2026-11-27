# ejecutor: blaze 11, 20 golpes: derrotado, no se activa Chimera
playsound minecraft:entity.blaze.death hostile @a[distance=..100] ~ ~ ~ 3 0.8
playsound minecraft:entity.player.levelup master @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1
particle minecraft:explosion_emitter ~ ~0.9 ~ 0 0 0 0 1 force
particle minecraft:flame ~ ~0.9 ~ 0.6 0.8 0.6 0.2 60 force
scoreboard players set $st dke.cb 0
scoreboard players set $crcd dke.cr 100
title @a[predicate=dke:dragon_lair] actionbar {"text":"BLAZE HYPERCHARGE DEFEATED","color":"green","bold":true}
kill @s
