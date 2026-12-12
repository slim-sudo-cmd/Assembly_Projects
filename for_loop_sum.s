.arch armv8-a
.global main
.section .rodata

.lc_title_highlight:
    .string "\n========== • For Loop & SysCall• ==========\n\n>>> Adding All iteration Variables\n>>> Return value via SYS-CALL\n"

.text

main:
    // >>> Prologue
    stp x29,x30,[sp,#-48]!
    mov x29,sp
    stp x19,x20,[sp,#16]

    // >>> Highlighting the program context
    adrp x0,.lc_title_highlight
    add x0,x0,:lo12:.lc_title_highlight
    bl printf

    mov x19,#0          // Initiation for i
    mov x20,#0          // Initiation for Sum

loop_start:
    cmp x19,#10         // >>> Checks if its greater than 10
    b.gt loop_end       // >>> Loop ends if x19 > 10
    
    // >>> Adding the iteration variables
    add x20,x20,x19     // Adding Sum + i
    add x19,x19,#1      // Adding i + 1
    b loop_start

loop_end:
    mov w0,w20
    ldp x19,x20,[sp,#16]    // restoring caller pointers
    ldp x29,x30,[sp],#48  // restoring frame pointer
    mov x8,#93
    svc #0


