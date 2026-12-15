140002a20 mov [rsp+8],rbx
140002a25 mov [rsp+20h],r9
140002a2a mov [rsp+10h],rdx
140002a2f push rbp
140002a30 push rsi
140002a31 push rdi
140002a32 push r12
140002a34 push r13
140002a36 push r14
140002a38 push r15
140002a3a sub rsp,80h
140002a41 mov r15,r9
140002a44 movzx r13d,r8b
140002a48 mov r14,rdx
140002a4b xor edi,edi
140002a4d mov [rsp+30h],edi
140002a51 movzx ebx,r13b
140002a55 mov rcx,rdx
140002a58 call qword [rel 1400313F0h] ; Qt6Core.dll!??0QByteArray@@QEAA@XZ
140002a5e mov dword [rsp+30h],1
140002a66 mov r12d,3
140002a6c mov esi,r12d
140002a6f nop
140002a70 mov rdx,rdi
140002a73 mov rcx,r15
140002a76 call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
140002a7c movzx edx,byte [rax]
140002a7f mov rcx,r14
140002a82 call qword [rel 140031418h] ; Qt6Core.dll!?append@QByteArray@@QEAAAEAV1@D@Z
140002a88 inc rdi
140002a8b sub rsi,1
140002a8f jne short 0000000140002A70h
140002a91 mov rcx,r15
140002a94 call qword [rel 140031430h] ; Qt6Core.dll!?length@QByteArray@@QEBA_JXZ
140002a9a cmp rax,r12
140002a9d jle near 0000000140002B60h
140002aa3 mov rbp,r12
140002aa6 nop word [rax+rax]
140002ab0 xor edx,edx
140002ab2 mov rcx,r14
140002ab5 call qword [rel 140031418h] ; Qt6Core.dll!?append@QByteArray@@QEAAAEAV1@D@Z
140002abb xor sil,sil
140002abe xchg ax,ax
140002ac0 mov rdx,rbp
140002ac3 mov rcx,r15
140002ac6 call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
140002acc movzx ecx,sil
140002ad0 movzx edi,byte [rax]
140002ad3 shl dil,cl
140002ad6 and dil,80h
140002ada movzx eax,bl
140002add and al,0F0h
140002adf shl al,3
140002ae2 add dil,al
140002ae5 movzx eax,bl
140002ae8 and al,80h
140002aea add dil,al
140002aed mov rdx,rbp
140002af0 mov rcx,r14
140002af3 call qword [rel 140031408h] ; Qt6Core.dll!?at@QByteArray@@QEBAD_J@Z
140002af9 movzx edx,dil
140002afd movzx ecx,sil
140002b01 shr dl,cl
140002b03 add al,dl
140002b05 mov [rsp+0D0h],al
140002b0c mov qword [rsp+20h],1
140002b15 lea r9,[rsp+0D0h]
140002b1d mov r8d,1
140002b23 mov rdx,rbp
140002b26 mov rcx,r14
140002b29 call qword [rel 140031428h] ; Qt6Core.dll!?replace@QByteArray@@QEAAAEAV1@_J0PEBD0@Z
140002b2f shr dil,6
140002b33 movzx eax,bl
140002b36 add al,al
140002b38 lea ebx,[rax+rdi]
140002b3b inc sil
140002b3e cmp sil,8
140002b42 jb near 0000000140002AC0h
140002b48 inc r12d
140002b4b movsxd rbp,r12d
140002b4e mov rcx,r15
140002b51 call qword [rel 140031430h] ; Qt6Core.dll!?length@QByteArray@@QEBA_JXZ
140002b57 cmp rbp,rax
140002b5a jl near 0000000140002AB0h
140002b60 xor r9d,r9d
140002b63 xor r8d,r8d
140002b66 xor edx,edx
140002b68 lea rcx,[rsp+40h]
140002b6d call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002b73 lea rdx,[rsp+38h]
140002b78 mov rcx,rax
140002b7b call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002b81 nop
140002b82 lea rdx,[rel 1400321C8h] ; [Scrambler] init:
140002b89 mov rcx,rax
140002b8c call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002b92 mov edx,r13d
140002b95 mov rcx,rax
140002b98 call qword [rel 140031330h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@H@Z
140002b9e nop
140002b9f lea rcx,[rsp+38h]
140002ba4 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002baa xor r9d,r9d
140002bad xor r8d,r8d
140002bb0 xor edx,edx
140002bb2 lea rcx,[rsp+60h]
140002bb7 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002bbd lea rdx,[rsp+38h]
140002bc2 mov rcx,rax
140002bc5 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002bcb nop
140002bcc lea rdx,[rel 1400321E0h] ; [Scrambler] src:
140002bd3 mov rcx,rax
140002bd6 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002bdc mov rbx,rax
140002bdf mov r8b,20h
140002be2 lea rdx,[rsp+40h]
140002be7 mov rcx,r15
140002bea call qword [rel 1400312D0h] ; Qt6Core.dll!?toHex@QByteArray@@QEBA?AV1@D@Z
140002bf0 nop
140002bf1 mov rdx,rax
140002bf4 mov rcx,rbx
140002bf7 call qword [rel 140031350h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQByteArray@@@Z
140002bfd nop
140002bfe lea rcx,[rsp+40h]
140002c03 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
140002c09 nop
140002c0a lea rcx,[rsp+38h]
140002c0f call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002c15 xor r9d,r9d
140002c18 xor r8d,r8d
140002c1b xor edx,edx
140002c1d lea rcx,[rsp+60h]
140002c22 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
140002c28 lea rdx,[rsp+38h]
140002c2d mov rcx,rax
140002c30 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
140002c36 nop
140002c37 lea rdx,[rel 1400321F8h] ; [Scrambler] out:
140002c3e mov rcx,rax
140002c41 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
140002c47 mov rbx,rax
140002c4a mov r8b,20h
140002c4d lea rdx,[rsp+40h]
140002c52 mov rcx,r14
140002c55 call qword [rel 1400312D0h] ; Qt6Core.dll!?toHex@QByteArray@@QEBA?AV1@D@Z
140002c5b nop
140002c5c mov rdx,rax
140002c5f mov rcx,rbx
140002c62 call qword [rel 140031350h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQByteArray@@@Z
140002c68 nop
140002c69 lea rcx,[rsp+40h]
140002c6e call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
140002c74 nop
140002c75 lea rcx,[rsp+38h]
140002c7a call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
140002c80 nop
140002c81 mov rcx,r15
140002c84 call qword [rel 1400312B0h] ; Qt6Core.dll!??1QByteArray@@QEAA@XZ
140002c8a mov rax,r14
140002c8d mov rbx,[rsp+0C0h]
140002c95 add rsp,80h
140002c9c pop r15
140002c9e pop r14
140002ca0 pop r13
140002ca2 pop r12
140002ca4 pop rdi
140002ca5 pop rsi
140002ca6 pop rbp
140002ca7 ret
140002ca8 int3
