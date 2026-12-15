1400020c0 mov [rsp+18h],rbx
1400020c5 push rdi
1400020c6 sub rsp,100h
1400020cd mov rax,[rel 141318980h]
1400020d4 xor rax,rsp
1400020d7 mov [rsp+0F0h],rax
1400020df mov rdi,rdx
1400020e2 mov rbx,rcx
1400020e5 mov rcx,[rcx+10h]
1400020e9 test rcx,rcx
1400020ec jne short 00000001400020F8h
1400020ee mov eax,0FFFFF82Eh
1400020f3 jmp 0000000140002213h
1400020f8 xorps xmm0,xmm0
1400020fb xor eax,eax
1400020fd movups [rsp+60h],xmm0
140002102 movups [rsp+70h],xmm0
140002107 movups [rsp+80h],xmm0
14000210f movups [rsp+90h],xmm0
140002117 mov [rsp+0A0h],al
14000211e xor edx,edx
140002120 call 000000014002D694h
140002125 mov r9d,7D0h
14000212b mov r8d,41h
140002131 lea rdx,[rsp+60h]
140002136 mov rcx,[rbx+10h]
14000213a call 000000014002D68Eh
14000213f mov ebx,eax
140002141 test eax,eax
140002143 jg short 000000014000214Fh
140002145 mov eax,0FFFFF82Ah
14000214a jmp 0000000140002213h
14000214f movaps xmm0,[rsp+60h]
140002154 movaps [rsp+0B0h],xmm0
14000215c movaps xmm1,[rsp+70h]
140002161 movaps [rsp+0C0h],xmm1
140002169 movaps xmm0,[rsp+80h]
140002171 movaps [rsp+0D0h],xmm0
140002179 movaps xmm1,[rsp+90h]
140002181 movaps [rsp+0E0h],xmm1
140002189 mov rcx,rdi
14000218c call qword [rel 1400312C0h] ; Qt6Core.dll!?clear@QByteArray@@QEAAXXZ
140002192 mov r8,rbx
140002195 lea rdx,[rsp+0B0h]
14000219d mov rcx,rdi
1400021a0 call qword [rel 1400312C8h] ; Qt6Core.dll!?append@QByteArray@@QEAAAEAV1@PEBD_J@Z
1400021a6 xor r9d,r9d
1400021a9 xor r8d,r8d
1400021ac xor edx,edx
1400021ae lea rcx,[rsp+40h]
1400021b3 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
1400021b9 lea rdx,[rsp+20h]
1400021be mov rcx,rax
1400021c1 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
1400021c7 nop
1400021c8 lea rdx,[rel 140031F78h] ; [readData] Got:
1400021cf mov rcx,rax
1400021d2 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
1400021d8 mov rbx,rax
1400021db mov r8b,20h
1400021de lea rdx,[rsp+28h]
1400021e3 mov rcx,rdi
1400021e6 call qword [rel 1400312D0h] ; Qt6Core.dll!?toHex@QByteArray@@QEBA?AV1@D@Z
1400021ec nop
1400021ed mov rdx,rax
1400021f0 mov rcx,rbx
1400021f3 call qword [rel 140031350h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQByteArray@@@Z
1400021f9 nop
1400021fa lea rcx,[rsp+28h]
1400021ff call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
140002205 nop
140002206 lea rcx,[rsp+20h]
14000220b call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002211 xor eax,eax
140002213 mov rcx,[rsp+0F0h]
14000221b xor rcx,rsp
14000221e call 000000014002DA40h
140002223 mov rbx,[rsp+120h]
14000222b add rsp,100h
140002232 pop rdi
140002233 ret
