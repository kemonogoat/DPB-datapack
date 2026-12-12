# DPB mod 1.0: los pilares de la invocacion de Prime llegan en espiral (35 grados de desvio) pero el desvio baja al acercarse (15 grados a menos de 16 bloques, recto a menos de 7): antes a toda velocidad se pasaban del centro y daban vueltas sin llegar / ejecutor: pilar dke.sp.bm / forzar: automatico (compat/sp_mv)
$execute positioned 0 ~ 0 if entity @s[distance=..7] run return run execute at @s facing 0 ~ 0 run tp @s ^ ^ ^$(v)
$execute positioned 0 ~ 0 if entity @s[distance=..16] run return run execute at @s facing 0 ~ 0 rotated ~-15 0 run tp @s ^ ^ ^$(v)
$execute facing 0 ~ 0 rotated ~-35 0 run tp @s ^ ^ ^$(v)
