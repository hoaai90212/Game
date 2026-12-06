;;--scrips_by_cihibi
*begin
[if exp="f.act>=4"][eval exp="f.act=3"][endif][eval exp="f.act_al=3"]
[cm][black][chara_00][chara_hide_all][stopbgm]
[chara_show name="sub" time="500" wait="false" left="60" top="-5" zindex="5"]
[chara_show name="cg1" time="500" wait="false" left="60" top="-5" zindex="10"]
[chara_show name="cg2" time="500" wait="false" left="60" top="-5" zindex="15"]
[chara_show name="cg3" time="500" wait="false" left="60" top="-5" zindex="20"]
[bg_town][set_weather][bgm_JH][act_win_stand][l]

[_](Cũng không cần chờ đợi quá lâu....[wait time="500"]
[call target="*lily_sm1_150"][p]
(...![p]
#Lilya
[call target="*lily_sm2_150"]
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
Đ-Được rồi, Sensei![r]
Xin lỗi đã để anh phải đợi.[wait time="500"][call target="*lily_sm1_150"][p]
[_](Lily xuất hiện với dáng vẻ rất khác so với mọi khi.[p]
(Cô ấy trang điểm nhẹ nhàng, mặc một bộ đồ đơn giản...[r] 
Thật khó hình dung công việc thực sự của cô ấy nếu thấy lần đầu.[p]

[eval exp="f.li_t1=0"]
[eval exp="f.li_t2=0"]
[eval exp="f.li_t3=0"]
[eval exp="f.li_t4=0"]
[eval exp="f.li_t5=0"]
[eval exp="f.li_t6=0"]
[eval exp="f.li_t7=0"]
[eval exp="f.li_t8=0"]
[eval exp="f.li_t9=0"]
[eval exp="f.li_t10=0"]
[eval exp="f.li_t11=0"]
[eval exp="f.li_t12=0"]
[eval exp="f.li_t13=0"]
[eval exp="f.li_t14=0"]
[eval exp="f.li_t15=0"]


[jump target="*choice"]





*choice
[cm][call target="*timer"]
[mod_win st="o/win/out_win.png" ]
[set_time][bg_town][set_weather]
[if exp="f.act>=5"][jump target="*end_date"][endif]
[eval exp="f.lil_love=f.lil_love+1"]
[call storage="call.ks" target="*lily_love_ref"]

[button  target="*date_re"  graphic="s_menu/stay_hiroba.png"  x="845"  y="160" ]
[button target="*out_date"  graphic="s_menu/finish.png"  x="845"  y="400" ]
[s]

*out_date
[cm][mod_win st="00.png" ]
[chara_mod name="other" time="10" storage="00.png" ]
(Tôi nghĩ đã đến lúc kết thúc...[p]
(Chúng tôi dừng lại trước cửa căn hộ của Lily...[p]
[bg time="500" method="crossfade" storage="bg/mod/school/lily_home.jpg" ]
#Lilya
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
[call target="*lily_sm2_150"]
Cảm ơn Sensei hôm nay đã cùng tôi hẹn hò...[lr]
Tâm trạng hiện giờ của tôi rất tốt, Hẹn gặp lại sensei ở trường nhé.[wait time="300"][playse loop="false" storage="lily/aha_1.ogg"  clear="true" ]
[call target="*lily_sm1_150"]
[_](...[p]
[black](Tôi chào tạm biệt cô ấy rồi trở về nhà.[p]
[call target="*delete"]
[jump storage="mod/hiroba_alone.ks" target="*hiroba"]



*date_re
[cm][mod_win st="00.png" ]
[chara_mod name="other" time="10" storage="00.png" ]
[random_12]
[if exp="f.r==1 && f.li_t1==0"][eval exp="f.li_t1=1"][jump target="*lil_t1"]
[elsif exp="f.r==2 && f.li_t2==0"][eval exp="f.li_t2=1"][jump target="*lil_t2"]
[elsif exp="f.r==3 && f.li_t3==0"][eval exp="f.li_t3=1"][jump target="*lil_t3"]
[elsif exp="f.r==4 && f.li_t4==0"][eval exp="f.li_t4=1"][jump target="*lil_t4"]
[elsif exp="f.r==5 && f.li_t5==0"][eval exp="f.li_t5=1"][jump target="*lil_t5"]

[elsif exp="f.r==6 && f.li_t6==0"][eval exp="f.li_t6=1"][jump target="*lil_t6"]
[elsif exp="f.r==7 && f.li_t7==0"][eval exp="f.li_t7=1"][jump target="*lil_t7"]
[elsif exp="f.r==8 && f.li_t8==0"][eval exp="f.li_t8=1"][jump target="*lil_t8"]
[elsif exp="f.r==9 && f.li_t9==0"][eval exp="f.li_t9=1"][jump target="*lil_t9"]

[elsif exp="f.r==10 && f.li_t10==0"][eval exp="f.li_t10=1"][jump target="*lil_t10"]
[elsif exp="f.r==11 && f.li_t11==0"][eval exp="f.li_t11=1"][jump target="*lil_t11"]
[elsif exp="f.r==12 && f.li_t12==0"][eval exp="f.li_t12=1"][jump target="*lil_t12"]

[else][jump target="*date_re"]
[endif]




*lil_t1
[cm]
[_](Tôi cùng Lily dạo bước trên phố.[lr]
[call target="*lily_sm1_150"]
Tâm trạng của cô ấy hôm nay có vẻ rất tốt.[p]
(...?[p]
[call target="*lily_sm2_150"]
#Lilya
[playse loop="false" storage="lily/sone_1.ogg"  clear="true" ]
V-Vâng! Sensei![r][wait time="400"]
Lúc này hình như tôi không còn bận tâm nhiều đến công việc nữa.[wait time="500"][r]
[call target="*lily_sm1_150"][call target="*lily_cl_makup_150"]
Cảm giác rất thoải mái...[p][call target="*lily_sm1_150"]
[jump target="*choice"]

*lil_t2
[cm]
[_](Chúng tôi cùng dạo bước trên phố.[lr]
[call target="*lily_sm1_150"]
Lily chỉ yên lặng đi theo tôi. Cô ấy đang cảm nhận từng cơn gió thổi qua.[p]
(...?[p]
[call target="*lily_sm2_150"]

[random_2][if exp="f.r==1"]
#Lilya
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
Vâng! Dù là đã sống ở đây được một thời gian...[wait time="400"][r]
Nhưng tôi vẫn chưa quen thuộc lắm với thị trấn này.[wait time="500"][r]
[call target="*lily_sm1_150"][call target="*lily_cl_makup_150"]
Có lẽ tôi nên thường xuyên ra ngoài như vậy...[p]
[call target="*lily_sm1_150"]
[else]
#Lilya
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
Vâng! Dù là đã tới đây sống được một thời gian...[wait time="400"][r]
Nhưng thị trấn này vẫn có chút xa lạ.[wait time="500"][r]
[call target="*lily_sm1_150"][call target="*lily_cl_makup_150"]
Có lẽ vì tôi không thường xuyên ra ngoài...[p]
[call target="*lily_sm1_150"]
[endif]
[jump target="*choice"]

*lil_t3
[cm]
[_](Chúng tôi cùng đi dạo trên phố trên phố.[lr]
[call target="*lily_sm1_150"]
Từng cơn gió nhẹ thổi qua mái tóc của Lily.[r]
Mắt cô ấy hơi khép cùng với nụ cười nhẹ trên môi.[p]
(...?[p]
[call target="*lily_sm2_150"]

[random_2]
[if exp="f.r==1"]
#Lilya
[playse loop="false" storage="lily/aha_1.ogg"  clear="true" ]
Ah! tôi cũng có ra ngoài đi dạo khi rảnh nhưng...[wait time="400"][r]
Hình như rất khó để thả lỏng tâm trí khi đi dạo một mình như vậy.[wait time="500"][call target="*lily_sm1_150"][p]
[else]
#Lilya
[playse loop="false" storage="lily/aha_1.ogg"  clear="true" ]
Ah! Thỉnh thoảng tôi cũng có ra ngoài đi dạo nhưng...[wait time="400"][r]
Rất khó để tạm gạt bỏ suy nghĩ về công việc.[wait time="500"][call target="*lily_sm1_150"][p]
[endif]
[jump target="*choice"]

*lil_t4
[cm]
[_](Chúng tôi cùng đi dạo trên phố trên phố.[lr]
Phía trước có một nữ sinh chú ý đến chúng tôi.[p]
(Cô bé vẫy tay chào tôi và hình như không nhận ra[r]
Bên cạnh tôi là lily-sensei. Tôi có chút hơi bối rối...[p]
[call target="*lily_sm1_150"]
Lily cũng chú ý đến. Cô ấy chỉ đáp lại bằng một nụ cười nhẹ[p]
(...?[p]
[call target="*lily_sm2_150"]
#Lilya
[playse loop="false" storage="lily/sm_2.ogg"  clear="true" ]
À! Chắc do ở trường tôi không quá nổi bật thôi. fufu~![wait time="500"][wait time="500"][call target="*lily_sm1_150"][p]
[jump target="*choice"]

*lil_t5
[cm]
[_](Chúng tôi tiếp tục đi dạo trên phố trên phố.[p]
(Những tia nắng nhạt chiếu hắt lên mái tóc của lily.[lr]
Cảnh vật phía sau cũng bồng bềnh trôi nổi theo từng bước đi của cô ấy.[p]
[call target="*lily_sm1_150"]

[random_2][if exp="f.r==1"]
Lily cũng chú ý đến ánh mắt của tôi.[lr] 
Cô ấy nhìn theo hướng đó với ánh mắt tò mò...[p]
[else]
Lily cũng chú ý đến ánh mắt của tôi.[lr] 
Cô ấy ngoái nhìn theo hướng đó với một nụ cười nhẹ[p]
[endif]
[jump target="*choice"]

*lil_t6
[cm]
[_](Từng cơn gió nhẹ thoảng qua,[r]
Cảnh sắc yên bình của thị trấn lần lượt lướt qua chúng tôi.[p]
[call target="*lily_def_150"]
(Lily có chút ngẩn người như đang suy nghĩ gì đó.[p]
(...[p]

[random_2][if exp="f.r==1"]
#Lilya
[call target="*lily_t_150"]
[playse loop="false" storage="lily/na_1.ogg"  clear="true" ]
Ah~!...Sensei?[lr] 
[call target="*lily_sm2_150"]
C-Chỉ là... nếu như... có thể...[p]
Cùng với người thân của mình lúc này thì thật tuyệt...[wait time="500"][call target="*lily_sm1_150"][p]
[_](Người thân của cô ấy...?[p]
(...![p]
#Lilya
[call target="*lily_t_r_150"]
[playse loop="false" storage="lily/na_1.ogg"  clear="true" ]
Ah~! K-Không có gì đâu ạ.[lr] 
[call target="*lily_sm1_r_150"]
T-Tôi cảm thấy... r-rất tốt khi đi dạo cùng với Sensei lúc này...[wait time="500"]Thật đó![call target="*lily_sm1_r_150"][p]
[else]
#Lilya
[call target="*lily_t_150"]
[playse loop="false" storage="lily/na_1.ogg"  clear="true" ]
Ah~! Không có gì đâu Sensei.[lr] 
[call target="*lily_sm2_150"]
C-Chỉ là tôi đang nghĩ nếu như... có thể...[p]
Cùng với người thân của mình lúc này thì thật tuyệt...[wait time="500"][call target="*lily_sm1_150"][p]
[_](Người thân của cô ấy...?[p]
(...![p]
#Lilya
[call target="*lily_t_r_150"]
[playse loop="false" storage="lily/na_1.ogg"  clear="true" ]
Ah~! K-Không phải vậy.[lr] 
[call target="*lily_sm1_r_150"]
T-Tôi vẫn cảm thấy... r-rất tốt khi đi dạo cùng với Sensei lúc này......[wait time="500"][call target="*lily_sm1_r_150"][p]
[endif]
[jump target="*choice"]

*lil_t7
[cm]
[_](Cảnh vật yên bình của thị trấn đang dần lùi lại [r]
theo mỗi bước đi của chúng tôi.[p]
(Mọi người xung quanh chúng tôi cũng bước đi với vẻ thong dong bình thản.[r]
Có lẽ đó là cách sống và sinh hoạt phổ biến nơi đây.[p]
(Tôi chợt nhớ tới có một người đàn ông với dáng vẻ hối hả vội vã[r] 
thường hay qua thị trấn này...[p]
[call target="*lily_sm2_150"]
#Lilya
[random_3][if exp="f.r==1"]
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
À! Ý của Sensei là ông Ferum sao.[lr] 
Mọi người ở đây hầu như đều biết tới ông ấy.[p]
Ông ấy có thể cung cấp rất nhiều loại vật tư cho thị trấn này.[lr]
Thật là một người chăm chỉ...[wait time="500"][call target="*lily_sm1_150"][p]
[elsif exp="f.r==2"]
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
À! Ý của Sensei là ông Ferum sao.[lr] 
Mọi người ở đây khá quen thuộc với sự xuất hiện của ông ấy.[p]
Ông ấy cung cấp nhiều loại vật tư từ bên ngoài.[lr]
Thật là một người bận rộn...[wait time="500"][call target="*lily_sm1_150"][p]
[elsif exp="f.r==3"]
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
À! Ý của Sensei là ông Ferum sao.[lr] 
Mọi người ở đây không xa lạ với sự xuất hiện của ông ấy.[p]
Dù tính cách có chút vội vã.[lr]
Thật là một người bận rộn...[wait time="500"][call target="*lily_sm1_150"][p]
[endif]
[jump target="*choice"]

*lil_t8
[cm]
[_](Các cửa hàng trên phố đã bắt đầu bận rộn.[lr]
Những mọi người vẫn có vẻ thong dong bình thản.[p]
(Có lẽ là thói quen sinh hoạt chung ở đây.[p]
[call target="*lily_sm1_150"]

[random_2][if exp="f.r==1"]
Lily cũng chú ý một chút theo hướng nhìn của tôi.[lr] 
Một nụ cười nhẹ trên môi cho thấy[r]
Cô ấy khá hài lòng với mọi thứ xung quanh.[p]
[else]
Lily cũng chú ý một chút theo ánh mắt của tôi.[lr] 
Một nụ cười nhẹ trên môi cho thấy[r]
Cô ấy khá hài lòng với cuộc sống ở đây.[p]
[endif]
[jump target="*choice"]

*lil_t9
[cm]
[_](Phía trước có một khu công viên vắng vẻ.[lr]
Tôi chợt nhớ tới một lời đồn nào đó gần đây.[p]
[call target="*lily_def_150"]
Lily cũng chú ý tới.[r] 
Vẻ mặt cô ấy có chút bối rối.[p]
(...[p]
[call target="*lily_def_r_150"]
Tôi nhìn sang cô ấy với một chút đùa giỡn khi[r]
Cố ý chuyển hướng bước chân tới công viên.[p]
#Lilya
[playse loop="false" storage="lily/na_1.ogg"  clear="true" ]
[call target="*lily_sm2_r_150"]
Ah~! Sensei...[lr]
Ở đây có vẻ hơi vắng vẻ...[p]
C-Chúng ta vẫn là... đi qua bên kia đi...[wait time="500"][call target="*lily_sm1_r_150"][p]
[_](Lily níu lấy tay áo tôi và nhìn tôi với một nụ cười gượng gạo...[lr]
Tôi đành đổi lại hướng đi theo mong nuốn của cô ấy.[p]
[call target="*lily_sm1_150"]
(Cũng thật không nghĩ cô ấy lại lo lắng về lời đồn đó đến vậy.[p]
[jump target="*choice"]

*lil_t10
[cm]
[_](Tôi cùng Lily dạo bước trên phố.[lr]
[call target="*lily_sm1_150"]
Tâm trạng của cô ấy hôm nay rất tốt.[p]
(...?[p]
[call target="*lily_sm2_150"]

[random_2][if exp="f.r==1"]
#Lilya
[playse loop="false" storage="lily/sone_1.ogg"  clear="true" ]
V-Vâng! Sensei![r][wait time="400"]
Công việc hôm nay khá thoải mái.[wait time="100"][p]
[call target="*lily_sm1_150"][call target="*lily_cl_makup_150"]
Và thật tuyệt khi...[r]
Có thể thoải mái dạo phố sau một ngày làm việc như vậy...[p][call target="*lily_sm1_150"]
[else]
#Lilya
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
V-Vâng! Sensei![r][wait time="400"]
Công việc hôm nay không quá bận rộn.[wait time="500"][r]
[call target="*lily_sm1_150"][call target="*lily_cl_makup_150"]
Thật tuyệt khi...[r]
Có thể thong thả dạo phố sau một ngày làm việc...[p][call target="*lily_sm1_150"]
[endif]
[jump target="*choice"]

*lil_t11
[cm]
[_](Chúng tôi cùng dạo bước trên phố.[lr]
[call target="*lily_sm1_150"]
Lily vẫn yên lặng đi theo tôi.[lr] 
Từng cơn gió nhẹ thổi qua gương mặt cô ấy.[p]
(...?[p]
[call target="*lily_sm2_150"]

[random_2][if exp="f.r==1"]
#Lilya
[playse loop="false" storage="lily/sone_1.ogg"  clear="true" ]
Ở thị trấn này, có thể cảm nhận được từng khoảnh khắc trôi qua...[wait time="400"][r]
[call target="*lily_sm1_150"]
Cuộc sống ở đây thật yên bình.[wait time="500"][r]
[call target="*lily_sm1_150"][call target="*lily_cl_makup_150"]
Thật tuyệt nếu có thể thường xuyên đi dạo như vậy...[lr]
Anh có nghĩ thế không? Sensei...[p]
[else]
#Lilya
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
Ở thị trấn này, Tôi có thể cảm nhận được từng khoảnh khắc trôi qua...[wait time="400"][r]
[call target="*lily_sm1_150"]
Nhịp sống ở đây thật yên bình.[wait time="500"][r]
[call target="*lily_sm1_150"][call target="*lily_cl_makup_150"]
Có lẽ chúng ta nên thường xuyên đi dạo như vậy...[p]
[endif]
[call target="*lily_sm1_150"]
[jump target="*choice"]

*lil_t12
[cm]
[_](Chúng tôi cùng đi dạo trên phố trên phố.[lr]
[call target="*lily_sm1_150"]
Từng cơn gió nhẹ thổi qua mái tóc của Lily.[r]
Mắt cô ấy hơi khép lại vì gió.[p]
[call target="*lily_sm2_150"]

[random_2]
[if exp="f.r==1"]
#Lilya
[playse loop="false" storage="lily/ne_1.ogg"  clear="true" ]
Cơn gió thật dễ chịu...[wait time="400"][r]
Trong thành phố gần như không thể cảm nhận được nó.[wait time="500"][call target="*lily_sm1_150"][p]
[else]
#Lilya
[playse loop="false" storage="lily/aha_1.ogg"  clear="true" ]
Ah! Cơn gió thật dễ chịu...[wait time="400"][r]
Rất khó để có thể cảm nhận nó ở thành phố tôi từng sống.[wait time="500"][call target="*lily_sm1_150"][p][endif]
[jump target="*choice"]

;;-------------------------------------------------
*end_date
[if exp="f.lily_st==6 && f.lil_love>=180"]
[jump target="*end_date_kiss1"][endif]
[random_100][if exp="f.lily_st>=7 && f.r>=20 && f.r<=85"]
[jump target="*end_date_love"][endif]

[cm](Trời đã bắt đầu tối. Tôi nghĩ đã đến lúc kết thúc...[p]
(Chúng tôi dừng lại trước cửa căn hộ của Lily...[p]
[bg time="500" method="crossfade" storage="bg/mod/school/lily_home.jpg" ]
#Lilya
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
[call target="*lily_sm2_150"]
Cảm ơn Sensei hôm nay đã cùng tôi hẹn hò...[lr]
Tâm trạng hiện giờ của tôi rất tốt, Hẹn gặp lại sensei ở trường nhé.[wait time="300"][playse loop="false" storage="lily/aha_1.ogg"  clear="true" ]
[call target="*lily_sm1_150"]
[_](...[p]
[black](Tôi chào tạm biệt cô ấy rồi trở về nhà.[p]
[call target="*delete"]
[jump storage="act_alone/out_alone.ks" target="*back_home_alone"]

*end_date_kiss1
[eval exp="f.lily_st=7"]
[cm][mod_win st="00.png" ]
[chara_mod name="other" time="10" storage="00.png" ]
(Trời đã bắt đầu tối. Tôi nghĩ đã đến lúc kết thúc...[p]
(Chúng tôi dừng lại trước cửa căn hộ của Lily...[p]
[bg time="500" method="crossfade" storage="bg/mod/school/lily_home.jpg" ]
#Lilya
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
[call target="*lily_sm2_150"]
Cảm ơn Sensei hôm nay đã cùng tôi hẹn hò...[lr]
Tâm trạng hiện giờ của tôi rất tốt...[p]
[call target="*lily_sm1_150"][call target="*lily_cl_makup_r_150"]
[aur_u_0]Umm...N-Ngoài ra thì...[wait time="600"]
;[chara_mod name="cg2" time="500" storage="00.png" ]
[call target="*lily_sm1_r_150"][p]
[set_black][hide_message_w]
[chara_mod name="ef" time="0" storage="o/sub/aurelia_huge/cen_dark.png" ]

[anim name="sub" time="100" top="-185" left="-300" ]
[anim name="cg1" time="100" top="-185" left="-300" ]
[anim name="cg2" time="100" top="-185" left="-300" ]
[anim name="cg3" time="100" top="-185" left="-300" ]
[call target="*lily_sm1_r_280"]
[hide_black]
[wait time="1000"][show_message_w]
#Lilya
[call target="*lily_sm1_280"][call target="*lily_cl_makup_r_280"]
[chara_show name="ef" time="100" top="-0" left="-0" wait="true" zindex="200" ]
[aur_um_1]*kiss*...[wait time="500"][p]
;[chara_mod name="cg2" time="500" storage="00.png" ]
[call target="*lily_sm1_r_280"]
[chara_mod name="ef" time="500" storage="00.png" ]

[_](Cô ấy hôn nhẹ lên môi tôi một cách lúng túng.[lr] 
Nụ hôn như chỉ lướt nhẹ qua...[r] 
nhưng tôi vẫn cảm nhận được sự mềm mại và ngọt ngào từ cô ấy.[p]
(Tôi có chút bối rối khi nhìn cô ấy lúc này...[p]

[set_black]
[anim name="sub" time="100" top="-5" left="60" ]
[anim name="cg1" time="100" top="-5" left="60" ]
[anim name="cg2" time="100" top="-5" left="60" ]
[anim name="cg3" time="100" top="-5" left="60" ]
[call target="*lily_def_r_150"]
[hide_black][wait time="300"]

[call target="*lily_t_150"][call target="*lily_cl_makup_r_150"]
#Lilya
[playse loop="false" storage="lily/na_1.ogg"  clear="true" ]
C-Cái này...l-là....là vì chúng ta vừa kết thúc h-hẹn hò n-nên cần phải...[p]
[call target="*lily_sm2_r_150"]
;[chara_mod name="cg2" time="50" storage="00.png" ]
[playse loop="false" storage="lily/sone_1.ogg"  clear="true" ]
Đ-Đúng vậy...[wait time="300"] Là vì...[wait time="300"]h-hẹn hò thôi, Sensei...[wait time="500"]
[call target="*lily_sm1_r_150"][playse loop="false" storage="lily/aha_1.ogg"  clear="true" ]
[p]

[call target="*lily_sm1_r_150"]
[_](Tôi chỉ có thể im lặng nhìn cô ấy...[p]
#Lilya
[call target="*lily_t_r_150"]
[playse loop="false" storage="lily/hatsukashiwane_1.ogg"  clear="true" ]
S-Sensei...Làm ơn... đừng nhìn tôi như vậy nữa...[wait time="600"]
[call target="*lily_sm1_r_150"]
;[chara_mod name="cg2" time="50" storage="00.png" ]
[p]
[_](Tôi có chút lúng túng tìm cách đổi chủ đề...[p]
[black](Tôi chào tạm biệt cô ấy rồi trở về nhà.[p]
[call target="*delete"]
[jump storage="act_alone/out_alone.ks" target="*back_home_alone"]


*end_date_love
[eval exp="f.lily_st=7"]
[cm][mod_win st="00.png" ]
[chara_mod name="other" time="10" storage="00.png" ]
(Trời đã bắt đầu tối. Tôi nghĩ đã đến lúc kết thúc...[p]
(Chúng tôi dừng lại trước cửa căn hộ của Lily...[p]
[bg time="500" method="crossfade" storage="bg/mod/school/lily_home.jpg" ]
#Lilya
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]
[call target="*lily_sm2_150"]
Cảm ơn Sensei hôm nay đã cùng tôi hẹn hò...[lr]
Tâm trạng hiện giờ của tôi rất tốt...[p]
[call target="*lily_sm1_150"][call target="*lily_cl_makup_r_150"]

[random_3]
[if exp="f.r==1"]
[aur_u_0]Umm...Sensei c-chờ một chút...[wait time="600"]
[elsif exp="f.r==2"]
[aur_u_0]Umm...Đ-Đợi một chút...Sensei...[wait time="600"]
[else]
[aur_u_0]Umm...N-Ngoài ra thì...[wait time="600"]
[endif]
[call target="*lily_sm1_r_150"][p]
[set_black][hide_message_w]
[chara_mod name="ef" time="0" storage="o/sub/aurelia_huge/cen_dark.png" ]

[anim name="sub" time="100" top="-185" left="-300" ]
[anim name="cg1" time="100" top="-185" left="-300" ]
[anim name="cg2" time="100" top="-185" left="-300" ]
[anim name="cg3" time="100" top="-185" left="-300" ]
[call target="*lily_sm1_r_280"]
[hide_black]
[wait time="1000"][show_message_w]
#Lilya
[call target="*lily_sm1_280"][call target="*lily_cl_makup_r_280"]
[chara_show name="ef" time="100" top="-0" left="-0" wait="true" zindex="200" ]
[aur_um_1]*kiss*...[wait time="500"][p]
[playse loop="false" storage="lily/aha_1.ogg"  clear="true" ]
;[chara_mod name="cg2" time="500" storage="00.png" ]
[call target="*lily_sm1_r_280"]
[chara_mod name="ef" time="900" storage="00.png" ]

[random_2][if exp="f.r==1"]
[_](Cô ấy đặt lên môi tôi một nụ hôn nhẹ...[lr] 
Nụ hôn lướt nhẹ một cách ý tứ khiến tôi[r]
Cảm thấy thật ngọt ngào....[p]
[else]
[_](Cô ấy hôn nhẹ lên môi tôi.[lr] 
Nụ hôn như chỉ lướt nhẹ một cách ý tứ khiến tôi[r]
Cảm thấy một sự mềm mại, ngọt ngào....[p]
[endif]
[call target="*lily_sm1_r_280"]
[_](Tôi im lặng nhìn cô ấy...[p]
#Lilya
[call target="*lily_sm2_r_280"]
[playse loop="false" storage="lily/sa_1.ogg"  clear="true" ]

[random_2][if exp="f.r==1"]
Cảm ơn Sensei vì hôm nay...[wait time="600"]
[call target="*lily_sm1_r_280"]
[else]
Cảm ơn Sensei vì đã cùng với tôi hôm nay...[wait time="600"]
[call target="*lily_sm1_r_280"]
[endif]
[p]

[_][random_2][if exp="f.r==1"]
(Ở khoảng cách gần như vậy, tôi cảm thấy hơi bối rối...[p]
[else]
(Ở khoảng cách gần như vậy, tôi vẫn có chút lúng túng...[p]
[endif]
[black](Tôi chào tạm biệt cô ấy rồi trở về nhà.[p]
[call target="*delete"]
[jump storage="act_alone/out_alone.ks" target="*back_home_alone"]

;=======call===========================
*lily_def_100
[chara_mod name="sub" time="0" storage="o/sub/lily_date/100/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="00.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]


*lily_def_r_100
[chara_mod name="sub" time="0" storage="o/sub/lily_date/100/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="00.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/100/red.png" ]
[return]

*lily_t_100
[chara_mod name="sub" time="0" storage="o/sub/lily_date/100/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/100/t.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_t_r_100
[chara_mod name="sub" time="0" storage="o/sub/lily_date/100/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/100/t.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/100/red.png" ]
[return]

*lily_sm1_100
[chara_mod name="sub" time="0" storage="o/sub/lily_date/100/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/100/sm1.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_sm1_r_100
[chara_mod name="sub" time="0" storage="o/sub/lily_date/100/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/100/sm1.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/100/red.png" ]
[return]

*lily_sm2_100
[chara_mod name="sub" time="0" storage="o/sub/lily_date/100/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/100/sm2.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_sm2_r_100
[chara_mod name="sub" time="0" storage="o/sub/lily_date/100/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/100/sm2.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/100/red.png" ]
[return]

*lily_cl_makup_100
[chara_mod name="cg2" time="0" storage="o/sub/lily_date/100/cl_makup.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_cl_makup_r_100
[chara_mod name="cg2" time="0" storage="o/sub/lily_date/100/cl_makup.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/100/red_cl.png" ]
[return]

;;-------------------------------------------------------------------
*lily_def_150
[chara_mod name="sub" time="0" storage="o/sub/lily_date/150/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="00.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]


*lily_def_r_150
[chara_mod name="sub" time="0" storage="o/sub/lily_date/150/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="00.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/150/red.png" ]
[return]

*lily_t_150
[chara_mod name="sub" time="0" storage="o/sub/lily_date/150/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/150/t.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_t_r_150
[chara_mod name="sub" time="0" storage="o/sub/lily_date/150/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/150/t.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/150/red.png" ]
[return]

*lily_sm1_150
[chara_mod name="sub" time="0" storage="o/sub/lily_date/150/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/150/sm1.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_sm1_r_150
[chara_mod name="sub" time="0" storage="o/sub/lily_date/150/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/150/sm1.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/150/red.png" ]
[return]

*lily_sm2_150
[chara_mod name="sub" time="0" storage="o/sub/lily_date/150/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/150/sm2.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_sm2_r_150
[chara_mod name="sub" time="0" storage="o/sub/lily_date/150/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/150/sm2.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/150/red.png" ]
[return]

*lily_cl_makup_150
[chara_mod name="cg2" time="0" storage="o/sub/lily_date/150/cl_makup.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_cl_makup_r_150
[chara_mod name="cg2" time="0" storage="o/sub/lily_date/150/cl_makup.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/150/red_cl.png" ]
[return]

;------------------------------------------------------
*lily_def_205
[chara_mod name="sub" time="0" storage="o/sub/lily_date/205/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="00.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]


*lily_def_r_205
[chara_mod name="sub" time="0" storage="o/sub/lily_date/205/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="00.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/205/red.png" ]
[return]

*lily_t_205
[chara_mod name="sub" time="0" storage="o/sub/lily_date/205/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/205/t.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_t_r_205
[chara_mod name="sub" time="0" storage="o/sub/lily_date/205/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/205/t.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/205/red.png" ]
[return]

*lily_sm1_205
[chara_mod name="sub" time="0" storage="o/sub/lily_date/205/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/205/sm1.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_sm1_r_205
[chara_mod name="sub" time="0" storage="o/sub/lily_date/205/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/205/sm1.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/205/red.png" ]
[return]

*lily_sm2_205
[chara_mod name="sub" time="0" storage="o/sub/lily_date/205/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/205/sm2.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_sm2_r_205
[chara_mod name="sub" time="0" storage="o/sub/lily_date/205/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/205/sm2.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/205/red.png" ]
[return]

*lily_cl_makup_205
[chara_mod name="cg2" time="0" storage="o/sub/lily_date/205/cl_makup.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_cl_makup_r_205
[chara_mod name="cg2" time="0" storage="o/sub/lily_date/205/cl_makup.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/205/red_cl.png" ]
[return]

;----------------------------------------------------------
*lily_def_280
[chara_mod name="sub" time="0" storage="o/sub/lily_date/280/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="00.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]


*lily_def_r_280
[chara_mod name="sub" time="0" storage="o/sub/lily_date/280/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="00.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/280/red.png" ]
[return]

*lily_t_280
[chara_mod name="sub" time="0" storage="o/sub/lily_date/280/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/280/t.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_t_r_280
[chara_mod name="sub" time="0" storage="o/sub/lily_date/280/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/280/t.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/280/red.png" ]
[return]

*lily_sm1_280
[chara_mod name="sub" time="0" storage="o/sub/lily_date/280/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/280/sm1.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_sm1_r_280
[chara_mod name="sub" time="0" storage="o/sub/lily_date/280/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/280/sm1.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/280/red.png" ]
[return]

*lily_sm2_280
[chara_mod name="sub" time="0" storage="o/sub/lily_date/280/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/280/sm2.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_sm2_r_280
[chara_mod name="sub" time="0" storage="o/sub/lily_date/280/lily_def.png" ]
[chara_mod name="cg1" time="0" storage="o/sub/lily_date/280/sm2.png" ]
[chara_mod name="cg2" time="0" storage="00.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/280/red.png" ]
[return]

*lily_cl_makup_280
[chara_mod name="cg2" time="0" storage="o/sub/lily_date/280/cl_makup.png" ]
[chara_mod name="cg3" time="0" storage="00.png" ]
[return]

*lily_cl_makup_r_280
[chara_mod name="cg2" time="0" storage="o/sub/lily_date/280/cl_makup.png" ]
[chara_mod name="cg3" time="0" storage="o/sub/lily_date/280/red_cl.png" ]
[return]







*timer
[if exp="f.act_al==1 || f.act_al==2 || f.act_al==3"][else]
[eval exp="f.act_al=2"][endif]
[eval exp="f.act_al=f.act_al-1"]
[if exp="f.act_al<=0"]
[eval exp="f.act=f.act+1"][endif][return]

*delete
[iscript]
delete f.li_t1; delete f.li_t2; delete f.li_t3; delete f.li_t4; delete f.li_t5; delete f.li_t6; delete f.li_t7; delete f.li_t8; delete f.li_t9; delete f.li_t10; delete f.li_t11; delete f.li_t12; delete f.li_t13; delete f.li_t14; delete f.li_t15;
[endscript][return]