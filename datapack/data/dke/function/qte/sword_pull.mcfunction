# Ultimate v139: efecto de sacar la espada y borrado. Ejecutor: espada dke.qs.l. Forzar: /function dke:qte/sword_ok
playsound minecraft:item.trident.return player @a[distance=..32] ~ ~ ~ 1.2 1.2
playsound minecraft:block.stone.break player @a[distance=..32] ~ ~ ~ 1 0.8
playsound minecraft:entity.player.levelup player @a[distance=..32] ~ ~ ~ 0.6 1.6
particle minecraft:block{block_state:"minecraft:end_stone"} ~ ~-0.4 ~ 0.4 0.1 0.4 0.2 30 force
particle minecraft:end_rod ~ ~0.5 ~ 0.2 0.8 0.2 0.05 25 force
particle minecraft:enchanted_hit ~ ~0.5 ~ 0.3 0.8 0.3 0.3 30 force
function dke:qte/clear
