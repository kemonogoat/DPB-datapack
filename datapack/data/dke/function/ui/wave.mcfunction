# Ultimate v127: onda expansiva rosa: cada tick crece 2 bloques (radio 2..16): anillo rosa a la altura de la X, otro mas claro en el suelo y polvo levantado. Ejecutor: marcador dke.ui.wave (p2/tick). Forzar: /function dke:force/ugly_impact
scoreboard players add @s dke.ui 1
execute if score @s dke.ui matches 1 positioned ~ ~3.9 ~ run function dke:vfx/ar_2 {c:"[1.0,0.55,0.85]",s:2.25}
execute if score @s dke.ui matches 1 run function dke:vfx/gr_2 {c:"[1.0,0.78,0.93]",s:1.95}
execute if score @s dke.ui matches 2 positioned ~ ~3.9 ~ run function dke:vfx/ar_4 {c:"[1.0,0.55,0.85]",s:2.1}
execute if score @s dke.ui matches 2 run function dke:vfx/gr_4 {c:"[1.0,0.78,0.93]",s:1.8}
execute if score @s dke.ui matches 3 positioned ~ ~3.9 ~ run function dke:vfx/ar_6 {c:"[1.0,0.55,0.85]",s:1.95}
execute if score @s dke.ui matches 3 run function dke:vfx/gr_6 {c:"[1.0,0.78,0.93]",s:1.65}
execute if score @s dke.ui matches 4 positioned ~ ~3.9 ~ run function dke:vfx/ar_8 {c:"[1.0,0.55,0.85]",s:1.8}
execute if score @s dke.ui matches 4 run function dke:vfx/gr_8 {c:"[1.0,0.78,0.93]",s:1.5}
execute if score @s dke.ui matches 5 positioned ~ ~3.9 ~ run function dke:vfx/ar_10 {c:"[1.0,0.55,0.85]",s:1.65}
execute if score @s dke.ui matches 5 run function dke:vfx/gr_10 {c:"[1.0,0.78,0.93]",s:1.35}
execute if score @s dke.ui matches 6 positioned ~ ~3.9 ~ run function dke:vfx/ar_12 {c:"[1.0,0.55,0.85]",s:1.5}
execute if score @s dke.ui matches 6 run function dke:vfx/gr_12 {c:"[1.0,0.78,0.93]",s:1.2}
execute if score @s dke.ui matches 7 positioned ~ ~3.9 ~ run function dke:vfx/ar_14 {c:"[1.0,0.55,0.85]",s:1.35}
execute if score @s dke.ui matches 7 run function dke:vfx/gr_14 {c:"[1.0,0.78,0.93]",s:1.05}
execute if score @s dke.ui matches 8 positioned ~ ~3.9 ~ run function dke:vfx/ar_16 {c:"[1.0,0.55,0.85]",s:1.2}
execute if score @s dke.ui matches 8 run function dke:vfx/gr_16 {c:"[1.0,0.78,0.93]",s:0.9}
execute if score @s dke.ui matches 1 run particle minecraft:cherry_leaves ~ ~0.5 ~ 4 0.3 4 0 60 force @a[distance=..96]
execute if score @s dke.ui matches 1 run particle minecraft:block{block_state:"minecraft:end_stone"} ~ ~0.3 ~ 5 0.2 5 0 60 force @a[distance=..96]
execute if score @s dke.ui matches 1 run playsound minecraft:entity.warden.sonic_boom hostile @a[distance=..64] ~ ~ ~ 1 1.6
execute if score @s dke.ui matches 8.. run kill @s
