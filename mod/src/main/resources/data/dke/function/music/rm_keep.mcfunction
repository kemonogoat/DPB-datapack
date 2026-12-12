# Ultimate v160: macro: deja sonar la pista t si ya suena (o su intro); si no, la lanza sin intro / ejecutor: servidor / forzar: function dke:music/rm_keep {t:1}
$execute if score $rmw dke.compat matches $(t) if score $pmn dke.compat matches 5..6 run return 0
$function dke:music/rm_go {t:$(t),i:0}
