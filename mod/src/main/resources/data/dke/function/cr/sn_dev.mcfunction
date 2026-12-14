# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# ejecutor: fragmento recien creado (en su posicion). Desvio aleatorio +-17 grados en yaw y pitch
execute store result storage dke:cr yy int 1 run random value -17..17
execute store result storage dke:cr pp int 1 run random value -17..17
function dke:cr/sn_dev2 with storage dke:cr
