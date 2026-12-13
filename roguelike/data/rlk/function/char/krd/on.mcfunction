# round Z (레인 ZC). 실행자 없음: 캐릭터 킷의 표시 가운데 아바타에 타는 것(태그 rlk_krd — 나비아의 결정 파편 rlk_nvsh · 로노바의 잔향 rlk_rnec)이
# 아바타에 탄다(이미 탄 것은 조용히 실패). 탄 디스플레이는 클라이언트가 카메라와 같은 틱에 아바타에서 자리를 잡으므로(char/motion/ride/on 과 같은
# 원리) 걸을 때 한 틱 뒤처지지 않는다. 서 있는 크기 1의 마네킹이 태우는 점은 발 + 1.8칸: 각 표시의 옛 자리(카메라 기준 ^옆 ^높이 ^앞뒤)는
# translation 에 (옆, 높이 − 1.8, 앞뒤)로 들어 있고, 표시의 yaw = 카메라 yaw 이므로 그려지는 자리는 예전 tp 와 같다.
execute as @e[type=minecraft:block_display,tag=rlk_krd] run ride @s mount @e[type=minecraft:mannequin,tag=rlk_av,limit=1]
