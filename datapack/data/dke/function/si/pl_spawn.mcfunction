# Ultimate v180: 4 perlas de ender en el borde del portal (N, E, S, O a 7 bloques del centro, donde iban los cristales de invocacion) / ejecutor: servidor (si/pl_chk) / forzar: function dke:force/summon_pearls
kill @e[type=minecraft:item_display,tag=dke.si.pl]
scoreboard players set $go dke.si 0
execute in minecraft:the_end positioned 7.5 0 0.5 positioned over motion_blocking_no_leaves positioned ~ ~1.3 ~ run function dke:si/pl_one {r:90}
execute in minecraft:the_end positioned -6.5 0 0.5 positioned over motion_blocking_no_leaves positioned ~ ~1.3 ~ run function dke:si/pl_one {r:270}
execute in minecraft:the_end positioned 0.5 0 7.5 positioned over motion_blocking_no_leaves positioned ~ ~1.3 ~ run function dke:si/pl_one {r:0}
execute in minecraft:the_end positioned 0.5 0 -6.5 positioned over motion_blocking_no_leaves positioned ~ ~1.3 ~ run function dke:si/pl_one {r:180}
