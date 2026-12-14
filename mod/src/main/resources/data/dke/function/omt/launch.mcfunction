# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
tag @s remove dke.omt.h
tag @s add dke.omt.f
scoreboard players set @s dke.omt 0
execute if entity @s[tag=dke.omt.g] run playsound minecraft:item.trident.throw hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.8
execute if entity @s[tag=dke.omt.cs,scores={dke.omc=2}] run function dke:omt/cs_shot_snd
