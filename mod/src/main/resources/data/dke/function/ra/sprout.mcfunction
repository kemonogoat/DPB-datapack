# DPB mod 1.0.69: parte de RAIN AMETHYST (Prime)
# Ultimate v93 RAIN AMETHYST (Prime, id 29): hace brotar $(n) amatistas en puntos al azar del area de la ola (radio $(a)..$(b) de este centro) para que se vea que se activo. Ejecutor: marker del centro. Forzar: /function dke:force/rain_amethyst
$scoreboard players set $rn dke.ra $(n)
$function dke:ra/sprout_one {a:$(a),b:$(b)}
