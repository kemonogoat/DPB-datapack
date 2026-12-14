# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# Ultimate v119: carga electrica en la torre elegida antes del disparo: converge, chispas y anillo. Ejecutor: global. Forzar: /function dke:force/towertrident
execute if score $pi dke.tt matches 0 positioned 42 320 0 positioned over motion_blocking positioned ~ ~2 ~ run function dke:tt/chg with storage dke:tt fx
execute if score $pi dke.tt matches 1 positioned 34 320 25 positioned over motion_blocking positioned ~ ~2 ~ run function dke:tt/chg with storage dke:tt fx
execute if score $pi dke.tt matches 2 positioned 13 320 40 positioned over motion_blocking positioned ~ ~2 ~ run function dke:tt/chg with storage dke:tt fx
execute if score $pi dke.tt matches 3 positioned -13 320 40 positioned over motion_blocking positioned ~ ~2 ~ run function dke:tt/chg with storage dke:tt fx
execute if score $pi dke.tt matches 4 positioned -34 320 25 positioned over motion_blocking positioned ~ ~2 ~ run function dke:tt/chg with storage dke:tt fx
execute if score $pi dke.tt matches 5 positioned -42 320 0 positioned over motion_blocking positioned ~ ~2 ~ run function dke:tt/chg with storage dke:tt fx
execute if score $pi dke.tt matches 6 positioned -34 320 -25 positioned over motion_blocking positioned ~ ~2 ~ run function dke:tt/chg with storage dke:tt fx
execute if score $pi dke.tt matches 7 positioned -13 320 -40 positioned over motion_blocking positioned ~ ~2 ~ run function dke:tt/chg with storage dke:tt fx
execute if score $pi dke.tt matches 8 positioned 13 320 -40 positioned over motion_blocking positioned ~ ~2 ~ run function dke:tt/chg with storage dke:tt fx
execute if score $pi dke.tt matches 9 positioned 34 320 -25 positioned over motion_blocking positioned ~ ~2 ~ run function dke:tt/chg with storage dke:tt fx
