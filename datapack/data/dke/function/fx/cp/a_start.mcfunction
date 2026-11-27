# Ultimate v99: efectos al empezar un ataque del dragon (carga + extra por ataque). Ejecutor: dragon. Forzar: /function dke:force/cp/a<N>
function dke:fx/cp/ch_dragon
execute if score $a dke.f1 matches 4 run function dke:fx/cp/te
execute if score $a dke.f1 matches 7 run function dke:fx/cp/te
execute if score $a dke.f1 matches 10 run function dke:fx/cp/sonic
