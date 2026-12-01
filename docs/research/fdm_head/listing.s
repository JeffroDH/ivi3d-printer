; Annotated listing of the IVI FDM-head GD32E103 flash image
; Base 0x08000000, used 0x08000000-0x0800265f, rest 0xFF.
; SHA-256 f62fba86356fb3ab19c3bf74acac8052487255f648659b34286b5187577a3542
; Capstone Thumb/M-class recursive descent. TBB/TBH cases followed. Peripheral literals annotated.

; -------- vector table --------
08000000:  20000490    .word  0x20000490  SP
08000004:  08000165    .word  0x08000165  Reset -> Reset_Handler
08000008:  08000207    .word  0x08000207  NMI
0800000c:  080001ff    .word  0x080001ff  HardFault
08000010:  08000203    .word  0x08000203  MemManage
08000014:  080001ad    .word  0x080001ad  BusFault
08000018:  08000299    .word  0x08000299  UsageFault
0800001c:  00000000    .word  0x00000000  Rsv7
08000020:  00000000    .word  0x00000000  Rsv8
08000024:  00000000    .word  0x00000000  Rsv9
08000028:  00000000    .word  0x00000000  Rsv10
0800002c:  08000233    .word  0x08000233  SVCall
08000030:  080001cf    .word  0x080001cf  DebugMon
08000034:  00000000    .word  0x00000000  Rsv13
08000038:  08000231    .word  0x08000231  PendSV
0800003c:  08000235    .word  0x08000235  SysTick -> SysTick_Handler
08000040:  0800017f    .word  0x0800017f  WWDG
08000044:  0800017f    .word  0x0800017f  PVD
08000048:  0800017f    .word  0x0800017f  TAMPER
0800004c:  0800017f    .word  0x0800017f  RTC
08000050:  0800017f    .word  0x0800017f  FLASH
08000054:  0800017f    .word  0x0800017f  RCC
08000058:  0800017f    .word  0x0800017f  EXTI0
0800005c:  0800017f    .word  0x0800017f  EXTI1
08000060:  0800017f    .word  0x0800017f  EXTI2
08000064:  080001d1    .word  0x080001d1  EXTI3 -> EXTI3_IRQHandler
08000068:  0800017f    .word  0x0800017f  EXTI4
0800006c:  0800017f    .word  0x0800017f  DMA1_CH1
08000070:  0800017f    .word  0x0800017f  DMA1_CH2
08000074:  0800017f    .word  0x0800017f  DMA1_CH3
08000078:  0800017f    .word  0x0800017f  DMA1_CH4
0800007c:  0800017f    .word  0x0800017f  DMA1_CH5
08000080:  0800017f    .word  0x0800017f  DMA1_CH6
08000084:  0800017f    .word  0x0800017f  DMA1_CH7
08000088:  0800017f    .word  0x0800017f  ADC1_2
0800008c:  0800017f    .word  0x0800017f  USB_HP_CAN_TX
08000090:  080001b1    .word  0x080001b1  USB_LP_CAN_RX0 -> CAN_RX0_IRQHandler
08000094:  0800017f    .word  0x0800017f  CAN_RX1
08000098:  0800017f    .word  0x0800017f  CAN_SCE
0800009c:  0800017f    .word  0x0800017f  EXTI9_5
080000a0:  0800017f    .word  0x0800017f  TIM1_BRK
080000a4:  0800017f    .word  0x0800017f  TIM1_UP
080000a8:  0800017f    .word  0x0800017f  TIM1_TRG_COM
080000ac:  0800017f    .word  0x0800017f  TIM1_CC
080000b0:  0800017f    .word  0x0800017f  TIM2
080000b4:  0800017f    .word  0x0800017f  TIM3
080000b8:  0800017f    .word  0x0800017f  TIM4
080000bc:  0800017f    .word  0x0800017f  I2C1_EV
080000c0:  0800017f    .word  0x0800017f  I2C1_ER
080000c4:  0800017f    .word  0x0800017f  I2C2_EV
080000c8:  0800017f    .word  0x0800017f  I2C2_ER
080000cc:  0800017f    .word  0x0800017f  SPI1
080000d0:  0800017f    .word  0x0800017f  SPI2
080000d4:  0800017f    .word  0x0800017f  USART1
080000d8:  0800017f    .word  0x0800017f  USART2
080000dc:  0800017f    .word  0x0800017f  USART3
080000e0:  0800017f    .word  0x0800017f  EXTI15_10
080000e4:  0800017f    .word  0x0800017f  RTCAlarm
080000e8:  0800017f    .word  0x0800017f  USBWakeUp
080000ec:  0800017f    .word  0x0800017f  IRQ43
080000f0:  0800017f    .word  0x0800017f  IRQ44
080000f4:  0800017f    .word  0x0800017f  IRQ45
080000f8:  0800017f    .word  0x0800017f  IRQ46
080000fc:  00000000    .word  0x00000000  IRQ47
08000100:  0800017f    .word  0x0800017f  IRQ48
08000104:  00000000    .word  0x00000000  IRQ49
08000108:  0800017f    .word  0x0800017f  IRQ50
0800010c:  0800017f    .word  0x0800017f  IRQ51
08000110:  0800017f    .word  0x0800017f  IRQ52
08000114:  0800017f    .word  0x0800017f  IRQ53
08000118:  0800017f    .word  0x0800017f  IRQ54
0800011c:  0800017f    .word  0x0800017f  IRQ55
08000120:  0800017f    .word  0x0800017f  IRQ56
08000124:  0800017f    .word  0x0800017f  IRQ57
08000128:  0800017f    .word  0x0800017f  IRQ58
0800012c:  0800017f    .word  0x0800017f  IRQ59
08000130:  0800017f    .word  0x0800017f  IRQ60
08000134:  00000000    .word  0x00000000  IRQ61
08000138:  00000000    .word  0x00000000  IRQ62
0800013c:  0800017f    .word  0x0800017f  IRQ63
08000140:  080001cd    .word  0x080001cd  IRQ64
08000144:  0800017f    .word  0x0800017f  IRQ65
08000148:  0800017f    .word  0x0800017f  IRQ66
0800014c:  0800017f    .word  0x0800017f  IRQ67

