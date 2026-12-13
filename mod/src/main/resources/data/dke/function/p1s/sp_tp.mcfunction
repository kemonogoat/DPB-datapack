# Ultimate v189: macro: tp del item a (centro dke.cpc + altura y) girado a grados, a r bloques / ejecutor: item dke.p1orb / forzar: automatico (sp_move)
$execute at @e[type=minecraft:marker,tag=dke.cpc,limit=1] positioned ~ ~$(y) ~ rotated $(a) 0 positioned ^ ^ ^$(r) run tp @s ~ ~ ~
