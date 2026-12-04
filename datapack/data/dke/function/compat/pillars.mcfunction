# Como el dragon real, cada segundo: los cristales (pilares) disparan ojos de ender (proyectil de DKE) al jugador.
# Fase 1: ~5% por cristal y segundo. Fases 2-3: ~2% (solo los cristales que aparezcan). Fase 4: calma.
execute unless entity @a[gamemode=!spectator,predicate=dke:dragon_lair,limit=1] run return 0
execute unless score $p2off dke.compat matches 1 if score @s dke.phase matches 2..3 as @e[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] if predicate dke:chance/02 at @s run function dke:compat/pillar_fire
