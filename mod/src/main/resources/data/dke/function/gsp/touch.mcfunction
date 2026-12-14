# DPB mod 1.0.69: parte de GOLDEN SPEAR (Prime)
# Ejecutor: lanza clavada, en su posicion. Hitbox de 1 bloque alrededor del eje. GOLDEN SPEAR: ceguera 1 s en cada toque (se refresca mientras toque); el hambre solo se reaplica si el jugador no la tiene ya
execute positioned ~-1 ~1.4 ~-1 as @a[gamemode=!spectator,dx=1,dy=3,dz=1] run effect give @s minecraft:blindness 1 0 true
execute positioned ~-1 ~1.4 ~-1 as @a[gamemode=!spectator,dx=1,dy=3,dz=1] unless entity @s[nbt={active_effects:[{id:"minecraft:hunger"}]}] run function dke:gsp/hit
