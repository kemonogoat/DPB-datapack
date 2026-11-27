# tornado:player/impact   (as player, at player) Aterrizaje tras el lanzamiento: efecto de impacto (el dano de caida es el vanilla)
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 2.1 0.6
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 1.4 0.8
particle minecraft:gust_emitter_large ~ ~0.2 ~ 0 0 0 0 1 force
particle minecraft:large_smoke ~ ~0.2 ~ 1.2 0.1 1.2 0.05 12 force
particle minecraft:block{block_state:{Name:"minecraft:gravel"}} ~ ~0.1 ~ 1 0.2 1 0.4 20 force
particle minecraft:witch ~ ~0.5 ~ 0.8 0.3 0.8 0.1 3 force
particle minecraft:end_rod ~ ~0.3 ~ 0.6 0.2 0.6 0.1 3 force
function tornado:player/land
