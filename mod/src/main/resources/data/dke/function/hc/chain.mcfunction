# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# apenas termina un ataque empieza el siguiente. FURIOUS SHOT (pendiente desde la caida 15) tiene prioridad
function dke:hc/idle
execute if score $hci dke.hc matches 1 if score $hcff dke.hc matches 1 run function dke:hc/ffgo
execute if score $hci dke.hc matches 1 if score $hcff dke.hc matches 0 if score $hcn dke.hc matches ..7 run function dke:hc/next
