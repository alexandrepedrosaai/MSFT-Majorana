.text
.globl majorana_phase_shift_avx512
.type majorana_phase_shift_avx512,@function
# SysV: rdi=real*, rsi=imag*, rdx=count, xmm0=cos(phi), xmm1=sin(phi)
majorana_phase_shift_avx512:
    vbroadcastsd %xmm0, %zmm2
    vbroadcastsd %xmm1, %zmm3
    xor %rax, %rax
.Lphase_loop:
    cmp %rdx, %rax
    jae .Lphase_done
    vmovupd (%rdi,%rax,8), %zmm4
    vmovupd (%rsi,%rax,8), %zmm5
    vmulpd %zmm2, %zmm4, %zmm6
    vfnmadd231pd %zmm3, %zmm5, %zmm6
    vmulpd %zmm3, %zmm4, %zmm7
    vfmadd231pd %zmm2, %zmm5, %zmm7
    vmovupd %zmm6, (%rdi,%rax,8)
    vmovupd %zmm7, (%rsi,%rax,8)
    add $8, %rax
    jmp .Lphase_loop
.Lphase_done:
    vzeroupper
    ret