; ======== Reset_spin_up
08000150:  dff80cd0    ldr.w    sp, [pc, #0xc]  ; =0x20000490 SRAM
08000154:  00f018f8    bl       #0x8000188

; ======== jump_to_main  called from 80001a0
08000158:  0048        ldr      r0, [pc, #0]  ; =0x8001869 main
0800015a:  0047        bx       r0
0800015c:  08001869    .word  0x08001869  main
08000160:  20000490    .word  0x20000490  SRAM

; ======== Reset_Handler  [vector Reset]
08000164:  0648        ldr      r0, [pc, #0x18]  ; =0x8000241 SystemInit
08000166:  8047        blx      r0
08000168:  0648        ldr      r0, [pc, #0x18]  ; =0x8000151 Reset_spin_up
0800016a:  0047        bx       r0
0800016c:  e7fee7fe    .word  0xe7fee7fe  
08000170:  e7fee7fe    .word  0xe7fee7fe  
08000174:  e7fee7fe    .word  0xe7fee7fe  
08000178:  e7fee7fe    .word  0xe7fee7fe  
0800017c:  e7fe        .short 0xe7fe

; ======== sub_0800017e  [vector WWDG,PVD,TAMPER,RTC,FLASH,RCC,EXTI0,EXTI1,EXTI2,EXTI4,DMA1_CH1,DMA1_CH2,DMA1_CH3,DMA1_CH4,DMA1_CH5,DMA1_CH6,DMA1_CH7,ADC1_2,USB_HP_CAN_TX,CAN_RX1,CAN_SCE,EXTI9_5,TIM1_BRK,TIM1_UP,TIM1_TRG_COM,TIM1_CC,TIM2,TIM3,TIM4,I2C1_EV,I2C1_ER,I2C2_EV,I2C2_ER,SPI1,SPI2,USART1,USART2,USART3,EXTI15_10,RTCAlarm,USBWakeUp,IRQ43,IRQ44,IRQ45,IRQ46,IRQ48,IRQ50,IRQ51,IRQ52,IRQ53,IRQ54,IRQ55,IRQ56,IRQ57,IRQ58,IRQ59,IRQ60,IRQ63,IRQ65,IRQ66,IRQ67]
0800017e:  fee7        b        #0x800017e
08000180:  08000241    .word  0x08000241  SystemInit
08000184:  08000151    .word  0x08000151  Reset_spin_up

; ======== sub_08000188  called from 8000154
08000188:  064c        ldr      r4, [pc, #0x18]  ; =0x8002604 flash
0800018a:  074d        ldr      r5, [pc, #0x1c]  ; =0x8002624 flash
0800018c:  06e0        b        #0x800019c
0800018e:  e068        ldr      r0, [r4, #0xc]
08000190:  40f00103    orr      r3, r0, #1
08000194:  94e80700    ldm.w    r4, {r0, r1, r2}
08000198:  9847        blx      r3
0800019a:  1034        adds     r4, #0x10
0800019c:  ac42        cmp      r4, r5
0800019e:  f6d3        blo      #0x800018e
080001a0:  fff7daff    bl       #0x8000158  ; jump_to_main
080001a4:  0426        movs     r6, #4
080001a6:  0008        lsrs     r0, r0, #0x20
080001a8:  2426        movs     r6, #0x24
080001aa:  0008        lsrs     r0, r0, #0x20

; ======== sub_080001ac  [vector BusFault]
080001ac:  00bf        nop      
080001ae:  fee7        b        #0x80001ae

; ======== CAN_RX0_IRQHandler  [vector USB_LP_CAN_RX0]
080001b0:  10b5        push     {r4, lr}
080001b2:  044a        ldr      r2, [pc, #0x10]  ; =0x2000003c SRAM
080001b4:  0021        movs     r1, #0
080001b6:  0448        ldr      r0, [pc, #0x10]  ; =0x40006400 CAN
080001b8:  00f076fc    bl       #0x8000aa8  ; can_receive
080001bc:  00f080ff    bl       #0x80010c0  ; can_dispatch
080001c0:  10bd        pop      {r4, pc}
080001c2:  0000        .short 0x0000
080001c4:  2000003c    .word  0x2000003c  SRAM
080001c8:  40006400    .word  0x40006400  CAN

; ======== sub_080001cc  [vector IRQ64]
080001cc:  7047        bx       lr

; ======== sub_080001ce  [vector DebugMon]
080001ce:  7047        bx       lr

; ======== EXTI3_IRQHandler  [vector EXTI3]
080001d0:  1cb5        push     {r2, r3, r4, lr}
080001d2:  0020        movs     r0, #0
080001d4:  0090        str      r0, [sp]
080001d6:  0190        str      r0, [sp, #4]
080001d8:  0820        movs     r0, #8
080001da:  01f0b9f9    bl       #0x8001550
080001de:  50b1        cbz      r0, #0x80001f6
080001e0:  c020        movs     r0, #0xc0
080001e2:  8df80000    strb.w   r0, [sp]
080001e6:  00f0f5f9    bl       #0x80005d4  ; probe_read_PA3
080001ea:  8df80100    strb.w   r0, [sp, #1]
080001ee:  0221        movs     r1, #2
080001f0:  6846        mov      r0, sp
080001f2:  00f075fe    bl       #0x8000ee0  ; can_send_payload
080001f6:  0820        movs     r0, #8
080001f8:  01f0a4f9    bl       #0x8001544
080001fc:  1cbd        pop      {r2, r3, r4, pc}

; ======== sub_080001fe  [vector HardFault]
080001fe:  00bf        nop      
08000200:  fee7        b        #0x8000200

; ======== sub_08000202  [vector MemManage]
08000202:  00bf        nop      
08000204:  fee7        b        #0x8000204

; ======== sub_08000206  [vector NMI]
08000206:  7047        bx       lr

; ======== sub_08000208  called from 8001e30,8001e14
08000208:  10b5        push     {r4, lr}
0800020a:  0028        cmp      r0, #0
0800020c:  07da        bge      #0x800021e
0800020e:  0a07        lsls     r2, r1, #0x1c
08000210:  140e        lsrs     r4, r2, #0x18
08000212:  054a        ldr      r2, [pc, #0x14]  ; =0xe000ed18 SCB+0x18
08000214:  00f00f03    and      r3, r0, #0xf
08000218:  1b1f        subs     r3, r3, #4
0800021a:  d454        strb     r4, [r2, r3]
0800021c:  03e0        b        #0x8000226
0800021e:  0a07        lsls     r2, r1, #0x1c
08000220:  130e        lsrs     r3, r2, #0x18
08000222:  024a        ldr      r2, [pc, #8]  ; =0xe000e400 NVIC+0x300
08000224:  1354        strb     r3, [r2, r0]
08000226:  10bd        pop      {r4, pc}
08000228:  e000ed18    .word  0xe000ed18  SCB+0x18
0800022c:  e000e400    .word  0xe000e400  NVIC+0x300

; ======== sub_08000230  [vector PendSV]
08000230:  7047        bx       lr

; ======== sub_08000232  [vector SVCall]
08000232:  7047        bx       lr

; ======== SysTick_Handler  [vector SysTick]
08000234:  10b5        push     {r4, lr}
08000236:  01f041f8    bl       #0x80012bc
0800023a:  01f005fe    bl       #0x8001e48  ; systick_inc_millis
0800023e:  10bd        pop      {r4, pc}

; ======== SystemInit
08000240:  10b5        push     {r4, lr}
08000242:  1248        ldr      r0, [pc, #0x48]  ; =0xe000ed88 SCB+0x88
08000244:  0068        ldr      r0, [r0]
08000246:  40f47000    orr      r0, r0, #0xf00000
0800024a:  1049        ldr      r1, [pc, #0x40]  ; =0xe000ed88 SCB+0x88
0800024c:  0860        str      r0, [r1]
0800024e:  1048        ldr      r0, [pc, #0x40]  ; =0x40021000 RCC
08000250:  0068        ldr      r0, [r0]
08000252:  40f00100    orr      r0, r0, #1
08000256:  0e49        ldr      r1, [pc, #0x38]  ; =0x40021000 RCC
08000258:  0860        str      r0, [r1]
0800025a:  0020        movs     r0, #0
0800025c:  4860        str      r0, [r1, #4]
0800025e:  c862        str      r0, [r1, #0x2c]
08000260:  0846        mov      r0, r1
08000262:  0068        ldr      r0, [r0]
08000264:  0b49        ldr      r1, [pc, #0x2c]  ; =0xeaf6ffff 
08000266:  0840        ands     r0, r1
08000268:  0949        ldr      r1, [pc, #0x24]  ; =0x40021000 RCC
0800026a:  0860        str      r0, [r1]
0800026c:  4ff47f00    mov.w    r0, #0xff0000
08000270:  8860        str      r0, [r1, #8]
08000272:  0846        mov      r0, r1
08000274:  0068        ldr      r0, [r0]
08000276:  20f48020    bic      r0, r0, #0x40000
0800027a:  0860        str      r0, [r1]
0800027c:  01f0b2fd    bl       #0x8001de4  ; system_clock_config
08000280:  0021        movs     r1, #0
08000282:  4ff00060    mov.w    r0, #0x8000000
08000286:  01f097fb    bl       #0x80019b8
0800028a:  10bd        pop      {r4, pc}
0800028c:  e000ed88    .word  0xe000ed88  SCB+0x88
08000290:  40021000    .word  0x40021000  RCC
08000294:  eaf6ffff    .word  0xeaf6ffff  

; ======== sub_08000298  [vector UsageFault]
08000298:  00bf        nop      
0800029a:  fee7        b        #0x800029a
0800029c:  c808e002    .word  0xc808e002  float -140160
080002a0:  c1081f12    .word  0xc1081f12  float -8.50759
080002a4:  d1fa2a00    .word  0xd1fa2a00  
080002a8:  47704770    .word  0x47704770  float 61511.4
080002ac:  e0012000    .word  0xe0012000  
080002b0:  1f12c101    .word  0x1f12c101  
080002b4:  d1fb2a00    .word  0xd1fb2a00  
080002b8:  4770        .short 0x4770

; ======== sub_080002ba  called from 80003ba
080002ba:  8168        ldr      r1, [r0, #8]
080002bc:  41f00801    orr      r1, r1, #8
080002c0:  8160        str      r1, [r0, #8]
080002c2:  00bf        nop      
080002c4:  8168        ldr      r1, [r0, #8]
080002c6:  01f00801    and      r1, r1, #8
080002ca:  0029        cmp      r1, #0
080002cc:  fad1        bne      #0x80002c4
080002ce:  8168        ldr      r1, [r0, #8]
080002d0:  41f00401    orr      r1, r1, #4
080002d4:  8160        str      r1, [r0, #8]
080002d6:  00bf        nop      
080002d8:  8168        ldr      r1, [r0, #8]
080002da:  01f00401    and      r1, r1, #4
080002de:  0029        cmp      r1, #0
080002e0:  fad1        bne      #0x80002d8
080002e2:  7047        bx       lr

; ======== sub_080002e4  called from 8000392
080002e4:  30b5        push     {r4, r5, lr}
080002e6:  0129        cmp      r1, #1
080002e8:  02d0        beq      #0x80002f0
080002ea:  0229        cmp      r1, #2
080002ec:  1ad1        bne      #0x8000324
080002ee:  0ce0        b        #0x800030a
080002f0:  c36a        ldr      r3, [r0, #0x2c]
080002f2:  23f47003    bic      r3, r3, #0xf00000
080002f6:  c362        str      r3, [r0, #0x2c]
080002f8:  c36a        ldr      r3, [r0, #0x2c]
080002fa:  541e        subs     r4, r2, #1
080002fc:  4ff47005    mov.w    r5, #0xf00000
08000300:  05ea0454    and.w    r4, r5, r4, lsl #20
08000304:  2343        orrs     r3, r4
08000306:  c362        str      r3, [r0, #0x2c]
08000308:  0de0        b        #0x8000326
0800030a:  836b        ldr      r3, [r0, #0x38]
0800030c:  23f44013    bic      r3, r3, #0x300000
08000310:  8363        str      r3, [r0, #0x38]
08000312:  836b        ldr      r3, [r0, #0x38]
08000314:  541e        subs     r4, r2, #1
08000316:  4ff44015    mov.w    r5, #0x300000
0800031a:  05ea0454    and.w    r4, r5, r4, lsl #20
0800031e:  2343        orrs     r3, r4
08000320:  8363        str      r3, [r0, #0x38]
08000322:  00e0        b        #0x8000326
08000324:  00bf        nop      
08000326:  00bf        nop      
08000328:  30bd        pop      {r4, r5, pc}
0800032a:  0000        .short 0x0000

; ======== adc_read_channel  called from 8001bb0
0800032c:  10b5        push     {r4, lr}
0800032e:  0446        mov      r4, r0
08000330:  0123        movs     r3, #1
08000332:  2246        mov      r2, r4
08000334:  0021        movs     r1, #0
08000336:  0b48        ldr      r0, [pc, #0x2c]  ; =0x40012400 ADC1
08000338:  00f0aaf8    bl       #0x8000490
0800033c:  0121        movs     r1, #1
0800033e:  0948        ldr      r0, [pc, #0x24]  ; =0x40012400 ADC1
08000340:  00f000f9    bl       #0x8000544
08000344:  00bf        nop      
08000346:  0221        movs     r1, #2
08000348:  0648        ldr      r0, [pc, #0x18]  ; =0x40012400 ADC1
0800034a:  00f08cf8    bl       #0x8000466
0800034e:  0028        cmp      r0, #0
08000350:  f9d0        beq      #0x8000346
08000352:  0221        movs     r1, #2
08000354:  0348        ldr      r0, [pc, #0xc]  ; =0x40012400 ADC1
08000356:  00f082f8    bl       #0x800045e
0800035a:  0248        ldr      r0, [pc, #8]  ; =0x40012400 ADC1
0800035c:  00f0eef8    bl       #0x800053c
08000360:  10bd        pop      {r4, pc}
08000362:  0000        .short 0x0000
08000364:  40012400    .word  0x40012400  ADC1

; ======== adc_pa0_init  called from 8000570
08000368:  10b5        push     {r4, lr}
0800036a:  0123        movs     r3, #1
0800036c:  0422        movs     r2, #4
0800036e:  0021        movs     r1, #0
08000370:  1348        ldr      r0, [pc, #0x4c]  ; =0x40010800 GPIOA
08000372:  01f0a3f9    bl       #0x80016bc  ; gpio_init
08000376:  40f20960    movw     r0, #0x609
0800037a:  01f0e7fb    bl       #0x8001b4c
0800037e:  0020        movs     r0, #0
08000380:  00f078f8    bl       #0x8000474
08000384:  0021        movs     r1, #0
08000386:  0f48        ldr      r0, [pc, #0x3c]  ; =0x40012400 ADC1
08000388:  00f01ef8    bl       #0x80003c8
0800038c:  0122        movs     r2, #1
0800038e:  1146        mov      r1, r2
08000390:  0c48        ldr      r0, [pc, #0x30]  ; =0x40012400 ADC1
08000392:  fff7a7ff    bl       #0x80002e4
08000396:  4ff46022    mov.w    r2, #0xe0000
0800039a:  0121        movs     r1, #1
0800039c:  0948        ldr      r0, [pc, #0x24]  ; =0x40012400 ADC1
0800039e:  00f046f8    bl       #0x800042e
080003a2:  0122        movs     r2, #1
080003a4:  1146        mov      r1, r2
080003a6:  0748        ldr      r0, [pc, #0x1c]  ; =0x40012400 ADC1
080003a8:  00f022f8    bl       #0x80003f0
080003ac:  0548        ldr      r0, [pc, #0x14]  ; =0x40012400 ADC1
080003ae:  00f016f8    bl       #0x80003de
080003b2:  0120        movs     r0, #1
080003b4:  00f078ff    bl       #0x80012a8
080003b8:  0248        ldr      r0, [pc, #8]  ; =0x40012400 ADC1
080003ba:  fff77eff    bl       #0x80002ba
080003be:  10bd        pop      {r4, pc}
080003c0:  40010800    .word  0x40010800  GPIOA
080003c4:  40012400    .word  0x40012400  ADC1

; ======== sub_080003c8  called from 8000388
080003c8:  21b1        cbz      r1, #0x80003d4
080003ca:  8268        ldr      r2, [r0, #8]
080003cc:  42f40062    orr      r2, r2, #0x800
080003d0:  8260        str      r2, [r0, #8]
080003d2:  03e0        b        #0x80003dc
080003d4:  8268        ldr      r2, [r0, #8]
080003d6:  22f40062    bic      r2, r2, #0x800
080003da:  8260        str      r2, [r0, #8]
080003dc:  7047        bx       lr

; ======== sub_080003de  called from 80003ae
080003de:  8168        ldr      r1, [r0, #8]
080003e0:  01f00101    and      r1, r1, #1
080003e4:  19b9        cbnz     r1, #0x80003ee
080003e6:  8168        ldr      r1, [r0, #8]
080003e8:  41f00101    orr      r1, r1, #1
080003ec:  8160        str      r1, [r0, #8]
080003ee:  7047        bx       lr

; ======== sub_080003f0  called from 80003a8
080003f0:  72b1        cbz      r2, #0x8000410
080003f2:  01f00103    and      r3, r1, #1
080003f6:  1bb1        cbz      r3, #0x8000400
080003f8:  8368        ldr      r3, [r0, #8]
080003fa:  43f48013    orr      r3, r3, #0x100000
080003fe:  8360        str      r3, [r0, #8]
08000400:  01f00203    and      r3, r1, #2
08000404:  93b1        cbz      r3, #0x800042c
08000406:  8368        ldr      r3, [r0, #8]
08000408:  43f40043    orr      r3, r3, #0x8000
0800040c:  8360        str      r3, [r0, #8]
0800040e:  0de0        b        #0x800042c
08000410:  01f00103    and      r3, r1, #1
08000414:  1bb1        cbz      r3, #0x800041e
08000416:  8368        ldr      r3, [r0, #8]
08000418:  23f48013    bic      r3, r3, #0x100000
0800041c:  8360        str      r3, [r0, #8]
0800041e:  01f00203    and      r3, r1, #2
08000422:  1bb1        cbz      r3, #0x800042c
08000424:  8368        ldr      r3, [r0, #8]
08000426:  23f40043    bic      r3, r3, #0x8000
0800042a:  8360        str      r3, [r0, #8]
0800042c:  7047        bx       lr

; ======== sub_0800042e  called from 800039e
0800042e:  0129        cmp      r1, #1
08000430:  02d0        beq      #0x8000438
08000432:  0229        cmp      r1, #2
08000434:  10d1        bne      #0x8000458
08000436:  07e0        b        #0x8000448
08000438:  8368        ldr      r3, [r0, #8]
0800043a:  23f46023    bic      r3, r3, #0xe0000
0800043e:  8360        str      r3, [r0, #8]
08000440:  8368        ldr      r3, [r0, #8]
08000442:  1343        orrs     r3, r2
08000444:  8360        str      r3, [r0, #8]
08000446:  08e0        b        #0x800045a
08000448:  8368        ldr      r3, [r0, #8]
0800044a:  23f4e043    bic      r3, r3, #0x7000
0800044e:  8360        str      r3, [r0, #8]
08000450:  8368        ldr      r3, [r0, #8]
08000452:  1343        orrs     r3, r2
08000454:  8360        str      r3, [r0, #8]
08000456:  00e0        b        #0x800045a
08000458:  00bf        nop      
0800045a:  00bf        nop      
0800045c:  7047        bx       lr

; ======== sub_0800045e  called from 8000356
0800045e:  0268        ldr      r2, [r0]
08000460:  8a43        bics     r2, r1
08000462:  0260        str      r2, [r0]
08000464:  7047        bx       lr

; ======== sub_08000466  called from 800034a
08000466:  0246        mov      r2, r0
08000468:  0020        movs     r0, #0
0800046a:  1368        ldr      r3, [r2]
0800046c:  0b40        ands     r3, r1
0800046e:  03b1        cbz      r3, #0x8000472
08000470:  0120        movs     r0, #1
08000472:  7047        bx       lr

; ======== sub_08000474  called from 8000380
08000474:  0549        ldr      r1, [pc, #0x14]  ; =0x40012404 ADC1+0x4
08000476:  0968        ldr      r1, [r1]
08000478:  21f47021    bic      r1, r1, #0xf0000
0800047c:  034a        ldr      r2, [pc, #0xc]  ; =0x40012404 ADC1+0x4
0800047e:  1160        str      r1, [r2]
08000480:  1146        mov      r1, r2
08000482:  0968        ldr      r1, [r1]
08000484:  0143        orrs     r1, r0
08000486:  1160        str      r1, [r2]
08000488:  7047        bx       lr
0800048a:  0000        .short 0x0000
0800048c:  40012404    .word  0x40012404  ADC1+0x4

; ======== sub_08000490  called from 8000338
08000490:  f0b5        push     {r4, r5, r6, r7, lr}
08000492:  1d46        mov      r5, r3
08000494:  0629        cmp      r1, #6
08000496:  0cda        bge      #0x80004b2
08000498:  436b        ldr      r3, [r0, #0x34]
0800049a:  01eb8107    add.w    r7, r1, r1, lsl #2
0800049e:  1f26        movs     r6, #0x1f
080004a0:  be40        lsls     r6, r7
080004a2:  b343        bics     r3, r6
080004a4:  01eb8106    add.w    r6, r1, r1, lsl #2
080004a8:  02fa06f6    lsl.w    r6, r2, r6
080004ac:  3343        orrs     r3, r6
080004ae:  4363        str      r3, [r0, #0x34]
080004b0:  22e0        b        #0x80004f8
080004b2:  0c29        cmp      r1, #0xc
080004b4:  0eda        bge      #0x80004d4
080004b6:  036b        ldr      r3, [r0, #0x30]
080004b8:  8e1f        subs     r6, r1, #6
080004ba:  06eb8607    add.w    r7, r6, r6, lsl #2
080004be:  1f26        movs     r6, #0x1f
080004c0:  be40        lsls     r6, r7
080004c2:  b343        bics     r3, r6
080004c4:  8e1f        subs     r6, r1, #6
080004c6:  06eb8606    add.w    r6, r6, r6, lsl #2
080004ca:  02fa06f6    lsl.w    r6, r2, r6
080004ce:  3343        orrs     r3, r6
080004d0:  0363        str      r3, [r0, #0x30]
080004d2:  11e0        b        #0x80004f8
080004d4:  1029        cmp      r1, #0x10
080004d6:  0fda        bge      #0x80004f8
080004d8:  c36a        ldr      r3, [r0, #0x2c]
080004da:  a1f10c06    sub.w    r6, r1, #0xc
080004de:  06eb8607    add.w    r7, r6, r6, lsl #2
080004e2:  1f26        movs     r6, #0x1f
080004e4:  be40        lsls     r6, r7
080004e6:  b343        bics     r3, r6
080004e8:  a1f10c06    sub.w    r6, r1, #0xc
080004ec:  06eb8606    add.w    r6, r6, r6, lsl #2
080004f0:  02fa06f6    lsl.w    r6, r2, r6
080004f4:  3343        orrs     r3, r6
080004f6:  c362        str      r3, [r0, #0x2c]
080004f8:  0a2a        cmp      r2, #0xa
080004fa:  0cda        bge      #0x8000516
080004fc:  0469        ldr      r4, [r0, #0x10]
080004fe:  02eb4207    add.w    r7, r2, r2, lsl #1
08000502:  0726        movs     r6, #7
08000504:  be40        lsls     r6, r7
08000506:  b443        bics     r4, r6
08000508:  02eb4206    add.w    r6, r2, r2, lsl #1
0800050c:  05fa06f6    lsl.w    r6, r5, r6
08000510:  3443        orrs     r4, r6
08000512:  0461        str      r4, [r0, #0x10]
08000514:  11e0        b        #0x800053a
08000516:  122a        cmp      r2, #0x12
08000518:  0fda        bge      #0x800053a
0800051a:  c468        ldr      r4, [r0, #0xc]
0800051c:  a2f10a06    sub.w    r6, r2, #0xa
08000520:  06eb4607    add.w    r7, r6, r6, lsl #1
08000524:  0726        movs     r6, #7
08000526:  be40        lsls     r6, r7
08000528:  b443        bics     r4, r6
0800052a:  a2f10a06    sub.w    r6, r2, #0xa
0800052e:  06eb4606    add.w    r6, r6, r6, lsl #1
08000532:  05fa06f6    lsl.w    r6, r5, r6
08000536:  3443        orrs     r4, r6
08000538:  c460        str      r4, [r0, #0xc]
0800053a:  f0bd        pop      {r4, r5, r6, r7, pc}

; ======== sub_0800053c  called from 800035c
0800053c:  0146        mov      r1, r0
0800053e:  c86c        ldr      r0, [r1, #0x4c]
08000540:  80b2        uxth     r0, r0
08000542:  7047        bx       lr

; ======== sub_08000544  called from 8000340
08000544:  01f00102    and      r2, r1, #1
08000548:  1ab1        cbz      r2, #0x8000552
0800054a:  8268        ldr      r2, [r0, #8]
0800054c:  42f48002    orr      r2, r2, #0x400000
08000550:  8260        str      r2, [r0, #8]
08000552:  01f00202    and      r2, r1, #2
08000556:  1ab1        cbz      r2, #0x8000560
08000558:  8268        ldr      r2, [r0, #8]
0800055a:  42f40012    orr      r2, r2, #0x200000
0800055e:  8260        str      r2, [r0, #8]
08000560:  7047        bx       lr

; ======== board_init  called from 8001874
08000562:  10b5        push     {r4, lr}
08000564:  00f00cf8    bl       #0x8000580  ; probe_exti3_init
08000568:  01f028f9    bl       #0x80017bc  ; heater_gate_gpio_init
0800056c:  01f002f8    bl       #0x8001574  ; fan_gpio_init_PA4_PA5
08000570:  fff7fafe    bl       #0x8000368  ; adc_pa0_init
08000574:  01f05af9    bl       #0x800182c  ; gpio_init_PA6_led
08000578:  01f0e2fd    bl       #0x8002140  ; tim2_ch3_pwm_init
0800057c:  10bd        pop      {r4, pc}
0800057e:  0000        .short 0x0000

; ======== probe_exti3_init  called from 8000564
08000580:  10b5        push     {r4, lr}
08000582:  40f20260    movw     r0, #0x602
08000586:  01f0e1fa    bl       #0x8001b4c
0800058a:  4ff4c060    mov.w    r0, #0x600
0800058e:  01f0ddfa    bl       #0x8001b4c
08000592:  0423        movs     r3, #4
08000594:  0322        movs     r2, #3
08000596:  1946        mov      r1, r3
08000598:  0d48        ldr      r0, [pc, #0x34]  ; =0x40010800 GPIOA
0800059a:  01f08ff8    bl       #0x80016bc  ; gpio_init
0800059e:  0823        movs     r3, #8
080005a0:  0322        movs     r2, #3
080005a2:  0421        movs     r1, #4
080005a4:  0a48        ldr      r0, [pc, #0x28]  ; =0x40010800 GPIOA
080005a6:  01f089f8    bl       #0x80016bc  ; gpio_init
080005aa:  0022        movs     r2, #0
080005ac:  0221        movs     r1, #2
080005ae:  0920        movs     r0, #9
080005b0:  01f0a2f9    bl       #0x80018f8  ; nvic_enable_irq
080005b4:  0321        movs     r1, #3
080005b6:  0020        movs     r0, #0
080005b8:  01f034f8    bl       #0x8001624
080005bc:  0122        movs     r2, #1
080005be:  0021        movs     r1, #0
080005c0:  0820        movs     r0, #8
080005c2:  00f063ff    bl       #0x800148c
080005c6:  0820        movs     r0, #8
080005c8:  00f0bcff    bl       #0x8001544
080005cc:  10bd        pop      {r4, pc}
080005ce:  0000        .short 0x0000
080005d0:  40010800    .word  0x40010800  GPIOA

; ======== probe_read_PA3  called from 80011aa,80001e6,800141e
080005d4:  10b5        push     {r4, lr}
080005d6:  0821        movs     r1, #8
080005d8:  0148        ldr      r0, [pc, #4]  ; =0x40010800 GPIOA
080005da:  01f0cdf8    bl       #0x8001778
080005de:  10bd        pop      {r4, pc}
080005e0:  40010800    .word  0x40010800  GPIOA

; ======== can_filter_start_bank  called from 800065c
080005e4:  0c49        ldr      r1, [pc, #0x30]  ; =0x40006600 CAN+0x200
080005e6:  0968        ldr      r1, [r1]
080005e8:  41f00101    orr      r1, r1, #1
080005ec:  0a4a        ldr      r2, [pc, #0x28]  ; =0x40006600 CAN+0x200
080005ee:  1160        str      r1, [r2]
080005f0:  1146        mov      r1, r2
080005f2:  0968        ldr      r1, [r1]
080005f4:  21f47c51    bic      r1, r1, #0x3f00
080005f8:  1160        str      r1, [r2]
080005fa:  1146        mov      r1, r2
080005fc:  0968        ldr      r1, [r1]
080005fe:  4ff47c52    mov.w    r2, #0x3f00
08000602:  02ea0022    and.w    r2, r2, r0, lsl #8
08000606:  1143        orrs     r1, r2
08000608:  034a        ldr      r2, [pc, #0xc]  ; =0x40006600 CAN+0x200
0800060a:  1160        str      r1, [r2]
0800060c:  1146        mov      r1, r2
0800060e:  0968        ldr      r1, [r1]
08000610:  21f00101    bic      r1, r1, #1
08000614:  1160        str      r1, [r2]
08000616:  7047        bx       lr
08000618:  40006600    .word  0x40006600  CAN+0x200

; ======== can_init_500k  called from 8001870
0800061c:  0eb5        push     {r1, r2, r3, lr}
0800061e:  6946        mov      r1, sp
08000620:  0020        movs     r0, #0
08000622:  00f087fc    bl       #0x8000f34  ; can_struct_init
08000626:  1748        ldr      r0, [pc, #0x5c]  ; =0x40006400 CAN
08000628:  00f030f8    bl       #0x800068c  ; can_deinit
0800062c:  0020        movs     r0, #0
0800062e:  8df80400    strb.w   r0, [sp, #4]
08000632:  8df80500    strb.w   r0, [sp, #5]
08000636:  8df80600    strb.w   r0, [sp, #6]
0800063a:  8df80700    strb.w   r0, [sp, #7]
0800063e:  8df80800    strb.w   r0, [sp, #8]
08000642:  8df80900    strb.w   r0, [sp, #9]
08000646:  8df80000    strb.w   r0, [sp]
0800064a:  6946        mov      r1, sp
0800064c:  0d48        ldr      r0, [pc, #0x34]  ; =0x40006400 CAN
0800064e:  00f08bf9    bl       #0x8000968  ; can_init
08000652:  0d49        ldr      r1, [pc, #0x34]  ; =0x7a120 
08000654:  0b48        ldr      r0, [pc, #0x2c]  ; =0x40006400 CAN
08000656:  00f03ff9    bl       #0x80008d8  ; can_set_baudrate
0800065a:  0e20        movs     r0, #0xe
0800065c:  fff7c2ff    bl       #0x80005e4  ; can_filter_start_bank
08000660:  0023        movs     r3, #0
08000662:  1a46        mov      r2, r3
08000664:  1946        mov      r1, r3
08000666:  4af6bb20    movw     r0, #0xaabb
0800066a:  00f0b1f8    bl       #0x80007d0  ; can_filter_config
0800066e:  0022        movs     r2, #0
08000670:  1146        mov      r1, r2
08000672:  1420        movs     r0, #0x14
08000674:  01f040f9    bl       #0x80018f8  ; nvic_enable_irq
08000678:  0221        movs     r1, #2
0800067a:  0248        ldr      r0, [pc, #8]  ; =0x40006400 CAN
0800067c:  00f010fa    bl       #0x8000aa0  ; can_interrupt_enable
08000680:  0ebd        pop      {r1, r2, r3, pc}
08000682:  0000        .short 0x0000
08000684:  40006400    .word  0x40006400  CAN
08000688:  0007a120    .word  0x0007a120  

; ======== can_deinit  called from 8000628
0800068c:  10b5        push     {r4, lr}
0800068e:  0446        mov      r4, r0
08000690:  0a48        ldr      r0, [pc, #0x28]  ; =0x40006400 CAN
08000692:  8442        cmp      r4, r0
08000694:  08d1        bne      #0x80006a8
08000696:  40f21940    movw     r0, #0x419
0800069a:  01f077fa    bl       #0x8001b8c
0800069e:  40f21940    movw     r0, #0x419
080006a2:  01f063fa    bl       #0x8001b6c
080006a6:  07e0        b        #0x80006b8
080006a8:  40f21a40    movw     r0, #0x41a
080006ac:  01f06efa    bl       #0x8001b8c
080006b0:  40f21a40    movw     r0, #0x41a
080006b4:  01f05afa    bl       #0x8001b6c
080006b8:  10bd        pop      {r4, pc}
080006ba:  0000        .short 0x0000
080006bc:  40006400    .word  0x40006400  CAN

; ======== sub_080006c0  called from 80008d0
080006c0:  10b5        push     {r4, lr}
080006c2:  0021        movs     r1, #0
080006c4:  837a        ldrb     r3, [r0, #0xa]
080006c6:  0122        movs     r2, #1
080006c8:  02fa03f1    lsl.w    r1, r2, r3
080006cc:  3e4a        ldr      r2, [pc, #0xf8]  ; =0x40006600 CAN+0x200
080006ce:  1268        ldr      r2, [r2]
080006d0:  42f00102    orr      r2, r2, #1
080006d4:  3c4b        ldr      r3, [pc, #0xf0]  ; =0x40006600 CAN+0x200
080006d6:  1a60        str      r2, [r3]
080006d8:  3b4a        ldr      r2, [pc, #0xec]  ; =0x40006600 CAN+0x200
080006da:  1c32        adds     r2, #0x1c
080006dc:  1268        ldr      r2, [r2]
080006de:  8a43        bics     r2, r1
080006e0:  394b        ldr      r3, [pc, #0xe4]  ; =0x40006600 CAN+0x200
080006e2:  1c33        adds     r3, #0x1c
080006e4:  1a60        str      r2, [r3]
080006e6:  c289        ldrh     r2, [r0, #0xe]
080006e8:  dab9        cbnz     r2, #0x8000722
080006ea:  374a        ldr      r2, [pc, #0xdc]  ; =0x40006600 CAN+0x200
080006ec:  0c32        adds     r2, #0xc
080006ee:  1268        ldr      r2, [r2]
080006f0:  8a43        bics     r2, r1
080006f2:  354b        ldr      r3, [pc, #0xd4]  ; =0x40006600 CAN+0x200
080006f4:  0c33        adds     r3, #0xc
080006f6:  1a60        str      r2, [r3]
080006f8:  c288        ldrh     r2, [r0, #6]
080006fa:  344b        ldr      r3, [pc, #0xd0]  ; =0xffff0000 
080006fc:  03ea0242    and.w    r2, r3, r2, lsl #16
08000700:  4388        ldrh     r3, [r0, #2]
08000702:  1a43        orrs     r2, r3
08000704:  4389        ldrh     r3, [r0, #0xa]
08000706:  304c        ldr      r4, [pc, #0xc0]  ; =0x40006600 CAN+0x200
08000708:  4034        adds     r4, #0x40
0800070a:  44f83320    str.w    r2, [r4, r3, lsl #3]
0800070e:  8288        ldrh     r2, [r0, #4]
08000710:  2e4b        ldr      r3, [pc, #0xb8]  ; =0xffff0000 
08000712:  03ea0242    and.w    r2, r3, r2, lsl #16
08000716:  0388        ldrh     r3, [r0]
08000718:  1a43        orrs     r2, r3
0800071a:  4389        ldrh     r3, [r0, #0xa]
0800071c:  04ebc303    add.w    r3, r4, r3, lsl #3
08000720:  5a60        str      r2, [r3, #4]
08000722:  c289        ldrh     r2, [r0, #0xe]
08000724:  012a        cmp      r2, #1
08000726:  1bd1        bne      #0x8000760
08000728:  274a        ldr      r2, [pc, #0x9c]  ; =0x40006600 CAN+0x200
0800072a:  0c32        adds     r2, #0xc
0800072c:  1268        ldr      r2, [r2]
0800072e:  0a43        orrs     r2, r1
08000730:  254b        ldr      r3, [pc, #0x94]  ; =0x40006600 CAN+0x200
08000732:  0c33        adds     r3, #0xc
08000734:  1a60        str      r2, [r3]
08000736:  0288        ldrh     r2, [r0]
08000738:  244b        ldr      r3, [pc, #0x90]  ; =0xffff0000 
0800073a:  03ea0242    and.w    r2, r3, r2, lsl #16
0800073e:  4388        ldrh     r3, [r0, #2]
08000740:  1a43        orrs     r2, r3
08000742:  4389        ldrh     r3, [r0, #0xa]
08000744:  204c        ldr      r4, [pc, #0x80]  ; =0x40006600 CAN+0x200
08000746:  4034        adds     r4, #0x40
08000748:  44f83320    str.w    r2, [r4, r3, lsl #3]
0800074c:  8288        ldrh     r2, [r0, #4]
0800074e:  1f4b        ldr      r3, [pc, #0x7c]  ; =0xffff0000 
08000750:  03ea0242    and.w    r2, r3, r2, lsl #16
08000754:  c388        ldrh     r3, [r0, #6]
08000756:  1a43        orrs     r2, r3
08000758:  4389        ldrh     r3, [r0, #0xa]
0800075a:  04ebc303    add.w    r3, r4, r3, lsl #3
0800075e:  5a60        str      r2, [r3, #4]
08000760:  8289        ldrh     r2, [r0, #0xc]
08000762:  3ab9        cbnz     r2, #0x8000774
08000764:  184a        ldr      r2, [pc, #0x60]  ; =0x40006600 CAN+0x200
08000766:  121d        adds     r2, r2, #4
08000768:  1268        ldr      r2, [r2]
0800076a:  8a43        bics     r2, r1
0800076c:  164b        ldr      r3, [pc, #0x58]  ; =0x40006600 CAN+0x200
0800076e:  1b1d        adds     r3, r3, #4
08000770:  1a60        str      r2, [r3]
08000772:  06e0        b        #0x8000782
08000774:  144a        ldr      r2, [pc, #0x50]  ; =0x40006600 CAN+0x200
08000776:  121d        adds     r2, r2, #4
08000778:  1268        ldr      r2, [r2]
0800077a:  0a43        orrs     r2, r1
0800077c:  124b        ldr      r3, [pc, #0x48]  ; =0x40006600 CAN+0x200
0800077e:  1b1d        adds     r3, r3, #4
08000780:  1a60        str      r2, [r3]
08000782:  0289        ldrh     r2, [r0, #8]
08000784:  3ab9        cbnz     r2, #0x8000796
08000786:  104a        ldr      r2, [pc, #0x40]  ; =0x40006600 CAN+0x200
08000788:  1432        adds     r2, #0x14
0800078a:  1268        ldr      r2, [r2]
0800078c:  8a43        bics     r2, r1
0800078e:  0e4b        ldr      r3, [pc, #0x38]  ; =0x40006600 CAN+0x200
08000790:  1433        adds     r3, #0x14
08000792:  1a60        str      r2, [r3]
08000794:  06e0        b        #0x80007a4
08000796:  0c4a        ldr      r2, [pc, #0x30]  ; =0x40006600 CAN+0x200
08000798:  1432        adds     r2, #0x14
0800079a:  1268        ldr      r2, [r2]
0800079c:  0a43        orrs     r2, r1
0800079e:  0a4b        ldr      r3, [pc, #0x28]  ; =0x40006600 CAN+0x200
080007a0:  1433        adds     r3, #0x14
080007a2:  1a60        str      r2, [r3]
080007a4:  027c        ldrb     r2, [r0, #0x10]
080007a6:  012a        cmp      r2, #1
080007a8:  06d1        bne      #0x80007b8
080007aa:  074a        ldr      r2, [pc, #0x1c]  ; =0x40006600 CAN+0x200
080007ac:  1c32        adds     r2, #0x1c
080007ae:  1268        ldr      r2, [r2]
080007b0:  0a43        orrs     r2, r1
080007b2:  054b        ldr      r3, [pc, #0x14]  ; =0x40006600 CAN+0x200
080007b4:  1c33        adds     r3, #0x1c
080007b6:  1a60        str      r2, [r3]
080007b8:  034a        ldr      r2, [pc, #0xc]  ; =0x40006600 CAN+0x200
080007ba:  1268        ldr      r2, [r2]
080007bc:  22f00102    bic      r2, r2, #1
080007c0:  014b        ldr      r3, [pc, #4]  ; =0x40006600 CAN+0x200
080007c2:  1a60        str      r2, [r3]
080007c4:  10bd        pop      {r4, pc}
080007c6:  0000        .short 0x0000
080007c8:  40006600    .word  0x40006600  CAN+0x200
080007cc:  ffff0000    .word  0xffff0000  

; ======== can_filter_config  called from 800066a
080007d0:  f0b5        push     {r4, r5, r6, r7, lr}
080007d2:  85b0        sub      sp, #0x14
080007d4:  0446        mov      r4, r0
080007d6:  0d46        mov      r5, r1
080007d8:  1646        mov      r6, r2
080007da:  1f46        mov      r7, r3
080007dc:  6946        mov      r1, sp
080007de:  0120        movs     r0, #1
080007e0:  00f0a8fb    bl       #0x8000f34  ; can_struct_init
080007e4:  adf80a70    strh.w   r7, [sp, #0xa]
080007e8:  0020        movs     r0, #0
080007ea:  adf80c00    strh.w   r0, [sp, #0xc]
080007ee:  0120        movs     r0, #1
080007f0:  adf80e00    strh.w   r0, [sp, #0xe]
080007f4:  8df81000    strb.w   r0, [sp, #0x10]
080007f8:  36b1        cbz      r6, #0x8000808
080007fa:  012e        cmp      r6, #1
080007fc:  1ad0        beq      #0x8000834
080007fe:  022e        cmp      r6, #2
08000800:  2ed0        beq      #0x8000860
08000802:  032e        cmp      r6, #3
08000804:  60d1        bne      #0x80008c8
08000806:  45e0        b        #0x8000894
08000808:  0020        movs     r0, #0
0800080a:  adf80800    strh.w   r0, [sp, #8]
0800080e:  4ff6ff70    movw     r0, #0xffff
08000812:  00ea4410    and.w    r0, r0, r4, lsl #5
08000816:  adf80000    strh.w   r0, [sp]
0800081a:  0020        movs     r0, #0
0800081c:  adf80200    strh.w   r0, [sp, #2]
08000820:  4ff6ff70    movw     r0, #0xffff
08000824:  00ea4510    and.w    r0, r0, r5, lsl #5
08000828:  adf80400    strh.w   r0, [sp, #4]
0800082c:  0020        movs     r0, #0
0800082e:  adf80600    strh.w   r0, [sp, #6]
08000832:  4be0        b        #0x80008cc
08000834:  0120        movs     r0, #1
08000836:  adf80800    strh.w   r0, [sp, #8]
0800083a:  4ff6ff70    movw     r0, #0xffff
0800083e:  00ea4410    and.w    r0, r0, r4, lsl #5
08000842:  adf80000    strh.w   r0, [sp]
08000846:  0020        movs     r0, #0
08000848:  adf80200    strh.w   r0, [sp, #2]
0800084c:  4ff6ff70    movw     r0, #0xffff
08000850:  00ea4510    and.w    r0, r0, r5, lsl #5
08000854:  adf80400    strh.w   r0, [sp, #4]
08000858:  0020        movs     r0, #0
0800085a:  adf80600    strh.w   r0, [sp, #6]
0800085e:  35e0        b        #0x80008cc
08000860:  0020        movs     r0, #0
08000862:  adf80800    strh.w   r0, [sp, #8]
08000866:  c4f34f30    ubfx     r0, r4, #0xd, #0x10
0800086a:  adf80000    strh.w   r0, [sp]
0800086e:  4ff6ff70    movw     r0, #0xffff
08000872:  00eac400    and.w    r0, r0, r4, lsl #3
08000876:  001d        adds     r0, r0, #4
08000878:  adf80200    strh.w   r0, [sp, #2]
0800087c:  c5f34f30    ubfx     r0, r5, #0xd, #0x10
08000880:  adf80400    strh.w   r0, [sp, #4]
08000884:  4ff6ff70    movw     r0, #0xffff
08000888:  00eac500    and.w    r0, r0, r5, lsl #3
0800088c:  001d        adds     r0, r0, #4
0800088e:  adf80600    strh.w   r0, [sp, #6]
08000892:  1be0        b        #0x80008cc
08000894:  0120        movs     r0, #1
08000896:  adf80800    strh.w   r0, [sp, #8]
0800089a:  c4f34f30    ubfx     r0, r4, #0xd, #0x10
0800089e:  adf80000    strh.w   r0, [sp]
080008a2:  4ff6ff70    movw     r0, #0xffff
080008a6:  00eac400    and.w    r0, r0, r4, lsl #3
080008aa:  001d        adds     r0, r0, #4
080008ac:  adf80200    strh.w   r0, [sp, #2]
080008b0:  c5f34f30    ubfx     r0, r5, #0xd, #0x10
080008b4:  adf80400    strh.w   r0, [sp, #4]
080008b8:  4ff6ff70    movw     r0, #0xffff
080008bc:  00eac500    and.w    r0, r0, r5, lsl #3
080008c0:  001d        adds     r0, r0, #4
080008c2:  adf80600    strh.w   r0, [sp, #6]
080008c6:  01e0        b        #0x80008cc
080008c8:  00bf        nop      
080008ca:  fee7        b        #0x80008ca
080008cc:  00bf        nop      
080008ce:  6846        mov      r0, sp
080008d0:  fff7f6fe    bl       #0x80006c0
080008d4:  05b0        add      sp, #0x14
080008d6:  f0bd        pop      {r4, r5, r6, r7, pc}

; ======== can_set_baudrate  called from 8000656
080008d8:  2de9f041    push.w   {r4, r5, r6, r7, r8, lr}
080008dc:  0446        mov      r4, r0
080008de:  0d46        mov      r5, r1
080008e0:  0127        movs     r7, #1
080008e2:  0f48        ldr      r0, [pc, #0x3c]  ; =0xf4240 
080008e4:  8542        cmp      r5, r0
080008e6:  17d8        bhi      #0x8000918
080008e8:  0121        movs     r1, #1
080008ea:  2046        mov      r0, r4
080008ec:  00f093fb    bl       #0x8001016
080008f0:  0128        cmp      r0, #1
080008f2:  08d1        bne      #0x8000906
080008f4:  e669        ldr      r6, [r4, #0x1c]
080008f6:  06f04046    and      r6, r6, #0xc0000000
080008fa:  2846        mov      r0, r5
080008fc:  00f0eafc    bl       #0x80012d4  ; can_btr_from_baud
08000900:  3043        orrs     r0, r6
08000902:  e061        str      r0, [r4, #0x1c]
08000904:  00e0        b        #0x8000908
08000906:  0027        movs     r7, #0
08000908:  0221        movs     r1, #2
0800090a:  2046        mov      r0, r4
0800090c:  00f083fb    bl       #0x8001016
08000910:  0128        cmp      r0, #1
08000912:  02d0        beq      #0x800091a
08000914:  0027        movs     r7, #0
08000916:  00e0        b        #0x800091a
08000918:  0027        movs     r7, #0
0800091a:  3846        mov      r0, r7
0800091c:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
08000920:  000f4240    .word  0x000f4240  

; ======== can_gpio_init_PA11_rx_PA12_tx  called from 800186c
08000924:  10b5        push     {r4, lr}
08000926:  40f21970    movw     r0, #0x719
0800092a:  01f00ff9    bl       #0x8001b4c
0800092e:  40f21a70    movw     r0, #0x71a
08000932:  01f00bf9    bl       #0x8001b4c
08000936:  40f20260    movw     r0, #0x602
0800093a:  01f007f9    bl       #0x8001b4c
0800093e:  4ff4c060    mov.w    r0, #0x600
08000942:  01f003f9    bl       #0x8001b4c
08000946:  4ff40063    mov.w    r3, #0x800
0800094a:  0322        movs     r2, #3
0800094c:  4821        movs     r1, #0x48
0800094e:  0548        ldr      r0, [pc, #0x14]  ; =0x40010800 GPIOA
08000950:  00f0b4fe    bl       #0x80016bc  ; gpio_init
08000954:  4ff48053    mov.w    r3, #0x1000
08000958:  0322        movs     r2, #3
0800095a:  1821        movs     r1, #0x18
0800095c:  0148        ldr      r0, [pc, #4]  ; =0x40010800 GPIOA
0800095e:  00f0adfe    bl       #0x80016bc  ; gpio_init
08000962:  10bd        pop      {r4, pc}
08000964:  40010800    .word  0x40010800  GPIOA

; ======== can_init  called from 800064e
08000968:  f0b5        push     {r4, r5, r6, r7, lr}
0800096a:  0246        mov      r2, r0
0800096c:  4ff6ff73    movw     r3, #0xffff
08000970:  0020        movs     r0, #0
08000972:  1468        ldr      r4, [r2]
08000974:  24f00204    bic      r4, r4, #2
08000978:  1460        str      r4, [r2]
0800097a:  1468        ldr      r4, [r2]
0800097c:  44f00104    orr      r4, r4, #1
08000980:  1460        str      r4, [r2]
08000982:  00e0        b        #0x8000986
08000984:  5b1e        subs     r3, r3, #1
08000986:  5468        ldr      r4, [r2, #4]
08000988:  04f00104    and      r4, r4, #1
0800098c:  0cb9        cbnz     r4, #0x8000992
0800098e:  002b        cmp      r3, #0
08000990:  f8d1        bne      #0x8000984
08000992:  5468        ldr      r4, [r2, #4]
08000994:  04f00104    and      r4, r4, #1
08000998:  0cb9        cbnz     r4, #0x800099e
0800099a:  0020        movs     r0, #0
0800099c:  7fe0        b        #0x8000a9e
0800099e:  0c78        ldrb     r4, [r1]
080009a0:  4ff04045    mov.w    r5, #-0x40000000
080009a4:  05ea8474    and.w    r4, r5, r4, lsl #30
080009a8:  4d78        ldrb     r5, [r1, #1]
080009aa:  4ff0f856    mov.w    r6, #0x1f000000
080009ae:  06ea0565    and.w    r5, r6, r5, lsl #24
080009b2:  2c43        orrs     r4, r5
080009b4:  8d78        ldrb     r5, [r1, #2]
080009b6:  4ff47026    mov.w    r6, #0xf0000
080009ba:  06ea0545    and.w    r5, r6, r5, lsl #16
080009be:  8e78        ldrb     r6, [r1, #2]
080009c0:  4ff4e057    mov.w    r7, #0x1c00
080009c4:  07ea8616    and.w    r6, r7, r6, lsl #6
080009c8:  3543        orrs     r5, r6
080009ca:  2c43        orrs     r4, r5
080009cc:  cd78        ldrb     r5, [r1, #3]
080009ce:  be02        lsls     r6, r7, #0xa
080009d0:  06ea0555    and.w    r5, r6, r5, lsl #20
080009d4:  ce78        ldrb     r6, [r1, #3]
080009d6:  4ff4c047    mov.w    r7, #0x6000
080009da:  07ea8626    and.w    r6, r7, r6, lsl #10
080009de:  3543        orrs     r5, r6
080009e0:  2c43        orrs     r4, r5
080009e2:  4d89        ldrh     r5, [r1, #0xa]
080009e4:  6d1e        subs     r5, r5, #1
080009e6:  c5f30905    ubfx     r5, r5, #0, #0xa
080009ea:  2c43        orrs     r4, r5
080009ec:  d461        str      r4, [r2, #0x1c]
080009ee:  0c79        ldrb     r4, [r1, #4]
080009f0:  012c        cmp      r4, #1
080009f2:  04d1        bne      #0x80009fe
080009f4:  1468        ldr      r4, [r2]
080009f6:  44f08004    orr      r4, r4, #0x80
080009fa:  1460        str      r4, [r2]
080009fc:  03e0        b        #0x8000a06
080009fe:  1468        ldr      r4, [r2]
08000a00:  24f08004    bic      r4, r4, #0x80
08000a04:  1460        str      r4, [r2]
08000a06:  4c79        ldrb     r4, [r1, #5]
08000a08:  012c        cmp      r4, #1
08000a0a:  04d1        bne      #0x8000a16
08000a0c:  1468        ldr      r4, [r2]
08000a0e:  44f04004    orr      r4, r4, #0x40
08000a12:  1460        str      r4, [r2]
08000a14:  03e0        b        #0x8000a1e
08000a16:  1468        ldr      r4, [r2]
08000a18:  24f04004    bic      r4, r4, #0x40
08000a1c:  1460        str      r4, [r2]
08000a1e:  8c79        ldrb     r4, [r1, #6]
08000a20:  012c        cmp      r4, #1
08000a22:  04d1        bne      #0x8000a2e
08000a24:  1468        ldr      r4, [r2]
08000a26:  44f02004    orr      r4, r4, #0x20
08000a2a:  1460        str      r4, [r2]
08000a2c:  03e0        b        #0x8000a36
08000a2e:  1468        ldr      r4, [r2]
08000a30:  24f02004    bic      r4, r4, #0x20
08000a34:  1460        str      r4, [r2]
08000a36:  cc79        ldrb     r4, [r1, #7]
08000a38:  012c        cmp      r4, #1
08000a3a:  04d1        bne      #0x8000a46
08000a3c:  1468        ldr      r4, [r2]
08000a3e:  24f01004    bic      r4, r4, #0x10
08000a42:  1460        str      r4, [r2]
08000a44:  03e0        b        #0x8000a4e
08000a46:  1468        ldr      r4, [r2]
08000a48:  44f01004    orr      r4, r4, #0x10
08000a4c:  1460        str      r4, [r2]
08000a4e:  0c7a        ldrb     r4, [r1, #8]
08000a50:  012c        cmp      r4, #1
08000a52:  04d1        bne      #0x8000a5e
08000a54:  1468        ldr      r4, [r2]
08000a56:  44f00804    orr      r4, r4, #8
08000a5a:  1460        str      r4, [r2]
08000a5c:  03e0        b        #0x8000a66
08000a5e:  1468        ldr      r4, [r2]
08000a60:  24f00804    bic      r4, r4, #8
08000a64:  1460        str      r4, [r2]
08000a66:  4c7a        ldrb     r4, [r1, #9]
08000a68:  012c        cmp      r4, #1
08000a6a:  04d1        bne      #0x8000a76
08000a6c:  1468        ldr      r4, [r2]
08000a6e:  44f00404    orr      r4, r4, #4
08000a72:  1460        str      r4, [r2]
08000a74:  03e0        b        #0x8000a7e
08000a76:  1468        ldr      r4, [r2]
08000a78:  24f00404    bic      r4, r4, #4
08000a7c:  1460        str      r4, [r2]
08000a7e:  1468        ldr      r4, [r2]
08000a80:  24f00104    bic      r4, r4, #1
08000a84:  1460        str      r4, [r2]
08000a86:  4ff6ff73    movw     r3, #0xffff
08000a8a:  00e0        b        #0x8000a8e
08000a8c:  5b1e        subs     r3, r3, #1
08000a8e:  5468        ldr      r4, [r2, #4]
08000a90:  04f00104    and      r4, r4, #1
08000a94:  0cb1        cbz      r4, #0x8000a9a
08000a96:  002b        cmp      r3, #0
08000a98:  f8d1        bne      #0x8000a8c
08000a9a:  03b1        cbz      r3, #0x8000a9e
08000a9c:  0120        movs     r0, #1
08000a9e:  f0bd        pop      {r4, r5, r6, r7, pc}

; ======== can_interrupt_enable  called from 800067c
08000aa0:  4269        ldr      r2, [r0, #0x14]
08000aa2:  0a43        orrs     r2, r1
08000aa4:  4261        str      r2, [r0, #0x14]
08000aa6:  7047        bx       lr

; ======== can_receive  called from 80001b8
08000aa8:  f8b5        push     {r3, r4, r5, r6, r7, lr}
08000aaa:  0026        movs     r6, #0
08000aac:  0025        movs     r5, #0
08000aae:  00f5d877    add.w    r7, r0, #0x1b0
08000ab2:  07eb0117    add.w    r7, r7, r1, lsl #4
08000ab6:  3f68        ldr      r7, [r7]
08000ab8:  07f00407    and      r7, r7, #4
08000abc:  1772        strb     r7, [r2, #8]
08000abe:  177a        ldrb     r7, [r2, #8]
08000ac0:  3fb9        cbnz     r7, #0x8000ad2
08000ac2:  00f5d877    add.w    r7, r0, #0x1b0
08000ac6:  07eb0117    add.w    r7, r7, r1, lsl #4
08000aca:  3f68        ldr      r7, [r7]
08000acc:  7f0d        lsrs     r7, r7, #0x15
08000ace:  1760        str      r7, [r2]
08000ad0:  06e0        b        #0x8000ae0
08000ad2:  00f5d877    add.w    r7, r0, #0x1b0
08000ad6:  07eb0117    add.w    r7, r7, r1, lsl #4
08000ada:  3f68        ldr      r7, [r7]
08000adc:  ff08        lsrs     r7, r7, #3
08000ade:  5760        str      r7, [r2, #4]
08000ae0:  00f5d877    add.w    r7, r0, #0x1b0
08000ae4:  07eb0117    add.w    r7, r7, r1, lsl #4
08000ae8:  3f68        ldr      r7, [r7]
08000aea:  07f00207    and      r7, r7, #2
08000aee:  5772        strb     r7, [r2, #9]
08000af0:  00f5da77    add.w    r7, r0, #0x1b4
08000af4:  07eb0117    add.w    r7, r7, r1, lsl #4
08000af8:  3f68        ldr      r7, [r7]
08000afa:  3f0a        lsrs     r7, r7, #8
08000afc:  82f84b70    strb.w   r7, [r2, #0x4b]
08000b00:  00f5da77    add.w    r7, r0, #0x1b4
08000b04:  07eb0117    add.w    r7, r7, r1, lsl #4
08000b08:  3f68        ldr      r7, [r7]
08000b0a:  07f08007    and      r7, r7, #0x80
08000b0e:  82f84c70    strb.w   r7, [r2, #0x4c]
08000b12:  92f84c70    ldrb.w   r7, [r2, #0x4c]
08000b16:  efbb        cbnz     r7, #0x8000b94
08000b18:  00f5da77    add.w    r7, r0, #0x1b4
08000b1c:  07eb0117    add.w    r7, r7, r1, lsl #4
08000b20:  3f68        ldr      r7, [r7]
08000b22:  07f00f07    and      r7, r7, #0xf
08000b26:  9772        strb     r7, [r2, #0xa]
08000b28:  00f5dc77    add.w    r7, r0, #0x1b8
08000b2c:  07eb0117    add.w    r7, r7, r1, lsl #4
08000b30:  3f68        ldr      r7, [r7]
08000b32:  d772        strb     r7, [r2, #0xb]
08000b34:  00f5dc77    add.w    r7, r0, #0x1b8
08000b38:  07eb0117    add.w    r7, r7, r1, lsl #4
08000b3c:  3f68        ldr      r7, [r7]
08000b3e:  4fea172c    lsr.w    ip, r7, #8
08000b42:  82f80cc0    strb.w   ip, [r2, #0xc]
08000b46:  00f5dc77    add.w    r7, r0, #0x1b8
08000b4a:  07eb0117    add.w    r7, r7, r1, lsl #4
08000b4e:  3f68        ldr      r7, [r7]
08000b50:  4fea174c    lsr.w    ip, r7, #0x10
08000b54:  82f80dc0    strb.w   ip, [r2, #0xd]
08000b58:  00f5dc77    add.w    r7, r0, #0x1b8
08000b5c:  07eb0117    add.w    r7, r7, r1, lsl #4
08000b60:  3f68        ldr      r7, [r7]
08000b62:  4fea176c    lsr.w    ip, r7, #0x18
08000b66:  82f80ec0    strb.w   ip, [r2, #0xe]
08000b6a:  00f5de77    add.w    r7, r0, #0x1bc
08000b6e:  07eb0117    add.w    r7, r7, r1, lsl #4
08000b72:  3f68        ldr      r7, [r7]
08000b74:  d773        strb     r7, [r2, #0xf]
08000b76:  00f5de77    add.w    r7, r0, #0x1bc
08000b7a:  07eb0117    add.w    r7, r7, r1, lsl #4
08000b7e:  3f68        ldr      r7, [r7]
08000b80:  4fea172c    lsr.w    ip, r7, #8
08000b84:  82f810c0    strb.w   ip, [r2, #0x10]
08000b88:  00f5de77    add.w    r7, r0, #0x1bc
08000b8c:  07eb0117    add.w    r7, r7, r1, lsl #4
08000b90:  3f68        ldr      r7, [r7]
08000b92:  00e0        b        #0x8000b96
08000b94:  0de0        b        #0x8000bb2
08000b96:  4fea174c    lsr.w    ip, r7, #0x10
08000b9a:  82f811c0    strb.w   ip, [r2, #0x11]
08000b9e:  00f5de77    add.w    r7, r0, #0x1bc
08000ba2:  07eb0117    add.w    r7, r7, r1, lsl #4
08000ba6:  3f68        ldr      r7, [r7]
08000ba8:  4fea176c    lsr.w    ip, r7, #0x18
08000bac:  82f812c0    strb.w   ip, [r2, #0x12]
08000bb0:  4fe0        b        #0x8000c52
08000bb2:  076a        ldr      r7, [r0, #0x20]
08000bb4:  07f00106    and      r6, r7, #1
08000bb8:  002e        cmp      r6, #0
08000bba:  48d0        beq      #0x8000c4e
08000bbc:  00f5da77    add.w    r7, r0, #0x1b4
08000bc0:  07eb0117    add.w    r7, r7, r1, lsl #4
08000bc4:  3f68        ldr      r7, [r7]
08000bc6:  07f00f05    and      r5, r7, #0xf
08000bca:  082d        cmp      r5, #8
08000bcc:  01d8        bhi      #0x8000bd2
08000bce:  9572        strb     r5, [r2, #0xa]
08000bd0:  06e0        b        #0x8000be0
08000bd2:  a5f10907    sub.w    r7, r5, #9
08000bd6:  dff890c0    ldr.w    ip, [pc, #0x90]  ; =0x8002544 flash
08000bda:  1cf80770    ldrb.w   r7, [ip, r7]
08000bde:  9772        strb     r7, [r2, #0xa]
08000be0:  00f5da77    add.w    r7, r0, #0x1b4
08000be4:  07eb0117    add.w    r7, r7, r1, lsl #4
08000be8:  3f68        ldr      r7, [r7]
08000bea:  c7f34017    ubfx     r7, r7, #5, #1
08000bee:  82f84d70    strb.w   r7, [r2, #0x4d]
08000bf2:  00f5da77    add.w    r7, r0, #0x1b4
08000bf6:  07eb0117    add.w    r7, r7, r1, lsl #4
08000bfa:  3f68        ldr      r7, [r7]
08000bfc:  c7f30017    ubfx     r7, r7, #4, #1
08000c00:  82f84e70    strb.w   r7, [r2, #0x4e]
08000c04:  977a        ldrb     r7, [r2, #0xa]
08000c06:  bb08        lsrs     r3, r7, #2
08000c08:  012b        cmp      r3, #1
08000c0a:  04d1        bne      #0x8000c16
08000c0c:  977a        ldrb     r7, [r2, #0xa]
08000c0e:  042f        cmp      r7, #4
08000c10:  01d0        beq      #0x8000c16
08000c12:  5f1c        adds     r7, r3, #1
08000c14:  fbb2        uxtb     r3, r7
08000c16:  02f10b07    add.w    r7, r2, #0xb
08000c1a:  0097        str      r7, [sp]
08000c1c:  3bb9        cbnz     r3, #0x8000c2e
08000c1e:  00f5dc77    add.w    r7, r0, #0x1b8
08000c22:  07eb0117    add.w    r7, r7, r1, lsl #4
08000c26:  3c68        ldr      r4, [r7]
08000c28:  009f        ldr      r7, [sp]
08000c2a:  3c60        str      r4, [r7]
08000c2c:  11e0        b        #0x8000c52
08000c2e:  0be0        b        #0x8000c48
08000c30:  00f5dc77    add.w    r7, r0, #0x1b8
08000c34:  07eb0117    add.w    r7, r7, r1, lsl #4
08000c38:  3c68        ldr      r4, [r7]
08000c3a:  009f        ldr      r7, [sp]
08000c3c:  3c60        str      r4, [r7]
08000c3e:  009f        ldr      r7, [sp]
08000c40:  3f1d        adds     r7, r7, #4
08000c42:  0097        str      r7, [sp]
08000c44:  5f1e        subs     r7, r3, #1
08000c46:  fbb2        uxtb     r3, r7
08000c48:  002b        cmp      r3, #0
08000c4a:  f1d1        bne      #0x8000c30
08000c4c:  01e0        b        #0x8000c52
08000c4e:  00bf        nop      
08000c50:  fee7        b        #0x8000c50
08000c52:  21b9        cbnz     r1, #0x8000c5e
08000c54:  c768        ldr      r7, [r0, #0xc]
08000c56:  47f02007    orr      r7, r7, #0x20
08000c5a:  c760        str      r7, [r0, #0xc]
08000c5c:  03e0        b        #0x8000c66
08000c5e:  0769        ldr      r7, [r0, #0x10]
08000c60:  47f02007    orr      r7, r7, #0x20
08000c64:  0761        str      r7, [r0, #0x10]
08000c66:  f8bd        pop      {r3, r4, r5, r6, r7, pc}
08000c68:  08002544    .word  0x08002544  flash

; ======== can_transmit  called from 8000f26
08000c6c:  2de9f841    push.w   {r3, r4, r5, r6, r7, r8, lr}
08000c70:  0346        mov      r3, r0
08000c72:  0a46        mov      r2, r1
08000c74:  0021        movs     r1, #0
08000c76:  0024        movs     r4, #0
08000c78:  0026        movs     r6, #0
08000c7a:  0027        movs     r7, #0
08000c7c:  0025        movs     r5, #0
08000c7e:  9868        ldr      r0, [r3, #8]
08000c80:  00f08060    and      r0, r0, #0x4000000
08000c84:  b0f1806f    cmp.w    r0, #0x4000000
08000c88:  00d1        bne      #0x8000c8c
08000c8a:  10e0        b        #0x8000cae
08000c8c:  9868        ldr      r0, [r3, #8]
08000c8e:  00f00060    and      r0, r0, #0x8000000
08000c92:  b0f1006f    cmp.w    r0, #0x8000000
08000c96:  01d1        bne      #0x8000c9c
08000c98:  0121        movs     r1, #1
08000c9a:  08e0        b        #0x8000cae
08000c9c:  9868        ldr      r0, [r3, #8]
08000c9e:  00f08050    and      r0, r0, #0x10000000
08000ca2:  b0f1805f    cmp.w    r0, #0x10000000
08000ca6:  01d1        bne      #0x8000cac
08000ca8:  0221        movs     r1, #2
08000caa:  00e0        b        #0x8000cae
08000cac:  0321        movs     r1, #3
08000cae:  0329        cmp      r1, #3
08000cb0:  02d1        bne      #0x8000cb8
08000cb2:  0320        movs     r0, #3
08000cb4:  bde8f881    pop.w    {r3, r4, r5, r6, r7, r8, pc}
08000cb8:  03f5c070    add.w    r0, r3, #0x180
08000cbc:  00eb0110    add.w    r0, r0, r1, lsl #4
08000cc0:  0068        ldr      r0, [r0]
08000cc2:  00f0010c    and      ip, r0, #1
08000cc6:  03f5c070    add.w    r0, r3, #0x180
08000cca:  00eb0110    add.w    r0, r0, r1, lsl #4
08000cce:  c0f800c0    str.w    ip, [r0]
08000cd2:  107a        ldrb     r0, [r2, #8]
08000cd4:  b8b9        cbnz     r0, #0x8000d06
08000cd6:  1088        ldrh     r0, [r2]
08000cd8:  dff8fcc1    ldr.w    ip, [pc, #0x1fc]  ; =0xffe00000 
08000cdc:  0cea4050    and.w    r0, ip, r0, lsl #21
08000ce0:  92f809c0    ldrb.w   ip, [r2, #9]
08000ce4:  40ea0c00    orr.w    r0, r0, ip
08000ce8:  03f5c07c    add.w    ip, r3, #0x180
08000cec:  0ceb011c    add.w    ip, ip, r1, lsl #4
08000cf0:  dcf800c0    ldr.w    ip, [ip]
08000cf4:  40ea0c00    orr.w    r0, r0, ip
08000cf8:  03f5c07c    add.w    ip, r3, #0x180
08000cfc:  0ceb011c    add.w    ip, ip, r1, lsl #4
08000d00:  ccf80000    str.w    r0, [ip]
08000d04:  1ae0        b        #0x8000d3c
08000d06:  6ff0070c    mvn      ip, #7
08000d0a:  5068        ldr      r0, [r2, #4]
08000d0c:  0ceac000    and.w    r0, ip, r0, lsl #3
08000d10:  92f808c0    ldrb.w   ip, [r2, #8]
08000d14:  40ea0c00    orr.w    r0, r0, ip
08000d18:  92f809c0    ldrb.w   ip, [r2, #9]
08000d1c:  40ea0c00    orr.w    r0, r0, ip
08000d20:  03f5c07c    add.w    ip, r3, #0x180
08000d24:  0ceb011c    add.w    ip, ip, r1, lsl #4
08000d28:  dcf800c0    ldr.w    ip, [ip]
08000d2c:  40ea0c00    orr.w    r0, r0, ip
08000d30:  03f5c07c    add.w    ip, r3, #0x180
08000d34:  0ceb011c    add.w    ip, ip, r1, lsl #4
08000d38:  ccf80000    str.w    r0, [ip]
08000d3c:  92f84b00    ldrb.w   r0, [r2, #0x4b]
08000d40:  f0bb        cbnz     r0, #0x8000dc0
08000d42:  03f5c270    add.w    r0, r3, #0x184
08000d46:  00eb0110    add.w    r0, r0, r1, lsl #4
08000d4a:  0068        ldr      r0, [r0]
08000d4c:  20f00f0c    bic      ip, r0, #0xf
08000d50:  03f5c270    add.w    r0, r3, #0x184
08000d54:  00eb0110    add.w    r0, r0, r1, lsl #4
08000d58:  c0f800c0    str.w    ip, [r0]
08000d5c:  03f5c270    add.w    r0, r3, #0x184
08000d60:  00eb0110    add.w    r0, r0, r1, lsl #4
08000d64:  0068        ldr      r0, [r0]
08000d66:  92f80ac0    ldrb.w   ip, [r2, #0xa]
08000d6a:  40ea0c00    orr.w    r0, r0, ip
08000d6e:  03f5c27c    add.w    ip, r3, #0x184
08000d72:  0ceb011c    add.w    ip, ip, r1, lsl #4
08000d76:  ccf80000    str.w    r0, [ip]
08000d7a:  907b        ldrb     r0, [r2, #0xe]
08000d7c:  4ff07f4c    mov.w    ip, #-0x1000000
08000d80:  0cea0060    and.w    r0, ip, r0, lsl #24
08000d84:  92f80dc0    ldrb.w   ip, [r2, #0xd]
08000d88:  4ff47f08    mov.w    r8, #0xff0000
08000d8c:  08ea0c4c    and.w    ip, r8, ip, lsl #16
08000d90:  40ea0c00    orr.w    r0, r0, ip
08000d94:  92f80cc0    ldrb.w   ip, [r2, #0xc]
08000d98:  4ff47f48    mov.w    r8, #0xff00
08000d9c:  08ea0c2c    and.w    ip, r8, ip, lsl #8
08000da0:  40ea0c00    orr.w    r0, r0, ip
08000da4:  92f80bc0    ldrb.w   ip, [r2, #0xb]
08000da8:  40ea0c00    orr.w    r0, r0, ip
08000dac:  03f5c47c    add.w    ip, r3, #0x188
08000db0:  0ceb011c    add.w    ip, ip, r1, lsl #4
08000db4:  ccf80000    str.w    r0, [ip]
08000db8:  907c        ldrb     r0, [r2, #0x12]
08000dba:  4ff07f4c    mov.w    ip, #-0x1000000
08000dbe:  00e0        b        #0x8000dc2
08000dc0:  1ce0        b        #0x8000dfc
08000dc2:  0cea0060    and.w    r0, ip, r0, lsl #24
08000dc6:  92f811c0    ldrb.w   ip, [r2, #0x11]
08000dca:  4ff47f08    mov.w    r8, #0xff0000
08000dce:  08ea0c4c    and.w    ip, r8, ip, lsl #16
08000dd2:  40ea0c00    orr.w    r0, r0, ip
08000dd6:  92f810c0    ldrb.w   ip, [r2, #0x10]
08000dda:  4ff47f48    mov.w    r8, #0xff00
08000dde:  08ea0c2c    and.w    ip, r8, ip, lsl #8
08000de2:  40ea0c00    orr.w    r0, r0, ip
08000de6:  92f80fc0    ldrb.w   ip, [r2, #0xf]
08000dea:  40ea0c00    orr.w    r0, r0, ip
08000dee:  03f5c67c    add.w    ip, r3, #0x18c
08000df2:  0ceb011c    add.w    ip, ip, r1, lsl #4
08000df6:  ccf80000    str.w    r0, [ip]
08000dfa:  5ee0        b        #0x8000eba
08000dfc:  186a        ldr      r0, [r3, #0x20]
08000dfe:  00f00107    and      r7, r0, #1
08000e02:  002f        cmp      r7, #0
08000e04:  57d0        beq      #0x8000eb6
08000e06:  907a        ldrb     r0, [r2, #0xa]
08000e08:  0828        cmp      r0, #8
08000e0a:  02d8        bhi      #0x8000e12
08000e0c:  907a        ldrb     r0, [r2, #0xa]
08000e0e:  0543        orrs     r5, r0
08000e10:  17e0        b        #0x8000e42
08000e12:  0024        movs     r4, #0
08000e14:  0ae0        b        #0x8000e2c
08000e16:  907a        ldrb     r0, [r2, #0xa]
08000e18:  dff8c0c0    ldr.w    ip, [pc, #0xc0]  ; =0x8002544 flash
08000e1c:  1cf804c0    ldrb.w   ip, [ip, r4]
08000e20:  6045        cmp      r0, ip
08000e22:  01d1        bne      #0x8000e28
08000e24:  0126        movs     r6, #1
08000e26:  03e0        b        #0x8000e30
08000e28:  601c        adds     r0, r4, #1
08000e2a:  c4b2        uxtb     r4, r0
08000e2c:  072c        cmp      r4, #7
08000e2e:  f2d3        blo      #0x8000e16
08000e30:  00bf        nop      
08000e32:  012e        cmp      r6, #1
08000e34:  03d1        bne      #0x8000e3e
08000e36:  04f10900    add.w    r0, r4, #9
08000e3a:  0543        orrs     r5, r0
08000e3c:  01e0        b        #0x8000e42
08000e3e:  00bf        nop      
08000e40:  fee7        b        #0x8000e40
08000e42:  92f84c00    ldrb.w   r0, [r2, #0x4c]
08000e46:  4001        lsls     r0, r0, #5
08000e48:  92f84dc0    ldrb.w   ip, [r2, #0x4d]
08000e4c:  40ea0c10    orr.w    r0, r0, ip, lsl #4
08000e50:  92f84bc0    ldrb.w   ip, [r2, #0x4b]
08000e54:  40eacc10    orr.w    r0, r0, ip, lsl #7
08000e58:  0543        orrs     r5, r0
08000e5a:  03f5c270    add.w    r0, r3, #0x184
08000e5e:  00eb0110    add.w    r0, r0, r1, lsl #4
08000e62:  0560        str      r5, [r0]
08000e64:  907a        ldrb     r0, [r2, #0xa]
08000e66:  8408        lsrs     r4, r0, #2
08000e68:  012c        cmp      r4, #1
08000e6a:  04d1        bne      #0x8000e76
08000e6c:  907a        ldrb     r0, [r2, #0xa]
08000e6e:  0428        cmp      r0, #4
08000e70:  01d0        beq      #0x8000e76
08000e72:  601c        adds     r0, r4, #1
08000e74:  c4b2        uxtb     r4, r0
08000e76:  02f10b00    add.w    r0, r2, #0xb
08000e7a:  0090        str      r0, [sp]
08000e7c:  4cb9        cbnz     r4, #0x8000e92
08000e7e:  0098        ldr      r0, [sp]
08000e80:  d0f800c0    ldr.w    ip, [r0]
08000e84:  03f5c470    add.w    r0, r3, #0x188
08000e88:  00eb0110    add.w    r0, r0, r1, lsl #4
08000e8c:  c0f800c0    str.w    ip, [r0]
08000e90:  13e0        b        #0x8000eba
08000e92:  0de0        b        #0x8000eb0
08000e94:  0098        ldr      r0, [sp]
08000e96:  d0f800c0    ldr.w    ip, [r0]
08000e9a:  03f5c470    add.w    r0, r3, #0x188
08000e9e:  00eb0110    add.w    r0, r0, r1, lsl #4
08000ea2:  c0f800c0    str.w    ip, [r0]
08000ea6:  0098        ldr      r0, [sp]
08000ea8:  001d        adds     r0, r0, #4
08000eaa:  0090        str      r0, [sp]
08000eac:  601e        subs     r0, r4, #1
08000eae:  c4b2        uxtb     r4, r0
08000eb0:  002c        cmp      r4, #0
08000eb2:  efd1        bne      #0x8000e94
08000eb4:  01e0        b        #0x8000eba
08000eb6:  00bf        nop      
08000eb8:  fee7        b        #0x8000eb8
08000eba:  03f5c070    add.w    r0, r3, #0x180
08000ebe:  00eb0110    add.w    r0, r0, r1, lsl #4
08000ec2:  0068        ldr      r0, [r0]
08000ec4:  40f0010c    orr      ip, r0, #1
08000ec8:  03f5c070    add.w    r0, r3, #0x180
08000ecc:  00eb0110    add.w    r0, r0, r1, lsl #4
08000ed0:  c0f800c0    str.w    ip, [r0]
08000ed4:  0846        mov      r0, r1
08000ed6:  ede6        b        #0x8000cb4
08000ed8:  ffe00000    .word  0xffe00000  
08000edc:  08002544    .word  0x08002544  flash

; ======== can_send_payload  called from 800127a,80001f2,8001454
08000ee0:  70b5        push     {r4, r5, r6, lr}
08000ee2:  94b0        sub      sp, #0x50
08000ee4:  0646        mov      r6, r0
08000ee6:  0c46        mov      r4, r1
08000ee8:  0025        movs     r5, #0
08000eea:  082c        cmp      r4, #8
08000eec:  01dd        ble      #0x8000ef2
08000eee:  14b0        add      sp, #0x50
08000ef0:  70bd        pop      {r4, r5, r6, pc}
08000ef2:  6946        mov      r1, sp
08000ef4:  0320        movs     r0, #3
08000ef6:  00f01df8    bl       #0x8000f34  ; can_struct_init
08000efa:  40f22130    movw     r0, #0x321
08000efe:  0090        str      r0, [sp]
08000f00:  0020        movs     r0, #0
08000f02:  0190        str      r0, [sp, #4]
08000f04:  8df80900    strb.w   r0, [sp, #9]
08000f08:  8df80800    strb.w   r0, [sp, #8]
08000f0c:  8df80a40    strb.w   r4, [sp, #0xa]
08000f10:  0025        movs     r5, #0
08000f12:  04e0        b        #0x8000f1e
08000f14:  715d        ldrb     r1, [r6, r5]
08000f16:  0df10b00    add.w    r0, sp, #0xb
08000f1a:  4155        strb     r1, [r0, r5]
08000f1c:  6d1c        adds     r5, r5, #1
08000f1e:  a542        cmp      r5, r4
08000f20:  f8db        blt      #0x8000f14
08000f22:  6946        mov      r1, sp
08000f24:  0248        ldr      r0, [pc, #8]  ; =0x40006400 CAN
08000f26:  fff7a1fe    bl       #0x8000c6c  ; can_transmit
08000f2a:  00bf        nop      
08000f2c:  dfe7        b        #0x8000eee
08000f2e:  0000        .short 0x0000
08000f30:  40006400    .word  0x40006400  CAN

; ======== can_struct_init  called from 8000ef6,800188e,8000622,80007e0
08000f34:  10b5        push     {r4, lr}
08000f36:  0246        mov      r2, r0
08000f38:  09b9        cbnz     r1, #0x8000f3e
08000f3a:  00bf        nop      
08000f3c:  fee7        b        #0x8000f3c
08000f3e:  052a        cmp      r2, #5
08000f40:  65d2        bhs      #0x800100e
08000f42:  dfe802f0    tbb      [pc, r2]  ; cases 8000f4c 8000f70 8000f88 8000fae 8000fdc
08000f46:  03          .byte  (table)
08000f47:  15          .byte  (table)
08000f48:  21          .byte  (table)
08000f49:  34          .byte  (table)
08000f4a:  4b          .byte  (table)
08000f4b:  00          .byte  (table)
08000f4c:  0023        movs     r3, #0
08000f4e:  4b71        strb     r3, [r1, #5]
08000f50:  cb71        strb     r3, [r1, #7]
08000f52:  8b71        strb     r3, [r1, #6]
08000f54:  4ff48063    mov.w    r3, #0x400
08000f58:  4b81        strh     r3, [r1, #0xa]
08000f5a:  0023        movs     r3, #0
08000f5c:  0b72        strb     r3, [r1, #8]
08000f5e:  4b70        strb     r3, [r1, #1]
08000f60:  0223        movs     r3, #2
08000f62:  8b70        strb     r3, [r1, #2]
08000f64:  0023        movs     r3, #0
08000f66:  cb70        strb     r3, [r1, #3]
08000f68:  0b71        strb     r3, [r1, #4]
08000f6a:  4b72        strb     r3, [r1, #9]
08000f6c:  0b70        strb     r3, [r1]
08000f6e:  50e0        b        #0x8001012
08000f70:  0123        movs     r3, #1
08000f72:  cb81        strh     r3, [r1, #0xe]
08000f74:  0023        movs     r3, #0
08000f76:  0b74        strb     r3, [r1, #0x10]
08000f78:  0b81        strh     r3, [r1, #8]
08000f7a:  0b80        strh     r3, [r1]
08000f7c:  4b80        strh     r3, [r1, #2]
08000f7e:  8b80        strh     r3, [r1, #4]
08000f80:  cb80        strh     r3, [r1, #6]
08000f82:  8b81        strh     r3, [r1, #0xc]
08000f84:  4b81        strh     r3, [r1, #0xa]
08000f86:  44e0        b        #0x8001012
08000f88:  4ff48063    mov.w    r3, #0x400
08000f8c:  8b82        strh     r3, [r1, #0x14]
08000f8e:  0023        movs     r3, #0
08000f90:  0b74        strb     r3, [r1, #0x10]
08000f92:  0223        movs     r3, #2
08000f94:  4b74        strb     r3, [r1, #0x11]
08000f96:  0123        movs     r3, #1
08000f98:  8b74        strb     r3, [r1, #0x12]
08000f9a:  0023        movs     r3, #0
08000f9c:  8b70        strb     r3, [r1, #2]
08000f9e:  cb60        str      r3, [r1, #0xc]
08000fa0:  0123        movs     r3, #1
08000fa2:  4b70        strb     r3, [r1, #1]
08000fa4:  0023        movs     r3, #0
08000fa6:  0b70        strb     r3, [r1]
08000fa8:  8b60        str      r3, [r1, #8]
08000faa:  4b60        str      r3, [r1, #4]
08000fac:  31e0        b        #0x8001012
08000fae:  0023        movs     r3, #0
08000fb0:  4b31        adds     r1, #0x4b
08000fb2:  4b70        strb     r3, [r1, #1]
08000fb4:  8b70        strb     r3, [r1, #2]
08000fb6:  01f84b39    strb     r3, [r1], #-0x4b
08000fba:  0020        movs     r0, #0
08000fbc:  05e0        b        #0x8000fca
08000fbe:  0024        movs     r4, #0
08000fc0:  01f10b03    add.w    r3, r1, #0xb
08000fc4:  1c54        strb     r4, [r3, r0]
08000fc6:  431c        adds     r3, r0, #1
08000fc8:  d8b2        uxtb     r0, r3
08000fca:  4028        cmp      r0, #0x40
08000fcc:  f7d3        blo      #0x8000fbe
08000fce:  0023        movs     r3, #0
08000fd0:  8b72        strb     r3, [r1, #0xa]
08000fd2:  4b60        str      r3, [r1, #4]
08000fd4:  0b72        strb     r3, [r1, #8]
08000fd6:  4b72        strb     r3, [r1, #9]
08000fd8:  0b60        str      r3, [r1]
08000fda:  1ae0        b        #0x8001012
08000fdc:  0023        movs     r3, #0
08000fde:  4c31        adds     r1, #0x4c
08000fe0:  4b70        strb     r3, [r1, #1]
08000fe2:  8b70        strb     r3, [r1, #2]
08000fe4:  01f84c39    strb     r3, [r1], #-0x4c
08000fe8:  0020        movs     r0, #0
08000fea:  05e0        b        #0x8000ff8
08000fec:  0024        movs     r4, #0
08000fee:  01f10b03    add.w    r3, r1, #0xb
08000ff2:  1c54        strb     r4, [r3, r0]
08000ff4:  431c        adds     r3, r0, #1
08000ff6:  d8b2        uxtb     r0, r3
08000ff8:  4028        cmp      r0, #0x40
08000ffa:  f7d3        blo      #0x8000fec
08000ffc:  0023        movs     r3, #0
08000ffe:  8b72        strb     r3, [r1, #0xa]
08001000:  4b60        str      r3, [r1, #4]
08001002:  0b72        strb     r3, [r1, #8]
08001004:  81f84b30    strb.w   r3, [r1, #0x4b]
08001008:  4b72        strb     r3, [r1, #9]
0800100a:  0b60        str      r3, [r1]
0800100c:  01e0        b        #0x8001012
0800100e:  00bf        nop      
08001010:  fee7        b        #0x8001010
08001012:  00bf        nop      
08001014:  10bd        pop      {r4, pc}

; ======== sub_08001016  called from 80008ec,800090c
08001016:  10b5        push     {r4, lr}
08001018:  0246        mov      r2, r0
0800101a:  0b46        mov      r3, r1
0800101c:  0020        movs     r0, #0
0800101e:  4ff6ff71    movw     r1, #0xffff
08001022:  012b        cmp      r3, #1
08001024:  17d1        bne      #0x8001056
08001026:  1468        ldr      r4, [r2]
08001028:  24f00204    bic      r4, r4, #2
0800102c:  1460        str      r4, [r2]
0800102e:  1468        ldr      r4, [r2]
08001030:  44f00104    orr      r4, r4, #1
08001034:  1460        str      r4, [r2]
08001036:  00e0        b        #0x800103a
08001038:  491e        subs     r1, r1, #1
0800103a:  5468        ldr      r4, [r2, #4]
0800103c:  04f00104    and      r4, r4, #1
08001040:  0cb9        cbnz     r4, #0x8001046
08001042:  0029        cmp      r1, #0
08001044:  f8d1        bne      #0x8001038
08001046:  5468        ldr      r4, [r2, #4]
08001048:  04f00104    and      r4, r4, #1
0800104c:  0cb9        cbnz     r4, #0x8001052
0800104e:  0020        movs     r0, #0
08001050:  34e0        b        #0x80010bc
08001052:  0120        movs     r0, #1
08001054:  32e0        b        #0x80010bc
08001056:  022b        cmp      r3, #2
08001058:  13d1        bne      #0x8001082
0800105a:  1468        ldr      r4, [r2]
0800105c:  24f00304    bic      r4, r4, #3
08001060:  1460        str      r4, [r2]
08001062:  00e0        b        #0x8001066
08001064:  491e        subs     r1, r1, #1
08001066:  5468        ldr      r4, [r2, #4]
08001068:  04f00304    and      r4, r4, #3
0800106c:  0cb1        cbz      r4, #0x8001072
0800106e:  0029        cmp      r1, #0
08001070:  f8d1        bne      #0x8001064
08001072:  5468        ldr      r4, [r2, #4]
08001074:  04f00304    and      r4, r4, #3
08001078:  0cb1        cbz      r4, #0x800107e
0800107a:  0020        movs     r0, #0
0800107c:  1ee0        b        #0x80010bc
0800107e:  0120        movs     r0, #1
08001080:  1ce0        b        #0x80010bc
08001082:  042b        cmp      r3, #4
08001084:  19d1        bne      #0x80010ba
08001086:  1468        ldr      r4, [r2]
08001088:  24f00104    bic      r4, r4, #1
0800108c:  1460        str      r4, [r2]
0800108e:  1468        ldr      r4, [r2]
08001090:  44f00204    orr      r4, r4, #2
08001094:  1460        str      r4, [r2]
08001096:  00e0        b        #0x800109a
08001098:  491e        subs     r1, r1, #1
0800109a:  5468        ldr      r4, [r2, #4]
0800109c:  04f00204    and      r4, r4, #2
080010a0:  022c        cmp      r4, #2
080010a2:  01d0        beq      #0x80010a8
080010a4:  0029        cmp      r1, #0
080010a6:  f7d1        bne      #0x8001098
080010a8:  5468        ldr      r4, [r2, #4]
080010aa:  04f00204    and      r4, r4, #2
080010ae:  022c        cmp      r4, #2
080010b0:  01d0        beq      #0x80010b6
080010b2:  0020        movs     r0, #0
080010b4:  02e0        b        #0x80010bc
080010b6:  0120        movs     r0, #1
080010b8:  00e0        b        #0x80010bc
080010ba:  0020        movs     r0, #0
080010bc:  10bd        pop      {r4, pc}
080010be:  0000        .short 0x0000

; ======== can_dispatch  called from 80001bc
080010c0:  2de9fc41    push.w   {r2, r3, r4, r5, r6, r7, r8, lr}
080010c4:  0026        movs     r6, #0
080010c6:  0020        movs     r0, #0
080010c8:  0090        str      r0, [sp]
080010ca:  0190        str      r0, [sp, #4]
080010cc:  6d4d        ldr      r5, [pc, #0x1b4]  ; =0x20000047 SRAM
080010ce:  0027        movs     r7, #0
080010d0:  0024        movs     r4, #0
080010d2:  a5f10b00    sub.w    r0, r5, #0xb
080010d6:  c07a        ldrb     r0, [r0, #0xb]
080010d8:  a038        subs     r0, #0xa0
080010da:  1728        cmp      r0, #0x17
080010dc:  7ed2        bhs      #0x80011dc
080010de:  dfe800f0    tbb      [pc, r0]  ; cases 80010fa 800111a 800111c 8001130 8001172 8001190 80011a4 8001270 8001270 8001270 8001270 8001270 8001270 8001270 8001270 8001270 80011b8 80011e2 80011f8 8001218 8001238 8001258 800125a
080010e2:  0c          .byte  (table)
080010e3:  1c          .byte  (table)
080010e4:  1d          .byte  (table)
080010e5:  27          .byte  (table)
080010e6:  48          .byte  (table)
080010e7:  57          .byte  (table)
080010e8:  61          .byte  (table)
080010e9:  c7          .byte  (table)
080010ea:  c7          .byte  (table)
080010eb:  c7          .byte  (table)
080010ec:  c7          .byte  (table)
080010ed:  c7          .byte  (table)
080010ee:  c7          .byte  (table)
080010ef:  c7          .byte  (table)
080010f0:  c7          .byte  (table)
080010f1:  c7          .byte  (table)
080010f2:  6b          .byte  (table)
080010f3:  80          .byte  (table)
080010f4:  8b          .byte  (table)
080010f5:  9b          .byte  (table)
080010f6:  ab          .byte  (table)
080010f7:  bb          .byte  (table)
080010f8:  bc          .byte  (table)
080010f9:  00          .byte  (table)
080010fa:  a020        movs     r0, #0xa0
080010fc:  8df80000    strb.w   r0, [sp]
08001100:  0320        movs     r0, #3
08001102:  8df80100    strb.w   r0, [sp, #1]
08001106:  0120        movs     r0, #1
08001108:  8df80200    strb.w   r0, [sp, #2]
0800110c:  8df80300    strb.w   r0, [sp, #3]
08001110:  8df80400    strb.w   r0, [sp, #4]
08001114:  0126        movs     r6, #1
08001116:  0527        movs     r7, #5
08001118:  abe0        b        #0x8001272
0800111a:  aae0        b        #0x8001272
0800111c:  a220        movs     r0, #0xa2
0800111e:  8df80000    strb.w   r0, [sp]
08001122:  5948        ldr      r0, [pc, #0x164]  ; =0x2000000c SRAM
08001124:  0068        ldr      r0, [r0]
08001126:  cdf80100    str.w    r0, [sp, #1]
0800112a:  0126        movs     r6, #1
0800112c:  0527        movs     r7, #5
0800112e:  a0e0        b        #0x8001272
08001130:  a320        movs     r0, #0xa3
08001132:  8df80000    strb.w   r0, [sp]
08001136:  5548        ldr      r0, [pc, #0x154]  ; =0x20000004 SRAM
08001138:  0078        ldrb     r0, [r0]
0800113a:  8df80100    strb.w   r0, [sp, #1]
0800113e:  5348        ldr      r0, [pc, #0x14c]  ; =0x20000004 SRAM
08001140:  0088        ldrh     r0, [r0]
08001142:  000a        lsrs     r0, r0, #8
08001144:  8df80200    strb.w   r0, [sp, #2]
08001148:  5048        ldr      r0, [pc, #0x140]  ; =0x20000004 SRAM
0800114a:  8078        ldrb     r0, [r0, #2]
0800114c:  8df80300    strb.w   r0, [sp, #3]
08001150:  4e48        ldr      r0, [pc, #0x138]  ; =0x20000004 SRAM
08001152:  4088        ldrh     r0, [r0, #2]
08001154:  000a        lsrs     r0, r0, #8
08001156:  8df80400    strb.w   r0, [sp, #4]
0800115a:  4c48        ldr      r0, [pc, #0x130]  ; =0x20000004 SRAM
0800115c:  0079        ldrb     r0, [r0, #4]
0800115e:  8df80500    strb.w   r0, [sp, #5]
08001162:  4a48        ldr      r0, [pc, #0x128]  ; =0x20000004 SRAM
08001164:  8088        ldrh     r0, [r0, #4]
08001166:  000a        lsrs     r0, r0, #8
08001168:  8df80600    strb.w   r0, [sp, #6]
0800116c:  0126        movs     r6, #1
0800116e:  0727        movs     r7, #7
08001170:  7fe0        b        #0x8001272
08001172:  a420        movs     r0, #0xa4
08001174:  8df80000    strb.w   r0, [sp]
08001178:  4548        ldr      r0, [pc, #0x114]  ; =0x20000014 SRAM
0800117a:  0078        ldrb     r0, [r0]
0800117c:  8df80100    strb.w   r0, [sp, #1]
08001180:  4348        ldr      r0, [pc, #0x10c]  ; =0x20000014 SRAM
08001182:  0088        ldrh     r0, [r0]
08001184:  000a        lsrs     r0, r0, #8
08001186:  8df80200    strb.w   r0, [sp, #2]
0800118a:  0126        movs     r6, #1
0800118c:  0327        movs     r7, #3
0800118e:  70e0        b        #0x8001272
08001190:  a520        movs     r0, #0xa5
08001192:  8df80000    strb.w   r0, [sp]
08001196:  3f48        ldr      r0, [pc, #0xfc]  ; =0x20000016 SRAM
08001198:  0078        ldrb     r0, [r0]
0800119a:  8df80100    strb.w   r0, [sp, #1]
0800119e:  0126        movs     r6, #1
080011a0:  0227        movs     r7, #2
080011a2:  66e0        b        #0x8001272
080011a4:  a620        movs     r0, #0xa6
080011a6:  8df80000    strb.w   r0, [sp]
080011aa:  fff713fa    bl       #0x80005d4  ; probe_read_PA3
080011ae:  8df80100    strb.w   r0, [sp, #1]
080011b2:  0126        movs     r6, #1
080011b4:  0227        movs     r7, #2
080011b6:  5ce0        b        #0x8001272
080011b8:  ac78        ldrb     r4, [r5, #2]
080011ba:  6878        ldrb     r0, [r5, #1]
080011bc:  00eb0420    add.w    r0, r0, r4, lsl #8
080011c0:  84b2        uxth     r4, r0
080011c2:  3348        ldr      r0, [pc, #0xcc]  ; =0x20000014 SRAM
080011c4:  0088        ldrh     r0, [r0]
080011c6:  a042        cmp      r0, r4
080011c8:  0ad0        beq      #0x80011e0
080011ca:  e878        ldrb     r0, [r5, #3]
080011cc:  2a79        ldrb     r2, [r5, #4]
080011ce:  40ea0221    orr.w    r1, r0, r2, lsl #8
080011d2:  2046        mov      r0, r4
080011d4:  00f070fd    bl       #0x8001cb8  ; pwm_set_freq_and_duty
080011d8:  2d48        ldr      r0, [pc, #0xb4]  ; =0x20000014 SRAM
080011da:  00e0        b        #0x80011de
080011dc:  48e0        b        #0x8001270
080011de:  0480        strh     r4, [r0]
080011e0:  47e0        b        #0x8001272
080011e2:  6c78        ldrb     r4, [r5, #1]
080011e4:  2b48        ldr      r0, [pc, #0xac]  ; =0x20000016 SRAM
080011e6:  0078        ldrb     r0, [r0]
080011e8:  8442        cmp      r4, r0
080011ea:  04d0        beq      #0x80011f6
080011ec:  2046        mov      r0, r4
080011ee:  00f083fd    bl       #0x8001cf8  ; b1_set_duty_percent
080011f2:  2849        ldr      r1, [pc, #0xa0]  ; =0x20000016 SRAM
080011f4:  0c70        strb     r4, [r1]
080011f6:  3ce0        b        #0x8001272
080011f8:  6c78        ldrb     r4, [r5, #1]
080011fa:  2748        ldr      r0, [pc, #0x9c]  ; =0x20000002 SRAM
080011fc:  0078        ldrb     r0, [r0]
080011fe:  a042        cmp      r0, r4
08001200:  09d0        beq      #0x8001216
08001202:  1cb1        cbz      r4, #0x800120c
08001204:  0120        movs     r0, #1
08001206:  00f0cbfa    bl       #0x80017a0  ; heater_gate_PA10_set
0800120a:  02e0        b        #0x8001212
0800120c:  0020        movs     r0, #0
0800120e:  00f0c7fa    bl       #0x80017a0  ; heater_gate_PA10_set
08001212:  2149        ldr      r1, [pc, #0x84]  ; =0x20000002 SRAM
08001214:  0c70        strb     r4, [r1]
08001216:  2ce0        b        #0x8001272
08001218:  6c78        ldrb     r4, [r5, #1]
0800121a:  34b1        cbz      r4, #0x800122a
0800121c:  0120        movs     r0, #1
0800121e:  00f0d9fa    bl       #0x80017d4  ; fan_p0_PA5_set
08001222:  0120        movs     r0, #1
08001224:  1d49        ldr      r1, [pc, #0x74]  ; =0x20000000 SRAM
08001226:  0870        strb     r0, [r1]
08001228:  05e0        b        #0x8001236
0800122a:  0020        movs     r0, #0
0800122c:  00f0d2fa    bl       #0x80017d4  ; fan_p0_PA5_set
08001230:  0020        movs     r0, #0
08001232:  1a49        ldr      r1, [pc, #0x68]  ; =0x20000000 SRAM
08001234:  0870        strb     r0, [r1]
08001236:  1ce0        b        #0x8001272
08001238:  6c78        ldrb     r4, [r5, #1]
0800123a:  34b1        cbz      r4, #0x800124a
0800123c:  0120        movs     r0, #1
0800123e:  01f0f5f8    bl       #0x800242c
08001242:  0120        movs     r0, #1
08001244:  1649        ldr      r1, [pc, #0x58]  ; =0x20000001 SRAM
08001246:  0870        strb     r0, [r1]
08001248:  05e0        b        #0x8001256
0800124a:  0020        movs     r0, #0
0800124c:  01f0eef8    bl       #0x800242c
08001250:  0020        movs     r0, #0
08001252:  1349        ldr      r1, [pc, #0x4c]  ; =0x20000001 SRAM
08001254:  0870        strb     r0, [r1]
08001256:  0ce0        b        #0x8001272
08001258:  0be0        b        #0x8001272
0800125a:  6878        ldrb     r0, [r5, #1]
0800125c:  1149        ldr      r1, [pc, #0x44]  ; =0x20000018 SRAM
0800125e:  0880        strh     r0, [r1]
08001260:  a878        ldrb     r0, [r5, #2]
08001262:  0988        ldrh     r1, [r1]
08001264:  41ea0020    orr.w    r0, r1, r0, lsl #8
08001268:  00b2        sxth     r0, r0
0800126a:  0e49        ldr      r1, [pc, #0x38]  ; =0x20000018 SRAM
0800126c:  0880        strh     r0, [r1]
0800126e:  00e0        b        #0x8001272
08001270:  00bf        nop      
08001272:  00bf        nop      
08001274:  1eb1        cbz      r6, #0x800127e
08001276:  3946        mov      r1, r7
08001278:  6846        mov      r0, sp
0800127a:  fff731fe    bl       #0x8000ee0  ; can_send_payload
0800127e:  0020        movs     r0, #0
08001280:  bde8fc81    pop.w    {r2, r3, r4, r5, r6, r7, r8, pc}
08001284:  20000047    .word  0x20000047  SRAM
08001288:  2000000c    .word  0x2000000c  SRAM
0800128c:  20000004    .word  0x20000004  SRAM
08001290:  20000014    .word  0x20000014  SRAM
08001294:  20000016    .word  0x20000016  SRAM
08001298:  20000002    .word  0x20000002  SRAM
0800129c:  20000000    .word  0x20000000  SRAM
080012a0:  20000001    .word  0x20000001  SRAM
080012a4:  20000018    .word  0x20000018  SRAM

; ======== sub_080012a8  called from 80003b4
080012a8:  0349        ldr      r1, [pc, #0xc]  ; =0x20000028 SRAM
080012aa:  0860        str      r0, [r1]
080012ac:  00bf        nop      
080012ae:  0249        ldr      r1, [pc, #8]  ; =0x20000028 SRAM
080012b0:  0968        ldr      r1, [r1]
080012b2:  0029        cmp      r1, #0
080012b4:  fbd1        bne      #0x80012ae
080012b6:  7047        bx       lr
080012b8:  20000028    .word  0x20000028  SRAM

; ======== sub_080012bc  called from 8000236
080012bc:  0448        ldr      r0, [pc, #0x10]  ; =0x20000028 SRAM
080012be:  0068        ldr      r0, [r0]
080012c0:  20b1        cbz      r0, #0x80012cc
080012c2:  0348        ldr      r0, [pc, #0xc]  ; =0x20000028 SRAM
080012c4:  0068        ldr      r0, [r0]
080012c6:  401e        subs     r0, r0, #1
080012c8:  0149        ldr      r1, [pc, #4]  ; =0x20000028 SRAM
080012ca:  0860        str      r0, [r1]
080012cc:  7047        bx       lr
080012ce:  0000        .short 0x0000
080012d0:  20000028    .word  0x20000028  SRAM

; ======== can_btr_from_baud  called from 80008fc
080012d4:  2de9f05f    push.w   {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
080012d8:  0746        mov      r7, r0
080012da:  0024        movs     r4, #0
080012dc:  a246        mov      sl, r4
080012de:  0220        movs     r0, #2
080012e0:  00f074fb    bl       #0x80019cc  ; rcu_clock_freq_get
080012e4:  b0fbf7f6    udiv     r6, r0, r7
080012e8:  1820        movs     r0, #0x18
080012ea:  b6fbf0f5    udiv     r5, r6, r0
080012ee:  4fea960b    lsr.w    fp, r6, #2
080012f2:  0fe0        b        #0x8001314
080012f4:  6d1c        adds     r5, r5, #1
080012f6:  1624        movs     r4, #0x16
080012f8:  09e0        b        #0x800130e
080012fa:  e01c        adds     r0, r4, #3
080012fc:  691c        adds     r1, r5, #1
080012fe:  00fb01f9    mul      sb, r0, r1
08001302:  b145        cmp      sb, r6
08001304:  02d1        bne      #0x800130c
08001306:  4ff0010a    mov.w    sl, #1
0800130a:  02e0        b        #0x8001312
0800130c:  641e        subs     r4, r4, #1
0800130e:  002c        cmp      r4, #0
08001310:  f3d1        bne      #0x80012fa
08001312:  00bf        nop      
08001314:  baf1000f    cmp.w    sl, #0
08001318:  01d1        bne      #0x800131e
0800131a:  5d45        cmp      r5, fp
0800131c:  ead3        blo      #0x80012f4
0800131e:  baf1000f    cmp.w    sl, #0
08001322:  14d0        beq      #0x800134e
08001324:  0d48        ldr      r0, [pc, #0x34]  ; =0x800254c flash
08001326:  00ebc400    add.w    r0, r0, r4, lsl #3
0800132a:  8088        ldrh     r0, [r0, #4]
0800132c:  4ff4e001    mov.w    r1, #0x700000
08001330:  01ea0050    and.w    r0, r1, r0, lsl #20
08001334:  0949        ldr      r1, [pc, #0x24]  ; =0x800254c flash
08001336:  31f83410    ldrh.w   r1, [r1, r4, lsl #3]
0800133a:  4ff47022    mov.w    r2, #0xf0000
0800133e:  02ea0141    and.w    r1, r2, r1, lsl #16
08001342:  0843        orrs     r0, r1
08001344:  c5f30901    ubfx     r1, r5, #0, #0xa
08001348:  40ea0108    orr.w    r8, r0, r1
0800134c:  02e0        b        #0x8001354
0800134e:  00bf        nop      
08001350:  00bf        nop      
08001352:  fee7        b        #0x8001352
08001354:  4046        mov      r0, r8
08001356:  bde8f09f    pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0800135a:  0000        .short 0x0000
0800135c:  0800254c    .word  0x0800254c  flash

; ======== periodic_temp_and_A1  called from 80018dc
08001360:  00b5        push     {lr}
08001362:  2ded028b    vpush    {d8}
08001366:  83b0        sub      sp, #0xc
08001368:  0020        movs     r0, #0
0800136a:  0190        str      r0, [sp, #4]
0800136c:  0290        str      r0, [sp, #8]
0800136e:  9fed3f0a    vldr     s0, [pc, #0xfc]
08001372:  b0ee408a    vmov.f32 s16, s0
08001376:  00f01ffc    bl       #0x8001bb8  ; adc_read_temperature_C
0800137a:  b0ee408a    vmov.f32 s16, s0
0800137e:  b7ee000a    vmov.f32 s0, #1.000000e+00
08001382:  38ee000a    vadd.f32 s0, s16, s0
08001386:  3a48        ldr      r0, [pc, #0xe8]  ; =0x2000000c SRAM
08001388:  80ed000a    vstr     s0, [r0]
0800138c:  00f02efa    bl       #0x80017ec  ; overtemp_cut
08001390:  00f054fd    bl       #0x8001e3c  ; millis
08001394:  3749        ldr      r1, [pc, #0xdc]  ; =0x2000001c SRAM
08001396:  0968        ldr      r1, [r1]
08001398:  8842        cmp      r0, r1
0800139a:  62d3        blo      #0x8001462
0800139c:  a120        movs     r0, #0xa1
0800139e:  8df80400    strb.w   r0, [sp, #4]
080013a2:  3548        ldr      r0, [pc, #0xd4]  ; =0x20000000 SRAM
080013a4:  0178        ldrb     r1, [r0]
080013a6:  9df80500    ldrb.w   r0, [sp, #5]
080013aa:  61f30000    bfi      r0, r1, #0, #1
080013ae:  8df80500    strb.w   r0, [sp, #5]
080013b2:  3248        ldr      r0, [pc, #0xc8]  ; =0x20000001 SRAM
080013b4:  0178        ldrb     r1, [r0]
080013b6:  9df80500    ldrb.w   r0, [sp, #5]
080013ba:  61f34100    bfi      r0, r1, #1, #1
080013be:  8df80500    strb.w   r0, [sp, #5]
080013c2:  2f48        ldr      r0, [pc, #0xbc]  ; =0x20000002 SRAM
080013c4:  0078        ldrb     r0, [r0]
080013c6:  08b1        cbz      r0, #0x80013cc
080013c8:  0120        movs     r0, #1
080013ca:  00e0        b        #0x80013ce
080013cc:  0020        movs     r0, #0
080013ce:  9df80510    ldrb.w   r1, [sp, #5]
080013d2:  60f38201    bfi      r1, r0, #2, #1
080013d6:  8df80510    strb.w   r1, [sp, #5]
080013da:  2a48        ldr      r0, [pc, #0xa8]  ; =0x20000010 SRAM
080013dc:  90ed000a    vldr     s0, [r0]
080013e0:  b5eec00a    vcmpe.f32 s0, #0
080013e4:  f1ee10fa    vmrs     apsr_nzcv, fpscr
080013e8:  01d0        beq      #0x80013ee
080013ea:  0120        movs     r0, #1
080013ec:  00e0        b        #0x80013f0
080013ee:  0020        movs     r0, #0
080013f0:  9df80510    ldrb.w   r1, [sp, #5]
080013f4:  60f34511    bfi      r1, r0, #5, #1
080013f8:  8df80510    strb.w   r1, [sp, #5]
080013fc:  2248        ldr      r0, [pc, #0x88]  ; =0x20000016 SRAM
080013fe:  0078        ldrb     r0, [r0]
08001400:  0028        cmp      r0, #0
08001402:  05dd        ble      #0x8001410
08001404:  1e48        ldr      r0, [pc, #0x78]  ; =0x20000002 SRAM
08001406:  0078        ldrb     r0, [r0]
08001408:  0028        cmp      r0, #0
0800140a:  01dd        ble      #0x8001410
0800140c:  0120        movs     r0, #1
0800140e:  00e0        b        #0x8001412
08001410:  0020        movs     r0, #0
08001412:  9df80510    ldrb.w   r1, [sp, #5]
08001416:  60f3c301    bfi      r1, r0, #3, #1
0800141a:  8df80510    strb.w   r1, [sp, #5]
0800141e:  fff7d9f8    bl       #0x80005d4  ; probe_read_PA3
08001422:  9df80510    ldrb.w   r1, [sp, #5]
08001426:  60f30411    bfi      r1, r0, #4, #1
0800142a:  8df80510    strb.w   r1, [sp, #5]
0800142e:  00f0abf9    bl       #0x8001788  ; read_PA2_inverted
08001432:  9df80510    ldrb.w   r1, [sp, #5]
08001436:  60f38611    bfi      r1, r0, #6, #1
0800143a:  8df80510    strb.w   r1, [sp, #5]
0800143e:  1248        ldr      r0, [pc, #0x48]  ; =0x20000016 SRAM
08001440:  0078        ldrb     r0, [r0]
08001442:  8df80600    strb.w   r0, [sp, #6]
08001446:  0a48        ldr      r0, [pc, #0x28]  ; =0x2000000c SRAM
08001448:  90ed000a    vldr     s0, [r0]
0800144c:  8ded020a    vstr     s0, [sp, #8]
08001450:  0821        movs     r1, #8
08001452:  01a8        add      r0, sp, #4
08001454:  fff744fd    bl       #0x8000ee0  ; can_send_payload
08001458:  00f0f0fc    bl       #0x8001e3c  ; millis
0800145c:  1430        adds     r0, #0x14
0800145e:  0549        ldr      r1, [pc, #0x14]  ; =0x2000001c SRAM
08001460:  0860        str      r0, [r1]
08001462:  03b0        add      sp, #0xc
08001464:  bdec028b    vpop     {d8}
08001468:  00bd        pop      {pc}
0800146a:  0000        .short 0x0000
0800146c:  00000000    .word  0x00000000  
08001470:  2000000c    .word  0x2000000c  SRAM
08001474:  2000001c    .word  0x2000001c  SRAM
08001478:  20000000    .word  0x20000000  SRAM
0800147c:  20000001    .word  0x20000001  SRAM
08001480:  20000002    .word  0x20000002  SRAM
08001484:  20000010    .word  0x20000010  SRAM
08001488:  20000016    .word  0x20000016  SRAM

; ======== sub_0800148c  called from 80005c2
0800148c:  10b5        push     {r4, lr}
0800148e:  2c4b        ldr      r3, [pc, #0xb0]  ; =0x40010400 EXTI
08001490:  1b68        ldr      r3, [r3]
08001492:  8343        bics     r3, r0
08001494:  2a4c        ldr      r4, [pc, #0xa8]  ; =0x40010400 EXTI
08001496:  2360        str      r3, [r4]
08001498:  231d        adds     r3, r4, #4
0800149a:  1b68        ldr      r3, [r3]
0800149c:  8343        bics     r3, r0
0800149e:  241d        adds     r4, r4, #4
080014a0:  2360        str      r3, [r4]
080014a2:  231d        adds     r3, r4, #4
080014a4:  1b68        ldr      r3, [r3]
080014a6:  8343        bics     r3, r0
080014a8:  241d        adds     r4, r4, #4
080014aa:  2360        str      r3, [r4]
080014ac:  231d        adds     r3, r4, #4
080014ae:  1b68        ldr      r3, [r3]
080014b0:  8343        bics     r3, r0
080014b2:  241d        adds     r4, r4, #4
080014b4:  2360        str      r3, [r4]
080014b6:  11b1        cbz      r1, #0x80014be
080014b8:  0129        cmp      r1, #1
080014ba:  0ed1        bne      #0x80014da
080014bc:  05e0        b        #0x80014ca
080014be:  204b        ldr      r3, [pc, #0x80]  ; =0x40010400 EXTI
080014c0:  1b68        ldr      r3, [r3]
080014c2:  0343        orrs     r3, r0
080014c4:  1e4c        ldr      r4, [pc, #0x78]  ; =0x40010400 EXTI
080014c6:  2360        str      r3, [r4]
080014c8:  08e0        b        #0x80014dc
080014ca:  1d4b        ldr      r3, [pc, #0x74]  ; =0x40010400 EXTI
080014cc:  1b1d        adds     r3, r3, #4
080014ce:  1b68        ldr      r3, [r3]
080014d0:  0343        orrs     r3, r0
080014d2:  1b4c        ldr      r4, [pc, #0x6c]  ; =0x40010400 EXTI
080014d4:  241d        adds     r4, r4, #4
080014d6:  2360        str      r3, [r4]
080014d8:  00e0        b        #0x80014dc
080014da:  00bf        nop      
080014dc:  00bf        nop      
080014de:  22b1        cbz      r2, #0x80014ea
080014e0:  012a        cmp      r2, #1
080014e2:  0fd0        beq      #0x8001504
080014e4:  022a        cmp      r2, #2
080014e6:  27d1        bne      #0x8001538
080014e8:  19e0        b        #0x800151e
080014ea:  154b        ldr      r3, [pc, #0x54]  ; =0x40010400 EXTI
080014ec:  0833        adds     r3, #8
080014ee:  1b68        ldr      r3, [r3]
080014f0:  0343        orrs     r3, r0
080014f2:  134c        ldr      r4, [pc, #0x4c]  ; =0x40010400 EXTI
080014f4:  0834        adds     r4, #8
080014f6:  2360        str      r3, [r4]
080014f8:  231d        adds     r3, r4, #4
080014fa:  1b68        ldr      r3, [r3]
080014fc:  8343        bics     r3, r0
080014fe:  241d        adds     r4, r4, #4
08001500:  2360        str      r3, [r4]
08001502:  1ae0        b        #0x800153a
08001504:  0e4b        ldr      r3, [pc, #0x38]  ; =0x40010400 EXTI
08001506:  0833        adds     r3, #8
08001508:  1b68        ldr      r3, [r3]
0800150a:  8343        bics     r3, r0
0800150c:  0c4c        ldr      r4, [pc, #0x30]  ; =0x40010400 EXTI
0800150e:  0834        adds     r4, #8
08001510:  2360        str      r3, [r4]
08001512:  231d        adds     r3, r4, #4
08001514:  1b68        ldr      r3, [r3]
08001516:  0343        orrs     r3, r0
08001518:  241d        adds     r4, r4, #4
0800151a:  2360        str      r3, [r4]
0800151c:  0de0        b        #0x800153a
0800151e:  084b        ldr      r3, [pc, #0x20]  ; =0x40010400 EXTI
08001520:  0833        adds     r3, #8
08001522:  1b68        ldr      r3, [r3]
08001524:  0343        orrs     r3, r0
08001526:  064c        ldr      r4, [pc, #0x18]  ; =0x40010400 EXTI
08001528:  0834        adds     r4, #8
0800152a:  2360        str      r3, [r4]
0800152c:  231d        adds     r3, r4, #4
0800152e:  1b68        ldr      r3, [r3]
08001530:  0343        orrs     r3, r0
08001532:  241d        adds     r4, r4, #4
08001534:  2360        str      r3, [r4]
08001536:  00e0        b        #0x800153a
08001538:  00bf        nop      
0800153a:  00bf        nop      
0800153c:  10bd        pop      {r4, pc}
0800153e:  0000        .short 0x0000
08001540:  40010400    .word  0x40010400  EXTI

; ======== sub_08001544  called from 80001f8,80005c8
08001544:  0149        ldr      r1, [pc, #4]  ; =0x40010414 EXTI+0x14
08001546:  0860        str      r0, [r1]
08001548:  7047        bx       lr
0800154a:  0000        .short 0x0000
0800154c:  40010414    .word  0x40010414  EXTI+0x14

; ======== sub_08001550  called from 80001da
08001550:  0146        mov      r1, r0
08001552:  0748        ldr      r0, [pc, #0x1c]  ; =0x40010414 EXTI+0x14
08001554:  0068        ldr      r0, [r0]
08001556:  00ea0102    and.w    r2, r0, r1
0800155a:  0548        ldr      r0, [pc, #0x14]  ; =0x40010414 EXTI+0x14
0800155c:  1438        subs     r0, #0x14
0800155e:  0068        ldr      r0, [r0]
08001560:  00ea0103    and.w    r3, r0, r1
08001564:  12b1        cbz      r2, #0x800156c
08001566:  0bb1        cbz      r3, #0x800156c
08001568:  0120        movs     r0, #1
0800156a:  7047        bx       lr
0800156c:  0020        movs     r0, #0
0800156e:  fce7        b        #0x800156a
08001570:  40010414    .word  0x40010414  EXTI+0x14

; ======== fan_gpio_init_PA4_PA5  called from 800056c
08001574:  10b5        push     {r4, lr}
08001576:  40f20260    movw     r0, #0x602
0800157a:  00f0e7fa    bl       #0x8001b4c
0800157e:  1023        movs     r3, #0x10
08001580:  0222        movs     r2, #2
08001582:  1946        mov      r1, r3
08001584:  0448        ldr      r0, [pc, #0x10]  ; =0x40010800 GPIOA
08001586:  00f099f8    bl       #0x80016bc  ; gpio_init
0800158a:  2023        movs     r3, #0x20
0800158c:  0222        movs     r2, #2
0800158e:  1021        movs     r1, #0x10
08001590:  0148        ldr      r0, [pc, #4]  ; =0x40010800 GPIOA
08001592:  00f093f8    bl       #0x80016bc  ; gpio_init
08001596:  10bd        pop      {r4, pc}
08001598:  40010800    .word  0x40010800  GPIOA

; ======== iwdg_configure  called from 800187e
0800159c:  30b5        push     {r4, r5, lr}
0800159e:  0246        mov      r2, r0
080015a0:  0b46        mov      r3, r1
080015a2:  164c        ldr      r4, [pc, #0x58]  ; =0xfffff 
080015a4:  0021        movs     r1, #0
080015a6:  45f25550    movw     r0, #0x5555
080015aa:  154d        ldr      r5, [pc, #0x54]  ; =0x40003000 IWDG
080015ac:  2860        str      r0, [r5]
080015ae:  00bf        nop      
080015b0:  1348        ldr      r0, [pc, #0x4c]  ; =0x40003000 IWDG
080015b2:  c068        ldr      r0, [r0, #0xc]
080015b4:  00f00101    and      r1, r0, #1
080015b8:  601e        subs     r0, r4, #1
080015ba:  041e        subs     r4, r0, #0
080015bc:  01d0        beq      #0x80015c2
080015be:  0029        cmp      r1, #0
080015c0:  f6d1        bne      #0x80015b0
080015c2:  09b1        cbz      r1, #0x80015c8
080015c4:  0020        movs     r0, #0
080015c6:  30bd        pop      {r4, r5, pc}
080015c8:  0d48        ldr      r0, [pc, #0x34]  ; =0x40003000 IWDG
080015ca:  4360        str      r3, [r0, #4]
080015cc:  0b4c        ldr      r4, [pc, #0x2c]  ; =0xfffff 
080015ce:  00bf        nop      
080015d0:  0b48        ldr      r0, [pc, #0x2c]  ; =0x40003000 IWDG
080015d2:  c068        ldr      r0, [r0, #0xc]
080015d4:  00f00201    and      r1, r0, #2
080015d8:  601e        subs     r0, r4, #1
080015da:  041e        subs     r4, r0, #0
080015dc:  01d0        beq      #0x80015e2
080015de:  0029        cmp      r1, #0
080015e0:  f6d1        bne      #0x80015d0
080015e2:  09b1        cbz      r1, #0x80015e8
080015e4:  0020        movs     r0, #0
080015e6:  eee7        b        #0x80015c6
080015e8:  c2f30b00    ubfx     r0, r2, #0, #0xc
080015ec:  044d        ldr      r5, [pc, #0x10]  ; =0x40003000 IWDG
080015ee:  a860        str      r0, [r5, #8]
080015f0:  4af6aa20    movw     r0, #0xaaaa
080015f4:  2860        str      r0, [r5]
080015f6:  0120        movs     r0, #1
080015f8:  e5e7        b        #0x80015c6
080015fa:  0000        .short 0x0000
080015fc:  000fffff    .word  0x000fffff  
08001600:  40003000    .word  0x40003000  IWDG

; ======== sub_08001604  called from 80018d8
08001604:  4af6aa20    movw     r0, #0xaaaa
08001608:  0149        ldr      r1, [pc, #4]  ; =0x40003000 IWDG
0800160a:  0860        str      r0, [r1]
0800160c:  7047        bx       lr
0800160e:  0000        .short 0x0000
08001610:  40003000    .word  0x40003000  IWDG

; ======== sub_08001614  called from 8001886
08001614:  4cf6cc40    movw     r0, #0xcccc
08001618:  0149        ldr      r1, [pc, #4]  ; =0x40003000 IWDG
0800161a:  0860        str      r0, [r1]
0800161c:  7047        bx       lr
0800161e:  0000        .short 0x0000
08001620:  40003000    .word  0x40003000  IWDG

; ======== sub_08001624  called from 80005b8
08001624:  10b5        push     {r4, lr}
08001626:  0022        movs     r2, #0
08001628:  8b07        lsls     r3, r1, #0x1e
0800162a:  1c0f        lsrs     r4, r3, #0x1c
0800162c:  0f23        movs     r3, #0xf
0800162e:  03fa04f2    lsl.w    r2, r3, r4
08001632:  0429        cmp      r1, #4
08001634:  0eda        bge      #0x8001654
08001636:  204b        ldr      r3, [pc, #0x80]  ; =0x40010000 AFIO
08001638:  9b68        ldr      r3, [r3, #8]
0800163a:  9343        bics     r3, r2
0800163c:  1e4c        ldr      r4, [pc, #0x78]  ; =0x40010000 AFIO
0800163e:  a360        str      r3, [r4, #8]
08001640:  2346        mov      r3, r4
08001642:  9b68        ldr      r3, [r3, #8]
08001644:  8c07        lsls     r4, r1, #0x1e
08001646:  240f        lsrs     r4, r4, #0x1c
08001648:  00fa04f4    lsl.w    r4, r0, r4
0800164c:  2343        orrs     r3, r4
0800164e:  1a4c        ldr      r4, [pc, #0x68]  ; =0x40010000 AFIO
08001650:  a360        str      r3, [r4, #8]
08001652:  2fe0        b        #0x80016b4
08001654:  0829        cmp      r1, #8
08001656:  0eda        bge      #0x8001676
08001658:  174b        ldr      r3, [pc, #0x5c]  ; =0x40010000 AFIO
0800165a:  db68        ldr      r3, [r3, #0xc]
0800165c:  9343        bics     r3, r2
0800165e:  164c        ldr      r4, [pc, #0x58]  ; =0x40010000 AFIO
08001660:  e360        str      r3, [r4, #0xc]
08001662:  2346        mov      r3, r4
08001664:  db68        ldr      r3, [r3, #0xc]
08001666:  8c07        lsls     r4, r1, #0x1e
08001668:  240f        lsrs     r4, r4, #0x1c
0800166a:  00fa04f4    lsl.w    r4, r0, r4
0800166e:  2343        orrs     r3, r4
08001670:  114c        ldr      r4, [pc, #0x44]  ; =0x40010000 AFIO
08001672:  e360        str      r3, [r4, #0xc]
08001674:  1ee0        b        #0x80016b4
08001676:  0c29        cmp      r1, #0xc
08001678:  0eda        bge      #0x8001698
0800167a:  0f4b        ldr      r3, [pc, #0x3c]  ; =0x40010000 AFIO
0800167c:  1b69        ldr      r3, [r3, #0x10]
0800167e:  9343        bics     r3, r2
08001680:  0d4c        ldr      r4, [pc, #0x34]  ; =0x40010000 AFIO
08001682:  2361        str      r3, [r4, #0x10]
08001684:  2346        mov      r3, r4
08001686:  1b69        ldr      r3, [r3, #0x10]
08001688:  8c07        lsls     r4, r1, #0x1e
0800168a:  240f        lsrs     r4, r4, #0x1c
0800168c:  00fa04f4    lsl.w    r4, r0, r4
08001690:  2343        orrs     r3, r4
08001692:  094c        ldr      r4, [pc, #0x24]  ; =0x40010000 AFIO
08001694:  2361        str      r3, [r4, #0x10]
08001696:  0de0        b        #0x80016b4
08001698:  074b        ldr      r3, [pc, #0x1c]  ; =0x40010000 AFIO
0800169a:  5b69        ldr      r3, [r3, #0x14]
0800169c:  9343        bics     r3, r2
0800169e:  064c        ldr      r4, [pc, #0x18]  ; =0x40010000 AFIO
080016a0:  6361        str      r3, [r4, #0x14]
080016a2:  2346        mov      r3, r4
080016a4:  5b69        ldr      r3, [r3, #0x14]
080016a6:  8c07        lsls     r4, r1, #0x1e
080016a8:  240f        lsrs     r4, r4, #0x1c
080016aa:  00fa04f4    lsl.w    r4, r0, r4
080016ae:  2343        orrs     r3, r4
080016b0:  014c        ldr      r4, [pc, #4]  ; =0x40010000 AFIO
080016b2:  6361        str      r3, [r4, #0x14]
080016b4:  10bd        pop      {r4, pc}
080016b6:  0000        .short 0x0000
080016b8:  40010000    .word  0x40010000  AFIO

; ======== gpio_init  called from 8002154,800183e,8000372,8001586,8001592,80017c8,800059a,80005a6
080016bc:  f0b5        push     {r4, r5, r6, r7, lr}
080016be:  0446        mov      r4, r0
080016c0:  1646        mov      r6, r2
080016c2:  0025        movs     r5, #0
080016c4:  0022        movs     r2, #0
080016c6:  01f00f05    and      r5, r1, #0xf
080016ca:  01f01007    and      r7, r1, #0x10
080016ce:  47b1        cbz      r7, #0x80016e2
080016d0:  042e        cmp      r6, #4
080016d2:  05d1        bne      #0x80016e0
080016d4:  45f00305    orr      r5, r5, #3
080016d8:  e76b        ldr      r7, [r4, #0x3c]
080016da:  1f43        orrs     r7, r3
080016dc:  e763        str      r7, [r4, #0x3c]
080016de:  00e0        b        #0x80016e2
080016e0:  3543        orrs     r5, r6
080016e2:  0020        movs     r0, #0
080016e4:  1ee0        b        #0x8001724
080016e6:  0127        movs     r7, #1
080016e8:  8740        lsls     r7, r0
080016ea:  1f40        ands     r7, r3
080016ec:  c7b1        cbz      r7, #0x8001720
080016ee:  2268        ldr      r2, [r4]
080016f0:  4fea800c    lsl.w    ip, r0, #2
080016f4:  0f27        movs     r7, #0xf
080016f6:  07fa0cf7    lsl.w    r7, r7, ip
080016fa:  ba43        bics     r2, r7
080016fc:  8700        lsls     r7, r0, #2
080016fe:  05fa07f7    lsl.w    r7, r5, r7
08001702:  3a43        orrs     r2, r7
08001704:  2829        cmp      r1, #0x28
08001706:  04d1        bne      #0x8001712
08001708:  0127        movs     r7, #1
0800170a:  8740        lsls     r7, r0
0800170c:  1f40        ands     r7, r3
0800170e:  6761        str      r7, [r4, #0x14]
08001710:  05e0        b        #0x800171e
08001712:  4829        cmp      r1, #0x48
08001714:  03d1        bne      #0x800171e
08001716:  0127        movs     r7, #1
08001718:  8740        lsls     r7, r0
0800171a:  1f40        ands     r7, r3
0800171c:  2761        str      r7, [r4, #0x10]
0800171e:  2260        str      r2, [r4]
08001720:  471c        adds     r7, r0, #1
08001722:  b8b2        uxth     r0, r7
08001724:  0828        cmp      r0, #8
08001726:  ded3        blo      #0x80016e6
08001728:  0820        movs     r0, #8
0800172a:  22e0        b        #0x8001772
0800172c:  0127        movs     r7, #1
0800172e:  8740        lsls     r7, r0
08001730:  1f40        ands     r7, r3
08001732:  e7b1        cbz      r7, #0x800176e
08001734:  6268        ldr      r2, [r4, #4]
08001736:  a0f10807    sub.w    r7, r0, #8
0800173a:  4fea870c    lsl.w    ip, r7, #2
0800173e:  0f27        movs     r7, #0xf
08001740:  07fa0cf7    lsl.w    r7, r7, ip
08001744:  ba43        bics     r2, r7
08001746:  a0f10807    sub.w    r7, r0, #8
0800174a:  bf00        lsls     r7, r7, #2
0800174c:  05fa07f7    lsl.w    r7, r5, r7
08001750:  3a43        orrs     r2, r7
08001752:  2829        cmp      r1, #0x28
08001754:  04d1        bne      #0x8001760
08001756:  0127        movs     r7, #1
08001758:  8740        lsls     r7, r0
0800175a:  1f40        ands     r7, r3
0800175c:  6761        str      r7, [r4, #0x14]
0800175e:  05e0        b        #0x800176c
08001760:  4829        cmp      r1, #0x48
08001762:  03d1        bne      #0x800176c
08001764:  0127        movs     r7, #1
08001766:  8740        lsls     r7, r0
08001768:  1f40        ands     r7, r3
0800176a:  2761        str      r7, [r4, #0x10]
0800176c:  6260        str      r2, [r4, #4]
0800176e:  471c        adds     r7, r0, #1
08001770:  b8b2        uxth     r0, r7
08001772:  1028        cmp      r0, #0x10
08001774:  dad3        blo      #0x800172c
08001776:  f0bd        pop      {r4, r5, r6, r7, pc}

; ======== sub_08001778  called from 80005da,800178e
08001778:  0246        mov      r2, r0
0800177a:  9068        ldr      r0, [r2, #8]
0800177c:  0840        ands     r0, r1
0800177e:  08b1        cbz      r0, #0x8001784
08001780:  0120        movs     r0, #1
08001782:  7047        bx       lr
08001784:  0020        movs     r0, #0
08001786:  fce7        b        #0x8001782

; ======== read_PA2_inverted  called from 800142e
08001788:  10b5        push     {r4, lr}
0800178a:  0421        movs     r1, #4
0800178c:  0348        ldr      r0, [pc, #0xc]  ; =0x40010800 GPIOA
0800178e:  fff7f3ff    bl       #0x8001778
08001792:  08b9        cbnz     r0, #0x8001798
08001794:  0120        movs     r0, #1
08001796:  10bd        pop      {r4, pc}
08001798:  0020        movs     r0, #0
0800179a:  fce7        b        #0x8001796
0800179c:  40010800    .word  0x40010800  GPIOA

; ======== heater_gate_PA10_set  called from 8001206,800120e,80018a0,800181c
080017a0:  20b1        cbz      r0, #0x80017ac
080017a2:  4ff48061    mov.w    r1, #0x400
080017a6:  044a        ldr      r2, [pc, #0x10]  ; =0x40010810 GPIOA+0x10
080017a8:  1160        str      r1, [r2]
080017aa:  04e0        b        #0x80017b6
080017ac:  4ff48061    mov.w    r1, #0x400
080017b0:  014a        ldr      r2, [pc, #4]  ; =0x40010810 GPIOA+0x10
080017b2:  121d        adds     r2, r2, #4
080017b4:  1160        str      r1, [r2]
080017b6:  7047        bx       lr
080017b8:  40010810    .word  0x40010810  GPIOA+0x10

; ======== heater_gate_gpio_init  called from 8000568
080017bc:  10b5        push     {r4, lr}
080017be:  4ff48063    mov.w    r3, #0x400
080017c2:  0222        movs     r2, #2
080017c4:  1021        movs     r1, #0x10
080017c6:  0248        ldr      r0, [pc, #8]  ; =0x40010800 GPIOA
080017c8:  fff778ff    bl       #0x80016bc  ; gpio_init
080017cc:  10bd        pop      {r4, pc}
080017ce:  0000        .short 0x0000
080017d0:  40010800    .word  0x40010800  GPIOA

; ======== fan_p0_PA5_set  called from 800121e,800122c
080017d4:  18b1        cbz      r0, #0x80017de
080017d6:  2021        movs     r1, #0x20
080017d8:  034a        ldr      r2, [pc, #0xc]  ; =0x40010810 GPIOA+0x10
080017da:  1160        str      r1, [r2]
080017dc:  03e0        b        #0x80017e6
080017de:  2021        movs     r1, #0x20
080017e0:  014a        ldr      r2, [pc, #4]  ; =0x40010810 GPIOA+0x10
080017e2:  121d        adds     r2, r2, #4
080017e4:  1160        str      r1, [r2]
080017e6:  7047        bx       lr
080017e8:  40010810    .word  0x40010810  GPIOA+0x10

; ======== overtemp_cut  called from 800138c
080017ec:  10b5        push     {r4, lr}
080017ee:  0d48        ldr      r0, [pc, #0x34]  ; =0x20000018 SRAM
080017f0:  b0f90000    ldrsh.w  r0, [r0]
080017f4:  0028        cmp      r0, #0
080017f6:  00dc        bgt      #0x80017fa
080017f8:  10bd        pop      {r4, pc}
080017fa:  0b48        ldr      r0, [pc, #0x2c]  ; =0x2000000c SRAM
080017fc:  d0ed000a    vldr     s1, [r0]
08001800:  0848        ldr      r0, [pc, #0x20]  ; =0x20000018 SRAM
08001802:  b0f90000    ldrsh.w  r0, [r0]
08001806:  0a30        adds     r0, #0xa
08001808:  00ee100a    vmov     s0, r0
0800180c:  b8eec00a    vcvt.f32.s32 s0, s0
08001810:  f4eec00a    vcmpe.f32 s1, s0
08001814:  f1ee10fa    vmrs     apsr_nzcv, fpscr
08001818:  02dd        ble      #0x8001820
0800181a:  0020        movs     r0, #0
0800181c:  fff7c0ff    bl       #0x80017a0  ; heater_gate_PA10_set
08001820:  00bf        nop      
08001822:  e9e7        b        #0x80017f8
08001824:  20000018    .word  0x20000018  SRAM
08001828:  2000000c    .word  0x2000000c  SRAM

; ======== gpio_init_PA6_led  called from 8000574
0800182c:  10b5        push     {r4, lr}
0800182e:  40f20260    movw     r0, #0x602
08001832:  00f08bf9    bl       #0x8001b4c
08001836:  4023        movs     r3, #0x40
08001838:  0322        movs     r2, #3
0800183a:  1021        movs     r1, #0x10
0800183c:  0348        ldr      r0, [pc, #0xc]  ; =0x40010800 GPIOA
0800183e:  fff73dff    bl       #0x80016bc  ; gpio_init
08001842:  4020        movs     r0, #0x40
08001844:  0149        ldr      r1, [pc, #4]  ; =0x40010800 GPIOA
08001846:  1431        adds     r1, #0x14
08001848:  0860        str      r0, [r1]
0800184a:  10bd        pop      {r4, pc}
0800184c:  40010800    .word  0x40010800  GPIOA

; ======== sub_08001850  called from 80018ce
08001850:  4020        movs     r0, #0x40
08001852:  0149        ldr      r1, [pc, #4]  ; =0x40010814 GPIOA+0x14
08001854:  0860        str      r0, [r1]
08001856:  7047        bx       lr
08001858:  40010814    .word  0x40010814  GPIOA+0x14

; ======== sub_0800185c  called from 8001882,80018c2
0800185c:  4020        movs     r0, #0x40
0800185e:  0149        ldr      r1, [pc, #4]  ; =0x40010810 GPIOA+0x10
08001860:  0860        str      r0, [r1]
08001862:  7047        bx       lr
08001864:  40010810    .word  0x40010810  GPIOA+0x10

; ======== main
08001868:  00f0c0fa    bl       #0x8001dec  ; systick_1ms_init
0800186c:  fff75af8    bl       #0x8000924  ; can_gpio_init_PA11_rx_PA12_tx
08001870:  fef7d4fe    bl       #0x800061c  ; can_init_500k
08001874:  fef775fe    bl       #0x8000562  ; board_init
08001878:  0321        movs     r1, #3
0800187a:  4ff41670    mov.w    r0, #0x258
0800187e:  fff78dfe    bl       #0x800159c  ; iwdg_configure
08001882:  fff7ebff    bl       #0x800185c
08001886:  fff7c5fe    bl       #0x8001614
0800188a:  1649        ldr      r1, [pc, #0x58]  ; =0x2000003c SRAM
0800188c:  0420        movs     r0, #4
0800188e:  fff751fb    bl       #0x8000f34  ; can_struct_init
08001892:  4ff4fa70    mov.w    r0, #0x1f4
08001896:  1449        ldr      r1, [pc, #0x50]  ; =0x20000014 SRAM
08001898:  0880        strh     r0, [r1]
0800189a:  0020        movs     r0, #0
0800189c:  1349        ldr      r1, [pc, #0x4c]  ; =0x20000016 SRAM
0800189e:  0870        strb     r0, [r1]
080018a0:  fff77eff    bl       #0x80017a0  ; heater_gate_PA10_set
080018a4:  1ce0        b        #0x80018e0
080018a6:  00f0c9fa    bl       #0x8001e3c  ; millis
080018aa:  1149        ldr      r1, [pc, #0x44]  ; =0x20000020 SRAM
080018ac:  0968        ldr      r1, [r1]
080018ae:  8842        cmp      r0, r1
080018b0:  14d3        blo      #0x80018dc
080018b2:  00f0c3fa    bl       #0x8001e3c  ; millis
080018b6:  c830        adds     r0, #0xc8
080018b8:  0d49        ldr      r1, [pc, #0x34]  ; =0x20000020 SRAM
080018ba:  0860        str      r0, [r1]
080018bc:  0d48        ldr      r0, [pc, #0x34]  ; =0x20000024 SRAM
080018be:  0078        ldrb     r0, [r0]
080018c0:  28b1        cbz      r0, #0x80018ce
080018c2:  fff7cbff    bl       #0x800185c
080018c6:  0020        movs     r0, #0
080018c8:  0a49        ldr      r1, [pc, #0x28]  ; =0x20000024 SRAM
080018ca:  0870        strb     r0, [r1]
080018cc:  04e0        b        #0x80018d8
080018ce:  fff7bfff    bl       #0x8001850
080018d2:  0120        movs     r0, #1
080018d4:  0749        ldr      r1, [pc, #0x1c]  ; =0x20000024 SRAM
080018d6:  0870        strb     r0, [r1]
080018d8:  fff794fe    bl       #0x8001604
080018dc:  fff740fd    bl       #0x8001360  ; periodic_temp_and_A1
080018e0:  e1e7        b        #0x80018a6
080018e2:  0000        .short 0x0000
080018e4:  2000003c    .word  0x2000003c  SRAM
080018e8:  20000014    .word  0x20000014  SRAM
080018ec:  20000016    .word  0x20000016  SRAM
080018f0:  20000020    .word  0x20000020  SRAM
080018f4:  20000024    .word  0x20000024  SRAM

; ======== nvic_enable_irq  called from 80005b0,8000674
080018f8:  2de9f041    push.w   {r4, r5, r6, r7, r8, lr}
080018fc:  0346        mov      r3, r0
080018fe:  0d46        mov      r5, r1
08001900:  1646        mov      r6, r2
08001902:  0024        movs     r4, #0
08001904:  0027        movs     r7, #0
08001906:  a046        mov      r8, r4
08001908:  2448        ldr      r0, [pc, #0x90]  ; =0xe000ed0c SCB+0xc
0800190a:  0068        ldr      r0, [r0]
0800190c:  00f4e060    and      r0, r0, #0x700
08001910:  b0f5a06f    cmp.w    r0, #0x500
08001914:  15d0        beq      #0x8001942
08001916:  06dc        bgt      #0x8001926
08001918:  b0f5407f    cmp.w    r0, #0x300
0800191c:  18d0        beq      #0x8001950
0800191e:  b0f5806f    cmp.w    r0, #0x400
08001922:  19d1        bne      #0x8001958
08001924:  10e0        b        #0x8001948
08001926:  b0f5c06f    cmp.w    r0, #0x600
0800192a:  06d0        beq      #0x800193a
0800192c:  b0f5e06f    cmp.w    r0, #0x700
08001930:  12d1        bne      #0x8001958
08001932:  0027        movs     r7, #0
08001934:  4ff00408    mov.w    r8, #4
08001938:  15e0        b        #0x8001966
0800193a:  0127        movs     r7, #1
0800193c:  4ff00308    mov.w    r8, #3
08001940:  11e0        b        #0x8001966
08001942:  0227        movs     r7, #2
08001944:  b846        mov      r8, r7
08001946:  0ee0        b        #0x8001966
08001948:  0327        movs     r7, #3
0800194a:  4ff00108    mov.w    r8, #1
0800194e:  0ae0        b        #0x8001966
08001950:  0427        movs     r7, #4
08001952:  4ff00008    mov.w    r8, #0
08001956:  06e0        b        #0x8001966
08001958:  4ff4a060    mov.w    r0, #0x500
0800195c:  00f022f8    bl       #0x80019a4
08001960:  0227        movs     r7, #2
08001962:  b846        mov      r8, r7
08001964:  00bf        nop      
08001966:  00bf        nop      
08001968:  c7f10400    rsb.w    r0, r7, #4
0800196c:  05fa00f4    lsl.w    r4, r5, r0
08001970:  c8f10401    rsb.w    r1, r8, #4
08001974:  0f20        movs     r0, #0xf
08001976:  c840        lsrs     r0, r1
08001978:  3040        ands     r0, r6
0800197a:  0443        orrs     r4, r0
0800197c:  2401        lsls     r4, r4, #4
0800197e:  0848        ldr      r0, [pc, #0x20]  ; =0xe000e400 NVIC+0x300
08001980:  c454        strb     r4, [r0, r3]
08001982:  03f01f01    and      r1, r3, #0x1f
08001986:  0120        movs     r0, #1
08001988:  8840        lsls     r0, r1
0800198a:  5911        asrs     r1, r3, #5
0800198c:  8900        lsls     r1, r1, #2
0800198e:  01f1e021    add.w    r1, r1, #-0x1fff2000
08001992:  c1f80001    str.w    r0, [r1, #0x100]
08001996:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
0800199a:  0000        .short 0x0000
0800199c:  e000ed0c    .word  0xe000ed0c  SCB+0xc
080019a0:  e000e400    .word  0xe000e400  NVIC+0x300

; ======== sub_080019a4  called from 800195c
080019a4:  0249        ldr      r1, [pc, #8]  ; =0x5fa0000 
080019a6:  0143        orrs     r1, r0
080019a8:  024a        ldr      r2, [pc, #8]  ; =0xe000ed0c SCB+0xc
080019aa:  1160        str      r1, [r2]
080019ac:  7047        bx       lr
080019ae:  0000        .short 0x0000
080019b0:  05fa0000    .word  0x05fa0000  
080019b4:  e000ed0c    .word  0xe000ed0c  SCB+0xc

; ======== sub_080019b8  called from 8000286
080019b8:  024a        ldr      r2, [pc, #8]  ; =0x1fffff80 
080019ba:  0a40        ands     r2, r1
080019bc:  0243        orrs     r2, r0
080019be:  024b        ldr      r3, [pc, #8]  ; =0xe000ed08 SCB+0x8
080019c0:  1a60        str      r2, [r3]
080019c2:  7047        bx       lr
080019c4:  1fffff80    .word  0x1fffff80  
080019c8:  e000ed08    .word  0xe000ed08  SCB+0x8

; ======== rcu_clock_freq_get  called from 80012e0
080019cc:  2de9f14f    push.w   {r0, r4, r5, r6, r7, r8, sb, sl, fp, lr}
080019d0:  8eb0        sub      sp, #0x38
080019d2:  0020        movs     r0, #0
080019d4:  0c90        str      r0, [sp, #0x30]
080019d6:  55a0        adr      r0, #0x154
080019d8:  90e8004c    ldm.w    r0, {sl, fp, lr}
080019dc:  c068        ldr      r0, [r0, #0xc]
080019de:  cde905be    strd     fp, lr, [sp, #0x14]
080019e2:  cdf810a0    str.w    sl, [sp, #0x10]
080019e6:  0790        str      r0, [sp, #0x1c]
080019e8:  51a0        adr      r0, #0x144
080019ea:  d0f804a0    ldr.w    sl, [r0, #4]
080019ee:  0068        ldr      r0, [r0]
080019f0:  cde9020a    strd     r0, sl, [sp, #8]
080019f4:  0ff2381a    addw     sl, pc, #0x138
080019f8:  dae9000a    ldrd     r0, sl, [sl]
080019fc:  cde9000a    strd     r0, sl, [sp]
08001a00:  4e48        ldr      r0, [pc, #0x138]  ; =0x40021000 RCC
08001a02:  4068        ldr      r0, [r0, #4]
08001a04:  c0f38100    ubfx     r0, r0, #2, #2
08001a08:  0d90        str      r0, [sp, #0x34]
08001a0a:  0d98        ldr      r0, [sp, #0x34]
08001a0c:  20b1        cbz      r0, #0x8001a18
08001a0e:  0128        cmp      r0, #1
08001a10:  04d0        beq      #0x8001a1c
08001a12:  0228        cmp      r0, #2
08001a14:  56d1        bne      #0x8001ac4
08001a16:  03e0        b        #0x8001a20
08001a18:  494a        ldr      r2, [pc, #0x124]  ; =0x7a1200 
08001a1a:  55e0        b        #0x8001ac8
08001a1c:  484a        ldr      r2, [pc, #0x120]  ; =0x7a1200 
08001a1e:  53e0        b        #0x8001ac8
08001a20:  4648        ldr      r0, [pc, #0x118]  ; =0x40021000 RCC
08001a22:  4068        ldr      r0, [r0, #4]
08001a24:  00f48039    and      sb, r0, #0x10000
08001a28:  b9f5803f    cmp.w    sb, #0x10000
08001a2c:  2fd1        bne      #0x8001a8e
08001a2e:  4348        ldr      r0, [pc, #0x10c]  ; =0x40021000 RCC
08001a30:  c06a        ldr      r0, [r0, #0x2c]
08001a32:  00f08040    and      r0, r0, #0x40000000
08001a36:  0b90        str      r0, [sp, #0x2c]
08001a38:  0b98        ldr      r0, [sp, #0x2c]
08001a3a:  08b9        cbnz     r0, #0x8001a40
08001a3c:  4049        ldr      r1, [pc, #0x100]  ; =0x7a1200 
08001a3e:  00e0        b        #0x8001a42
08001a40:  4049        ldr      r1, [pc, #0x100]  ; =0x2dc6c00 
08001a42:  3e48        ldr      r0, [pc, #0xf8]  ; =0x40021000 RCC
08001a44:  c06a        ldr      r0, [r0, #0x2c]
08001a46:  00f48030    and      r0, r0, #0x10000
08001a4a:  0a90        str      r0, [sp, #0x28]
08001a4c:  0a98        ldr      r0, [sp, #0x28]
08001a4e:  b0f5803f    cmp.w    r0, #0x10000
08001a52:  12d1        bne      #0x8001a7a
08001a54:  3948        ldr      r0, [pc, #0xe4]  ; =0x40021000 RCC
08001a56:  c06a        ldr      r0, [r0, #0x2c]
08001a58:  c0f30310    ubfx     r0, r0, #4, #4
08001a5c:  401c        adds     r0, r0, #1
08001a5e:  0890        str      r0, [sp, #0x20]
08001a60:  3648        ldr      r0, [pc, #0xd8]  ; =0x40021000 RCC
08001a62:  c06a        ldr      r0, [r0, #0x2c]
08001a64:  c0f30320    ubfx     r0, r0, #8, #4
08001a68:  871c        adds     r7, r0, #2
08001a6a:  112f        cmp      r7, #0x11
08001a6c:  00d1        bne      #0x8001a70
08001a6e:  1427        movs     r7, #0x14
08001a70:  0898        ldr      r0, [sp, #0x20]
08001a72:  b1fbf0f0    udiv     r0, r1, r0
08001a76:  00fb07f1    mul      r1, r0, r7
08001a7a:  3048        ldr      r0, [pc, #0xc0]  ; =0x40021000 RCC
08001a7c:  c06a        ldr      r0, [r0, #0x2c]
08001a7e:  00f00f00    and      r0, r0, #0xf
08001a82:  401c        adds     r0, r0, #1
08001a84:  0990        str      r0, [sp, #0x24]
08001a86:  0998        ldr      r0, [sp, #0x24]
08001a88:  b1fbf0f1    udiv     r1, r1, r0
08001a8c:  00e0        b        #0x8001a90
08001a8e:  2e49        ldr      r1, [pc, #0xb8]  ; =0x3d0900 
08001a90:  2a48        ldr      r0, [pc, #0xa8]  ; =0x40021000 RCC
08001a92:  4068        ldr      r0, [r0, #4]
08001a94:  c0f38343    ubfx     r3, r0, #0x12, #4
08001a98:  2848        ldr      r0, [pc, #0xa0]  ; =0x40021000 RCC
08001a9a:  4068        ldr      r0, [r0, #4]
08001a9c:  00f00050    and      r0, r0, #0x20000000
08001aa0:  08b1        cbz      r0, #0x8001aa6
08001aa2:  43f01003    orr      r3, r3, #0x10
08001aa6:  0f2b        cmp      r3, #0xf
08001aa8:  01d2        bhs      #0x8001aae
08001aaa:  9b1c        adds     r3, r3, #2
08001aac:  00e0        b        #0x8001ab0
08001aae:  5b1c        adds     r3, r3, #1
08001ab0:  01fb03f2    mul      r2, r1, r3
08001ab4:  0f2b        cmp      r3, #0xf
08001ab6:  04d1        bne      #0x8001ac2
08001ab8:  01eb4100    add.w    r0, r1, r1, lsl #1
08001abc:  4000        lsls     r0, r0, #1
08001abe:  00eb5102    add.w    r2, r0, r1, lsr #1
08001ac2:  01e0        b        #0x8001ac8
08001ac4:  1e4a        ldr      r2, [pc, #0x78]  ; =0x7a1200 
08001ac6:  00bf        nop      
08001ac8:  00bf        nop      
08001aca:  1c48        ldr      r0, [pc, #0x70]  ; =0x40021000 RCC
08001acc:  4068        ldr      r0, [r0, #4]
08001ace:  c0f30315    ubfx     r5, r0, #4, #4
08001ad2:  04a8        add      r0, sp, #0x10
08001ad4:  465d        ldrb     r6, [r0, r5]
08001ad6:  22fa06f4    lsr.w    r4, r2, r6
08001ada:  1848        ldr      r0, [pc, #0x60]  ; =0x40021000 RCC
08001adc:  4068        ldr      r0, [r0, #4]
08001ade:  c0f30225    ubfx     r5, r0, #8, #3
08001ae2:  02a8        add      r0, sp, #8
08001ae4:  465d        ldrb     r6, [r0, r5]
08001ae6:  24fa06fc    lsr.w    ip, r4, r6
08001aea:  1448        ldr      r0, [pc, #0x50]  ; =0x40021000 RCC
08001aec:  4068        ldr      r0, [r0, #4]
08001aee:  c0f3c225    ubfx     r5, r0, #0xb, #3
08001af2:  1df80560    ldrb.w   r6, [sp, r5]
08001af6:  24fa06f8    lsr.w    r8, r4, r6
08001afa:  0e98        ldr      r0, [sp, #0x38]
08001afc:  30b1        cbz      r0, #0x8001b0c
08001afe:  0128        cmp      r0, #1
08001b00:  06d0        beq      #0x8001b10
08001b02:  0228        cmp      r0, #2
08001b04:  06d0        beq      #0x8001b14
08001b06:  0328        cmp      r0, #3
08001b08:  0ad1        bne      #0x8001b20
08001b0a:  06e0        b        #0x8001b1a
08001b0c:  0c92        str      r2, [sp, #0x30]
08001b0e:  08e0        b        #0x8001b22
08001b10:  0c94        str      r4, [sp, #0x30]
08001b12:  06e0        b        #0x8001b22
08001b14:  cdf830c0    str.w    ip, [sp, #0x30]
08001b18:  03e0        b        #0x8001b22
08001b1a:  cdf83080    str.w    r8, [sp, #0x30]
08001b1e:  00e0        b        #0x8001b22
08001b20:  00bf        nop      
08001b22:  00bf        nop      
08001b24:  0c98        ldr      r0, [sp, #0x30]
08001b26:  0fb0        add      sp, #0x3c
08001b28:  bde8f08f    pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
08001b2c:  00000000    .word  0x00000000  
08001b30:  00000000    .word  0x00000000  
08001b34:  04030201    .word  0x04030201  
08001b38:  09080706    .word  0x09080706  
08001b3c:  40021000    .word  0x40021000  RCC
08001b40:  007a1200    .word  0x007a1200  
08001b44:  02dc6c00    .word  0x02dc6c00  
08001b48:  003d0900    .word  0x003d0900  

; ======== sub_08001b4c  called from 8002148,8001832,800037a,800157a,8000586,800058e,800092a,8000932
08001b4c:  064a        ldr      r2, [pc, #0x18]  ; =0x40021000 RCC
08001b4e:  02eb9011    add.w    r1, r2, r0, lsr #6
08001b52:  0968        ldr      r1, [r1]
08001b54:  00f01f03    and      r3, r0, #0x1f
08001b58:  0122        movs     r2, #1
08001b5a:  9a40        lsls     r2, r3
08001b5c:  1143        orrs     r1, r2
08001b5e:  024b        ldr      r3, [pc, #8]  ; =0x40021000 RCC
08001b60:  03eb9012    add.w    r2, r3, r0, lsr #6
08001b64:  1160        str      r1, [r2]
08001b66:  7047        bx       lr
08001b68:  40021000    .word  0x40021000  RCC

; ======== sub_08001b6c  called from 800229c,800228a,8002276,8002332,80022d2,80022c0,80022ae,80022e6
08001b6c:  064a        ldr      r2, [pc, #0x18]  ; =0x40021000 RCC
08001b6e:  02eb9011    add.w    r1, r2, r0, lsr #6
08001b72:  0968        ldr      r1, [r1]
08001b74:  00f01f03    and      r3, r0, #0x1f
08001b78:  0122        movs     r2, #1
08001b7a:  9a40        lsls     r2, r3
08001b7c:  9143        bics     r1, r2
08001b7e:  024b        ldr      r3, [pc, #8]  ; =0x40021000 RCC
08001b80:  03eb9012    add.w    r2, r3, r0, lsr #6
08001b84:  1160        str      r1, [r2]
08001b86:  7047        bx       lr
08001b88:  40021000    .word  0x40021000  RCC

; ======== sub_08001b8c  called from 8002294,8002282,800226e,800232a,80022ca,80022b8,80022a6,80022de
08001b8c:  064a        ldr      r2, [pc, #0x18]  ; =0x40021000 RCC
08001b8e:  02eb9011    add.w    r1, r2, r0, lsr #6
08001b92:  0968        ldr      r1, [r1]
08001b94:  00f01f03    and      r3, r0, #0x1f
08001b98:  0122        movs     r2, #1
08001b9a:  9a40        lsls     r2, r3
08001b9c:  1143        orrs     r1, r2
08001b9e:  024b        ldr      r3, [pc, #8]  ; =0x40021000 RCC
08001ba0:  03eb9012    add.w    r2, r3, r0, lsr #6
08001ba4:  1160        str      r1, [r2]
08001ba6:  7047        bx       lr
08001ba8:  40021000    .word  0x40021000  RCC

; ======== sub_08001bac  called from 8001bcc
08001bac:  10b5        push     {r4, lr}
08001bae:  0020        movs     r0, #0
08001bb0:  fef7bcfb    bl       #0x800032c  ; adc_read_channel
08001bb4:  10bd        pop      {r4, pc}
08001bb6:  0000        .short 0x0000

; ======== adc_read_temperature_C  called from 8001376
08001bb8:  10b5        push     {r4, lr}
08001bba:  2ded028b    vpush    {d8}
08001bbe:  9fed100a    vldr     s0, [pc, #0x40]
08001bc2:  b0ee408a    vmov.f32 s16, s0
08001bc6:  0024        movs     r4, #0
08001bc8:  00bf        nop      
08001bca:  0ae0        b        #0x8001be2
08001bcc:  fff7eeff    bl       #0x8001bac
08001bd0:  00ee100a    vmov     s0, r0
08001bd4:  b8ee400a    vcvt.f32.u32 s0, s0
08001bd8:  30ee080a    vadd.f32 s0, s0, s16
08001bdc:  b0ee408a    vmov.f32 s16, s0
08001be0:  641c        adds     r4, r4, #1
08001be2:  082c        cmp      r4, #8
08001be4:  f2db        blt      #0x8001bcc
08001be6:  bdeec80a    vcvt.s32.f32 s0, s16
08001bea:  10ee100a    vmov     r0, s0
08001bee:  00f009f8    bl       #0x8001c04  ; thermistor_lookup
08001bf2:  b0ee408a    vmov.f32 s16, s0
08001bf6:  b0ee480a    vmov.f32 s0, s16
08001bfa:  bdec028b    vpop     {d8}
08001bfe:  10bd        pop      {r4, pc}
08001c00:  00000000    .word  0x00000000  

; ======== thermistor_lookup  called from 8001bee
08001c04:  f0b5        push     {r4, r5, r6, r7, lr}
08001c06:  0146        mov      r1, r0
08001c08:  0020        movs     r0, #0
08001c0a:  4026        movs     r6, #0x40
08001c0c:  0120        movs     r0, #1
08001c0e:  42e0        b        #0x8001c96
08001c10:  471e        subs     r7, r0, #1
08001c12:  dff8a0c0    ldr.w    ip, [pc, #0xa0]  ; =0x8002444 flash
08001c16:  3cf92720    ldrsh.w  r2, [ip, r7, lsl #2]
08001c1a:  6746        mov      r7, ip
08001c1c:  37f92030    ldrsh.w  r3, [r7, r0, lsl #2]
08001c20:  9142        cmp      r1, r2
08001c22:  08dc        bgt      #0x8001c36
08001c24:  07eb8007    add.w    r7, r7, r0, lsl #2
08001c28:  b7f90270    ldrsh.w  r7, [r7, #2]
08001c2c:  00ee107a    vmov     s0, r7
08001c30:  b8eec00a    vcvt.f32.s32 s0, s0
08001c34:  f0bd        pop      {r4, r5, r6, r7, pc}
08001c36:  9142        cmp      r1, r2
08001c38:  27dd        ble      #0x8001c8a
08001c3a:  9942        cmp      r1, r3
08001c3c:  25da        bge      #0x8001c8a
08001c3e:  471e        subs     r7, r0, #1
08001c40:  dff870c0    ldr.w    ip, [pc, #0x70]  ; =0x8002444 flash
08001c44:  0ceb8707    add.w    r7, ip, r7, lsl #2
08001c48:  b7f90240    ldrsh.w  r4, [r7, #2]
08001c4c:  6746        mov      r7, ip
08001c4e:  07eb8007    add.w    r7, r7, r0, lsl #2
08001c52:  b7f90250    ldrsh.w  r5, [r7, #2]
08001c56:  8f1a        subs     r7, r1, r2
08001c58:  00ee107a    vmov     s0, r7
08001c5c:  f8eec00a    vcvt.f32.s32 s1, s0
08001c60:  2f1b        subs     r7, r5, r4
08001c62:  00ee107a    vmov     s0, r7
08001c66:  b8eec00a    vcvt.f32.s32 s0, s0
08001c6a:  20ee801a    vmul.f32 s2, s1, s0
08001c6e:  9f1a        subs     r7, r3, r2
08001c70:  00ee107a    vmov     s0, r7
08001c74:  b8eec00a    vcvt.f32.s32 s0, s0
08001c78:  c1ee000a    vdiv.f32 s1, s2, s0
08001c7c:  00ee104a    vmov     s0, r4
08001c80:  b8eec00a    vcvt.f32.s32 s0, s0
08001c84:  30ee800a    vadd.f32 s0, s1, s0
08001c88:  d4e7        b        #0x8001c34
08001c8a:  9942        cmp      r1, r3
08001c8c:  00dd        ble      #0x8001c90
08001c8e:  00e0        b        #0x8001c92
08001c90:  00bf        nop      
08001c92:  471c        adds     r7, r0, #1
08001c94:  f8b2        uxtb     r0, r7
08001c96:  4028        cmp      r0, #0x40
08001c98:  badb        blt      #0x8001c10
08001c9a:  771e        subs     r7, r6, #1
08001c9c:  dff814c0    ldr.w    ip, [pc, #0x14]  ; =0x8002444 flash
08001ca0:  0ceb8707    add.w    r7, ip, r7, lsl #2
08001ca4:  b7f90270    ldrsh.w  r7, [r7, #2]
08001ca8:  00ee107a    vmov     s0, r7
08001cac:  b8eec00a    vcvt.f32.s32 s0, s0
08001cb0:  c0e7        b        #0x8001c34
08001cb2:  0000        .short 0x0000
08001cb4:  08002444    .word  0x08002444  flash

; ======== pwm_set_freq_and_duty  called from 80011d4
08001cb8:  70b5        push     {r4, r5, r6, lr}
08001cba:  0546        mov      r5, r0
08001cbc:  0c46        mov      r4, r1
08001cbe:  0c48        ldr      r0, [pc, #0x30]  ; =0xf4240 
08001cc0:  b0fbf5f0    udiv     r0, r0, r5
08001cc4:  0b49        ldr      r1, [pc, #0x2c]  ; =0x20000034 SRAM
08001cc6:  0860        str      r0, [r1]
08001cc8:  0846        mov      r0, r1
08001cca:  0088        ldrh     r0, [r0]
08001ccc:  81b2        uxth     r1, r0
08001cce:  4ff08040    mov.w    r0, #0x40000000
08001cd2:  00f0c6f8    bl       #0x8001e62  ; timer_set_arr
08001cd6:  0748        ldr      r0, [pc, #0x1c]  ; =0x20000034 SRAM
08001cd8:  0068        ldr      r0, [r0]
08001cda:  6043        muls     r0, r4, r0
08001cdc:  6421        movs     r1, #0x64
08001cde:  b0fbf1f0    udiv     r0, r0, r1
08001ce2:  84b2        uxth     r4, r0
08001ce4:  2246        mov      r2, r4
08001ce6:  0221        movs     r1, #2
08001ce8:  4807        lsls     r0, r1, #0x1d
08001cea:  00f0e0f9    bl       #0x80020ae  ; timer_set_compare
08001cee:  70bd        pop      {r4, r5, r6, pc}
08001cf0:  000f4240    .word  0x000f4240  
08001cf4:  20000034    .word  0x20000034  SRAM

; ======== b1_set_duty_percent  called from 80011ee
08001cf8:  70b5        push     {r4, r5, r6, lr}
08001cfa:  0446        mov      r4, r0
08001cfc:  0025        movs     r5, #0
08001cfe:  0026        movs     r6, #0
08001d00:  642c        cmp      r4, #0x64
08001d02:  00dd        ble      #0x8001d06
08001d04:  6424        movs     r4, #0x64
08001d06:  0648        ldr      r0, [pc, #0x18]  ; =0x20000034 SRAM
08001d08:  0068        ldr      r0, [r0]
08001d0a:  6043        muls     r0, r4, r0
08001d0c:  6421        movs     r1, #0x64
08001d0e:  b0fbf1f5    udiv     r5, r0, r1
08001d12:  2a46        mov      r2, r5
08001d14:  0221        movs     r1, #2
08001d16:  4807        lsls     r0, r1, #0x1d
08001d18:  00f0c9f9    bl       #0x80020ae  ; timer_set_compare
08001d1c:  70bd        pop      {r4, r5, r6, pc}
08001d1e:  0000        .short 0x0000
08001d20:  20000034    .word  0x20000034  SRAM

; ======== rcu_pll_120mhz  called from 8001de6
08001d24:  0020        movs     r0, #0
08001d26:  0021        movs     r1, #0
08001d28:  2a4a        ldr      r2, [pc, #0xa8]  ; =0x40021000 RCC
08001d2a:  1268        ldr      r2, [r2]
08001d2c:  42f00102    orr      r2, r2, #1
08001d30:  284b        ldr      r3, [pc, #0xa0]  ; =0x40021000 RCC
08001d32:  1a60        str      r2, [r3]
08001d34:  00bf        nop      
08001d36:  401c        adds     r0, r0, #1
08001d38:  264a        ldr      r2, [pc, #0x98]  ; =0x40021000 RCC
08001d3a:  1268        ldr      r2, [r2]
08001d3c:  02f00201    and      r1, r2, #2
08001d40:  11b9        cbnz     r1, #0x8001d48
08001d42:  b0f5a06f    cmp.w    r0, #0x500
08001d46:  f6d1        bne      #0x8001d36
08001d48:  224a        ldr      r2, [pc, #0x88]  ; =0x40021000 RCC
08001d4a:  1268        ldr      r2, [r2]
08001d4c:  02f00202    and      r2, r2, #2
08001d50:  0ab9        cbnz     r2, #0x8001d56
08001d52:  00bf        nop      
08001d54:  fee7        b        #0x8001d54
08001d56:  204a        ldr      r2, [pc, #0x80]  ; =0x40022000 FLASH
08001d58:  1268        ldr      r2, [r2]
08001d5a:  22f00702    bic      r2, r2, #7
08001d5e:  d21c        adds     r2, r2, #3
08001d60:  1d4b        ldr      r3, [pc, #0x74]  ; =0x40022000 FLASH
08001d62:  1a60        str      r2, [r3]
08001d64:  1b4a        ldr      r2, [pc, #0x6c]  ; =0x40021000 RCC
08001d66:  5268        ldr      r2, [r2, #4]
08001d68:  1a4b        ldr      r3, [pc, #0x68]  ; =0x40021000 RCC
08001d6a:  5a60        str      r2, [r3, #4]
08001d6c:  1a46        mov      r2, r3
08001d6e:  5268        ldr      r2, [r2, #4]
08001d70:  5a60        str      r2, [r3, #4]
08001d72:  1a46        mov      r2, r3
08001d74:  5268        ldr      r2, [r2, #4]
08001d76:  42f48062    orr      r2, r2, #0x400
08001d7a:  5a60        str      r2, [r3, #4]
08001d7c:  1a46        mov      r2, r3
08001d7e:  5268        ldr      r2, [r2, #4]
08001d80:  164b        ldr      r3, [pc, #0x58]  ; =0xdfc3ffff 
08001d82:  1a40        ands     r2, r3
08001d84:  134b        ldr      r3, [pc, #0x4c]  ; =0x40021000 RCC
08001d86:  5a60        str      r2, [r3, #4]
08001d88:  1a46        mov      r2, r3
08001d8a:  5268        ldr      r2, [r2, #4]
08001d8c:  144b        ldr      r3, [pc, #0x50]  ; =0x20340000 
08001d8e:  1a43        orrs     r2, r3
08001d90:  104b        ldr      r3, [pc, #0x40]  ; =0x40021000 RCC
08001d92:  5a60        str      r2, [r3, #4]
08001d94:  1a46        mov      r2, r3
08001d96:  1268        ldr      r2, [r2]
08001d98:  42f08072    orr      r2, r2, #0x1000000
08001d9c:  1a60        str      r2, [r3]
08001d9e:  00bf        nop      
08001da0:  0c4a        ldr      r2, [pc, #0x30]  ; =0x40021000 RCC
08001da2:  1268        ldr      r2, [r2]
08001da4:  02f00072    and      r2, r2, #0x2000000
08001da8:  002a        cmp      r2, #0
08001daa:  f9d0        beq      #0x8001da0
08001dac:  094a        ldr      r2, [pc, #0x24]  ; =0x40021000 RCC
08001dae:  5268        ldr      r2, [r2, #4]
08001db0:  22f00302    bic      r2, r2, #3
08001db4:  074b        ldr      r3, [pc, #0x1c]  ; =0x40021000 RCC
08001db6:  5a60        str      r2, [r3, #4]
08001db8:  1a46        mov      r2, r3
08001dba:  5268        ldr      r2, [r2, #4]
08001dbc:  42f00202    orr      r2, r2, #2
08001dc0:  5a60        str      r2, [r3, #4]
08001dc2:  00bf        nop      
08001dc4:  034a        ldr      r2, [pc, #0xc]  ; =0x40021000 RCC
08001dc6:  5268        ldr      r2, [r2, #4]
08001dc8:  02f00802    and      r2, r2, #8
08001dcc:  002a        cmp      r2, #0
08001dce:  f9d0        beq      #0x8001dc4
08001dd0:  7047        bx       lr
08001dd2:  0000        .short 0x0000
08001dd4:  40021000    .word  0x40021000  RCC
08001dd8:  40022000    .word  0x40022000  FLASH
08001ddc:  dfc3ffff    .word  0xdfc3ffff  
08001de0:  20340000    .word  0x20340000  

; ======== system_clock_config  called from 800027c
08001de4:  10b5        push     {r4, lr}
08001de6:  fff79dff    bl       #0x8001d24  ; rcu_pll_120mhz
08001dea:  10bd        pop      {r4, pc}

; ======== systick_1ms_init  called from 8001868
08001dec:  10b5        push     {r4, lr}
08001dee:  1248        ldr      r0, [pc, #0x48]  ; =0x20000030 SRAM
08001df0:  0068        ldr      r0, [r0]
08001df2:  4ff47a71    mov.w    r1, #0x3e8
08001df6:  b0fbf1f4    udiv     r4, r0, r1
08001dfa:  601e        subs     r0, r4, #1
08001dfc:  b0f1807f    cmp.w    r0, #0x1000000
08001e00:  01d3        blo      #0x8001e06
08001e02:  0120        movs     r0, #1
08001e04:  0fe0        b        #0x8001e26
08001e06:  601e        subs     r0, r4, #1
08001e08:  4ff0e021    mov.w    r1, #-0x1fff2000
08001e0c:  4861        str      r0, [r1, #0x14]
08001e0e:  0f21        movs     r1, #0xf
08001e10:  4ff0ff30    mov.w    r0, #-1
08001e14:  fef7f8f9    bl       #0x8000208
08001e18:  0020        movs     r0, #0
08001e1a:  4ff0e021    mov.w    r1, #-0x1fff2000
08001e1e:  8861        str      r0, [r1, #0x18]
08001e20:  0720        movs     r0, #7
08001e22:  0861        str      r0, [r1, #0x10]
08001e24:  0020        movs     r0, #0
08001e26:  08b1        cbz      r0, #0x8001e2c
08001e28:  00bf        nop      
08001e2a:  fee7        b        #0x8001e2a
08001e2c:  0021        movs     r1, #0
08001e2e:  481e        subs     r0, r1, #1
08001e30:  fef7eaf9    bl       #0x8000208
08001e34:  10bd        pop      {r4, pc}
08001e36:  0000        .short 0x0000
08001e38:  20000030    .word  0x20000030  SRAM

; ======== millis  called from 80018a6,80018b2,8001390,8001458
08001e3c:  0148        ldr      r0, [pc, #4]  ; =0x2000002c SRAM
08001e3e:  0068        ldr      r0, [r0]
08001e40:  7047        bx       lr
08001e42:  0000        .short 0x0000
08001e44:  2000002c    .word  0x2000002c  SRAM

; ======== systick_inc_millis  called from 800023a
08001e48:  0248        ldr      r0, [pc, #8]  ; =0x2000002c SRAM
08001e4a:  0068        ldr      r0, [r0]
08001e4c:  401c        adds     r0, r0, #1
08001e4e:  0149        ldr      r1, [pc, #4]  ; =0x2000002c SRAM
08001e50:  0860        str      r0, [r1]
08001e52:  7047        bx       lr
08001e54:  2000002c    .word  0x2000002c  SRAM

; ======== sub_08001e58  called from 80021e0
08001e58:  0168        ldr      r1, [r0]
08001e5a:  41f08001    orr      r1, r1, #0x80
08001e5e:  0160        str      r1, [r0]
08001e60:  7047        bx       lr

; ======== timer_set_arr  called from 8001cd2
08001e62:  c162        str      r1, [r0, #0x2c]
08001e64:  7047        bx       lr
08001e66:  0000        .short 0x0000

; ======== timer_oc_init  called from 80021b8
08001e68:  10b5        push     {r4, lr}
08001e6a:  31b1        cbz      r1, #0x8001e7a
08001e6c:  0129        cmp      r1, #1
08001e6e:  3fd0        beq      #0x8001ef0
08001e70:  0229        cmp      r1, #2
08001e72:  7dd0        beq      #0x8001f70
08001e74:  0329        cmp      r1, #3
08001e76:  7cd1        bne      #0x8001f72
08001e78:  bfe0        b        #0x8001ffa
08001e7a:  036a        ldr      r3, [r0, #0x20]
08001e7c:  23f00103    bic      r3, r3, #1
08001e80:  0362        str      r3, [r0, #0x20]
08001e82:  036a        ldr      r3, [r0, #0x20]
08001e84:  1488        ldrh     r4, [r2]
08001e86:  2343        orrs     r3, r4
08001e88:  0362        str      r3, [r0, #0x20]
08001e8a:  036a        ldr      r3, [r0, #0x20]
08001e8c:  23f00203    bic      r3, r3, #2
08001e90:  0362        str      r3, [r0, #0x20]
08001e92:  036a        ldr      r3, [r0, #0x20]
08001e94:  9488        ldrh     r4, [r2, #4]
08001e96:  2343        orrs     r3, r4
08001e98:  0362        str      r3, [r0, #0x20]
08001e9a:  6c4b        ldr      r3, [pc, #0x1b0]  ; =0x40012c00 TIM1
08001e9c:  9842        cmp      r0, r3
08001e9e:  02d0        beq      #0x8001ea6
08001ea0:  6b4b        ldr      r3, [pc, #0x1ac]  ; =0x40013400 float 2.0188
08001ea2:  9842        cmp      r0, r3
08001ea4:  1fd1        bne      #0x8001ee6
08001ea6:  036a        ldr      r3, [r0, #0x20]
08001ea8:  23f00403    bic      r3, r3, #4
08001eac:  0362        str      r3, [r0, #0x20]
08001eae:  036a        ldr      r3, [r0, #0x20]
08001eb0:  5488        ldrh     r4, [r2, #2]
08001eb2:  2343        orrs     r3, r4
08001eb4:  0362        str      r3, [r0, #0x20]
08001eb6:  036a        ldr      r3, [r0, #0x20]
08001eb8:  23f00803    bic      r3, r3, #8
08001ebc:  0362        str      r3, [r0, #0x20]
08001ebe:  036a        ldr      r3, [r0, #0x20]
08001ec0:  d488        ldrh     r4, [r2, #6]
08001ec2:  2343        orrs     r3, r4
08001ec4:  0362        str      r3, [r0, #0x20]
08001ec6:  4368        ldr      r3, [r0, #4]
08001ec8:  23f48073    bic      r3, r3, #0x100
08001ecc:  4360        str      r3, [r0, #4]
08001ece:  4368        ldr      r3, [r0, #4]
08001ed0:  1489        ldrh     r4, [r2, #8]
08001ed2:  2343        orrs     r3, r4
08001ed4:  4360        str      r3, [r0, #4]
08001ed6:  4368        ldr      r3, [r0, #4]
08001ed8:  23f40073    bic      r3, r3, #0x200
08001edc:  4360        str      r3, [r0, #4]
08001ede:  4368        ldr      r3, [r0, #4]
08001ee0:  5489        ldrh     r4, [r2, #0xa]
08001ee2:  2343        orrs     r3, r4
08001ee4:  4360        str      r3, [r0, #4]
08001ee6:  8369        ldr      r3, [r0, #0x18]
08001ee8:  23f00303    bic      r3, r3, #3
08001eec:  8361        str      r3, [r0, #0x18]
08001eee:  abe0        b        #0x8002048
08001ef0:  036a        ldr      r3, [r0, #0x20]
08001ef2:  23f01003    bic      r3, r3, #0x10
08001ef6:  0362        str      r3, [r0, #0x20]
08001ef8:  036a        ldr      r3, [r0, #0x20]
08001efa:  1488        ldrh     r4, [r2]
08001efc:  43ea0413    orr.w    r3, r3, r4, lsl #4
08001f00:  0362        str      r3, [r0, #0x20]
08001f02:  036a        ldr      r3, [r0, #0x20]
08001f04:  23f02003    bic      r3, r3, #0x20
08001f08:  0362        str      r3, [r0, #0x20]
08001f0a:  036a        ldr      r3, [r0, #0x20]
08001f0c:  9488        ldrh     r4, [r2, #4]
08001f0e:  43ea0413    orr.w    r3, r3, r4, lsl #4
08001f12:  0362        str      r3, [r0, #0x20]
08001f14:  4d4b        ldr      r3, [pc, #0x134]  ; =0x40012c00 TIM1
08001f16:  9842        cmp      r0, r3
08001f18:  02d0        beq      #0x8001f20
08001f1a:  4d4b        ldr      r3, [pc, #0x134]  ; =0x40013400 float 2.0188
08001f1c:  9842        cmp      r0, r3
08001f1e:  23d1        bne      #0x8001f68
08001f20:  036a        ldr      r3, [r0, #0x20]
08001f22:  23f04003    bic      r3, r3, #0x40
08001f26:  0362        str      r3, [r0, #0x20]
08001f28:  036a        ldr      r3, [r0, #0x20]
08001f2a:  5488        ldrh     r4, [r2, #2]
08001f2c:  43ea0413    orr.w    r3, r3, r4, lsl #4
08001f30:  0362        str      r3, [r0, #0x20]
08001f32:  036a        ldr      r3, [r0, #0x20]
08001f34:  23f08003    bic      r3, r3, #0x80
08001f38:  0362        str      r3, [r0, #0x20]
08001f3a:  036a        ldr      r3, [r0, #0x20]
08001f3c:  d488        ldrh     r4, [r2, #6]
08001f3e:  43ea0413    orr.w    r3, r3, r4, lsl #4
08001f42:  0362        str      r3, [r0, #0x20]
08001f44:  4368        ldr      r3, [r0, #4]
08001f46:  23f48063    bic      r3, r3, #0x400
08001f4a:  4360        str      r3, [r0, #4]
08001f4c:  4368        ldr      r3, [r0, #4]
08001f4e:  1489        ldrh     r4, [r2, #8]
08001f50:  43ea8403    orr.w    r3, r3, r4, lsl #2
08001f54:  4360        str      r3, [r0, #4]
08001f56:  4368        ldr      r3, [r0, #4]
08001f58:  23f40063    bic      r3, r3, #0x800
08001f5c:  4360        str      r3, [r0, #4]
08001f5e:  4368        ldr      r3, [r0, #4]
08001f60:  5489        ldrh     r4, [r2, #0xa]
08001f62:  43ea8403    orr.w    r3, r3, r4, lsl #2
08001f66:  4360        str      r3, [r0, #4]
08001f68:  8369        ldr      r3, [r0, #0x18]
08001f6a:  23f44073    bic      r3, r3, #0x300
08001f6e:  01e0        b        #0x8001f74
08001f70:  02e0        b        #0x8001f78
08001f72:  68e0        b        #0x8002046
08001f74:  8361        str      r3, [r0, #0x18]
08001f76:  67e0        b        #0x8002048
08001f78:  036a        ldr      r3, [r0, #0x20]
08001f7a:  23f48073    bic      r3, r3, #0x100
08001f7e:  0362        str      r3, [r0, #0x20]
08001f80:  036a        ldr      r3, [r0, #0x20]
08001f82:  1488        ldrh     r4, [r2]
08001f84:  43ea0423    orr.w    r3, r3, r4, lsl #8
08001f88:  0362        str      r3, [r0, #0x20]
08001f8a:  036a        ldr      r3, [r0, #0x20]
08001f8c:  23f40073    bic      r3, r3, #0x200
08001f90:  0362        str      r3, [r0, #0x20]
08001f92:  036a        ldr      r3, [r0, #0x20]
08001f94:  9488        ldrh     r4, [r2, #4]
08001f96:  43ea0423    orr.w    r3, r3, r4, lsl #8
08001f9a:  0362        str      r3, [r0, #0x20]
08001f9c:  2b4b        ldr      r3, [pc, #0xac]  ; =0x40012c00 TIM1
08001f9e:  9842        cmp      r0, r3
08001fa0:  02d0        beq      #0x8001fa8
08001fa2:  2b4b        ldr      r3, [pc, #0xac]  ; =0x40013400 float 2.0188
08001fa4:  9842        cmp      r0, r3
08001fa6:  23d1        bne      #0x8001ff0
08001fa8:  036a        ldr      r3, [r0, #0x20]
08001faa:  23f48063    bic      r3, r3, #0x400
08001fae:  0362        str      r3, [r0, #0x20]
08001fb0:  036a        ldr      r3, [r0, #0x20]
08001fb2:  5488        ldrh     r4, [r2, #2]
08001fb4:  43ea0423    orr.w    r3, r3, r4, lsl #8
08001fb8:  0362        str      r3, [r0, #0x20]
08001fba:  036a        ldr      r3, [r0, #0x20]
08001fbc:  23f40063    bic      r3, r3, #0x800
08001fc0:  0362        str      r3, [r0, #0x20]
08001fc2:  036a        ldr      r3, [r0, #0x20]
08001fc4:  d488        ldrh     r4, [r2, #6]
08001fc6:  43ea0423    orr.w    r3, r3, r4, lsl #8
08001fca:  0362        str      r3, [r0, #0x20]
08001fcc:  4368        ldr      r3, [r0, #4]
08001fce:  23f48053    bic      r3, r3, #0x1000
08001fd2:  4360        str      r3, [r0, #4]
08001fd4:  4368        ldr      r3, [r0, #4]
08001fd6:  1489        ldrh     r4, [r2, #8]
08001fd8:  43ea0413    orr.w    r3, r3, r4, lsl #4
08001fdc:  4360        str      r3, [r0, #4]
08001fde:  4368        ldr      r3, [r0, #4]
08001fe0:  23f40053    bic      r3, r3, #0x2000
08001fe4:  4360        str      r3, [r0, #4]
08001fe6:  4368        ldr      r3, [r0, #4]
08001fe8:  5489        ldrh     r4, [r2, #0xa]
08001fea:  43ea0413    orr.w    r3, r3, r4, lsl #4
08001fee:  4360        str      r3, [r0, #4]
08001ff0:  c369        ldr      r3, [r0, #0x1c]
08001ff2:  23f00303    bic      r3, r3, #3
08001ff6:  c361        str      r3, [r0, #0x1c]
08001ff8:  26e0        b        #0x8002048
08001ffa:  036a        ldr      r3, [r0, #0x20]
08001ffc:  23f48053    bic      r3, r3, #0x1000
08002000:  0362        str      r3, [r0, #0x20]
08002002:  036a        ldr      r3, [r0, #0x20]
08002004:  1488        ldrh     r4, [r2]
08002006:  43ea0433    orr.w    r3, r3, r4, lsl #12
0800200a:  0362        str      r3, [r0, #0x20]
0800200c:  036a        ldr      r3, [r0, #0x20]
0800200e:  23f40053    bic      r3, r3, #0x2000
08002012:  0362        str      r3, [r0, #0x20]
08002014:  036a        ldr      r3, [r0, #0x20]
08002016:  9488        ldrh     r4, [r2, #4]
08002018:  43ea0433    orr.w    r3, r3, r4, lsl #12
0800201c:  0362        str      r3, [r0, #0x20]
0800201e:  0b4b        ldr      r3, [pc, #0x2c]  ; =0x40012c00 TIM1
08002020:  9842        cmp      r0, r3
08002022:  02d0        beq      #0x800202a
08002024:  0a4b        ldr      r3, [pc, #0x28]  ; =0x40013400 float 2.0188
08002026:  9842        cmp      r0, r3
08002028:  08d1        bne      #0x800203c
0800202a:  4368        ldr      r3, [r0, #4]
0800202c:  23f48043    bic      r3, r3, #0x4000
08002030:  4360        str      r3, [r0, #4]
08002032:  4368        ldr      r3, [r0, #4]
08002034:  1489        ldrh     r4, [r2, #8]
08002036:  43ea8413    orr.w    r3, r3, r4, lsl #6
0800203a:  4360        str      r3, [r0, #4]
0800203c:  c369        ldr      r3, [r0, #0x1c]
0800203e:  23f44073    bic      r3, r3, #0x300
08002042:  c361        str      r3, [r0, #0x1c]
08002044:  00e0        b        #0x8002048
08002046:  00bf        nop      
08002048:  00bf        nop      
0800204a:  10bd        pop      {r4, pc}
0800204c:  40012c00    .word  0x40012c00  TIM1
08002050:  40013400    .word  0x40013400  float 2.0188

; ======== timer_set_ocm  called from 80021ce
08002054:  31b1        cbz      r1, #0x8002064
08002056:  0129        cmp      r1, #1
08002058:  0cd0        beq      #0x8002074
0800205a:  0229        cmp      r1, #2
0800205c:  13d0        beq      #0x8002086
0800205e:  0329        cmp      r1, #3
08002060:  22d1        bne      #0x80020a8
08002062:  18e0        b        #0x8002096
08002064:  8369        ldr      r3, [r0, #0x18]
08002066:  23f07003    bic      r3, r3, #0x70
0800206a:  8361        str      r3, [r0, #0x18]
0800206c:  8369        ldr      r3, [r0, #0x18]
0800206e:  1343        orrs     r3, r2
08002070:  8361        str      r3, [r0, #0x18]
08002072:  1ae0        b        #0x80020aa
08002074:  8369        ldr      r3, [r0, #0x18]
08002076:  23f4e043    bic      r3, r3, #0x7000
0800207a:  8361        str      r3, [r0, #0x18]
0800207c:  8369        ldr      r3, [r0, #0x18]
0800207e:  43ea0223    orr.w    r3, r3, r2, lsl #8
08002082:  8361        str      r3, [r0, #0x18]
08002084:  11e0        b        #0x80020aa
08002086:  c369        ldr      r3, [r0, #0x1c]
08002088:  23f07003    bic      r3, r3, #0x70
0800208c:  c361        str      r3, [r0, #0x1c]
0800208e:  c369        ldr      r3, [r0, #0x1c]
08002090:  1343        orrs     r3, r2
08002092:  c361        str      r3, [r0, #0x1c]
08002094:  09e0        b        #0x80020aa
08002096:  c369        ldr      r3, [r0, #0x1c]
08002098:  23f4e043    bic      r3, r3, #0x7000
0800209c:  c361        str      r3, [r0, #0x1c]
0800209e:  c369        ldr      r3, [r0, #0x1c]
080020a0:  43ea0223    orr.w    r3, r3, r2, lsl #8
080020a4:  c361        str      r3, [r0, #0x1c]
080020a6:  00e0        b        #0x80020aa
080020a8:  00bf        nop      
080020aa:  00bf        nop      
080020ac:  7047        bx       lr

; ======== timer_set_compare  called from 8001d18,8001cea,80021c4
080020ae:  31b1        cbz      r1, #0x80020be
080020b0:  0129        cmp      r1, #1
080020b2:  06d0        beq      #0x80020c2
080020b4:  0229        cmp      r1, #2
080020b6:  06d0        beq      #0x80020c6
080020b8:  0329        cmp      r1, #3
080020ba:  08d1        bne      #0x80020ce
080020bc:  05e0        b        #0x80020ca
080020be:  4263        str      r2, [r0, #0x34]
080020c0:  06e0        b        #0x80020d0
080020c2:  8263        str      r2, [r0, #0x38]
080020c4:  04e0        b        #0x80020d0
080020c6:  c263        str      r2, [r0, #0x3c]
080020c8:  02e0        b        #0x80020d0
080020ca:  0264        str      r2, [r0, #0x40]
080020cc:  00e0        b        #0x80020d0
080020ce:  00bf        nop      
080020d0:  00bf        nop      
080020d2:  7047        bx       lr

; ======== timer_set_ocm  called from 80021d8
080020d4:  31b1        cbz      r1, #0x80020e4
080020d6:  0129        cmp      r1, #1
080020d8:  0cd0        beq      #0x80020f4
080020da:  0229        cmp      r1, #2
080020dc:  13d0        beq      #0x8002106
080020de:  0329        cmp      r1, #3
080020e0:  22d1        bne      #0x8002128
080020e2:  18e0        b        #0x8002116
080020e4:  8369        ldr      r3, [r0, #0x18]
080020e6:  23f00803    bic      r3, r3, #8
080020ea:  8361        str      r3, [r0, #0x18]
080020ec:  8369        ldr      r3, [r0, #0x18]
080020ee:  1343        orrs     r3, r2
080020f0:  8361        str      r3, [r0, #0x18]
080020f2:  1ae0        b        #0x800212a
080020f4:  8369        ldr      r3, [r0, #0x18]
080020f6:  23f40063    bic      r3, r3, #0x800
080020fa:  8361        str      r3, [r0, #0x18]
080020fc:  8369        ldr      r3, [r0, #0x18]
080020fe:  43ea0223    orr.w    r3, r3, r2, lsl #8
08002102:  8361        str      r3, [r0, #0x18]
08002104:  11e0        b        #0x800212a
08002106:  c369        ldr      r3, [r0, #0x1c]
08002108:  23f00803    bic      r3, r3, #8
0800210c:  c361        str      r3, [r0, #0x1c]
0800210e:  c369        ldr      r3, [r0, #0x1c]
08002110:  1343        orrs     r3, r2
08002112:  c361        str      r3, [r0, #0x1c]
08002114:  09e0        b        #0x800212a
08002116:  c369        ldr      r3, [r0, #0x1c]
08002118:  23f40063    bic      r3, r3, #0x800
0800211c:  c361        str      r3, [r0, #0x1c]
0800211e:  c369        ldr      r3, [r0, #0x1c]
08002120:  43ea0223    orr.w    r3, r3, r2, lsl #8
08002124:  c361        str      r3, [r0, #0x1c]
08002126:  00e0        b        #0x800212a
08002128:  00bf        nop      
0800212a:  00bf        nop      
0800212c:  7047        bx       lr

; ======== sub_0800212e  called from 8002192
0800212e:  0021        movs     r1, #0
08002130:  0180        strh     r1, [r0]
08002132:  4180        strh     r1, [r0, #2]
08002134:  8180        strh     r1, [r0, #4]
08002136:  c180        strh     r1, [r0, #6]
08002138:  0181        strh     r1, [r0, #8]
0800213a:  4181        strh     r1, [r0, #0xa]
0800213c:  7047        bx       lr
0800213e:  0000        .short 0x0000

; ======== tim2_ch3_pwm_init  called from 8000578
08002140:  00b5        push     {lr}
08002142:  87b0        sub      sp, #0x1c
08002144:  4ff4e060    mov.w    r0, #0x700
08002148:  fff700fd    bl       #0x8001b4c
0800214c:  0423        movs     r3, #4
0800214e:  0322        movs     r2, #3
08002150:  1821        movs     r1, #0x18
08002152:  2548        ldr      r0, [pc, #0x94]  ; =0x40010800 GPIOA
08002154:  fff7b2fa    bl       #0x80016bc  ; gpio_init
08002158:  4ff08040    mov.w    r0, #0x40000000
0800215c:  00f046f8    bl       #0x80021ec
08002160:  6846        mov      r0, sp
08002162:  00f057f9    bl       #0x8002414
08002166:  7720        movs     r0, #0x77
08002168:  adf80000    strh.w   r0, [sp]
0800216c:  0020        movs     r0, #0
0800216e:  adf80200    strh.w   r0, [sp, #2]
08002172:  adf80400    strh.w   r0, [sp, #4]
08002176:  43f67f60    movw     r0, #0x3e7f
0800217a:  0290        str      r0, [sp, #8]
0800217c:  0020        movs     r0, #0
0800217e:  adf80c00    strh.w   r0, [sp, #0xc]
08002182:  8df80e00    strb.w   r0, [sp, #0xe]
08002186:  6946        mov      r1, sp
08002188:  4ff08040    mov.w    r0, #0x40000000
0800218c:  00f0f0f8    bl       #0x8002370  ; timer_timebase_init
08002190:  04a8        add      r0, sp, #0x10
08002192:  fff7ccff    bl       #0x800212e
08002196:  0120        movs     r0, #1
08002198:  adf81000    strh.w   r0, [sp, #0x10]
0800219c:  0020        movs     r0, #0
0800219e:  adf81200    strh.w   r0, [sp, #0x12]
080021a2:  adf81400    strh.w   r0, [sp, #0x14]
080021a6:  adf81600    strh.w   r0, [sp, #0x16]
080021aa:  adf81800    strh.w   r0, [sp, #0x18]
080021ae:  adf81a00    strh.w   r0, [sp, #0x1a]
080021b2:  04aa        add      r2, sp, #0x10
080021b4:  0221        movs     r1, #2
080021b6:  4807        lsls     r0, r1, #0x1d
080021b8:  fff756fe    bl       #0x8001e68  ; timer_oc_init
080021bc:  42f6e062    movw     r2, #0x2ee0
080021c0:  0221        movs     r1, #2
080021c2:  4807        lsls     r0, r1, #0x1d
080021c4:  fff773ff    bl       #0x80020ae  ; timer_set_compare
080021c8:  6022        movs     r2, #0x60
080021ca:  0221        movs     r1, #2
080021cc:  4807        lsls     r0, r1, #0x1d
080021ce:  fff741ff    bl       #0x8002054  ; timer_set_ocm
080021d2:  0022        movs     r2, #0
080021d4:  0221        movs     r1, #2
080021d6:  4807        lsls     r0, r1, #0x1d
080021d8:  fff77cff    bl       #0x80020d4  ; timer_set_ocm
080021dc:  4ff08040    mov.w    r0, #0x40000000
080021e0:  fff73afe    bl       #0x8001e58
080021e4:  07b0        add      sp, #0x1c
080021e6:  00bd        pop      {pc}
080021e8:  40010800    .word  0x40010800  GPIOA

; ======== sub_080021ec  called from 800215c
080021ec:  10b5        push     {r4, lr}
080021ee:  0446        mov      r4, r0
080021f0:  5c49        ldr      r1, [pc, #0x170]  ; =0x40001c00 float 2.00171
080021f2:  601a        subs     r0, r4, r1
080021f4:  8c42        cmp      r4, r1
080021f6:  6fd0        beq      #0x80022d8
080021f8:  19dc        bgt      #0x800222e
080021fa:  5b49        ldr      r1, [pc, #0x16c]  ; =0x40000c00 float 2.00073
080021fc:  a4eb0100    sub.w    r0, r4, r1
08002200:  8c42        cmp      r4, r1
08002202:  4ed0        beq      #0x80022a2
08002204:  09dc        bgt      #0x800221a
08002206:  b4f1804f    cmp.w    r4, #0x40000000
0800220a:  2ed0        beq      #0x800226a
0800220c:  5748        ldr      r0, [pc, #0x15c]  ; =0xbffffc00 float -1.99988
0800220e:  2044        add      r0, r4
08002210:  a0b3        cbz      r0, #0x800227c
08002212:  b0f5806f    cmp.w    r0, #0x400
08002216:  72d1        bne      #0x80022fe
08002218:  3ae0        b        #0x8002290
0800221a:  b0f5806f    cmp.w    r0, #0x400
0800221e:  49d0        beq      #0x80022b4
08002220:  b0f5006f    cmp.w    r0, #0x800
08002224:  4fd0        beq      #0x80022c6
08002226:  b0f5406f    cmp.w    r0, #0xc00
0800222a:  f4d1        bne      #0x8002216
0800222c:  7be0        b        #0x8002326
0800222e:  b0f5983f    cmp.w    r0, #0x13000
08002232:  5bd0        beq      #0x80022ec
08002234:  09dc        bgt      #0x800224a
08002236:  b0f5806f    cmp.w    r0, #0x400
0800223a:  73d0        beq      #0x8002324
0800223c:  b0f5883f    cmp.w    r0, #0x11000
08002240:  0ad0        beq      #0x8002258
08002242:  b0f58c3f    cmp.w    r0, #0x11800
08002246:  5ad1        bne      #0x80022fe
08002248:  47e0        b        #0x80022da
0800224a:  b0f59a3f    cmp.w    r0, #0x13400
0800224e:  57d0        beq      #0x8002300
08002250:  b0f59c3f    cmp.w    r0, #0x13800
08002254:  53d1        bne      #0x80022fe
08002256:  5ce0        b        #0x8002312
08002258:  40f20b30    movw     r0, #0x30b
0800225c:  fff796fc    bl       #0x8001b8c
08002260:  40f20b30    movw     r0, #0x30b
08002264:  fff782fc    bl       #0x8001b6c
08002268:  79e0        b        #0x800235e
0800226a:  4ff48060    mov.w    r0, #0x400
0800226e:  fff78dfc    bl       #0x8001b8c
08002272:  4ff48060    mov.w    r0, #0x400
08002276:  fff779fc    bl       #0x8001b6c
0800227a:  70e0        b        #0x800235e
0800227c:  ffe7        b        #0x800227e
0800227e:  40f20140    movw     r0, #0x401
08002282:  fff783fc    bl       #0x8001b8c
08002286:  40f20140    movw     r0, #0x401
0800228a:  fff76ffc    bl       #0x8001b6c
0800228e:  66e0        b        #0x800235e
08002290:  40f20240    movw     r0, #0x402
08002294:  fff77afc    bl       #0x8001b8c
08002298:  40f20240    movw     r0, #0x402
0800229c:  fff766fc    bl       #0x8001b6c
080022a0:  5de0        b        #0x800235e
080022a2:  40f20340    movw     r0, #0x403
080022a6:  fff771fc    bl       #0x8001b8c
080022aa:  40f20340    movw     r0, #0x403
080022ae:  fff75dfc    bl       #0x8001b6c
080022b2:  54e0        b        #0x800235e
080022b4:  40f20440    movw     r0, #0x404
080022b8:  fff768fc    bl       #0x8001b8c
080022bc:  40f20440    movw     r0, #0x404
080022c0:  fff754fc    bl       #0x8001b6c
080022c4:  4be0        b        #0x800235e
080022c6:  40f20540    movw     r0, #0x405
080022ca:  fff75ffc    bl       #0x8001b8c
080022ce:  40f20540    movw     r0, #0x405
080022d2:  fff74bfc    bl       #0x8001b6c
080022d6:  42e0        b        #0x800235e
080022d8:  2ee0        b        #0x8002338
080022da:  40f20d30    movw     r0, #0x30d
080022de:  fff755fc    bl       #0x8001b8c
080022e2:  40f20d30    movw     r0, #0x30d
080022e6:  fff741fc    bl       #0x8001b6c
080022ea:  38e0        b        #0x800235e
080022ec:  40f21330    movw     r0, #0x313
080022f0:  fff74cfc    bl       #0x8001b8c
080022f4:  40f21330    movw     r0, #0x313
080022f8:  fff738fc    bl       #0x8001b6c
080022fc:  2fe0        b        #0x800235e
080022fe:  2de0        b        #0x800235c
08002300:  4ff44570    mov.w    r0, #0x314
08002304:  fff742fc    bl       #0x8001b8c
08002308:  4ff44570    mov.w    r0, #0x314
0800230c:  fff72efc    bl       #0x8001b6c
08002310:  25e0        b        #0x800235e
08002312:  40f21530    movw     r0, #0x315
08002316:  fff739fc    bl       #0x8001b8c
0800231a:  40f21530    movw     r0, #0x315
0800231e:  fff725fc    bl       #0x8001b6c
08002322:  1ce0        b        #0x800235e
08002324:  11e0        b        #0x800234a
08002326:  40f20640    movw     r0, #0x406
0800232a:  fff72ffc    bl       #0x8001b8c
0800232e:  40f20640    movw     r0, #0x406
08002332:  fff71bfc    bl       #0x8001b6c
08002336:  12e0        b        #0x800235e
08002338:  40f20740    movw     r0, #0x407
0800233c:  fff726fc    bl       #0x8001b8c
08002340:  40f20740    movw     r0, #0x407
08002344:  fff712fc    bl       #0x8001b6c
08002348:  09e0        b        #0x800235e
0800234a:  4ff48160    mov.w    r0, #0x408
0800234e:  fff71dfc    bl       #0x8001b8c
08002352:  4ff48160    mov.w    r0, #0x408
08002356:  fff709fc    bl       #0x8001b6c
0800235a:  00e0        b        #0x800235e
0800235c:  00bf        nop      
0800235e:  00bf        nop      
08002360:  10bd        pop      {r4, pc}
08002362:  0000        .short 0x0000
08002364:  40001c00    .word  0x40001c00  float 2.00171
08002368:  40000c00    .word  0x40000c00  float 2.00073
0800236c:  bffffc00    .word  0xbffffc00  float -1.99988

; ======== timer_timebase_init  called from 800218c
08002370:  0a88        ldrh     r2, [r1]
08002372:  8262        str      r2, [r0, #0x28]
08002374:  204a        ldr      r2, [pc, #0x80]  ; =0x40012c00 TIM1
08002376:  9042        cmp      r0, r2
08002378:  0ed0        beq      #0x8002398
0800237a:  b0f1804f    cmp.w    r0, #0x40000000
0800237e:  0bd0        beq      #0x8002398
08002380:  1e4a        ldr      r2, [pc, #0x78]  ; =0x40000400 TIM3
08002382:  9042        cmp      r0, r2
08002384:  08d0        beq      #0x8002398
08002386:  1e4a        ldr      r2, [pc, #0x78]  ; =0x40000800 TIM4
08002388:  9042        cmp      r0, r2
0800238a:  05d0        beq      #0x8002398
0800238c:  1d4a        ldr      r2, [pc, #0x74]  ; =0x40000c00 float 2.00073
0800238e:  9042        cmp      r0, r2
08002390:  02d0        beq      #0x8002398
08002392:  1d4a        ldr      r2, [pc, #0x74]  ; =0x40013400 float 2.0188
08002394:  9042        cmp      r0, r2
08002396:  0fd1        bne      #0x80023b8
08002398:  0268        ldr      r2, [r0]
0800239a:  22f07002    bic      r2, r2, #0x70
0800239e:  0260        str      r2, [r0]
080023a0:  0268        ldr      r2, [r0]
080023a2:  8b78        ldrb     r3, [r1, #2]
080023a4:  03f06003    and      r3, r3, #0x60
080023a8:  1a43        orrs     r2, r3
080023aa:  0260        str      r2, [r0]
080023ac:  0268        ldr      r2, [r0]
080023ae:  0b79        ldrb     r3, [r1, #4]
080023b0:  03f01003    and      r3, r3, #0x10
080023b4:  1a43        orrs     r2, r3
080023b6:  0260        str      r2, [r0]
080023b8:  8a68        ldr      r2, [r1, #8]
080023ba:  c262        str      r2, [r0, #0x2c]
080023bc:  134a        ldr      r2, [pc, #0x4c]  ; =0x40001000 float 2.00098
080023be:  9042        cmp      r0, r2
080023c0:  0cd0        beq      #0x80023dc
080023c2:  134a        ldr      r2, [pc, #0x4c]  ; =0x40001400 float 2.00122
080023c4:  9042        cmp      r0, r2
080023c6:  09d0        beq      #0x80023dc
080023c8:  0268        ldr      r2, [r0]
080023ca:  22f44072    bic      r2, r2, #0x300
080023ce:  0260        str      r2, [r0]
080023d0:  0268        ldr      r2, [r0]
080023d2:  8b89        ldrh     r3, [r1, #0xc]
080023d4:  03f44073    and      r3, r3, #0x300
080023d8:  1a43        orrs     r2, r3
080023da:  0260        str      r2, [r0]
080023dc:  064a        ldr      r2, [pc, #0x18]  ; =0x40012c00 TIM1
080023de:  9042        cmp      r0, r2
080023e0:  02d0        beq      #0x80023e8
080023e2:  094a        ldr      r2, [pc, #0x24]  ; =0x40013400 float 2.0188
080023e4:  9042        cmp      r0, r2
080023e6:  01d1        bne      #0x80023ec
080023e8:  8a7b        ldrb     r2, [r1, #0xe]
080023ea:  0263        str      r2, [r0, #0x30]
080023ec:  4269        ldr      r2, [r0, #0x14]
080023ee:  42f00102    orr      r2, r2, #1
080023f2:  4261        str      r2, [r0, #0x14]
080023f4:  7047        bx       lr
080023f6:  0000        .short 0x0000
080023f8:  40012c00    .word  0x40012c00  TIM1
080023fc:  40000400    .word  0x40000400  TIM3
08002400:  40000800    .word  0x40000800  TIM4
08002404:  40000c00    .word  0x40000c00  float 2.00073
08002408:  40013400    .word  0x40013400  float 2.0188
0800240c:  40001000    .word  0x40001000  float 2.00098
08002410:  40001400    .word  0x40001400  float 2.00122

; ======== sub_08002414  called from 8002162
08002414:  0021        movs     r1, #0
08002416:  0180        strh     r1, [r0]
08002418:  4180        strh     r1, [r0, #2]
0800241a:  8180        strh     r1, [r0, #4]
0800241c:  4ff6ff71    movw     r1, #0xffff
08002420:  8160        str      r1, [r0, #8]
08002422:  0021        movs     r1, #0
08002424:  8181        strh     r1, [r0, #0xc]
08002426:  8173        strb     r1, [r0, #0xe]
08002428:  7047        bx       lr
0800242a:  0000        .short 0x0000

; ======== sub_0800242c  called from 800123e,800124c
0800242c:  18b1        cbz      r0, #0x8002436
0800242e:  1021        movs     r1, #0x10
08002430:  034a        ldr      r2, [pc, #0xc]  ; =0x40010810 GPIOA+0x10
08002432:  1160        str      r1, [r2]
08002434:  03e0        b        #0x800243e
08002436:  1021        movs     r1, #0x10
08002438:  014a        ldr      r2, [pc, #4]  ; =0x40010810 GPIOA+0x10
0800243a:  121d        adds     r2, r2, #4
0800243c:  1160        str      r1, [r2]
0800243e:  7047        bx       lr
08002440:  40010810    .word  0x40010810  GPIOA+0x10
08002444:  012c02e0    .word  0x012c02e0  
08002448:  01270320    .word  0x01270320  
0800244c:  01220360    .word  0x01220360  
08002450:  011d0380    .word  0x011d0380  
08002454:  011803e0    .word  0x011803e0  
08002458:  01130420    .word  0x01130420  
0800245c:  010e0460    .word  0x010e0460  
08002460:  010904c0    .word  0x010904c0  
08002464:  01040520    .word  0x01040520  
08002468:  00ff0580    .word  0x00ff0580  
0800246c:  00fa0600    .word  0x00fa0600  
08002470:  00f50680    .word  0x00f50680  
08002474:  00f00700    .word  0x00f00700  
08002478:  00eb07a0    .word  0x00eb07a0  
0800247c:  00e60840    .word  0x00e60840  
08002480:  00e108e0    .word  0x00e108e0  
08002484:  00dc09c0    .word  0x00dc09c0  
08002488:  00d70a80    .word  0x00d70a80  
0800248c:  00d20b80    .word  0x00d20b80  
08002490:  00cd0c80    .word  0x00cd0c80  
08002494:  00c80da0    .word  0x00c80da0  
08002498:  00c30f00    .word  0x00c30f00  
0800249c:  00be1060    .word  0x00be1060  
080024a0:  00b911e0    .word  0x00b911e0  
080024a4:  00b41380    .word  0x00b41380  
080024a8:  00af1560    .word  0x00af1560  
080024ac:  00aa1760    .word  0x00aa1760  
080024b0:  00a519a0    .word  0x00a519a0  
080024b4:  00a01c00    .word  0x00a01c00  
080024b8:  009b1ea0    .word  0x009b1ea0  
080024bc:  00962180    .word  0x00962180  
080024c0:  009124a0    .word  0x009124a0  
080024c4:  008c2800    .word  0x008c2800  
080024c8:  00872b80    .word  0x00872b80  
080024cc:  00822f60    .word  0x00822f60  
080024d0:  007d3360    .word  0x007d3360  
080024d4:  007837a0    .word  0x007837a0  
080024d8:  00733c00    .word  0x00733c00  
080024dc:  006e4080    .word  0x006e4080  
080024e0:  00694520    .word  0x00694520  
080024e4:  006449e0    .word  0x006449e0  
080024e8:  005f4e80    .word  0x005f4e80  
080024ec:  005a5320    .word  0x005a5320  
080024f0:  005557c0    .word  0x005557c0  
080024f4:  00505c20    .word  0x00505c20  
080024f8:  004b6040    .word  0x004b6040  
080024fc:  00466420    .word  0x00466420  
08002500:  004167c0    .word  0x004167c0  
08002504:  003c6b20    .word  0x003c6b20  
08002508:  00376e20    .word  0x00376e20  
0800250c:  003270e0    .word  0x003270e0  
08002510:  002d7340    .word  0x002d7340  
08002514:  00287560    .word  0x00287560  
08002518:  00237740    .word  0x00237740  
0800251c:  001e78c0    .word  0x001e78c0  
08002520:  00197a20    .word  0x00197a20  
08002524:  00147b20    .word  0x00147b20  
08002528:  000f7c20    .word  0x000f7c20  
0800252c:  000a7ce0    .word  0x000a7ce0  
08002530:  00057d80    .word  0x00057d80  
08002534:  00007e00    .word  0x00007e00  
08002538:  fffb7e80    .word  0xfffb7e80  
0800253c:  fff67f00    .word  0xfff67f00  
08002540:  fff17f80    .word  0xfff17f80  
08002544:  1814100c    .word  0x1814100c  
08002548:  00403020    .word  0x00403020  
0800254c:  00000000    .word  0x00000000  
08002550:  00000000    .word  0x00000000  
08002554:  00000001    .word  0x00000001  
08002558:  00000000    .word  0x00000000  
0800255c:  00000002    .word  0x00000002  
08002560:  00000000    .word  0x00000000  
08002564:  00000003    .word  0x00000003  
08002568:  00000000    .word  0x00000000  
0800256c:  00000003    .word  0x00000003  
08002570:  00000001    .word  0x00000001  
08002574:  00000004    .word  0x00000004  
08002578:  00000001    .word  0x00000001  
0800257c:  00000005    .word  0x00000005  
08002580:  00000001    .word  0x00000001  
08002584:  00000006    .word  0x00000006  
08002588:  00000001    .word  0x00000001  
0800258c:  00000006    .word  0x00000006  
08002590:  00000002    .word  0x00000002  
08002594:  00000007    .word  0x00000007  
08002598:  00000002    .word  0x00000002  
0800259c:  00000008    .word  0x00000008  
080025a0:  00000002    .word  0x00000002  
080025a4:  00000009    .word  0x00000009  
080025a8:  00000002    .word  0x00000002  
080025ac:  00000009    .word  0x00000009  
080025b0:  00000003    .word  0x00000003  
080025b4:  0000000a    .word  0x0000000a  
080025b8:  00000003    .word  0x00000003  
080025bc:  0000000b    .word  0x0000000b  
080025c0:  00000003    .word  0x00000003  
080025c4:  0000000c    .word  0x0000000c  
080025c8:  00000003    .word  0x00000003  
080025cc:  0000000d    .word  0x0000000d  
080025d0:  00000003    .word  0x00000003  
080025d4:  0000000d    .word  0x0000000d  
080025d8:  00000004    .word  0x00000004  
080025dc:  0000000e    .word  0x0000000e  
080025e0:  00000004    .word  0x00000004  
080025e4:  0000000f    .word  0x0000000f  
080025e8:  00000004    .word  0x00000004  
080025ec:  0000000f    .word  0x0000000f  
080025f0:  00000005    .word  0x00000005  
080025f4:  0000000f    .word  0x0000000f  
080025f8:  00000006    .word  0x00000006  
080025fc:  0000000f    .word  0x0000000f  
08002600:  00000007    .word  0x00000007  
08002604:  08002624    .word  0x08002624  flash
08002608:  20000000    .word  0x20000000  SRAM
0800260c:  0000003c    .word  0x0000003c  
08002610:  0800029c    .word  0x0800029c  flash
08002614:  08002660    .word  0x08002660  
08002618:  2000003c    .word  0x2000003c  SRAM
0800261c:  00000454    .word  0x00000454  
08002620:  080002ac    .word  0x080002ac  flash
08002624:  00000000    .word  0x00000000  
08002628:  00000000    .word  0x00000000  
0800262c:  00000000    .word  0x00000000  
08002630:  00000000    .word  0x00000000  
08002634:  00000000    .word  0x00000000  
08002638:  00000000    .word  0x00000000  
0800263c:  00000000    .word  0x00000000  
08002640:  00000000    .word  0x00000000  
08002644:  00000000    .word  0x00000000  
08002648:  00000000    .word  0x00000000  
0800264c:  00000000    .word  0x00000000  
08002650:  00000000    .word  0x00000000  
08002654:  07270e00    .word  0x07270e00  
08002658:  000007d0    .word  0x000007d0  
0800265c:  00000320    .word  0x00000320  
