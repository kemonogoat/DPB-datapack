# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# fase 3: espera a que termine una ender fission de la cadena (si sigue) y lanza el impacto final de furious dive
execute if score $hcdv dke.hc matches 1 unless score $fa dke.fi matches 1.. run function dke:hc/dive
execute if score $hcdv dke.hc matches 2 unless score $fd dke.sq matches 1.. run function dke:hc/end
