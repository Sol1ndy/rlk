# Release the forceload of the box of rd_plane; a running job of rd_plane is aborted first (without the chunks it
# would only wait 200 t, then abort and force a full rebuild).
execute if data storage rlk:mboss arjob{aid:"rd_plane"} run function rlk:mboss/arena/abort
execute in minecraft:overworld run forceload remove 192 352 367 527
