; Bảng cheat nội bộ cho bản mod
*cheat
[cm][nolog][eval exp="f.system_act=1"]
#Cheat
Tiền hiện có: [emb exp="f.zince"] đồng[r]
Hoa hồng: [emb exp="f.flower"] | Hoa xanh: [emb exp="f.flower_b"][r]
Thuốc kích dục: [emb exp="f.drugx"] | Thuốc tăng lực: [emb exp="f.drugz"][p]
[font color="lightblue"]
[link target=*money_100k]【+100.000 đồng】[endlink]----[link target=*money_1m]【+1.000.000 đồng】[endlink]----[link target=*money_max]【Đặt tiền 9.999.999】[endlink][r]
[link target=*items_10]【+10 mỗi vật phẩm】[endlink]----[link target=*items_max]【Đặt vật phẩm 99】[endlink][r]
[link target=*unlock_clothes]【Mở khóa toàn bộ trang phục】[endlink][r]
[link target=*max_stats]【Tối đa tình cảm và ham muốn】[endlink]----[link target=*story_max]【Mở tiến trình cốt truyện】[endlink][r][r]
[link target=*out]【Quay lại】[endlink]
[button target="*out" graphic="menu/return.png" x="1145" y="560" hint="Thoát Cheat" ][cancelskip]
[resetfont][s]
*money_100k
[eval exp="f.zince=(f.zince||0)+100000"][eval exp="f.money=f.zince"][jump target="*cheat"]
*money_1m
[eval exp="f.zince=(f.zince||0)+1000000"][eval exp="f.money=f.zince"][jump target="*cheat"]
*money_max
[eval exp="f.zince=9999999"][eval exp="f.money=f.zince"][jump target="*cheat"]
*items_10
[eval exp="f.flower=(f.flower||0)+10"][eval exp="f.flower_b=(f.flower_b||0)+10"][eval exp="f.drugx=(f.drugx||0)+10"][eval exp="f.drugz=(f.drugz||0)+10"][eval exp="f.drugk_c=(f.drugk_c||0)+10"][eval exp="f.drugk_h=(f.drugk_h||0)+10"][jump target="*cheat"]
*items_max
[eval exp="f.flower=99"][eval exp="f.flower_b=99"][eval exp="f.drugx=99"][eval exp="f.drugz=99"][eval exp="f.drugk_c=99"][eval exp="f.drugk_h=99"][eval exp="f.rice=99"][eval exp="f.foods=99"][eval exp="f.veget=99"][eval exp="f.egg=99"][eval exp="f.crem=99"][eval exp="f.wine_left=99"][eval exp="f.book=1"][jump target="*cheat"]
*unlock_clothes
[iscript]
for (var cheatKey in f) {
  if (/^D/.test(cheatKey) && Array.isArray(f[cheatKey])) {
    if (f[cheatKey].length > 0) f[cheatKey][0] = "got";
    for (var cheatIndex = 1; cheatIndex < f[cheatKey].length; cheatIndex++) f[cheatKey][cheatIndex] = 1;
  }
}
[endscript]
[jump target="*cheat"]
*max_stats
[eval exp="f.love=2000"][eval exp="f.lust=1000"][eval exp="f.trust=100"][eval exp="f.step=6"][jump target="*cheat"]
*story_max
[eval exp="f.step=6"][eval exp="f.shop=1"][eval exp="f.cafe=1"][eval exp="f.hiroba_t=1"][eval exp="f.talk=1"][eval exp="f.nade=1"][jump target="*cheat"]
*out
[cm][return_menu]
