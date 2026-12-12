# DPB mod 1.0.8: sonido del laser mientras barre (ejecutor: cabeza del laser, en el suelo; cada 2 ticks desde ds/ph4): quemadura
# que chisporrotea, zumbido grave, golpes de trueno y un rugido de rayo cada segundo. Forzar: /function dke:force/deathstrike
playsound minecraft:block.fire.extinguish hostile @a[distance=..48] ~ ~ ~ 1.4 0.5
execute if score $pf dke.ds matches 0.. if predicate dke:chance40 run playsound minecraft:entity.guardian.attack hostile @a[distance=..64] ~ ~ ~ 1.6 0.5
scoreboard players operation #lz dke.ds = $pf dke.ds
scoreboard players set #lz20 dke.ds 20
scoreboard players operation #lz dke.ds %= #lz20 dke.ds
execute if score #lz dke.ds matches 0..1 run playsound minecraft:item.trident.thunder hostile @a[distance=..96] ~ ~ ~ 1.8 0.6
execute if score #lz dke.ds matches 0..1 run playsound minecraft:entity.warden.sonic_boom hostile @a[distance=..96] ~ ~ ~ 1.2 1.4
execute if score #lz dke.ds matches 10..11 run playsound minecraft:block.respawn_anchor.deplete hostile @a[distance=..64] ~ ~ ~ 1.6 0.6
