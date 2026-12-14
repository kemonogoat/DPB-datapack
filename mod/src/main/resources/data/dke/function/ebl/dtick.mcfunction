# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# v230: vida util de las armas 3D (item_display dke.ebl.d). Llamada cada tick desde ebl/tick solo si existe alguna.
scoreboard players remove @e[type=minecraft:item_display,tag=dke.ebl.d] dke.eblL 1
kill @e[type=minecraft:item_display,tag=dke.ebl.d,scores={dke.eblL=..0}]
