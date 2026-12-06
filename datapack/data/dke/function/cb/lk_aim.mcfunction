# Ultimate v217: orienta la mano (item_display dke.cr.h) hacia el punto bloqueado dke.cb.lk; el giro del cuerpo lo hace el mod DPB AI (mira al marcador). Ejecutor: Chimera. Forzar: ataque de bloqueo de Chimera
execute at @s positioned ~ ~1.2 ~ facing entity @e[type=minecraft:marker,tag=dke.cb.lk,limit=1] feet as @n[type=minecraft:item_display,tag=dke.cr.h,distance=..4] run tp @s ^ ^ ^0.9 ~ ~
