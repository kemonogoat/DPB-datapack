# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v211: EYE DASH: crea una rueda (marcador dke.edh.w) de nivel $l (1 grande, 2 al 75 %, 3 al 25 %) en estado $st (1 formacion / 2 carga) / ejecutor: cualquiera (posicion = centro, rotacion = direccion) / forzar: /function dke:force/eye_dash
scoreboard players add $id dke.edh 1
summon minecraft:marker ~ ~ ~ {Tags:["dke.edh.w","dke.edh.n"]}
execute as @e[type=minecraft:marker,tag=dke.edh.n,limit=1] run function dke:edh/mk_w
