# Ultimate v89: dispara flechas Power 2 en vez de cohetes. Ejecutor: pillager de t20. Forzar: /function dke:force/cp/t20
# Ultimate v87: ejecutor = pillager de t20 (ya girado hacia el jugador). Disparo de ballesta multishot: 3 flechas Power 2 (centro y +-10 grados) desde los ojos
playsound minecraft:item.crossbow.shoot hostile @a[distance=..48] ~ ~ ~ 1.5 1
execute at @s rotated as @s anchored eyes positioned ^ ^ ^1.2 run function dke:f1/pil_shot
execute at @s rotated as @s anchored eyes positioned ^ ^ ^1.2 rotated ~-10 ~ run function dke:f1/pil_shot
execute at @s rotated as @s anchored eyes positioned ^ ^ ^1.2 rotated ~10 ~ run function dke:f1/pil_shot
