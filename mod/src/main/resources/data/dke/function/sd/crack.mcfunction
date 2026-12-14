# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v134: mitad de grietas (una cada 80 ticks como pronto) y largo = hasta donde estaba el jugador + 15 bloques (marcador dke.sd.pt). Antes v133: la grieta avanza 1 bloque por tick en linea recta hacia donde estaba el jugador al salir (solo un pequeno zigzag de +-8 grados), pone obsidiana; cada 3 bloques nuevos un rayo de gateway (20 de dano + quema). Alcance 40 o fuera del mapa: vuelve al taladro y apunta de nuevo. Ejecutor: global. Forzar: /function dke:force/soul_drill
# Ultimate v200: solo con el taladro clavado ($ph 3; tras un salto de FURIOUS DRILL no sigue); en FURIOUS DRILL la siguiente grieta sale a los 15 ticks y cada grieta acabada pasa por sd/k_end / ejecutor: global / forzar: /function dke:force/furious_drill
execute unless score $ph dke.sd matches 3 run return 0
# Ultimate v201: sin grietas nuevas durante la espera de 4 s antes del salto de FURIOUS DRILL ($jw dke.sd) / ejecutor: global / forzar: /function dke:force/furious_drill
execute if score $jw dke.sd matches 1.. run return 0
# Ultimate v203: sin grieta durante la espera inicial de 3 s de FURIOUS DRILL ($kw) / ejecutor: global / forzar: /function dke:force/furious_drill
execute if score $kw dke.sd matches 1.. run return 0
scoreboard players add $kt dke.sd 1
execute if score $fur dke.sd matches 1 if score $kl dke.sd >= $kmax dke.sd if score $kt dke.sd matches 30.. run return run function dke:sd/k_end
execute if score $fur dke.sd matches 1 if score $kl dke.sd matches 80.. if score $kt dke.sd matches 30.. run return run function dke:sd/k_end
execute if score $kl dke.sd >= $kmax dke.sd if score $kt dke.sd matches 80.. run return run function dke:sd/k_end
execute if score $kl dke.sd >= $kmax dke.sd run return 0
execute if score $kl dke.sd matches 80.. if score $kt dke.sd matches 80.. run return run function dke:sd/k_end
execute if score $kl dke.sd matches 80.. run return 0
execute store result score $j dke.sd run random value -8..8
scoreboard players operation $y dke.sd = $ky dke.sd
scoreboard players operation $y dke.sd += $j dke.sd
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] store result entity @s Rotation[0] float 1 run scoreboard players get $y dke.sd
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] run data modify entity @s Rotation[1] set value 0f
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] at @s run tp @s ^ ^ ^1
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] at @s positioned over motion_blocking run tp @s ~ ~ ~
scoreboard players add $kl dke.sd 1
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] at @s if entity @s[y=-64,dy=69] run return run function dke:sd/k_end
scoreboard players set $ok dke.sd 0
execute at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] positioned ~ ~-1 ~ align xyz positioned ~0.5 ~0.5 ~0.5 if block ~ ~ ~ minecraft:end_stone run function dke:sd/obk
execute if score $ok dke.sd matches 1 run scoreboard players add $kn dke.sd 1
execute at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] run function dke:sd/spark
execute if score $ok dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] run dpbvfx puff flame ~ ~0.2 ~ 0.3 0.1 0.3 0.05 6 1 FF8A2A
execute if score $ok dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] run playsound minecraft:block.basalt.break hostile @a[distance=..32] ~ ~ ~ 1 0.6
scoreboard players operation $m dke.sd = $kn dke.sd
# Ultimate v200: en FURIOUS DRILL un rayo cada 5 bloques (la grieta va al doble y hay 48 huecos de rayo)
execute unless score $fur dke.sd matches 1 run scoreboard players operation $m dke.sd %= $3 dke.sd
execute if score $fur dke.sd matches 1 run scoreboard players operation $m dke.sd %= $5 dke.sd
execute if score $ok dke.sd matches 1 if score $m dke.sd matches 0 at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] run function dke:sd/gw
execute if score $kmax dke.sd matches 999 at @e[type=minecraft:marker,tag=dke.sd.k,limit=1] if entity @e[type=minecraft:marker,tag=dke.sd.pt,distance=..1.8,limit=1] run function dke:sd/k_len
