.text
.globl density_outer_product_avx512
.type density_outer_product_avx512,@function
# rdi=state, rsi=matrix, rdx=dimension; real-valued reference outer product
density_outer_product_avx512:
    xor %rax, %rax
.Louter_i:
    cmp %rdx, %rax
    jae .Louter_done
    vbroadcastsd (%rdi,%rax,8), %zmm0
    xor %rcx, %rcx
.Louter_j:
    cmp %rdx, %rcx
    jae .Louter_next
    vmovupd (%rdi,%rcx,8), %zmm1
    vmulpd %zmm1, %zmm0, %zmm2
    imul %rdx, %rax, %r8
    add %rcx, %r8
    vmovupd %zmm2, (%rsi,%r8,8)
    add $8, %rcx
    jmp .Louter_j
.Louter_next:
    inc %rax
    jmp .Louter_i
.Louter_done:
    vzeroupper
    ret
