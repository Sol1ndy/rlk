# Dev / test: drop the stamp of rd_plane and build it again (a running job of another arena blocks it).
execute if score #mbArBuild mb matches 1.. run return fail
data remove storage rlk:mboss built_rd_plane
function rlk:mboss/arena/rd_plane/build
