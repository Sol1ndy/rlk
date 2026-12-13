# Resource pack snapshots (outside the main tree)

The resource pack is not in git (README 0-4). This orphan branch keeps release zips so a new container can restore them.

| file | release | sha1 of the unpacked tree |
|---|---|---|
| rlk_hud_resourcepack_1106.zip | 11-06 홍련 · 특수 보스 (stamp c77e5d1) | b3df6a5f0476cb71426fad61e8c5d3878aac4878 (4 769 files) |
| rlk_hud_resourcepack_1111.zip | 11-11 전투 개편 (stamp c9eed47) | 91d7a9fdc2167f89fd6bdb685f11cb8c5d507cbc (4 776 files) |
| rlk_hud_resourcepack_1111b.zip | 11-11b 홍련 재완성 (stamp 74f89e3) | a342db3b052ad9d445c3ae0e5975429ebb82a7b0 (4 871 files) |
| rlk_hud_resourcepack_1112.zip | 11-12 플레이 테스트 반영 (stamp 6b02e54) | c53e9ebec11a66d90a34b3d785ad5bc0fba63ae5 (4 954 files) |
| rlk_hud_resourcepack_1112b.zip | 11-12b 2차 테스트 반영 (stamp e021cdb) | 3573a6e76c0b1d70cbd0b4905af08787a62c4de6 (4 975 files) |
| rlk_hud_resourcepack_1116.zip | 11-16 몸 부딪힘 · 달리기 (stamp dddb3f4) | 3530815e55d904ce467ff2c4f99385edfbe0d65c (4 975 files) |
| rlk_hud_resourcepack_1130.zip | 11-30 컷신 속도감 · 닷지 정리 (stamp f1775f7) | 28943ee2289998ae44cdd71a67080e570e98ed2c (4 975 files) |
| rlk_hud_resourcepack_1212.zip | 12-12 중간점검 · 버벅임 정리 (stamp 21598dd) | 5cddb65ac42cf475ae9f363ef69efc05db09494d (4 975 files; assets = 11-30) |
| rlk_hud_resourcepack_1213b.zip | 12-13b 사망 연출 (stamp 9330dfe; 12-13 공격 감속 완화 had no pack change) | f4a46b8afbfabd9eccf3797ee24b93542087f742 (4 977 files; 12-12 + font/fade.json  textures/font/fade/black.png) |
| rlk_hud_resourcepack_1213c.zip | 12-13c 사망 공간 검은 안감 · 메시지 정리 (stamp 25c54ff) | 30836595816e43ebae013f5e891f809a0da40d41 (4 980 files; 12-13b + the room lining model rlk:fade/room: 3 files) |

Restore the newest: `unzip rlk_hud_resourcepack_1213c.zip -d <rp folder>`.
