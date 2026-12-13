# Ultimate v99: efectos al empezar un ataque de torre (carga + extra por ataque). Ejecutor: cristal de la torre. Forzar: /function dke:force/cp/t<N>
function dke:fx/cp/ch_tower
# DPB mod 1.0.35: llamaradas de colores junto al cristal al empezar el ataque (TowerFx) / ejecutor: cristal / forzar: /function dke:force/cp/t<N>
dpbhook tower charge
execute if score $ta dke.f1 matches 1 run function dke:fx/cp/sonic
execute if score $ta dke.f1 matches 7 run function dke:fx/cp/sonic
execute if score $ta dke.f1 matches 15 run function dke:fx/cp/sonic
execute if score $ta dke.f1 matches 16 run function dke:fx/cp/sonic
execute if score $ta dke.f1 matches 17 run function dke:fx/cp/sonic
execute if score $ta dke.f1 matches 12 run function dke:fx/cp/grav
execute if score $ta dke.f1 matches 13 run function dke:fx/cp/portal
execute if score $ta dke.f1 matches 14 run function dke:fx/cp/fiery
