# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# v28: igual que true_ending:boss/laser/hit_entity pero sin particulas (solo sonido y dano). Ejecutor: entidad alcanzada
playsound minecraft:entity.blaze.death hostile @a[distance=..64] ~ ~ ~ 1.4 .6
playsound minecraft:item.trident.thunder hostile @a[distance=..64] ~ ~ ~ 1.4 2
damage @s 24 true_ending:mob_attack_pierce_shield by @e[sort=nearest,limit=1,type=ender_dragon]
