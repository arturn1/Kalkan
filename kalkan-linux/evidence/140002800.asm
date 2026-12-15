140002800 mov [rsp+18h],rbx
140002805 mov [rsp+20h],rbp
14000280a mov [rsp+10h],rdx
14000280f push rsi
140002810 push rdi
140002811 push r14
140002813 sub rsp,70h
140002817 mov esi,r9d
14000281a mov edi,r8d
14000281d mov r14,rdx
140002820 mov rbp,rcx
140002823 mov dword [rsp+20h],0
14000282b mov rcx,rdx
14000282e call qword [rel 1400313F0h] ; Qt6Core.dll!??0QByteArray@@QEAA@XZ
140002834 mov dword [rsp+20h],1
14000283c mov rcx,r14
14000283f call qword [rel 1400312C0h] ; Qt6Core.dll!?clear@QByteArray@@QEAAXXZ
140002845 xor r8d,r8d
140002848 mov edx,40h
14000284d mov rcx,r14
140002850 call qword [rel 140031420h] ; Qt6Core.dll!?append@QByteArray@@QEAAAEAV1@_JD@Z
140002856 xor edx,edx
140002858 mov rcx,r14
14000285b call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
140002861 mov byte [rax],1
140002864 mov edx,1
140002869 mov rcx,r14
14000286c call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
140002872 mov byte [rax],86h
140002875 mov edx,2
14000287a mov rcx,r14
14000287d call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
140002883 mov byte [rax],0E0h
140002886 movzx ebx,byte [rbp+40h]
14000288a mov edx,3
14000288f mov rcx,r14
140002892 call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
140002898 mov [rax],bl
14000289a mov edx,4
14000289f mov rcx,r14
1400028a2 call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
1400028a8 mov [rax],dil
1400028ab mov edx,5
1400028b0 mov rcx,r14
1400028b3 call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
1400028b9 mov ecx,esi
1400028bb sar ecx,8
1400028be mov [rax],cl
1400028c0 mov edx,6
1400028c5 mov rcx,r14
1400028c8 call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
1400028ce mov [rax],sil
1400028d1 mov edx,7
1400028d6 mov rcx,r14
1400028d9 call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
1400028df mov ebx,[rsp+0B0h]
1400028e6 mov [rax],bl
1400028e8 inc byte [rbp+40h]
1400028eb xor r9d,r9d
1400028ee xor r8d,r8d
1400028f1 xor edx,edx
1400028f3 lea rcx,[rsp+28h]
1400028f8 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
1400028fe lea rdx,[rsp+90h]
140002906 mov rcx,rax
140002909 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
14000290f nop
140002910 lea rdx,[rel 140032238h] ; [GenerateShowDevInfo] temp:
140002917 mov rcx,rax
14000291a call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002920 mov edx,edi
140002922 mov rcx,rax
140002925 call qword [rel 140031330h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@H@Z
14000292b lea rdx,[rel 140032258h] ;  fan:
140002932 mov rcx,rax
140002935 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
14000293b mov edx,esi
14000293d mov rcx,rax
140002940 call qword [rel 140031330h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@H@Z
140002946 lea rdx,[rel 140032260h] ;  cpuload:
14000294d mov rcx,rax
140002950 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002956 mov edx,ebx
140002958 mov rcx,rax
14000295b call qword [rel 140031330h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@H@Z
140002961 lea rdx,[rel 140032270h] ;  mFrameIndex:
140002968 mov rcx,rax
14000296b call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002971 movzx edx,byte [rbp+40h]
140002975 mov rcx,rax
140002978 call qword [rel 140031330h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@H@Z
14000297e nop
14000297f lea rcx,[rsp+90h]
140002987 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
14000298d xor r9d,r9d
140002990 xor r8d,r8d
140002993 xor edx,edx
140002995 lea rcx,[rsp+48h]
14000299a call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
1400029a0 lea rdx,[rsp+90h]
1400029a8 mov rcx,rax
1400029ab call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
1400029b1 nop
1400029b2 lea rdx,[rel 140032280h] ; [GenerateShowDevInfo] output:
1400029b9 mov rcx,rax
1400029bc call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
1400029c2 mov rbx,rax
1400029c5 mov r8b,20h
1400029c8 lea rdx,[rsp+28h]
1400029cd mov rcx,r14
1400029d0 call qword [rel 1400312D0h] ; Qt6Core.dll!?toHex@QByteArray@@QEBA?AV1@D@Z
1400029d6 nop
1400029d7 mov rdx,rax
1400029da mov rcx,rbx
1400029dd call qword [rel 140031350h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQByteArray@@@Z
1400029e3 nop
1400029e4 lea rcx,[rsp+28h]
1400029e9 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
1400029ef nop
1400029f0 lea rcx,[rsp+90h]
1400029f8 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
1400029fe mov rax,r14
140002a01 lea r11,[rsp+70h]
140002a06 mov rbx,[r11+30h]
140002a0a mov rbp,[r11+38h]
140002a0e mov rsp,r11
140002a11 pop r14
140002a13 pop rdi
140002a14 pop rsi
140002a15 ret
140002a16 int3
