1400023e0 mov [rsp+18h],rbx
1400023e5 mov [rsp+20h],rsi
1400023ea push rdi
1400023eb sub rsp,0C0h
1400023f2 mov rax,[rel 141318980h]
1400023f9 xor rax,rsp
1400023fc mov [rsp+0B0h],rax
140002404 mov rdi,rdx
140002407 mov rsi,rcx
14000240a mov [rsp+28h],rdx
14000240f cmp qword [rcx+10h],0
140002414 jne short 0000000140002426h
140002416 mov rcx,rdx
140002419 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
14000241f xor eax,eax
140002421 jmp 0000000140002586h
140002426 xorps xmm0,xmm0
140002429 movups [rsp+70h],xmm0
14000242e movups [rsp+80h],xmm0
140002436 movups [rsp+90h],xmm0
14000243e movups [rsp+0A0h],xmm0
140002446 mov rcx,rdi
140002449 call qword [rel 1400312D8h] ; Qt6Core.dll!?size@QByteArray@@QEBA_JXZ
14000244f mov r8,rax
140002452 xor edx,edx
140002454 lea rcx,[rsp+70h]
140002459 call 000000014002E8AEh
14000245e mov rcx,rdi
140002461 call qword [rel 1400312D8h] ; Qt6Core.dll!?size@QByteArray@@QEBA_JXZ
140002467 mov rbx,rax
14000246a mov rcx,rdi
14000246d call qword [rel 1400312B8h] ; Qt6Core.dll!?data@QByteArray@@QEAAPEADXZ
140002473 mov rdx,rax
140002476 mov r8,rbx
140002479 lea rcx,[rsp+70h]
14000247e call 000000014002E8A8h
140002483 xor r9d,r9d
140002486 xor r8d,r8d
140002489 xor edx,edx
14000248b lea rcx,[rsp+48h]
140002490 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002496 lea rdx,[rsp+20h]
14000249b mov rcx,rax
14000249e call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
1400024a4 nop
1400024a5 lea rdx,[rel 140031F38h] ; [writeData] sent:
1400024ac mov rcx,rax
1400024af call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
1400024b5 mov rbx,rax
1400024b8 mov r8b,20h
1400024bb lea rdx,[rsp+30h]
1400024c0 mov rcx,rdi
1400024c3 call qword [rel 1400312D0h] ; Qt6Core.dll!?toHex@QByteArray@@QEBA?AV1@D@Z
1400024c9 nop
1400024ca mov rdx,rax
1400024cd mov rcx,rbx
1400024d0 call qword [rel 140031350h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQByteArray@@@Z
1400024d6 lea rdx,[rel 140031F50h] ;  Total:
1400024dd mov rcx,rax
1400024e0 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
1400024e6 mov rbx,rax
1400024e9 mov rcx,rdi
1400024ec call qword [rel 1400312D8h] ; Qt6Core.dll!?size@QByteArray@@QEBA_JXZ
1400024f2 mov rdx,rax
1400024f5 mov rcx,rbx
1400024f8 call qword [rel 140031338h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@_J@Z
1400024fe nop
1400024ff lea rcx,[rsp+30h]
140002504 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
14000250a nop
14000250b lea rcx,[rsp+20h]
140002510 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002516 mov rcx,rdi
140002519 call qword [rel 1400312D8h] ; Qt6Core.dll!?size@QByteArray@@QEBA_JXZ
14000251f mov r8,rax
140002522 lea rdx,[rsp+70h]
140002527 mov rcx,rsi
14000252a call 0000000140002260h
14000252f mov ebx,eax
140002531 xor r9d,r9d
140002534 xor r8d,r8d
140002537 xor edx,edx
140002539 lea rcx,[rsp+48h]
14000253e call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002544 lea rdx,[rsp+20h]
140002549 mov rcx,rax
14000254c call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002552 nop
140002553 lea rdx,[rel 140031F60h] ; [writeData] send res:
14000255a mov rcx,rax
14000255d call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002563 mov edx,ebx
140002565 mov rcx,rax
140002568 call qword [rel 140031330h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@H@Z
14000256e nop
14000256f lea rcx,[rsp+20h]
140002574 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
14000257a nop
14000257b mov rcx,rdi
14000257e call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
140002584 mov eax,ebx
140002586 mov rcx,[rsp+0B0h]
14000258e xor rcx,rsp
140002591 call 000000014002DA40h
140002596 lea r11,[rsp+0C0h]
14000259e mov rbx,[r11+20h]
1400025a2 mov rsi,[r11+28h]
1400025a6 mov rsp,r11
1400025a9 pop rdi
1400025aa ret
