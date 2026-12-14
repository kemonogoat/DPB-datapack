# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
# DPB mod 1.0.30: sonido del laser al barrer el suelo (ejecutor: cabeza del laser, en el suelo; cada 2 ticks desde ds/ph4): impacto
# propio (dke:fx.laser.hit: chisporroteo + golpe seco + chasquido) con tono que varia, un zumbido grave y cada segundo un trueno
# lejano. Antes: extinguish + guardian + trident thunder + sonic boom. Forzar: /function dke:force/deathstrike
execute store result score #lzp dke.ds run random value 0..3
execute if score #lzp dke.ds matches 0 run playsound dke:fx.laser.hit hostile @a[distance=..64] ~ ~ ~ 1.6 0.8
execute if score #lzp dke.ds matches 1 run playsound dke:fx.laser.hit hostile @a[distance=..64] ~ ~ ~ 1.6 0.95
execute if score #lzp dke.ds matches 2 run playsound dke:fx.laser.hit hostile @a[distance=..64] ~ ~ ~ 1.6 1.1
execute if score #lzp dke.ds matches 3 run playsound dke:fx.laser.hit hostile @a[distance=..64] ~ ~ ~ 1.6 0.7
scoreboard players operation #lz dke.ds = $pf dke.ds
scoreboard players set #lz20 dke.ds 20
scoreboard players operation #lz dke.ds %= #lz20 dke.ds
execute if score #lz dke.ds matches 0..1 run playsound minecraft:item.trident.thunder hostile @a[distance=..96] ~ ~ ~ 1.2 0.5
execute if score #lz dke.ds matches 10..11 run playsound minecraft:block.respawn_anchor.deplete hostile @a[distance=..64] ~ ~ ~ 1.2 0.5
