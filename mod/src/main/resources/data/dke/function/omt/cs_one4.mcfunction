# DPB mod 1.0.69: parte de OMNI-TRIDENT / CORONA SHOTGUN (Prime)
function dke:omt/spawn_b
tag @n[type=minecraft:item_display,tag=dke.omt.h,tag=!dke.omt.cs] add dke.omt.cs
scoreboard players set @n[type=minecraft:item_display,tag=dke.omt.cs,tag=!dke.omt.csi] dke.omc 4
tag @e[type=minecraft:item_display,tag=dke.omt.cs] add dke.omt.csi
