140008030 mov [rsp+10h],rbx
140008035 mov [rsp+18h],rsi
14000803a push rbp
14000803b push rdi
14000803c push r12
14000803e push r14
140008040 push r15
140008042 lea rbp,[rsp-37h]
140008047 sub rsp,0E0h
14000804e mov rax,[rel 141318980h]
140008055 xor rax,rsp
140008058 mov [rbp+2Fh],rax
14000805c mov rdi,rcx
14000805f xor r12d,r12d
140008062 cmp [rcx+48h],r12b
140008066 je near 00000001400083C3h
14000806c movzx r14d,r12w
140008070 xor r15b,r15b
140008073 movsxd rsi,[rcx+40h]
140008077 cmp esi,0FFFFFFFFh
14000807a je short 00000001400080AEh
14000807c mov rax,[rcx+10h]
140008080 test rax,rax
140008083 je short 000000014000808Ch
140008085 mov eax,[rax]
140008087 cmp eax,1
14000808a jle short 000000014000809Dh
14000808c xor r9d,r9d
14000808f xor r8d,r8d
140008092 xor edx,edx
140008094 add rcx,10h
140008098 call 0000000140007700h
14000809d mov rcx,rsi
1400080a0 shl rcx,5
1400080a4 mov rax,[rdi+18h]
1400080a8 movzx r15d,byte [rcx+rax+18h]
1400080ae movsxd rsi,[rdi+44h]
1400080b2 cmp esi,0FFFFFFFFh
1400080b5 je short 00000001400080E9h
1400080b7 mov rax,[rdi+28h]
1400080bb test rax,rax
1400080be je short 00000001400080C7h
1400080c0 mov eax,[rax]
1400080c2 cmp eax,1
1400080c5 jle short 00000001400080D8h
1400080c7 xor r9d,r9d
1400080ca xor r8d,r8d
1400080cd xor edx,edx
1400080cf lea rcx,[rdi+28h]
1400080d3 call 0000000140007700h
1400080d8 mov rcx,rsi
1400080db shl rcx,5
1400080df mov rax,[rdi+30h]
1400080e3 movzx r14d,word [rcx+rax+18h]
1400080e9 lea rcx,[rdi+70h]
1400080ed call qword [rel 1400312C0h] ; Qt6Core.dll!?clear@QByteArray@@QEAAXXZ
1400080f3 movzx r9d,r14w
1400080f7 movzx r8d,r15b
1400080fb mov [rsp+20h],r12d
140008100 lea rdx,[rbp-29h]
140008104 mov rcx,[rdi+68h]
140008108 call 0000000140002800h
14000810d nop
14000810e mov rbx,[rdi+68h]
140008112 lea rdx,[rbp-29h]
140008116 lea rcx,[rbp-71h]
14000811a call qword [rel 140031400h] ; Qt6Core.dll!??0QByteArray@@QEAA@AEBV0@@Z
140008120 mov r8,[rdi+68h]
140008124 mov r9,rax
140008127 movzx r8d,byte [r8+41h]
14000812c lea rdx,[rbp-41h]
140008130 mov rcx,rbx
140008133 call 0000000140002A20h
140008138 nop
140008139 mov rbx,[rdi+68h]
14000813d lea rdx,[rbp-41h]
140008141 lea rcx,[rbp+0Fh]
140008145 call qword [rel 140031400h] ; Qt6Core.dll!??0QByteArray@@QEAA@AEBV0@@Z
14000814b mov rdx,rax
14000814e mov rcx,rbx
140008151 call 0000000140003180h
140008156 xor r9d,r9d
140008159 xor r8d,r8d
14000815c xor edx,edx
14000815e lea rcx,[rbp-11h]
140008162 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140008168 lea rdx,[rbp-79h]
14000816c mov rcx,rax
14000816f call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140008175 nop
140008176 lea rdx,[rel 1400326A8h] ; [process trans] source:
14000817d mov rcx,rax
140008180 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140008186 mov rbx,rax
140008189 mov r8b,20h
14000818c lea rdx,[rbp+0Fh]
140008190 lea rcx,[rbp-29h]
140008194 call qword [rel 1400312D0h] ; Qt6Core.dll!?toHex@QByteArray@@QEBA?AV1@D@Z
14000819a nop
14000819b mov rdx,rax
14000819e mov rcx,rbx
1400081a1 call qword [rel 140031350h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQByteArray@@@Z
1400081a7 nop
1400081a8 lea rcx,[rbp+0Fh]
1400081ac call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
1400081b2 nop
1400081b3 lea rcx,[rbp-79h]
1400081b7 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
1400081bd xor r9d,r9d
1400081c0 xor r8d,r8d
1400081c3 xor edx,edx
1400081c5 lea rcx,[rbp-11h]
1400081c9 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
1400081cf lea rdx,[rbp-79h]
1400081d3 mov rcx,rax
1400081d6 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
1400081dc nop
1400081dd lea rdx,[rel 1400326C8h] ; [process trans] scramb:
1400081e4 mov rcx,rax
1400081e7 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
1400081ed mov rbx,rax
1400081f0 mov r8b,20h
1400081f3 lea rdx,[rbp+0Fh]
1400081f7 lea rcx,[rbp-41h]
1400081fb call qword [rel 1400312D0h] ; Qt6Core.dll!?toHex@QByteArray@@QEBA?AV1@D@Z
140008201 nop
140008202 mov rdx,rax
140008205 mov rcx,rbx
140008208 call qword [rel 140031350h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQByteArray@@@Z
14000820e nop
14000820f lea rcx,[rbp+0Fh]
140008213 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
140008219 nop
14000821a lea rcx,[rbp-79h]
14000821e call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140008224 lea rcx,[rbp-59h]
140008228 call qword [rel 1400313F0h] ; Qt6Core.dll!??0QByteArray@@QEAA@XZ
14000822e nop
14000822f mov rcx,[rdi+68h]
140008233 lea rdx,[rbp-59h]
140008237 mov rcx,[rcx+20h]
14000823b call 00000001400020C0h
140008240 test eax,eax
140008242 je near 000000014000833Bh
140008248 xor r9d,r9d
14000824b xor r8d,r8d
14000824e xor edx,edx
140008250 lea rcx,[rbp-11h]
140008254 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
14000825a lea rdx,[rbp-79h]
14000825e mov rcx,rax
140008261 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140008267 nop
140008268 lea rdx,[rel 1400326E8h] ; [process trans] ret after send result:
14000826f mov rcx,rax
140008272 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140008278 mov rsi,rax
14000827b mov rcx,[rdi+68h]
14000827f mov rcx,[rcx+20h]
140008283 mov rcx,[rcx+10h]
140008287 call 000000014002D6A0h
14000828c mov rbx,rax
14000828f xorps xmm0,xmm0
140008292 movups [rbp+0Fh],xmm0
140008296 xorps xmm1,xmm1
140008299 movdqu [rbp+1Fh],xmm1
14000829e mov rcx,rax
1400082a1 call 000000014002E8D8h
1400082a6 mov r8,rax
1400082a9 mov rdx,rbx
1400082ac lea rcx,[rbp+0Fh]
1400082b0 call 0000000140001190h
1400082b5 nop
1400082b6 lea rdx,[rbp+0Fh]
1400082ba lea rcx,[rbp-71h]
1400082be call qword [rel 1400312E8h] ; Qt6Core.dll!?fromStdWString@QString@@SA?AV1@AEBV?$basic_string@_WU?$char_traits@_W@std@@V?$allocator@_W@2@@std@@@Z
1400082c4 nop
1400082c5 mov rdx,[rbp+27h]
1400082c9 cmp rdx,7
1400082cd jbe short 0000000140008318h
1400082cf lea rdx,[rdx*2+2]
1400082d7 mov rcx,[rbp+0Fh]
1400082db mov rax,rcx
1400082de cmp rdx,1000h
1400082e5 jb short 0000000140008312h
1400082e7 add rdx,27h
1400082eb mov rcx,[rcx-8]
1400082ef sub rax,rcx
1400082f2 sub rax,8
1400082f6 cmp rax,1Fh
1400082fa jbe short 0000000140008312h
1400082fc mov [rsp+20h],r12
140008301 xor r9d,r9d
140008304 xor r8d,r8d
140008307 xor edx,edx
140008309 xor ecx,ecx
14000830b call qword [rel 140031A00h] ; api-ms-win-crt-runtime-l1-1-0.dll!_invoke_watson
140008311 int3
140008312 call 000000014002D75Ch
140008317 nop
140008318 lea rdx,[rbp-71h]
14000831c mov rcx,rsi
14000831f call qword [rel 140031348h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQString@@@Z
140008325 nop
140008326 lea rcx,[rbp-71h]
14000832a call qword [rel 140031228h] ; Qt6Core.dll!??1QString@@QEAA@XZ
140008330 nop
140008331 lea rcx,[rbp-79h]
140008335 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
14000833b xor r9d,r9d
14000833e xor r8d,r8d
140008341 xor edx,edx
140008343 lea rcx,[rbp-11h]
140008347 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
14000834d lea rdx,[rbp-79h]
140008351 mov rcx,rax
140008354 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
14000835a nop
14000835b lea rdx,[rel 140032710h] ; [process trans] return:
140008362 mov rcx,rax
140008365 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
14000836b mov rbx,rax
14000836e mov r8b,20h
140008371 lea rdx,[rbp+0Fh]
140008375 lea rcx,[rbp-59h]
140008379 call qword [rel 1400312D0h] ; Qt6Core.dll!?toHex@QByteArray@@QEBA?AV1@D@Z
14000837f nop
140008380 mov rdx,rax
140008383 mov rcx,rbx
140008386 call qword [rel 140031350h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQByteArray@@@Z
14000838c nop
14000838d lea rcx,[rbp+0Fh]
140008391 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
140008397 nop
140008398 lea rcx,[rbp-79h]
14000839c call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
1400083a2 nop
1400083a3 lea rcx,[rbp-59h]
1400083a7 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
1400083ad nop
1400083ae lea rcx,[rbp-41h]
1400083b2 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
1400083b8 nop
1400083b9 lea rcx,[rbp-29h]
1400083bd call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
1400083c3 mov rcx,[rbp+2Fh]
1400083c7 xor rcx,rsp
1400083ca call 000000014002DA40h
1400083cf lea r11,[rsp+0E0h]
1400083d7 mov rbx,[r11+38h]
1400083db mov rsi,[r11+40h]
1400083df mov rsp,r11
1400083e2 pop r15
1400083e4 pop r14
1400083e6 pop r12
1400083e8 pop rdi
1400083e9 pop rbp
1400083ea ret
