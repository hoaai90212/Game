;;--scrips_by_cihibi

*work_end
[cm][_]
(Đã hết giờ làm việc. Tôi nên làm gì đây.
[glink text="Về&nbspcùng&nbspSylvie" x=670 y=150 target="*out_with_syl"]
[if exp="f.lily_d=='in' && f.lil_love>=20"]
[glink text="Rủ&nbspLily-sensei&nbspvề&nbspcùng" x=670 y=250 target="*out_with_lily"][endif]
[if exp="f.lily_d=='in' && f.lily_st>=5 && f.thoi_tiet==0"]
[glink text="Rủ&nbspLily-sensei&nbspđi&nbspdạo" x=670 y=350 target="*lily_date"][endif]
[glink text="về&nbspnhà&nbsptrước" x=670 y=450 target="*out_alone"][s]


*lily_date
[if exp="f.lily_st>=6"][jump target="*lily_date_r"][endif]
[eval exp="f.lily_st=6"]
[cm][chara_mod name="window" time="0" storage="00.png" ]
[chara_mod name="other" time="0" storage="00.png" ]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm1.png" ]
[_](...?[p]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_t_r.png" ]
[playse loop="false" storage="lily/na_1.ogg"  clear="true" ]
#Lilya
Ah!..L-Là...H-Hẹn hò ạ...?[p]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_t_r.png" ]
[_](Lily có chút bối rối, tôi cố gắng giải thích với cô ấy chỉ là đi dạo[r]
Để giải tỏa căng thẳng thôi...[p]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm2_r.png" ]
#Lilya
Ah!..V-Vậy thì...[lr]
[playse loop="false" storage="lily/sone_1.ogg"  clear="true" ]
T-Tôi cần về chuẩn bị một chút mới đi H-Hẹn hò cùng Sensei được....[wait time="300"][r]
H-Hẹn gặp Sensei ở đài phun nước trên quảng trường nhé...[p]
[chara_mod name="sub" time="500" storage="00.png" ]
[_](Cô ấy vội vã rời đi khiến tôi chưa kịp một lần nữa giải thích lại...[p]
(Tôi nghĩ mình cũng nên trở về chuẩn bị một chút.[p]
[jump storage="mod/school/lily_date.ks" target="*begin"]

*lily_date_r
[cm][chara_mod name="window" time="0" storage="00.png" ]
[chara_mod name="other" time="0" storage="00.png" ]
[random_100][if exp="f.r>=50 && f.r<=75"]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm1.png" ]
[_](...?[p]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_t_r.png" ]
#Lilya
[playse loop="false" storage="lily/na_1.ogg"  clear="true" ]
Ah~![wait time="500"]...T-Thật xin lỗi...Sensei...[lr]
Tôi cần ở lại chuẩn bị một số thứ cho ngày mai nữa...[p]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm2_r.png" ]
[playse loop="false" storage="lily/sone_1.ogg"  clear="true" ]
Hẹn Sensei lần sau nhé![wait time="500"][chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm1_r.png" ][p]
[_](...
[chara_mod name="window" time="0" storage="o/win/comu_win.png" ]
[glink text="Về&nbspcùng&nbspSylvie" x=670 y=150 target="*out_with_syl"]

[glink text="về&nbspnhà&nbsptrước" x=670 y=350 target="*out_alone"][s]

[else]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm1.png" ]
[_](...?[p]
#Lilya
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm2_r.png" ]
[playse loop="false" storage="lily/ara_2.ogg"  clear="true" ]
Ah~!...Được chứ ạ![lr]
V-Vậy...Tôi về chuẩn bị một chút nhé![p]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm1_r.png" ]
Hẹn gặp Sensei ở đài phun nước trên quảng trường.[p]
[playse loop="false" storage="lily/aha_1.ogg"  clear="true" ]
[chara_mod name="sub" time="500" storage="00.png" ]
[_](Lily nhanh chóng thu dọn rồi rời đi. [r]
Tôi cũng nên về nhà và chuẩn bị một chút.[p]
[jump storage="mod/school/lily_date.ks" target="*begin"][endif]


*out_with_lily
[if exp="f.lily_st>=0"][else]
[eval exp="f.lily_st=0"][endif]
[chara_mod name="window" time="0" storage="00.png" ]
[chara_mod name="other" time="0" storage="00.png" ]
[cm][bg time="0" method="crossfade" storage="bg/mod/school/01-1.jpg" ]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_def.png" ]
[chara_show name="sub" time="500" wait="false" left="350" top="0" zindex="5"]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm2.png" ]
#Lilya
[random_10][if exp="f.lil_love<=25 || f.r==2 || f.r==6"]
[playse loop="false" storage="lily/ara_4.ogg"  clear="true" ]
Ah! Không được rồi, tôi cần ở lại thêm một lúc nữa.[r]
Cần phải chuẩn bị một chút cho ngày mai.[p] 
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm1.png" ]
[_](...
[chara_mod name="window" time="0" storage="o/win/comu_win.png" ]
[glink text="Về&nbspcùng&nbspSylvie" x=670 y=150 target="*out_with_syl"]

[glink text="về&nbspnhà&nbsptrước" x=670 y=350 target="*out_alone"][s]
[else]
[playse loop="false" storage="lily/ara_2.ogg"  clear="true" ]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm2.png" ]

Ah![l]...[lr]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm2_r.png" ]
Đ-Được ạ!....Vậy...Sensei chờ một lát nhé![r] 
Tôi cần thu dọn một chút.[p]
[chara_mod name="sub" time="0" storage="o/sub/lily/lily_sm1_r.png" ]
[chara_hide name="sub" time="200" wait="false"]
[_](...[p]
[black]
(Sau một lúc, chúng tôi cùng rời khỏi phòng y tế.[p]
[bg time="500" method="crossfade" storage="bg/mod/school/05.jpg" ][wait time="50"]
[chara_mod name="sub" time="0" storage="o/sub/lily/150/lily_sm1_r.png" ]
[chara_show name="sub" time="500" wait="false" left="100" top="-5" zindex="5"]
#Lilya
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
Được rồi! Chúng ta cùng đi thôi. Sensei.[p]
[chara_mod name="sub" time="0" storage="o/sub/lily/150/lily_sm1.png" ]
[_](...[p]
[chara_mod name="sub" time="100" storage="00.png" ]
[bg time="500" method="crossfade" storage="bg/mod/school/06.jpg" ]
[bg time="500" method="crossfade" storage="bg/mod/school/04.jpg" ]
[l]
[jump storage="mod/school/lily_with_out.ks" target="*out_with"][endif]



*out_with_syl
[cm][chara_00][bg time="500" method="crossfade" storage="bg/mod/school/05.jpg" ]
[_](Phía cầu thang đã bắt đầu có học sinh bước xuống...[p]

[if exp="f.sch_sex=='bad'"][jump target="*out_with_syl_h"][endif]

[eval exp="f.hat=f.syl_talk_1"][eval exp="f.syl_talk_1=0"]
[black][set_stand]
[bg time="500" method="crossfade" storage="bg/mod/school/06.jpg" ]
[f/s_nt][show_stand]
[syl][na_1][f/s]Em tan học rồi [name]. Chúng ta cùng về nhé![p_]
[_](Tôi cùng Sylvie rời khỏi trường học.[p]
[stop_bgm]
[bg time="500" method="crossfade" storage="bg/mod/school/04.jpg" ]
[chara_mod name="window" time="0" storage="o/win/out_win.png" ]
[chara_show name="window" time="0" wait="false" left="860" top="22" zindex=180 ]

[glink text="Đi&nbspdạo&nbspquanh&nbspthị&nbsptrấn" x=900 y=150 target="*hiroba_syl"]
[glink text="về&nbspnhà" x=900 y=250 target="*go_home_syl"][s]

*out_with_syl_h
[cm][black][set_stand]
[bg time="500" method="crossfade" storage="bg/mod/school/06.jpg" ]
[f/s_nt][show_stand]
[syl][na_1][f/q]Anou~ Sensei.[l_][f/ssp] Chúng ta đi dạo quanh đây một chút nhé![p_]
[_](...?[p][jump storage="mod/school/syl_h_cont.ks" target="*begin"]

*go_home_syl
[eval exp="f.act=3"][eval exp="f.act_al=1"]
[cm][chara_mod name="window" time="0" storage="00.png" ]
[chara_hide name="window" wait="false" time="0"]
[eval exp="f.hat=0"]
[jump storage="act_with/hiroba.ks" target="*go_home"]

*hiroba_syl
[eval exp="f.act=3"]
[cm][chara_mod name="window" time="0" storage="00.png" ]
[chara_hide name="window" wait="false" time="0"]
[jump storage="act_with/hiroba.ks" target="*hiroba"]


*out_alone
[cm][_](Tôi nghĩ mình có thể về trước.
[eval exp="f.act=3"]
[jump storage="mod/hiroba_alone.ks" target="*hiroba"]




[return]
