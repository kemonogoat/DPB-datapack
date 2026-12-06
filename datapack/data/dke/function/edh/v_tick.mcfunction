# Ultimate v216: FURIOUS EYE DASH: vida del mini volcan: sube por capas (ticks 1/5/9/13), suelta 3 cargas magicas (ticks 30/55/80) y se desmorona a los 120 (fdr/vol_end) / ejecutor: marcador dke.edh.v / forzar: /function dke:force/furious_eye_dash
scoreboard players add @s dke.sdi 1
execute if score @s dke.sdi matches 1 run function dke:fdr/vol_l0
execute if score @s dke.sdi matches 5 run function dke:fdr/vol_l1
execute if score @s dke.sdi matches 9 run function dke:fdr/vol_l2
execute if score @s dke.sdi matches 13 run function dke:fdr/vol_l3
execute if score @s dke.sdi matches 1..13 run particle minecraft:campfire_cosy_smoke ~ ~1 ~ 1.5 0.5 1.5 0.02 6 force @a[distance=..128]
execute if score @s dke.sdi matches 14.. run particle minecraft:large_smoke ~ ~4.2 ~ 0.3 0.2 0.3 0.04 2 force @a[distance=..128]
execute if score @s dke.sdi matches 14.. run particle minecraft:flame ~ ~4 ~ 0.3 0.1 0.3 0.05 2 force @a[distance=..128]
execute if score @s dke.sdi matches 30 run function dke:fdr/vol_shot
execute if score @s dke.sdi matches 55 run function dke:fdr/vol_shot
execute if score @s dke.sdi matches 80 run function dke:fdr/vol_shot
execute if score @s dke.sdi matches 120.. run function dke:fdr/vol_end
