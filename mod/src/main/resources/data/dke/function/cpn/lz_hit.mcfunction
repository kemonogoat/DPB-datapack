# DPB mod 1.0.51: dano en el choque del laser 11 sin fuego ni aliento (el rastro de lava morada lo dibuja el mod) / ejecutor: marcador dke.cpnlr, sobre el choque / forzar: /dpb attack cp/a23
execute positioned ~ ~-1 ~ as @e[distance=..3,type=!#true_ending:misc,type=!ender_dragon] at @s run function dke:ds/hit_e
execute if score pearlbreaking trueEnding_settings matches 1 positioned ~ ~ ~ as @e[distance=..5,type=item,nbt={Item:{id:"minecraft:ender_pearl"}}] at @s run function true_ending:other/shatter_ender_pearl
