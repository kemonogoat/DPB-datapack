# Ultimate v139: crea (o vuelve a crear) el QTE del mod qte_engine: tipo mash, tecla E, 3 s, exclusive_input. Es macro para que el datapack cargue aunque no este el mod. Ejecutor: cualquiera. Forzar: /function dke:qte/setup {id:"dke_sword"}
$qte remove $(id)
$qte create $(id) mash "e" 3 "execute at @s run function dke:qte/sword_ok" "execute at @s run function dke:qte/sword_fail" true false
