# Como el marcador dke.eggm (centro del huevo). v308: cae 0,0925 bloques/tick (~117 ticks = lo que dura glow_soul) con el huevo creciendo (primer 2 s) y particulas envolventes; rayos de luz (end_rod) que giran. Al tocar la bedrock coloca el huevo.
scoreboard players add @s dke.f1b 1
execute if score @s dke.f1b matches 2 run function dke:compat/egg_grow
tp @s ~ ~-0.0925 ~ ~41 ~
execute positioned ~-0.5 ~-0.5 ~-0.5 run tp @e[type=minecraft:block_display,tag=dke.egg,distance=..2,limit=1] ~ ~ ~
# DPB mod 1.0.44: sin particulas vanilla ni rayos end_rod: orbe 17 de "orb recurso" en morado alrededor del huevo que cae (dpbvfx orb ring) / ejecutor: marcador dke.eggm / forzar: /dpb skip chaos
dpbvfx orb seqfall ring ~ ~ ~ b04cff 1.2 4 1
execute if block ~ ~-0.7 ~ minecraft:bedrock run function dke:compat/egg_land
execute unless entity @e[type=minecraft:block_display,tag=dke.egg,distance=..2,limit=1] run kill @s
