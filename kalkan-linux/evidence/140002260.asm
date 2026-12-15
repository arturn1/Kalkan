140002260 push rbx
140002262 push rsi
140002263 push rdi
140002264 sub rsp,0A0h
14000226b mov rax,[rel 141318980h]
140002272 xor rax,rsp
140002275 mov [rsp+90h],rax
14000227d mov esi,r8d
140002280 mov rdi,rdx
140002283 mov rbx,rcx
140002286 mov rcx,[rcx+10h]
14000228a test rcx,rcx
14000228d jne short 0000000140002299h
14000228f mov eax,0FFFFF82Eh
140002294 jmp 00000001400023C1h
140002299 xor edx,edx
14000229b call 000000014002D694h
1400022a0 mov r8,rsi
1400022a3 mov rdx,rdi
1400022a6 mov rcx,[rbx+10h]
1400022aa call 000000014002D688h
1400022af test eax,eax
1400022b1 jg near 00000001400023BFh
1400022b7 xor r9d,r9d
1400022ba xor r8d,r8d
1400022bd xor edx,edx
1400022bf lea rcx,[rsp+50h]
1400022c4 call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
1400022ca lea rdx,[rsp+30h]
1400022cf mov rcx,rax
1400022d2 call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
1400022d8 nop
1400022d9 lea rdx,[rel 140031F20h] ; [writeData] error:
1400022e0 mov rcx,rax
1400022e3 call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
1400022e9 mov rdi,rax
1400022ec mov rcx,[rbx+10h]
1400022f0 call 000000014002D6A0h
1400022f5 mov rbx,rax
1400022f8 xorps xmm0,xmm0
1400022fb movups [rsp+70h],xmm0
140002300 xorps xmm1,xmm1
140002303 movdqu [rsp+80h],xmm1
14000230c mov rcx,rax
14000230f call 000000014002E8D8h
140002314 mov r8,rax
140002317 mov rdx,rbx
14000231a lea rcx,[rsp+70h]
14000231f call 0000000140001190h
140002324 nop
140002325 lea rdx,[rsp+70h]
14000232a lea rcx,[rsp+38h]
14000232f call qword [rel 1400312E8h] ; Qt6Core.dll!?fromStdWString@QString@@SA?AV1@AEBV?$basic_string@_WU?$char_traits@_W@std@@V?$allocator@_W@2@@std@@@Z
140002335 nop
140002336 mov rdx,[rsp+88h]
14000233e cmp rdx,7
140002342 jbe short 0000000140002392h
140002344 lea rdx,[rdx*2+2]
14000234c mov rcx,[rsp+70h]
140002351 mov rax,rcx
140002354 cmp rdx,1000h
14000235b jb short 000000014000238Ch
14000235d add rdx,27h
140002361 mov rcx,[rcx-8]
140002365 sub rax,rcx
140002368 sub rax,8
14000236c cmp rax,1Fh
140002370 jbe short 000000014000238Ch
140002372 mov qword [rsp+20h],0
14000237b xor r9d,r9d
14000237e xor r8d,r8d
140002381 xor edx,edx
140002383 xor ecx,ecx
140002385 call qword [rel 140031A00h] ; api-ms-win-crt-runtime-l1-1-0.dll!_invoke_watson
14000238b int3
14000238c call 000000014002D75Ch
140002391 nop
140002392 lea rdx,[rsp+38h]
140002397 mov rcx,rdi
14000239a call qword [rel 140031348h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@AEBVQString@@@Z
1400023a0 nop
1400023a1 lea rcx,[rsp+38h]
1400023a6 call qword [rel 140031228h] ; Qt6Core.dll!??1QString@@QEAA@XZ
1400023ac nop
1400023ad lea rcx,[rsp+30h]
1400023b2 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
1400023b8 mov eax,0FFFFF82Bh
1400023bd jmp short 00000001400023C1h
1400023bf xor eax,eax
1400023c1 mov rcx,[rsp+90h]
1400023c9 xor rcx,rsp
1400023cc call 000000014002DA40h
1400023d1 add rsp,0A0h
1400023d8 pop rdi
1400023d9 pop rsi
1400023da pop rbx
1400023db ret
