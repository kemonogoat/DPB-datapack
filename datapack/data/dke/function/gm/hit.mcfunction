damage @s 24 true_ending:mob_attack_pierce_shield
playsound minecraft:item.trident.thunder hostile @a[distance=..64] ~ ~ ~ 1.4 2
execute unless score $hcb dke.hc matches 2..3 run particle end_rod ~ ~1 ~ 0 0 0 0.5 30 force @a[distance=..128]
