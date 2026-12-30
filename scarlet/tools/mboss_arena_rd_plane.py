"""The arena rd_plane: 라이덴's 일심정토 (tools/build_mboss_arena.py builds it; design tools/story/story.md). A still sheet of shallow water under a sky of stars.
What is seen of it (sky, water, vortex, mist) is one box painted by the item shader (tools/build_story_surf.py, tools/op_surf.glsl): of the blocks nothing is
seen. They carry the feet and close the walk disc. All are of a glass that stands nowhere else, and the resource pack empties its model: glass has no visual shape, so
neither the ring wall nor the ground stops a camera (the one of a scene stands four blocks behind its entity: when it looks down, that lies in the ground).
NIGHT, FOG, AIR, WIND: the hour of this place on the timeline rlk:arena_sky (tools/build_field.py puts them on the clock field_terrain.ARENA_CLOCK['plane'])."""
import math

THEME = AID = 'rd_plane'
CX, CY, CZ = 280, 201, 440                     # the centre block; feet stand at y 201
X0, Y0, Z0, X1, Y1, Z1 = 192, 198, 352, 367, 231, 527
CHECK = {'cx': CX, 'cy': CY, 'cz': CZ}
GLASS = 'minecraft:light_blue_stained_glass'
RING_R, RING_TOP = (25.5, 27.0), 210           # the invisible wall round the walk disc
SENTINEL = ((CX, 199, CZ), GLASS)

NIGHT = {'sky': '#0d1d3a', 'fog': '#5fa6bd', 'light': '#e8f5ff', 'strength': 0.85, 'ambient': '#2a3c50', 'stars': 0.0}
FOG = {'fog_start_distance': 40.0, 'fog_end_distance': 160.0, 'sky_fog_end_distance': 160.0}
AIR = []      # no petals of the game itself: the client makes them round the camera, and one right before the lens of a scene is a flat pink square. The ones low over the water: rlk:story/surf/ensure
WIND = {}


def arena_layout(look='still'):
    g = {}
    for x in range(X0, X1 + 1):
        for z in range(Z0, Z1 + 1):
            top = RING_TOP if RING_R[0] <= math.hypot(x - CX, z - CZ) <= RING_R[1] else CY - 1
            for y in range(Y0, top + 1):
                g[x, y, z] = GLASS
    return g


def slices():
    return [((X0, y, Z0), (X1, y, Z1)) for y in range(Y0, Y1 + 1)]
