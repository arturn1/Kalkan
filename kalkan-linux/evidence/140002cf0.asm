140002cf0 mov [rsp+10h],rbx
140002cf5 mov [rsp+18h],rsi
140002cfa push rbp
140002cfb push rdi
140002cfc push r14
140002cfe mov rbp,rsp
140002d01 sub rsp,80h
140002d08 movzx esi,r8w
140002d0c movzx r14d,dx
140002d10 mov rdi,rcx
140002d13 mov edx,416h
140002d18 mov r8d,1100h
140002d1e mov rcx,[rcx+20h]
140002d22 call 0000000140001A70h
140002d27 test eax,eax
140002d29 je short 0000000140002D76h
140002d2b xor r9d,r9d
140002d2e xor r8d,r8d
140002d31 xor edx,edx
140002d33 lea rcx,[rbp-48h]
140002d37 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002d3d lea rdx,[rbp+20h]
140002d41 mov rcx,rax
140002d44 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002d4a nop
140002d4b lea rdx,[rel 1400320B0h] ; [open] Open device failed
140002d52 mov rcx,rax
140002d55 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002d5b nop
140002d5c lea rcx,[rbp+20h]
140002d60 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002d66 mov rcx,[rdi+20h]
140002d6a call 00000001400017B0h
140002d6f xor al,al
140002d71 jmp 000000014000308Ch
140002d76 mov rbx,[rdi+20h]
140002d7a lea rdx,[rbp-48h]
140002d7e mov rcx,rdi
140002d81 call 0000000140002740h
140002d86 mov rdx,rax
140002d89 mov rcx,rbx
140002d8c call 00000001400023E0h
140002d91 test eax,eax
140002d93 je short 0000000140002DC8h
140002d95 xor r9d,r9d
140002d98 xor r8d,r8d
140002d9b xor edx,edx
140002d9d lea rcx,[rbp-48h]
140002da1 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002da7 lea rdx,[rbp+20h]
140002dab mov rcx,rax
140002dae call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002db4 nop
140002db5 lea rdx,[rel 1400320D0h] ; [open] Write scrambler seed failed
140002dbc mov rcx,rax
140002dbf call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002dc5 nop
140002dc6 jmp short 0000000140002D5Ch
140002dc8 lea rcx,[rbp-60h]
140002dcc call qword [rel 1400313F0h] ; Qt6Core.dll!??0QByteArray@@QEAA@XZ
140002dd2 nop
140002dd3 lea rdx,[rbp-60h]
140002dd7 mov rcx,[rdi+20h]
140002ddb call 00000001400020C0h
140002de0 xor edx,edx
140002de2 test eax,eax
140002de4 je short 0000000140002E2Fh
140002de6 xor r9d,r9d
140002de9 xor r8d,r8d
140002dec lea rcx,[rbp-48h]
140002df0 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002df6 lea rdx,[rbp+20h]
140002dfa mov rcx,rax
140002dfd call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002e03 nop
140002e04 lea rdx,[rel 1400320F8h] ; [open] read received data failed
140002e0b mov rcx,rax
140002e0e call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002e14 nop
140002e15 lea rcx,[rbp+20h]
140002e19 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002e1f mov rcx,[rdi+20h]
140002e23 call 00000001400017B0h
140002e28 xor bl,bl
140002e2a jmp 000000014000307Fh
140002e2f lea rcx,[rbp-60h]
140002e33 call qword [rel 140031408h] ; Qt6Core.dll!?at@QByteArray@@QEBAD_J@Z
140002e39 mov edx,1
140002e3e lea rcx,[rbp-60h]
140002e42 cmp al,0E3h
140002e44 jne short 0000000140002EACh
140002e46 call qword [rel 140031408h] ; Qt6Core.dll!?at@QByteArray@@QEBAD_J@Z
140002e4c mov [rdi+41h],al
140002e4f xor r9d,r9d
140002e52 xor r8d,r8d
140002e55 xor edx,edx
140002e57 lea rcx,[rbp-48h]
140002e5b call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002e61 lea rdx,[rbp+20h]
140002e65 mov rcx,rax
140002e68 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002e6e nop
140002e6f lea rdx,[rel 140032120h] ; [open] Got seed:
140002e76 mov rcx,rax
140002e79 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002e7f movzx edx,byte [rdi+41h]
140002e83 mov rcx,rax
140002e86 call qword [rel 140031330h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@H@Z
140002e8c lea rdx,[rel 140032134h] ;  at 0
140002e93 mov rcx,rax
140002e96 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002e9c nop
140002e9d lea rcx,[rbp+20h]
140002ea1 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002ea7 jmp 0000000140002F6Ah
140002eac call qword [rel 140031408h] ; Qt6Core.dll!?at@QByteArray@@QEBAD_J@Z
140002eb2 cmp al,0E3h
140002eb4 jne short 0000000140002F22h
140002eb6 mov edx,2
140002ebb lea rcx,[rbp-60h]
140002ebf call qword [rel 140031408h] ; Qt6Core.dll!?at@QByteArray@@QEBAD_J@Z
140002ec5 mov [rdi+41h],al
140002ec8 xor r9d,r9d
140002ecb xor r8d,r8d
140002ece xor edx,edx
140002ed0 lea rcx,[rbp-48h]
140002ed4 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002eda lea rdx,[rbp+20h]
140002ede mov rcx,rax
140002ee1 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002ee7 nop
140002ee8 lea rdx,[rel 140032120h] ; [open] Got seed:
140002eef mov rcx,rax
140002ef2 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002ef8 movzx edx,byte [rdi+41h]
140002efc mov rcx,rax
140002eff call qword [rel 140031330h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@H@Z
140002f05 lea rdx,[rel 14003213Ch] ;  at 1
140002f0c mov rcx,rax
140002f0f call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002f15 nop
140002f16 lea rcx,[rbp+20h]
140002f1a call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002f20 jmp short 0000000140002F6Ah
140002f22 xor r9d,r9d
140002f25 xor r8d,r8d
140002f28 xor edx,edx
140002f2a lea rcx,[rbp-48h]
140002f2e call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002f34 lea rdx,[rbp+20h]
140002f38 mov rcx,rax
140002f3b call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002f41 nop
140002f42 lea rdx,[rel 140032148h] ; [open] Can't found 0xE3
140002f49 mov rcx,rax
140002f4c call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002f52 nop
140002f53 lea rcx,[rbp+20h]
140002f57 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002f5d mov rcx,[rdi+20h]
140002f61 call 00000001400017B0h
140002f66 mov byte [rdi+41h],0
140002f6a xor r9d,r9d
140002f6d xor r8d,r8d
140002f70 xor edx,edx
140002f72 lea rcx,[rbp-48h]
140002f76 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002f7c lea rdx,[rbp+20h]
140002f80 mov rcx,rax
140002f83 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002f89 nop
140002f8a lea rdx,[rel 140032160h] ; [open] USB: VID-
140002f91 mov rcx,rax
140002f94 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002f9a movzx edx,r14w
140002f9e mov rcx,rax
140002fa1 call qword [rel 140031328h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@G@Z
140002fa7 lea rdx,[rel 140031DC0h] ;  PID-
140002fae mov rcx,rax
140002fb1 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002fb7 movzx edx,si
140002fba mov rcx,rax
140002fbd call qword [rel 140031328h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@G@Z
140002fc3 nop
140002fc4 lea rcx,[rbp+20h]
140002fc8 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002fce xor r9d,r9d
140002fd1 xor r8d,r8d
140002fd4 xor edx,edx
140002fd6 lea rcx,[rbp-28h]
140002fda call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002fe0 lea rdx,[rbp+20h]
140002fe4 mov rcx,rax
140002fe7 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002fed nop
140002fee lea rdx,[rel 140032178h] ; [open] recvArr:
140002ff5 mov rcx,rax
140002ff8 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002ffe mov rbx,rax
140003001 mov r8b,20h
140003004 lea rdx,[rbp-48h]
140003008 lea rcx,[rbp-60h]
14000300c call qword [rel 1400312D0h] ; Qt6Core.dll!?toHex@QByteArray@@QEBA?AV1@D@Z
140003012 nop
140003013 mov rdx,rax
140003016 mov rcx,rbx
140003019 call qword [rel 140031350h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQByteArray@@@Z
14000301f nop
140003020 lea rcx,[rbp-48h]
140003024 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
14000302a nop
14000302b lea rcx,[rbp+20h]
14000302f call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140003035 xor r9d,r9d
140003038 xor r8d,r8d
14000303b xor edx,edx
14000303d lea rcx,[rbp-28h]
140003041 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140003047 lea rdx,[rbp+20h]
14000304b mov rcx,rax
14000304e call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140003054 nop
140003055 lea rdx,[rel 140032190h] ; [open] Got seed:
14000305c mov rcx,rax
14000305f call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140003065 movzx edx,byte [rdi+41h]
140003069 mov rcx,rax
14000306c call qword [rel 140031330h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@H@Z
140003072 nop
140003073 lea rcx,[rbp+20h]
140003077 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
14000307d mov bl,1
14000307f lea rcx,[rbp-60h]
140003083 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
140003089 movzx eax,bl
14000308c lea r11,[rsp+80h]
140003094 mov rbx,[r11+28h]
140003098 mov rsi,[r11+30h]
14000309c mov rsp,r11
14000309f pop r14
1400030a1 pop rdi
1400030a2 pop rbp
1400030a3 ret
