# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
tp @s ^ ^ ^0.8
tag @s remove dke.omt.f
tag @s add dke.omt.st
execute if entity @s[tag=dke.omt.g] run playsound minecraft:item.trident.hit_ground hostile @a[distance=..64] ~ ~ ~ 2.1 1
# azules: sonido de impacto local (volumen 1 = se oye a ~16 bloques)
execute unless entity @s[tag=dke.omt.g] run playsound minecraft:item.trident.hit_ground hostile @a[distance=..20] ~ ~ ~ 0.7 1
execute if score $cs dke.omt matches 0 run particle minecraft:poof ~ ~ ~ 0.3 0.3 0.3 0.05 10 force @a[distance=..64]
function dke:omt/draw
# Ultimate v121: impacto electrico. Forzar: /function dke:force/omnitrident (o corona_shotgun)
execute if score $cs dke.omt matches 0 if entity @s[tag=dke.omt.g] run function dke:vfx/burst {r:2,c:"[0.333,0.835,1.0]"}
execute if score $cs dke.omt matches 0 if entity @s[tag=dke.omt.g] run particle minecraft:electric_spark ~ ~0.5 ~ 0.8 0.5 0.8 0.4 25 force @a[distance=..160]
execute if score $cs dke.omt matches 0 unless entity @s[tag=dke.omt.g] run particle minecraft:electric_spark ~ ~0.3 ~ 0.3 0.3 0.3 0.2 6 force @a[distance=..160]
# DPB mod 1.0.33: CORONA SHOTGUN: al clavarse, quita la estela e impacto electrico de lineas (lines zap, oro y azul) en vez de humo y chispas. Ejecutor: tridente que se clava. Forzar: /dpb attack corona_shotgun
execute if score $cs dke.omt matches 1 run dpbvfx untrail @s
execute if score $cs dke.omt matches 1 run dpbvfx lines zap ~ ~0.3 ~ 0.9 0 FFC23D 12
