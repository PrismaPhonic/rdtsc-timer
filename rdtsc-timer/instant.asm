clock_gettime:
	endbr64                         
	movq   0x1348e5(%rip), %rax     
	movq   0x2e0(%rax), %rax        
	testq  %rax, %rax               
	je     0x7f28f06fb550             ; <+48>
	subq   $0x8, %rsp               
	callq  *%rax                    
	testl  %eax, %eax               
	jne    0x7f28f06fb560             ; <+64>
	xorl   %eax, %eax               
	addq   $0x8, %rsp               
	retq                            
	nopl   (%rax,%rax)              
	movl   $0xe4, %eax              
	syscall                         
	testl  %eax, %eax               
	jne    0x7f28f06fb580             ; <+96>
	xorl   %eax, %eax               
	retq                            
	nop                             
	movq   0x134781(%rip), %rdx     
	negl   %eax                     
	movl   %eax, %fs:(%rdx)         
	movl   $0xffffffff, %eax          ; imm = 0xFFFFFFFF
	jmp    0x7f28f06fb543             ; <+35>
	nop                             
	nopw   %cs:(%rax,%rax)          
	cmpl   $-0x26, %eax             
	je     0x7f28f06fb597             ; <+119>
	movq   0x13475c(%rip), %rdx     
	negl   %eax                     
	movl   %eax, %fs:(%rdx)         
	movl   $0xffffffff, %eax          ; imm = 0xFFFFFFFF
	retq                            
	movq   0x13474a(%rip), %rax     
	movl   $0x26, %fs:(%rax)        
	jmp    0x7f28f06fb591 
