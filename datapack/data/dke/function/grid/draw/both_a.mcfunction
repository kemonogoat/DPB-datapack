# dke:grid/draw/both_a   dibuja las dos paridades (fase de espera)
data modify storage dke:grid/tmp p set value 0
function dke:grid/draw/call_a with storage dke:grid/tmp
data modify storage dke:grid/tmp p set value 1
function dke:grid/draw/call_a with storage dke:grid/tmp
