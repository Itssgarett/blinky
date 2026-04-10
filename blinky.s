.global main
.func main
.thumb_func

.equ LED0, 26
.equ LED1, 27
.equ LED2, 28
.equ LED3, 29

.data
gpio_oe:  .word 0xd0000024
gpio_on:  .word 0xd0000014
gpio_off: .word 0xd0000018

.text

main:

    ## initializing LEDs
    movs r0, #LED0
    bl gpio_init
    movs r0, #LED1
    bl gpio_init
    movs r0, #LED2
    bl gpio_init
    movs r0, #LED3
    bl gpio_init

    ## enable outputs
    ldr r1, =gpio_oe
    ldr r1, [r1]

    movs r2, #1
    lsl r2, #LED0
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED1
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED2
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED3
    str r2, [r1]

loop:
    bl show_sequence
    b loop


## function
show_sequence:
    mov r4, lr

    ## clear 
    ldr r1, =gpio_off
    ldr r1, [r1]

    movs r2, #1
    lsl r2, #LED0
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED1
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED2
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED3
    str r2, [r1]


    ## Show 6
    ldr r1, =gpio_on
    ldr r1, [r1]

    movs r2, #1
    lsl r2, #LED1
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED2
    str r2, [r1]

    ## display for 1000 ms 
    ldr r0, =1000
    bl sleep_ms


    ## clear so lights don't bug
    ldr r1, =gpio_off
    ldr r1, [r1]

    movs r2, #1
    lsl r2, #LED0
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED1
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED2
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED3
    str r2, [r1]

    ldr r0, =100
    bl sleep_ms


    ## Show 7
    ldr r1, =gpio_on
    ldr r1, [r1]

    movs r2, #1
    lsl r2, #LED0
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED1
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED2
    str r2, [r1]

    ## display for 1000 ms
    ldr r0, =1000
    bl sleep_ms


    ## clear so lights don't bug 
    ldr r1, =gpio_off
    ldr r1, [r1]

    movs r2, #1
    lsl r2, #LED0
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED1
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED2
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED3
    str r2, [r1]

    ldr r0, =100
    bl sleep_ms


    ## Show 1
    ldr r1, =gpio_on
    ldr r1, [r1]

    movs r2, #1
    lsl r2, #LED0
    str r2, [r1]

    ## display for 1000 ms
    ldr r0, =1000
    bl sleep_ms


    ## last clear 
    ldr r1, =gpio_off
    ldr r1, [r1]

    movs r2, #1
    lsl r2, #LED0
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED1
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED2
    str r2, [r1]

    movs r2, #1
    lsl r2, #LED3
    str r2, [r1]

    mov pc, r4