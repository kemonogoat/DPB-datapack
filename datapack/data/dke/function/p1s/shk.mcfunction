# Ultimate v191: macro a: temblor: desplaza el modelo (transformation.translation) al azar entre -a y a centesimas en cada eje, sin mover la entidad / ejecutor: estrella, eco u ojo de la intro (p1s/cpi_shake) / forzar: automatico
$execute store result entity @s transformation.translation[0] float 0.01 run random value -$(a)..$(a)
$execute store result entity @s transformation.translation[1] float 0.01 run random value -$(a)..$(a)
$execute store result entity @s transformation.translation[2] float 0.01 run random value -$(a)..$(a)
