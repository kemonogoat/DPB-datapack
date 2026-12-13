# v322: limpia el estado de torres de Prime solo si estaba activo
execute if score $ptw dke.f1 matches 1 run function dke:f1/prime_off
