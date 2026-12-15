140002740 mov [rsp+10h],rdx
140002745 push rbx
140002746 sub rsp,50h
14000274a mov rbx,rdx
14000274d mov dword [rsp+20h],0
140002755 mov rcx,rdx
140002758 call qword [rel 1400313F0h] ; Qt6Core.dll!??0QByteArray@@QEAA@XZ
14000275e mov dword [rsp+20h],1
140002766 mov rcx,rbx
140002769 call qword [rel 1400312C0h] ; Qt6Core.dll!?clear@QByteArray@@QEAAXXZ
14000276f xor r8d,r8d
140002772 mov edx,40h
140002777 mov rcx,rbx
14000277a call qword [rel 140031420h] ; Qt6Core.dll!?append@QByteArray@@QEAAAEAV1@_JD@Z
140002780 xor edx,edx
140002782 mov rcx,rbx
140002785 call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
14000278b mov byte [rax],1
14000278e mov edx,1
140002793 mov rcx,rbx
140002796 call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
14000279c mov byte [rax],81h
14000279f mov edx,2
1400027a4 mov rcx,rbx
1400027a7 call qword [rel 140031410h] ; Qt6Core.dll!??AQByteArray@@QEAAAEAD_J@Z
1400027ad mov byte [rax],0E3h
1400027b0 xor r9d,r9d
1400027b3 xor r8d,r8d
1400027b6 xor edx,edx
1400027b8 lea rcx,[rsp+28h]
1400027bd call qword [rel 1400312A0h] ; Qt6Core.dll!??0QMessageLogger@@QEAA@PEBDH0@Z
1400027c3 lea rdx,[rsp+70h]
1400027c8 mov rcx,rax
1400027cb call qword [rel 1400312A8h] ; Qt6Core.dll!?debug@QMessageLogger@@QEBA?AVQDebug@@XZ
1400027d1 nop
1400027d2 lea rdx,[rel 140032210h] ; [GenerateScramblerSeed] Generated seed
1400027d9 mov rcx,rax
1400027dc call qword [rel 140031340h] ; Qt6Core.dll!??6QDebug@@QEAAAEAV0@PEBD@Z
1400027e2 nop
1400027e3 lea rcx,[rsp+70h]
1400027e8 call qword [rel 140031320h] ; Qt6Core.dll!??1QDebug@@QEAA@XZ
1400027ee mov rax,rbx
1400027f1 add rsp,50h
1400027f5 pop rbx
1400027f6 ret
1400027f7 int3
