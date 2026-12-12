# ejecutor: blaze 11, t=0. Aviso WARNING en la hotbar + sonido de alerta propio
title @a[predicate=dke:dragon_lair] times 5 60 10
title @a[predicate=dke:dragon_lair] actionbar {"text":"WARNING","color":"red","bold":true}
execute as @a[predicate=dke:dragon_lair] at @s run playsound dke:cr.warning master @s ~ ~ ~ 1 1
playsound minecraft:entity.blaze.ambient hostile @a[distance=..80] ~ ~ ~ 2 0.6
