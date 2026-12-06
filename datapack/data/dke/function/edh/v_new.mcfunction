# Ultimate v216: FURIOUS EYE DASH: mini volcan (bloques y cargas de FURIOUS DRILL: fdr/vol_l0..l3, fdr/vol_shot) en el punto del choque / ejecutor: rueda, en el suelo / forzar: /function dke:force/furious_eye_dash
summon minecraft:marker ~ ~ ~ {Tags:["dke.edh.v","dke.edh.vn"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.edh.vn] dke.sdi 0
tag @e[type=minecraft:marker,tag=dke.edh.vn] remove dke.edh.vn
playsound dke:fx.earthquake hostile @a[distance=..96] ~ ~ ~ 1 0.8
playsound minecraft:entity.generic.explode hostile @a[distance=..96] ~ ~ ~ 2 0.6
