# DPB mod 1.0.69: parte de REAPER (Prime)
# Ultimate v115: dibuja el fotograma $(k) de la guadana y el $(r) del anillo (reusa dke:ebl/ring_N con los colores de REAPER). Ejecutor: jugador marcado. Forzar: /function dke:force/reaper
$function dke:rpr/scy_$(k) with storage dke:rpr fx
$execute positioned over motion_blocking run function dke:ebl/ring_$(r) with storage dke:rpr fx
