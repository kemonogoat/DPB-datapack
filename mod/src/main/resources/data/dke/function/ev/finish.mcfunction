# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# segundo ciclo hecho: desaparece el tridente y el centro
execute as @e[type=minecraft:item_display,tag=dke.ev.t] if score @s dke.evv = $cv dke.ev run kill @s
kill @s
