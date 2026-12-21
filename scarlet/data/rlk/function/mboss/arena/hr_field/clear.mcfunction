# Air over the box of hr_field when it is loaded (room/remove -> cb/remove), and no stamp (no look record).
execute if data storage rlk:mboss arjob{aid:"hr_field"} run function rlk:mboss/arena/abort
data remove storage rlk:mboss built_hr_field
data remove storage rlk:mboss look_hr_field
execute unless function rlk:mboss/ar/hr_field/loaded run return fail
fill 832 190 -40 928 190 56 minecraft:air strict
fill 832 191 -40 928 191 56 minecraft:air strict
fill 832 192 -40 928 192 56 minecraft:air strict
fill 832 193 -40 928 193 56 minecraft:air strict
fill 832 194 -40 928 194 56 minecraft:air strict
fill 832 195 -40 928 195 56 minecraft:air strict
fill 832 196 -40 928 196 56 minecraft:air strict
fill 832 197 -40 928 197 56 minecraft:air strict
fill 832 198 -40 928 198 56 minecraft:air strict
fill 832 199 -40 928 199 56 minecraft:air strict
fill 832 200 -40 928 200 56 minecraft:air strict
fill 832 201 -40 928 201 56 minecraft:air strict
fill 832 202 -40 928 202 56 minecraft:air strict
fill 832 203 -40 928 203 56 minecraft:air strict
fill 832 204 -40 928 204 56 minecraft:air strict
fill 832 205 -40 928 205 56 minecraft:air strict
fill 832 206 -40 928 206 56 minecraft:air strict
fill 832 207 -40 928 207 56 minecraft:air strict
fill 832 208 -40 928 208 56 minecraft:air strict
fill 832 209 -40 928 210 56 minecraft:air strict
fill 832 211 -40 928 212 56 minecraft:air strict
fill 832 213 -40 928 214 56 minecraft:air strict
fill 832 215 -40 928 216 56 minecraft:air strict
fill 832 217 -40 928 218 56 minecraft:air strict
fill 832 219 -40 928 220 56 minecraft:air strict
fill 832 221 -40 928 222 56 minecraft:air strict
fill 832 223 -40 928 224 56 minecraft:air strict
fill 832 225 -40 928 226 56 minecraft:air strict
fill 832 227 -40 928 228 56 minecraft:air strict
fill 832 229 -40 928 230 56 minecraft:air strict
fill 832 231 -40 928 232 56 minecraft:air strict
fill 832 233 -40 928 234 56 minecraft:air strict
fill 832 235 -40 928 236 56 minecraft:air strict
fill 832 237 -40 928 238 56 minecraft:air strict
fill 832 239 -40 928 240 56 minecraft:air strict
fill 832 241 -40 928 242 56 minecraft:air strict
fill 832 243 -40 928 244 56 minecraft:air strict
fill 832 245 -40 928 246 56 minecraft:air strict
fill 832 247 -40 928 248 56 minecraft:air strict
fill 832 249 -40 928 250 56 minecraft:air strict
return 1
