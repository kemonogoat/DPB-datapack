# DPB mod 1.0.69: parte de DEATHSTRIKE (Prime)
stopsound @a hostile dke:deathstrike.charge
scoreboard players set $ph dke.ds 4
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.5
# DPB mod 1.0.17: DEATHSTRIKE: rutas simetricas al azar que hace el mod (dpb.ai.dragon.DeathRoutes), nunca cerca de las torres: las 2 cabezas (marcadores que hacen el dano) al principio de su ruta
execute in minecraft:the_end run summon minecraft:marker 0 64 0 {Tags:["dke.ds","dke.ds.hd","dke.ds.ha"]}
execute in minecraft:the_end run summon minecraft:marker 0 64 0 {Tags:["dke.ds","dke.ds.hd","dke.ds.hb"]}
dpbhook deathstrike fire
scoreboard players set $pf dke.ds 0
# DPB mod 1.0.30: sonido del laser nuevo (dke:fx.ds.beam, 8 s: guardian grave + beacon + crepitar); antes dke:deathstrike.laser
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run playsound dke:fx.ds.beam hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1 1
# DPB mod 1.0.8: disparo: golpe enorme (sonic boom, trueno, explosion) desde el dragon
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run playsound minecraft:entity.warden.sonic_boom hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.6
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run playsound minecraft:entity.lightning_bolt.thunder hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.7
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.5
execute as @n[type=minecraft:marker,tag=dke.ds.top] at @s run dpbvfx flash ~ ~-1 ~ ff1f5a 10 8
