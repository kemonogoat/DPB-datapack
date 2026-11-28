# Ultimate v142: las partes de W ya no fallan por tiempo (vuelven a empezar con qte/sword_w_retry); solo puede fallar el clic. Ultimate v141: pulsar rapido con W y la tecla suelta es clic izquierdo o derecho al azar. Ultimate v140: crea (o vuelve a crear) los 3 QTE encadenados de la espada: _a pulsar E 1,5 s (6), _k una tecla al azar (W/A/S/D/espacio) 1 vez en 1 s, _b pulsar E 1,5 s (6). Total de E igual que antes (12 en 3 s). Macro para que cargue sin el mod. Ejecutor: cualquiera. Forzar: /function dke:qte/setup {id:"dke_sword"}
$qte remove $(id)
$qte remove $(id)_a
$qte remove $(id)_k
$qte remove $(id)_b
$qte create $(id)_a mash "w" 1.5 "execute at @s run function dke:qte/sword_a_ok" "execute at @s run function dke:qte/sword_w_retry {p:3}" true false
$qte create $(id)_k reaction_choice "mouse.left,mouse.right" 1 "execute at @s run function dke:qte/sword_k_ok" "execute at @s run function dke:qte/sword_fail" true false
$qte create $(id)_b mash "w" 1.5 "execute at @s run function dke:qte/sword_ok" "execute at @s run function dke:qte/sword_w_retry {p:4}" true false
