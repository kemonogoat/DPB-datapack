# DPB mod 1.0.69: parte de EYE DASH del cofre (Set of Fools)
# DPB mod 1.0.20: ataque del cofre de ender: EYE DASH ($(f) 0) o FURIOUS EYE DASH ($(f) 1), ya no de Prime: el ojo (dibujado por el mod) sale del cofre y cae rebotando hacia el jugador; luego la rueda VFX carga (orbes de colores la hacen crecer) y sale al doble de velocidad (edh/*) / ejecutor: servidor, en la posicion del cofre (Java: dpb.island.RaidChest) / forzar: execute at @n[type=minecraft:item_display,tag=dke.rchest] run function dke:rc/eye {f:0}
function dke:edh/clean
function dke:edh/k
$scoreboard players set $fur dke.edh $(f)
scoreboard players set $on dke.edh 1
summon minecraft:item_display ~ ~-0.6 ~ {Tags:["dke.edh.e"],teleport_duration:1,view_range:8f}
execute as @e[type=minecraft:item_display,tag=dke.edh.e,limit=1] at @s run function dke:edh/e_init
dpbvfx spin @e[type=minecraft:item_display,tag=dke.edh.e] eye 1.4 2ce0a8 14
playsound minecraft:entity.ender_eye.launch hostile @a[distance=..96] ~ ~ ~ 3 0.6
execute if score $fur dke.edh matches 1 run playsound minecraft:entity.blaze.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.5
