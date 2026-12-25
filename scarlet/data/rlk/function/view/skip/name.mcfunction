# (매크로 g, b = 0..239) 두 자리 16진수로
$data modify storage rlk:skip c.g set from storage rlk:skip hex[$(g)]
$data modify storage rlk:skip c.b set from storage rlk:skip hex[$(b)]
function rlk:view/skip/send with storage rlk:skip c
