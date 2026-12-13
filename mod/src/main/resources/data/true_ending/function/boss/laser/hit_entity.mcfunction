# DPB mod 1.0.52: estallido rojo como el laser 14 / ejecutor: la entidad golpeada / forzar: /dpb attack cp/a4
# DPB mod 1.0.28: golpe del laser de TRU.E a una entidad: estallido de lineas del mod (antes particulas vanilla), sonidos y dano 24. Ejecutor: la entidad golpeada. Forzar: el laser de la Chaos Prison
# DPB mod 1.0.57: sin el estallido viejo (lines blast); el choque lo dibuja vfx.client.TeLaser / ejecutor: entidad alcanzada / forzar: /dpb attack cp/a7
playsound minecraft:entity.blaze.death hostile @a[distance=..64] ~ ~ ~ 1.4 .6
playsound minecraft:item.trident.thunder hostile @a[distance=..64] ~ ~ ~ 1.4 2

damage @s 24 true_ending:mob_attack_pierce_shield by @e[sort=nearest,limit=1,type=ender_dragon]