# Ultimate v160: macro: tp del item a (ojo + altura y) girado a grados, a r bloques / ejecutor: item dke.p1orb / forzar: automatico (sp_move)
$execute at @e[type=minecraft:item_display,tag=dke.p1star,limit=1] positioned ~ ~$(y) ~ rotated $(a) 0 positioned ^ ^ ^$(r) run tp @s ~ ~ ~
