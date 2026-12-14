# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v91 RAIN AMETHYST (Prime, id 29): dibuja un circulo de partículas de radio $(r) con $(n) puntos (paso $(s) grados). Ejecutor: global, posicion = centro. Forzar: /function dke:force/rain_amethyst
$scoreboard players set $ri dke.ra $(n)
$execute rotated 0 0 run function dke:ra/arc {r:$(r),s:$(s)}
