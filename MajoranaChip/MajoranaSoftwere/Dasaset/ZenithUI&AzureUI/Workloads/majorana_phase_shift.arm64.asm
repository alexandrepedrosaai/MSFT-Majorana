.text
.global _majorana_phase_shift_neon
.align 2
// x0=real*, x1=imag*, x2=count; d0=cos(phi), d1=sin(phi)
_majorana_phase_shift_neon:
    dup v2.2d, v0.d[0]
    dup v3.2d, v1.d[0]
    mov x3, #0
1:
    cmp x3, x2
    b.hs 2f
    ld1 {v4.2d}, [x0]
    ld1 {v5.2d}, [x1]
    fmul v6.2d, v4.2d, v2.2d
    fmls v6.2d, v5.2d, v3.2d
    fmul v7.2d, v4.2d, v3.2d
    fmla v7.2d, v5.2d, v2.2d
    st1 {v6.2d}, [x0], #16
    st1 {v7.2d}, [x1], #16
    add x3, x3, #2
    b 1b
2:
    ret
