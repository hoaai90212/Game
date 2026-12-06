;;-----ichibikun-------------
*lily_love_ref
[if exp="f.lily_st==7"]
[eval exp="f.li_love=200"]
[elsif exp="f.lily_st==6"]
[eval exp="f.li_love=180"]
[elsif exp="f.lily_st==5"]
[eval exp="f.li_love=150"]
[elsif exp="f.lily_st==4"]
[eval exp="f.li_love=120"]
[elsif exp="f.lily_st==3"]
[eval exp="f.li_love=80"]
[elsif exp="f.lily_st==2"]
[eval exp="f.li_love=50"]
[elsif exp="f.lily_st<=1"]
[eval exp="f.li_love=40"]
[else][eval exp="f.li_love=30"][endif]
[if exp="f.lil_love>=f.li_love"]
[eval exp="f.lil_love=f.li_love"][endif][return]

*lily_love
[call target="*lily_love_ref"]
[if exp="f.lil_love>=80"]
Có: 【[font color="0xFF00FF"][emb exp="f.lil_love"][resetfont]】 điểm thân mật với Lily-sensei.~♥♥♥
[elsif exp="f.lil_love>=50"]
Có: 【[font color="0xFF6600"][emb exp="f.lil_love"][resetfont]】 điểm thân mật với Lily-sensei.~♥♥
[elsif exp="f.lil_love>=0"]
Có: 【[font color="0xFFFF99"][emb exp="f.lil_love"][resetfont]】 điểm thân mật với Lily-sensei.~♥
[endif][return]
[s]




