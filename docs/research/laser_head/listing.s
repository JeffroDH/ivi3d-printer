; Annotated listing of the IVI laser-head GD32E103TBU6 flash image
; Base 0x08000000, used 0x08000000-0x080022FF, rest 0xFF.
; SHA-256 6afeebc29d283f8d109590eab4eb3afee4b4783fdca098a52ffbbe3a66f3355b
; Capstone Thumb/M-class. TBB cases followed. Peripheral literals annotated.

; -------- vector table --------
08000000:  20000488    .word  0x20000488  SP
08000004:  08000165    .word  0x08000165  Reset
08000008:  080001d9    .word  0x080001d9  NMI
0800000c:  080001d1    .word  0x080001d1  HardFault
08000010:  080001d5    .word  0x080001d5  MemManage
08000014:  080001ad    .word  0x080001ad  BusFault
08000018:  0800026d    .word  0x0800026d  UsageFault
0800001c:  00000000    .word  0x00000000  Reserved7 (unused)
08000020:  00000000    .word  0x00000000  Reserved8 (unused)
08000024:  00000000    .word  0x00000000  Reserved9 (unused)
08000028:  00000000    .word  0x00000000  Reserved10 (unused)
0800002c:  08000207    .word  0x08000207  SVCall
08000030:  080001cf    .word  0x080001cf  DebugMon
08000034:  00000000    .word  0x00000000  Reserved13 (unused)
08000038:  08000205    .word  0x08000205  PendSV
0800003c:  08000209    .word  0x08000209  SysTick
08000040:  0800017f    .word  0x0800017f  WWDG -> Default_Handler
08000044:  0800017f    .word  0x0800017f  PVD -> Default_Handler
08000048:  0800017f    .word  0x0800017f  TAMPER -> Default_Handler
0800004c:  0800017f    .word  0x0800017f  RTC -> Default_Handler
08000050:  0800017f    .word  0x0800017f  FLASH -> Default_Handler
08000054:  0800017f    .word  0x0800017f  RCU -> Default_Handler
08000058:  0800017f    .word  0x0800017f  EXTI0 -> Default_Handler
0800005c:  0800017f    .word  0x0800017f  EXTI1 -> Default_Handler
08000060:  0800017f    .word  0x0800017f  EXTI2 -> Default_Handler
08000064:  0800017f    .word  0x0800017f  EXTI3 -> Default_Handler
08000068:  0800017f    .word  0x0800017f  EXTI4 -> Default_Handler
0800006c:  0800017f    .word  0x0800017f  DMA0_CH0 -> Default_Handler
08000070:  0800017f    .word  0x0800017f  DMA0_CH1 -> Default_Handler
08000074:  0800017f    .word  0x0800017f  DMA0_CH2 -> Default_Handler
08000078:  0800017f    .word  0x0800017f  DMA0_CH3 -> Default_Handler
0800007c:  0800017f    .word  0x0800017f  DMA0_CH4 -> Default_Handler
08000080:  0800017f    .word  0x0800017f  DMA0_CH5 -> Default_Handler
08000084:  0800017f    .word  0x0800017f  DMA0_CH6 -> Default_Handler
08000088:  0800017f    .word  0x0800017f  ADC -> Default_Handler
0800008c:  0800017f    .word  0x0800017f  CAN_TX -> Default_Handler
08000090:  080001b1    .word  0x080001b1  CAN_RX0
08000094:  0800017f    .word  0x0800017f  CAN_RX1 -> Default_Handler
08000098:  0800017f    .word  0x0800017f  CAN_EWMC -> Default_Handler
0800009c:  0800017f    .word  0x0800017f  EXTI5_9 -> Default_Handler
080000a0:  0800017f    .word  0x0800017f  TIMER0_BRK -> Default_Handler
080000a4:  0800017f    .word  0x0800017f  TIMER0_UP -> Default_Handler
080000a8:  0800017f    .word  0x0800017f  TIMER0_TRG -> Default_Handler
080000ac:  0800017f    .word  0x0800017f  TIMER0_CC -> Default_Handler
080000b0:  0800017f    .word  0x0800017f  TIMER1 -> Default_Handler
080000b4:  0800017f    .word  0x0800017f  TIMER2 -> Default_Handler
080000b8:  0800017f    .word  0x0800017f  TIMER3 -> Default_Handler
080000bc:  0800017f    .word  0x0800017f  I2C0_EV -> Default_Handler
080000c0:  0800017f    .word  0x0800017f  I2C0_ER -> Default_Handler
080000c4:  0800017f    .word  0x0800017f  I2C1_EV -> Default_Handler
080000c8:  0800017f    .word  0x0800017f  I2C1_ER -> Default_Handler
080000cc:  0800017f    .word  0x0800017f  SPI0 -> Default_Handler
080000d0:  0800017f    .word  0x0800017f  SPI1 -> Default_Handler
080000d4:  0800017f    .word  0x0800017f  USART0 -> Default_Handler
080000d8:  0800017f    .word  0x0800017f  USART1 -> Default_Handler
080000dc:  0800017f    .word  0x0800017f  USART2 -> Default_Handler
080000e0:  0800017f    .word  0x0800017f  EXTI10_15 -> Default_Handler
080000e4:  0800017f    .word  0x0800017f  RTC_ALARM -> Default_Handler
080000e8:  0800017f    .word  0x0800017f  USBFS_WKUP -> Default_Handler

; -------- 0x08000150 Reset_spin_up  callers=[] --------
08000150:  dff80cd0     ldr.w    sp, [pc, #0xc]
08000154:  00f018f8     bl       #0x8000188  ; __scatterload

; -------- 0x08000158 jump_to_main  callers=['0x80001a0'] --------
08000158:  0048         ldr      r0, [pc, #0]  ; 0x080014ed flash 0x080014ed
0800015a:  0047         bx       r0
0800015c:  080014ed      .word  0x080014ed  flash 0x080014ed
08000160:  20000488      .word  0x20000488  SRAM 0x20000488

; -------- 0x08000164 Reset_Handler  callers=[] --------
08000164:  0648         ldr      r0, [pc, #0x18]  ; 0x08000215 flash 0x08000215
08000166:  8047         blx      r0
08000168:  0648         ldr      r0, [pc, #0x18]  ; 0x08000151 flash 0x08000151
0800016a:  0047         bx       r0
0800016c:  e7fee7fe      .word  0xe7fee7fe  
08000170:  e7fee7fe      .word  0xe7fee7fe  
08000174:  e7fee7fe      .word  0xe7fee7fe  
08000178:  e7fee7fe      .word  0xe7fee7fe  
0800017c:  e7fee7fe      .word  0xe7fee7fe  
08000180:  08000215      .word  0x08000215  flash 0x08000215
08000184:  08000151      .word  0x08000151  flash 0x08000151

; -------- 0x08000188 __scatterload  callers=['0x8000154'] --------
08000188:  064c         ldr      r4, [pc, #0x18]  ; 0x080022a8 flash 0x080022a8
0800018a:  074d         ldr      r5, [pc, #0x1c]  ; 0x080022c8 flash 0x080022c8
0800018c:  06e0         b        #0x800019c
0800018e:  e068         ldr      r0, [r4, #0xc]
08000190:  40f00103     orr      r3, r0, #1
08000194:  94e80700     ldm.w    r4, {r0, r1, r2}
08000198:  9847         blx      r3
0800019a:  1034         adds     r4, #0x10
0800019c:  ac42         cmp      r4, r5
0800019e:  f6d3         blo      #0x800018e
080001a0:  fff7daff     bl       #0x8000158  ; jump_to_main
080001a4:  a822         movs     r2, #0xa8
080001a6:  0008         lsrs     r0, r0, #0x20
080001a8:  c822         movs     r2, #0xc8
080001aa:  0008         lsrs     r0, r0, #0x20

; -------- 0x080001ac BusFault_Handler  callers=[] --------
080001ac:  00bf         nop      
080001ae:  fee7         b        #0x80001ae

; -------- 0x080001b0 CAN_RX0_IRQHandler  callers=[] --------
080001b0:  10b5         push     {r4, lr}
080001b2:  044a         ldr      r2, [pc, #0x10]  ; 0x20000038 SRAM 0x20000038
080001b4:  0021         movs     r1, #0
080001b6:  0448         ldr      r0, [pc, #0x10]  ; 0x40006400 CAN
080001b8:  00f02cfc     bl       #0x8000a14  ; can_receive
080001bc:  00f036ff     bl       #0x800102c  ; can_dispatch
080001c0:  10bd         pop      {r4, pc}
080001c2:  00            .byte
080001c3:  00            .byte
080001c4:  20000038      .word  0x20000038  SRAM 0x20000038
080001c8:  40006400      .word  0x40006400  CAN
080001cc:  47704770      .word  0x47704770  

; -------- 0x080001d0 HardFault_Handler  callers=[] --------
080001d0:  00bf         nop      
080001d2:  fee7         b        #0x80001d2

; -------- 0x080001d4 MemManage_Handler  callers=[] --------
080001d4:  00bf         nop      
080001d6:  fee7         b        #0x80001d6

; -------- 0x080001d8 NMI_Handler  callers=[] --------
080001d8:  7047         bx       lr
080001da:  00            .byte
080001db:  00            .byte

; -------- 0x080001dc   callers=['0x8001ac8', '0x8001aac'] --------
080001dc:  10b5         push     {r4, lr}
080001de:  0028         cmp      r0, #0
080001e0:  07da         bge      #0x80001f2
080001e2:  0a07         lsls     r2, r1, #0x1c
080001e4:  140e         lsrs     r4, r2, #0x18
080001e6:  054a         ldr      r2, [pc, #0x14]  ; 0xe000ed18 
080001e8:  00f00f03     and      r3, r0, #0xf
080001ec:  1b1f         subs     r3, r3, #4
080001ee:  d454         strb     r4, [r2, r3]
080001f0:  03e0         b        #0x80001fa
080001f2:  0a07         lsls     r2, r1, #0x1c
080001f4:  130e         lsrs     r3, r2, #0x18
080001f6:  024a         ldr      r2, [pc, #8]  ; 0xe000e400 NVIC_IPR
080001f8:  1354         strb     r3, [r2, r0]
080001fa:  10bd         pop      {r4, pc}
080001fc:  e000ed18      .word  0xe000ed18  
08000200:  e000e400      .word  0xe000e400  NVIC_IPR

; -------- 0x08000204 PendSV_Handler  callers=[] --------
08000204:  7047         bx       lr

; -------- 0x08000206 SVCall_Handler  callers=[] --------
08000206:  7047         bx       lr

; -------- 0x08000208 SysTick_Handler  callers=[] --------
08000208:  10b5         push     {r4, lr}
0800020a:  00f0bfff     bl       #0x800118c
0800020e:  01f067fc     bl       #0x8001ae0  ; systick_inc_millis
08000212:  10bd         pop      {r4, pc}

; -------- 0x08000214 SystemInit  callers=[] --------
08000214:  10b5         push     {r4, lr}
08000216:  1248         ldr      r0, [pc, #0x48]  ; 0xe000ed88 CPACR
08000218:  0068         ldr      r0, [r0]
0800021a:  40f47000     orr      r0, r0, #0xf00000
0800021e:  1049         ldr      r1, [pc, #0x40]  ; 0xe000ed88 CPACR
08000220:  0860         str      r0, [r1]
08000222:  1048         ldr      r0, [pc, #0x40]  ; 0x40021000 RCU
08000224:  0068         ldr      r0, [r0]
08000226:  40f00100     orr      r0, r0, #1
0800022a:  0e49         ldr      r1, [pc, #0x38]  ; 0x40021000 RCU
0800022c:  0860         str      r0, [r1]
0800022e:  0020         movs     r0, #0
08000230:  4860         str      r0, [r1, #4]
08000232:  c862         str      r0, [r1, #0x2c]
08000234:  0846         mov      r0, r1
08000236:  0068         ldr      r0, [r0]
08000238:  0b49         ldr      r1, [pc, #0x2c]  ; 0xeaf6ffff 
0800023a:  0840         ands     r0, r1
0800023c:  0949         ldr      r1, [pc, #0x24]  ; 0x40021000 RCU
0800023e:  0860         str      r0, [r1]
08000240:  4ff47f00     mov.w    r0, #0xff0000
08000244:  8860         str      r0, [r1, #8]
08000246:  0846         mov      r0, r1
08000248:  0068         ldr      r0, [r0]
0800024a:  20f48020     bic      r0, r0, #0x40000
0800024e:  0860         str      r0, [r1]
08000250:  01f014fc     bl       #0x8001a7c  ; system_clock_config
08000254:  0021         movs     r1, #0
08000256:  4ff00060     mov.w    r0, #0x8000000
0800025a:  01f0fbf9     bl       #0x8001654
0800025e:  10bd         pop      {r4, pc}
08000260:  e000ed88      .word  0xe000ed88  CPACR
08000264:  40021000      .word  0x40021000  RCU
08000268:  eaf6ffff      .word  0xeaf6ffff  

; -------- 0x0800026c UsageFault_Handler  callers=[] --------
0800026c:  00bf         nop      
0800026e:  fee7         b        #0x800026e
08000270:  c808e002      .word  0xc808e002  
08000274:  c1081f12      .word  0xc1081f12  
08000278:  d1fa2a00      .word  0xd1fa2a00  
0800027c:  47704770      .word  0x47704770  
08000280:  e0012000      .word  0xe0012000  
08000284:  1f12c101      .word  0x1f12c101  
08000288:  d1fb2a00      .word  0xd1fb2a00  
0800028c:  68814770      .word  0x68814770  
08000290:  41f00801     orr      r1, r1, #8
08000294:  8160         str      r1, [r0, #8]
08000296:  00bf         nop      
08000298:  8168         ldr      r1, [r0, #8]
0800029a:  01f00801     and      r1, r1, #8
0800029e:  0029         cmp      r1, #0
080002a0:  fad1         bne      #0x8000298
080002a2:  8168         ldr      r1, [r0, #8]
080002a4:  41f00401     orr      r1, r1, #4
080002a8:  8160         str      r1, [r0, #8]
080002aa:  00bf         nop      
080002ac:  8168         ldr      r1, [r0, #8]
080002ae:  01f00401     and      r1, r1, #4
080002b2:  0029         cmp      r1, #0
080002b4:  fad1         bne      #0x80002ac
080002b6:  7047         bx       lr

; -------- 0x080002b8   callers=['0x8000366'] --------
080002b8:  30b5         push     {r4, r5, lr}
080002ba:  0129         cmp      r1, #1
080002bc:  02d0         beq      #0x80002c4
080002be:  0229         cmp      r1, #2
080002c0:  1ad1         bne      #0x80002f8
080002c2:  0ce0         b        #0x80002de
080002c4:  c36a         ldr      r3, [r0, #0x2c]
080002c6:  23f47003     bic      r3, r3, #0xf00000
080002ca:  c362         str      r3, [r0, #0x2c]
080002cc:  c36a         ldr      r3, [r0, #0x2c]
080002ce:  541e         subs     r4, r2, #1
080002d0:  4ff47005     mov.w    r5, #0xf00000
080002d4:  05ea0454     and.w    r4, r5, r4, lsl #20
080002d8:  2343         orrs     r3, r4
080002da:  c362         str      r3, [r0, #0x2c]
080002dc:  0de0         b        #0x80002fa
080002de:  836b         ldr      r3, [r0, #0x38]
080002e0:  23f44013     bic      r3, r3, #0x300000
080002e4:  8363         str      r3, [r0, #0x38]
080002e6:  836b         ldr      r3, [r0, #0x38]
080002e8:  541e         subs     r4, r2, #1
080002ea:  4ff44015     mov.w    r5, #0x300000
080002ee:  05ea0454     and.w    r4, r5, r4, lsl #20
080002f2:  2343         orrs     r3, r4
080002f4:  8363         str      r3, [r0, #0x38]
080002f6:  00e0         b        #0x80002fa
080002f8:  00bf         nop      
080002fa:  00bf         nop      
080002fc:  30bd         pop      {r4, r5, pc}
080002fe:  00            .byte
080002ff:  00            .byte

; -------- 0x08000300 adc_read_channel  callers=['0x800184c'] --------
08000300:  10b5         push     {r4, lr}
08000302:  0446         mov      r4, r0
08000304:  0123         movs     r3, #1
08000306:  2246         mov      r2, r4
08000308:  0021         movs     r1, #0
0800030a:  0b48         ldr      r0, [pc, #0x2c]  ; 0x40012400 ADC1
0800030c:  00f0aaf8     bl       #0x8000464
08000310:  0121         movs     r1, #1
08000312:  0948         ldr      r0, [pc, #0x24]  ; 0x40012400 ADC1
08000314:  00f000f9     bl       #0x8000518
08000318:  00bf         nop      
0800031a:  0221         movs     r1, #2
0800031c:  0648         ldr      r0, [pc, #0x18]  ; 0x40012400 ADC1
0800031e:  00f08cf8     bl       #0x800043a
08000322:  0028         cmp      r0, #0
08000324:  f9d0         beq      #0x800031a
08000326:  0221         movs     r1, #2
08000328:  0348         ldr      r0, [pc, #0xc]  ; 0x40012400 ADC1
0800032a:  00f082f8     bl       #0x8000432
0800032e:  0248         ldr      r0, [pc, #8]  ; 0x40012400 ADC1
08000330:  00f0eef8     bl       #0x8000510
08000334:  10bd         pop      {r4, pc}
08000336:  00            .byte
08000337:  00            .byte
08000338:  40012400      .word  0x40012400  ADC1

; -------- 0x0800033c adc_pa0_init  callers=['0x800053c'] --------
0800033c:  10b5         push     {r4, lr}
0800033e:  0123         movs     r3, #1
08000340:  0422         movs     r2, #4
08000342:  0021         movs     r1, #0
08000344:  1348         ldr      r0, [pc, #0x4c]  ; 0x40010800 GPIOA
08000346:  01f053f8     bl       #0x80013f0  ; gpio_init
0800034a:  40f20960     movw     r0, #0x609
0800034e:  01f04bfa     bl       #0x80017e8  ; rcu_periph_clock_enable
08000352:  0020         movs     r0, #0
08000354:  00f078f8     bl       #0x8000448
08000358:  0021         movs     r1, #0
0800035a:  0f48         ldr      r0, [pc, #0x3c]  ; 0x40012400 ADC1
0800035c:  00f01ef8     bl       #0x800039c
08000360:  0122         movs     r2, #1
08000362:  1146         mov      r1, r2
08000364:  0c48         ldr      r0, [pc, #0x30]  ; 0x40012400 ADC1
08000366:  fff7a7ff     bl       #0x80002b8
0800036a:  4ff46022     mov.w    r2, #0xe0000
0800036e:  0121         movs     r1, #1
08000370:  0948         ldr      r0, [pc, #0x24]  ; 0x40012400 ADC1
08000372:  00f046f8     bl       #0x8000402
08000376:  0122         movs     r2, #1
08000378:  1146         mov      r1, r2
0800037a:  0748         ldr      r0, [pc, #0x1c]  ; 0x40012400 ADC1
0800037c:  00f022f8     bl       #0x80003c4
08000380:  0548         ldr      r0, [pc, #0x14]  ; 0x40012400 ADC1
08000382:  00f016f8     bl       #0x80003b2
08000386:  0120         movs     r0, #1
08000388:  00f0f6fe     bl       #0x8001178
0800038c:  0248         ldr      r0, [pc, #8]  ; 0x40012400 ADC1
0800038e:  fff77eff     bl       #0x800028e
08000392:  10bd         pop      {r4, pc}
08000394:  40010800      .word  0x40010800  GPIOA
08000398:  40012400      .word  0x40012400  ADC1

; -------- 0x0800039c   callers=['0x800035c'] --------
0800039c:  21b1         cbz      r1, #0x80003a8
0800039e:  8268         ldr      r2, [r0, #8]
080003a0:  42f40062     orr      r2, r2, #0x800
080003a4:  8260         str      r2, [r0, #8]
080003a6:  03e0         b        #0x80003b0
080003a8:  8268         ldr      r2, [r0, #8]
080003aa:  22f40062     bic      r2, r2, #0x800
080003ae:  8260         str      r2, [r0, #8]
080003b0:  7047         bx       lr

; -------- 0x080003b2   callers=['0x8000382'] --------
080003b2:  8168         ldr      r1, [r0, #8]
080003b4:  01f00101     and      r1, r1, #1
080003b8:  19b9         cbnz     r1, #0x80003c2
080003ba:  8168         ldr      r1, [r0, #8]
080003bc:  41f00101     orr      r1, r1, #1
080003c0:  8160         str      r1, [r0, #8]
080003c2:  7047         bx       lr

; -------- 0x080003c4   callers=['0x800037c'] --------
080003c4:  72b1         cbz      r2, #0x80003e4
080003c6:  01f00103     and      r3, r1, #1
080003ca:  1bb1         cbz      r3, #0x80003d4
080003cc:  8368         ldr      r3, [r0, #8]
080003ce:  43f48013     orr      r3, r3, #0x100000
080003d2:  8360         str      r3, [r0, #8]
080003d4:  01f00203     and      r3, r1, #2
080003d8:  93b1         cbz      r3, #0x8000400
080003da:  8368         ldr      r3, [r0, #8]
080003dc:  43f40043     orr      r3, r3, #0x8000
080003e0:  8360         str      r3, [r0, #8]
080003e2:  0de0         b        #0x8000400
080003e4:  01f00103     and      r3, r1, #1
080003e8:  1bb1         cbz      r3, #0x80003f2
080003ea:  8368         ldr      r3, [r0, #8]
080003ec:  23f48013     bic      r3, r3, #0x100000
080003f0:  8360         str      r3, [r0, #8]
080003f2:  01f00203     and      r3, r1, #2
080003f6:  1bb1         cbz      r3, #0x8000400
080003f8:  8368         ldr      r3, [r0, #8]
080003fa:  23f40043     bic      r3, r3, #0x8000
080003fe:  8360         str      r3, [r0, #8]
08000400:  7047         bx       lr

; -------- 0x08000402   callers=['0x8000372'] --------
08000402:  0129         cmp      r1, #1
08000404:  02d0         beq      #0x800040c
08000406:  0229         cmp      r1, #2
08000408:  10d1         bne      #0x800042c
0800040a:  07e0         b        #0x800041c
0800040c:  8368         ldr      r3, [r0, #8]
0800040e:  23f46023     bic      r3, r3, #0xe0000
08000412:  8360         str      r3, [r0, #8]
08000414:  8368         ldr      r3, [r0, #8]
08000416:  1343         orrs     r3, r2
08000418:  8360         str      r3, [r0, #8]
0800041a:  08e0         b        #0x800042e
0800041c:  8368         ldr      r3, [r0, #8]
0800041e:  23f4e043     bic      r3, r3, #0x7000
08000422:  8360         str      r3, [r0, #8]
08000424:  8368         ldr      r3, [r0, #8]
08000426:  1343         orrs     r3, r2
08000428:  8360         str      r3, [r0, #8]
0800042a:  00e0         b        #0x800042e
0800042c:  00bf         nop      
0800042e:  00bf         nop      
08000430:  7047         bx       lr

; -------- 0x08000432   callers=['0x800032a'] --------
08000432:  0268         ldr      r2, [r0]
08000434:  8a43         bics     r2, r1
08000436:  0260         str      r2, [r0]
08000438:  7047         bx       lr

; -------- 0x0800043a   callers=['0x800031e'] --------
0800043a:  0246         mov      r2, r0
0800043c:  0020         movs     r0, #0
0800043e:  1368         ldr      r3, [r2]
08000440:  0b40         ands     r3, r1
08000442:  03b1         cbz      r3, #0x8000446
08000444:  0120         movs     r0, #1
08000446:  7047         bx       lr

; -------- 0x08000448   callers=['0x8000354'] --------
08000448:  0549         ldr      r1, [pc, #0x14]  ; 0x40012404 ADC1+0x4
0800044a:  0968         ldr      r1, [r1]
0800044c:  21f47021     bic      r1, r1, #0xf0000
08000450:  034a         ldr      r2, [pc, #0xc]  ; 0x40012404 ADC1+0x4
08000452:  1160         str      r1, [r2]
08000454:  1146         mov      r1, r2
08000456:  0968         ldr      r1, [r1]
08000458:  0143         orrs     r1, r0
0800045a:  1160         str      r1, [r2]
0800045c:  7047         bx       lr
0800045e:  00            .byte
0800045f:  00            .byte
08000460:  40012404      .word  0x40012404  ADC1+0x4

; -------- 0x08000464   callers=['0x800030c'] --------
08000464:  f0b5         push     {r4, r5, r6, r7, lr}
08000466:  1d46         mov      r5, r3
08000468:  0629         cmp      r1, #6
0800046a:  0cda         bge      #0x8000486
0800046c:  436b         ldr      r3, [r0, #0x34]
0800046e:  01eb8107     add.w    r7, r1, r1, lsl #2
08000472:  1f26         movs     r6, #0x1f
08000474:  be40         lsls     r6, r7
08000476:  b343         bics     r3, r6
08000478:  01eb8106     add.w    r6, r1, r1, lsl #2
0800047c:  02fa06f6     lsl.w    r6, r2, r6
08000480:  3343         orrs     r3, r6
08000482:  4363         str      r3, [r0, #0x34]
08000484:  22e0         b        #0x80004cc
08000486:  0c29         cmp      r1, #0xc
08000488:  0eda         bge      #0x80004a8
0800048a:  036b         ldr      r3, [r0, #0x30]
0800048c:  8e1f         subs     r6, r1, #6
0800048e:  06eb8607     add.w    r7, r6, r6, lsl #2
08000492:  1f26         movs     r6, #0x1f
08000494:  be40         lsls     r6, r7
08000496:  b343         bics     r3, r6
08000498:  8e1f         subs     r6, r1, #6
0800049a:  06eb8606     add.w    r6, r6, r6, lsl #2
0800049e:  02fa06f6     lsl.w    r6, r2, r6
080004a2:  3343         orrs     r3, r6
080004a4:  0363         str      r3, [r0, #0x30]
080004a6:  11e0         b        #0x80004cc
080004a8:  1029         cmp      r1, #0x10
080004aa:  0fda         bge      #0x80004cc
080004ac:  c36a         ldr      r3, [r0, #0x2c]
080004ae:  a1f10c06     sub.w    r6, r1, #0xc
080004b2:  06eb8607     add.w    r7, r6, r6, lsl #2
080004b6:  1f26         movs     r6, #0x1f
080004b8:  be40         lsls     r6, r7
080004ba:  b343         bics     r3, r6
080004bc:  a1f10c06     sub.w    r6, r1, #0xc
080004c0:  06eb8606     add.w    r6, r6, r6, lsl #2
080004c4:  02fa06f6     lsl.w    r6, r2, r6
080004c8:  3343         orrs     r3, r6
080004ca:  c362         str      r3, [r0, #0x2c]
080004cc:  0a2a         cmp      r2, #0xa
080004ce:  0cda         bge      #0x80004ea
080004d0:  0469         ldr      r4, [r0, #0x10]
080004d2:  02eb4207     add.w    r7, r2, r2, lsl #1
080004d6:  0726         movs     r6, #7
080004d8:  be40         lsls     r6, r7
080004da:  b443         bics     r4, r6
080004dc:  02eb4206     add.w    r6, r2, r2, lsl #1
080004e0:  05fa06f6     lsl.w    r6, r5, r6
080004e4:  3443         orrs     r4, r6
080004e6:  0461         str      r4, [r0, #0x10]
080004e8:  11e0         b        #0x800050e
080004ea:  122a         cmp      r2, #0x12
080004ec:  0fda         bge      #0x800050e
080004ee:  c468         ldr      r4, [r0, #0xc]
080004f0:  a2f10a06     sub.w    r6, r2, #0xa
080004f4:  06eb4607     add.w    r7, r6, r6, lsl #1
080004f8:  0726         movs     r6, #7
080004fa:  be40         lsls     r6, r7
080004fc:  b443         bics     r4, r6
080004fe:  a2f10a06     sub.w    r6, r2, #0xa
08000502:  06eb4606     add.w    r6, r6, r6, lsl #1
08000506:  05fa06f6     lsl.w    r6, r5, r6
0800050a:  3443         orrs     r4, r6
0800050c:  c460         str      r4, [r0, #0xc]
0800050e:  f0bd         pop      {r4, r5, r6, r7, pc}

; -------- 0x08000510   callers=['0x8000330'] --------
08000510:  0146         mov      r1, r0
08000512:  c86c         ldr      r0, [r1, #0x4c]
08000514:  80b2         uxth     r0, r0
08000516:  7047         bx       lr

; -------- 0x08000518   callers=['0x8000314'] --------
08000518:  01f00102     and      r2, r1, #1
0800051c:  1ab1         cbz      r2, #0x8000526
0800051e:  8268         ldr      r2, [r0, #8]
08000520:  42f48002     orr      r2, r2, #0x400000
08000524:  8260         str      r2, [r0, #8]
08000526:  01f00202     and      r2, r1, #2
0800052a:  1ab1         cbz      r2, #0x8000534
0800052c:  8268         ldr      r2, [r0, #8]
0800052e:  42f40012     orr      r2, r2, #0x200000
08000532:  8260         str      r2, [r0, #8]
08000534:  7047         bx       lr

; -------- 0x08000536 gpio_board_init  callers=['0x80014f8'] --------
08000536:  10b5         push     {r4, lr}
08000538:  00f00cff     bl       #0x8001354  ; gpio_init_PB6_fan
0800053c:  fff7fefe     bl       #0x800033c  ; adc_pa0_init
08000540:  00f0b6ff     bl       #0x80014b0  ; gpio_init_PA6_led
08000544:  10bd         pop      {r4, pc}
08000546:  00            .byte
08000547:  00            .byte

; -------- 0x08000548 can_filter_start_bank  callers=['0x80005c0'] --------
08000548:  0c49         ldr      r1, [pc, #0x30]  ; 0x40006600 CAN_FCTL
0800054a:  0968         ldr      r1, [r1]
0800054c:  41f00101     orr      r1, r1, #1
08000550:  0a4a         ldr      r2, [pc, #0x28]  ; 0x40006600 CAN_FCTL
08000552:  1160         str      r1, [r2]
08000554:  1146         mov      r1, r2
08000556:  0968         ldr      r1, [r1]
08000558:  21f47c51     bic      r1, r1, #0x3f00
0800055c:  1160         str      r1, [r2]
0800055e:  1146         mov      r1, r2
08000560:  0968         ldr      r1, [r1]
08000562:  4ff47c52     mov.w    r2, #0x3f00
08000566:  02ea0022     and.w    r2, r2, r0, lsl #8
0800056a:  1143         orrs     r1, r2
0800056c:  034a         ldr      r2, [pc, #0xc]  ; 0x40006600 CAN_FCTL
0800056e:  1160         str      r1, [r2]
08000570:  1146         mov      r1, r2
08000572:  0968         ldr      r1, [r1]
08000574:  21f00101     bic      r1, r1, #1
08000578:  1160         str      r1, [r2]
0800057a:  7047         bx       lr
0800057c:  40006600      .word  0x40006600  CAN_FCTL

; -------- 0x08000580 can_init_500k  callers=['0x80014f4'] --------
08000580:  0eb5         push     {r1, r2, r3, lr}
08000582:  6946         mov      r1, sp
08000584:  0020         movs     r0, #0
08000586:  00f08bfc     bl       #0x8000ea0  ; can_struct_init
0800058a:  1748         ldr      r0, [pc, #0x5c]  ; 0x40006400 CAN
0800058c:  00f030f8     bl       #0x80005f0  ; can_deinit
08000590:  0020         movs     r0, #0
08000592:  8df80400     strb.w   r0, [sp, #4]
08000596:  8df80500     strb.w   r0, [sp, #5]
0800059a:  8df80600     strb.w   r0, [sp, #6]
0800059e:  8df80700     strb.w   r0, [sp, #7]
080005a2:  8df80800     strb.w   r0, [sp, #8]
080005a6:  8df80900     strb.w   r0, [sp, #9]
080005aa:  8df80000     strb.w   r0, [sp]
080005ae:  6946         mov      r1, sp
080005b0:  0d48         ldr      r0, [pc, #0x34]  ; 0x40006400 CAN
080005b2:  00f08ff9     bl       #0x80008d4  ; can_init
080005b6:  0d49         ldr      r1, [pc, #0x34]  ; 0x0007a120 const 500000
080005b8:  0b48         ldr      r0, [pc, #0x2c]  ; 0x40006400 CAN
080005ba:  00f03ff9     bl       #0x800083c  ; can_set_baudrate
080005be:  0e20         movs     r0, #0xe
080005c0:  fff7c2ff     bl       #0x8000548  ; can_filter_start_bank
080005c4:  0023         movs     r3, #0
080005c6:  1a46         mov      r2, r3
080005c8:  1946         mov      r1, r3
080005ca:  4af6bb20     movw     r0, #0xaabb
080005ce:  00f0b1f8     bl       #0x8000734  ; can_filter_config
080005d2:  0022         movs     r2, #0
080005d4:  1146         mov      r1, r2
080005d6:  1420         movs     r0, #0x14
080005d8:  00f0dcff     bl       #0x8001594  ; nvic_enable_irq
080005dc:  0221         movs     r1, #2
080005de:  0248         ldr      r0, [pc, #8]  ; 0x40006400 CAN
080005e0:  00f014fa     bl       #0x8000a0c  ; can_interrupt_enable
080005e4:  0ebd         pop      {r1, r2, r3, pc}
080005e6:  00            .byte
080005e7:  00            .byte
080005e8:  40006400      .word  0x40006400  CAN
080005ec:  0007a120      .word  0x0007a120  const 500000

; -------- 0x080005f0 can_deinit  callers=['0x800058c'] --------
080005f0:  10b5         push     {r4, lr}
080005f2:  0446         mov      r4, r0
080005f4:  0a48         ldr      r0, [pc, #0x28]  ; 0x40006400 CAN
080005f6:  8442         cmp      r4, r0
080005f8:  08d1         bne      #0x800060c
080005fa:  40f21940     movw     r0, #0x419
080005fe:  01f013f9     bl       #0x8001828  ; rcu_periph_reset_disable?
08000602:  40f21940     movw     r0, #0x419
08000606:  01f0fff8     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
0800060a:  07e0         b        #0x800061c
0800060c:  40f21a40     movw     r0, #0x41a
08000610:  01f00af9     bl       #0x8001828  ; rcu_periph_reset_disable?
08000614:  40f21a40     movw     r0, #0x41a
08000618:  01f0f6f8     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
0800061c:  10bd         pop      {r4, pc}
0800061e:  00            .byte
0800061f:  00            .byte
08000620:  40006400      .word  0x40006400  CAN

; -------- 0x08000624   callers=['0x8000834'] --------
08000624:  10b5         push     {r4, lr}
08000626:  0021         movs     r1, #0
08000628:  837a         ldrb     r3, [r0, #0xa]
0800062a:  0122         movs     r2, #1
0800062c:  02fa03f1     lsl.w    r1, r2, r3
08000630:  3e4a         ldr      r2, [pc, #0xf8]  ; 0x40006600 CAN_FCTL
08000632:  1268         ldr      r2, [r2]
08000634:  42f00102     orr      r2, r2, #1
08000638:  3c4b         ldr      r3, [pc, #0xf0]  ; 0x40006600 CAN_FCTL
0800063a:  1a60         str      r2, [r3]
0800063c:  3b4a         ldr      r2, [pc, #0xec]  ; 0x40006600 CAN_FCTL
0800063e:  1c32         adds     r2, #0x1c
08000640:  1268         ldr      r2, [r2]
08000642:  8a43         bics     r2, r1
08000644:  394b         ldr      r3, [pc, #0xe4]  ; 0x40006600 CAN_FCTL
08000646:  1c33         adds     r3, #0x1c
08000648:  1a60         str      r2, [r3]
0800064a:  c289         ldrh     r2, [r0, #0xe]
0800064c:  dab9         cbnz     r2, #0x8000686
0800064e:  374a         ldr      r2, [pc, #0xdc]  ; 0x40006600 CAN_FCTL
08000650:  0c32         adds     r2, #0xc
08000652:  1268         ldr      r2, [r2]
08000654:  8a43         bics     r2, r1
08000656:  354b         ldr      r3, [pc, #0xd4]  ; 0x40006600 CAN_FCTL
08000658:  0c33         adds     r3, #0xc
0800065a:  1a60         str      r2, [r3]
0800065c:  c288         ldrh     r2, [r0, #6]
0800065e:  344b         ldr      r3, [pc, #0xd0]  ; 0xffff0000 
08000660:  03ea0242     and.w    r2, r3, r2, lsl #16
08000664:  4388         ldrh     r3, [r0, #2]
08000666:  1a43         orrs     r2, r3
08000668:  4389         ldrh     r3, [r0, #0xa]
0800066a:  304c         ldr      r4, [pc, #0xc0]  ; 0x40006600 CAN_FCTL
0800066c:  4034         adds     r4, #0x40
0800066e:  44f83320     str.w    r2, [r4, r3, lsl #3]
08000672:  8288         ldrh     r2, [r0, #4]
08000674:  2e4b         ldr      r3, [pc, #0xb8]  ; 0xffff0000 
08000676:  03ea0242     and.w    r2, r3, r2, lsl #16
0800067a:  0388         ldrh     r3, [r0]
0800067c:  1a43         orrs     r2, r3
0800067e:  4389         ldrh     r3, [r0, #0xa]
08000680:  04ebc303     add.w    r3, r4, r3, lsl #3
08000684:  5a60         str      r2, [r3, #4]
08000686:  c289         ldrh     r2, [r0, #0xe]
08000688:  012a         cmp      r2, #1
0800068a:  1bd1         bne      #0x80006c4
0800068c:  274a         ldr      r2, [pc, #0x9c]  ; 0x40006600 CAN_FCTL
0800068e:  0c32         adds     r2, #0xc
08000690:  1268         ldr      r2, [r2]
08000692:  0a43         orrs     r2, r1
08000694:  254b         ldr      r3, [pc, #0x94]  ; 0x40006600 CAN_FCTL
08000696:  0c33         adds     r3, #0xc
08000698:  1a60         str      r2, [r3]
0800069a:  0288         ldrh     r2, [r0]
0800069c:  244b         ldr      r3, [pc, #0x90]  ; 0xffff0000 
0800069e:  03ea0242     and.w    r2, r3, r2, lsl #16
080006a2:  4388         ldrh     r3, [r0, #2]
080006a4:  1a43         orrs     r2, r3
080006a6:  4389         ldrh     r3, [r0, #0xa]
080006a8:  204c         ldr      r4, [pc, #0x80]  ; 0x40006600 CAN_FCTL
080006aa:  4034         adds     r4, #0x40
080006ac:  44f83320     str.w    r2, [r4, r3, lsl #3]
080006b0:  8288         ldrh     r2, [r0, #4]
080006b2:  1f4b         ldr      r3, [pc, #0x7c]  ; 0xffff0000 
080006b4:  03ea0242     and.w    r2, r3, r2, lsl #16
080006b8:  c388         ldrh     r3, [r0, #6]
080006ba:  1a43         orrs     r2, r3
080006bc:  4389         ldrh     r3, [r0, #0xa]
080006be:  04ebc303     add.w    r3, r4, r3, lsl #3
080006c2:  5a60         str      r2, [r3, #4]
080006c4:  8289         ldrh     r2, [r0, #0xc]
080006c6:  3ab9         cbnz     r2, #0x80006d8
080006c8:  184a         ldr      r2, [pc, #0x60]  ; 0x40006600 CAN_FCTL
080006ca:  121d         adds     r2, r2, #4
080006cc:  1268         ldr      r2, [r2]
080006ce:  8a43         bics     r2, r1
080006d0:  164b         ldr      r3, [pc, #0x58]  ; 0x40006600 CAN_FCTL
080006d2:  1b1d         adds     r3, r3, #4
080006d4:  1a60         str      r2, [r3]
080006d6:  06e0         b        #0x80006e6
080006d8:  144a         ldr      r2, [pc, #0x50]  ; 0x40006600 CAN_FCTL
080006da:  121d         adds     r2, r2, #4
080006dc:  1268         ldr      r2, [r2]
080006de:  0a43         orrs     r2, r1
080006e0:  124b         ldr      r3, [pc, #0x48]  ; 0x40006600 CAN_FCTL
080006e2:  1b1d         adds     r3, r3, #4
080006e4:  1a60         str      r2, [r3]
080006e6:  0289         ldrh     r2, [r0, #8]
080006e8:  3ab9         cbnz     r2, #0x80006fa
080006ea:  104a         ldr      r2, [pc, #0x40]  ; 0x40006600 CAN_FCTL
080006ec:  1432         adds     r2, #0x14
080006ee:  1268         ldr      r2, [r2]
080006f0:  8a43         bics     r2, r1
080006f2:  0e4b         ldr      r3, [pc, #0x38]  ; 0x40006600 CAN_FCTL
080006f4:  1433         adds     r3, #0x14
080006f6:  1a60         str      r2, [r3]
080006f8:  06e0         b        #0x8000708
080006fa:  0c4a         ldr      r2, [pc, #0x30]  ; 0x40006600 CAN_FCTL
080006fc:  1432         adds     r2, #0x14
080006fe:  1268         ldr      r2, [r2]
08000700:  0a43         orrs     r2, r1
08000702:  0a4b         ldr      r3, [pc, #0x28]  ; 0x40006600 CAN_FCTL
08000704:  1433         adds     r3, #0x14
08000706:  1a60         str      r2, [r3]
08000708:  027c         ldrb     r2, [r0, #0x10]
0800070a:  012a         cmp      r2, #1
0800070c:  06d1         bne      #0x800071c
0800070e:  074a         ldr      r2, [pc, #0x1c]  ; 0x40006600 CAN_FCTL
08000710:  1c32         adds     r2, #0x1c
08000712:  1268         ldr      r2, [r2]
08000714:  0a43         orrs     r2, r1
08000716:  054b         ldr      r3, [pc, #0x14]  ; 0x40006600 CAN_FCTL
08000718:  1c33         adds     r3, #0x1c
0800071a:  1a60         str      r2, [r3]
0800071c:  034a         ldr      r2, [pc, #0xc]  ; 0x40006600 CAN_FCTL
0800071e:  1268         ldr      r2, [r2]
08000720:  22f00102     bic      r2, r2, #1
08000724:  014b         ldr      r3, [pc, #4]  ; 0x40006600 CAN_FCTL
08000726:  1a60         str      r2, [r3]
08000728:  10bd         pop      {r4, pc}
0800072a:  00            .byte
0800072b:  00            .byte
0800072c:  40006600      .word  0x40006600  CAN_FCTL
08000730:  ffff0000      .word  0xffff0000  

; -------- 0x08000734 can_filter_config  callers=['0x80005ce'] --------
08000734:  f0b5         push     {r4, r5, r6, r7, lr}
08000736:  85b0         sub      sp, #0x14
08000738:  0446         mov      r4, r0
0800073a:  0d46         mov      r5, r1
0800073c:  1646         mov      r6, r2
0800073e:  1f46         mov      r7, r3
08000740:  6946         mov      r1, sp
08000742:  0120         movs     r0, #1
08000744:  00f0acfb     bl       #0x8000ea0  ; can_struct_init
08000748:  adf80a70     strh.w   r7, [sp, #0xa]
0800074c:  0020         movs     r0, #0
0800074e:  adf80c00     strh.w   r0, [sp, #0xc]
08000752:  0120         movs     r0, #1
08000754:  adf80e00     strh.w   r0, [sp, #0xe]
08000758:  8df81000     strb.w   r0, [sp, #0x10]
0800075c:  36b1         cbz      r6, #0x800076c
0800075e:  012e         cmp      r6, #1
08000760:  1ad0         beq      #0x8000798
08000762:  022e         cmp      r6, #2
08000764:  2ed0         beq      #0x80007c4
08000766:  032e         cmp      r6, #3
08000768:  60d1         bne      #0x800082c
0800076a:  45e0         b        #0x80007f8
0800076c:  0020         movs     r0, #0
0800076e:  adf80800     strh.w   r0, [sp, #8]
08000772:  4ff6ff70     movw     r0, #0xffff
08000776:  00ea4410     and.w    r0, r0, r4, lsl #5
0800077a:  adf80000     strh.w   r0, [sp]
0800077e:  0020         movs     r0, #0
08000780:  adf80200     strh.w   r0, [sp, #2]
08000784:  4ff6ff70     movw     r0, #0xffff
08000788:  00ea4510     and.w    r0, r0, r5, lsl #5
0800078c:  adf80400     strh.w   r0, [sp, #4]
08000790:  0020         movs     r0, #0
08000792:  adf80600     strh.w   r0, [sp, #6]
08000796:  4be0         b        #0x8000830
08000798:  0120         movs     r0, #1
0800079a:  adf80800     strh.w   r0, [sp, #8]
0800079e:  4ff6ff70     movw     r0, #0xffff
080007a2:  00ea4410     and.w    r0, r0, r4, lsl #5
080007a6:  adf80000     strh.w   r0, [sp]
080007aa:  0020         movs     r0, #0
080007ac:  adf80200     strh.w   r0, [sp, #2]
080007b0:  4ff6ff70     movw     r0, #0xffff
080007b4:  00ea4510     and.w    r0, r0, r5, lsl #5
080007b8:  adf80400     strh.w   r0, [sp, #4]
080007bc:  0020         movs     r0, #0
080007be:  adf80600     strh.w   r0, [sp, #6]
080007c2:  35e0         b        #0x8000830
080007c4:  0020         movs     r0, #0
080007c6:  adf80800     strh.w   r0, [sp, #8]
080007ca:  c4f34f30     ubfx     r0, r4, #0xd, #0x10
080007ce:  adf80000     strh.w   r0, [sp]
080007d2:  4ff6ff70     movw     r0, #0xffff
080007d6:  00eac400     and.w    r0, r0, r4, lsl #3
080007da:  001d         adds     r0, r0, #4
080007dc:  adf80200     strh.w   r0, [sp, #2]
080007e0:  c5f34f30     ubfx     r0, r5, #0xd, #0x10
080007e4:  adf80400     strh.w   r0, [sp, #4]
080007e8:  4ff6ff70     movw     r0, #0xffff
080007ec:  00eac500     and.w    r0, r0, r5, lsl #3
080007f0:  001d         adds     r0, r0, #4
080007f2:  adf80600     strh.w   r0, [sp, #6]
080007f6:  1be0         b        #0x8000830
080007f8:  0120         movs     r0, #1
080007fa:  adf80800     strh.w   r0, [sp, #8]
080007fe:  c4f34f30     ubfx     r0, r4, #0xd, #0x10
08000802:  adf80000     strh.w   r0, [sp]
08000806:  4ff6ff70     movw     r0, #0xffff
0800080a:  00eac400     and.w    r0, r0, r4, lsl #3
0800080e:  001d         adds     r0, r0, #4
08000810:  adf80200     strh.w   r0, [sp, #2]
08000814:  c5f34f30     ubfx     r0, r5, #0xd, #0x10
08000818:  adf80400     strh.w   r0, [sp, #4]
0800081c:  4ff6ff70     movw     r0, #0xffff
08000820:  00eac500     and.w    r0, r0, r5, lsl #3
08000824:  001d         adds     r0, r0, #4
08000826:  adf80600     strh.w   r0, [sp, #6]
0800082a:  01e0         b        #0x8000830
0800082c:  00bf         nop      
0800082e:  fee7         b        #0x800082e
08000830:  00bf         nop      
08000832:  6846         mov      r0, sp
08000834:  fff7f6fe     bl       #0x8000624
08000838:  05b0         add      sp, #0x14
0800083a:  f0bd         pop      {r4, r5, r6, r7, pc}

; -------- 0x0800083c can_set_baudrate  callers=['0x80005ba'] --------
0800083c:  2de9f041     push.w   {r4, r5, r6, r7, r8, lr}
08000840:  0446         mov      r4, r0
08000842:  0d46         mov      r5, r1
08000844:  0127         movs     r7, #1
08000846:  0f48         ldr      r0, [pc, #0x3c]  ; 0x000f4240 const 1000000
08000848:  8542         cmp      r5, r0
0800084a:  17d8         bhi      #0x800087c
0800084c:  0121         movs     r1, #1
0800084e:  2046         mov      r0, r4
08000850:  00f097fb     bl       #0x8000f82
08000854:  0128         cmp      r0, #1
08000856:  08d1         bne      #0x800086a
08000858:  e669         ldr      r6, [r4, #0x1c]
0800085a:  06f04046     and      r6, r6, #0xc0000000
0800085e:  2846         mov      r0, r5
08000860:  00f0a0fc     bl       #0x80011a4  ; can_btr_from_baud
08000864:  3043         orrs     r0, r6
08000866:  e061         str      r0, [r4, #0x1c]
08000868:  00e0         b        #0x800086c
0800086a:  0027         movs     r7, #0
0800086c:  0221         movs     r1, #2
0800086e:  2046         mov      r0, r4
08000870:  00f087fb     bl       #0x8000f82
08000874:  0128         cmp      r0, #1
08000876:  02d0         beq      #0x800087e
08000878:  0027         movs     r7, #0
0800087a:  00e0         b        #0x800087e
0800087c:  0027         movs     r7, #0
0800087e:  3846         mov      r0, r7
08000880:  bde8f081     pop.w    {r4, r5, r6, r7, r8, pc}
08000884:  4042         rsbs     r0, r0, #0
08000886:  0f00         movs     r7, r1

; -------- 0x08000888 can_gpio_clock_init  callers=['0x80014f0'] --------
08000888:  10b5         push     {r4, lr}
0800088a:  40f21970     movw     r0, #0x719
0800088e:  00f0abff     bl       #0x80017e8  ; rcu_periph_clock_enable
08000892:  40f21a70     movw     r0, #0x71a
08000896:  00f0a7ff     bl       #0x80017e8  ; rcu_periph_clock_enable
0800089a:  40f20260     movw     r0, #0x602
0800089e:  00f0a3ff     bl       #0x80017e8  ; rcu_periph_clock_enable
080008a2:  40f20360     movw     r0, #0x603
080008a6:  00f09fff     bl       #0x80017e8  ; rcu_periph_clock_enable
080008aa:  4ff4c060     mov.w    r0, #0x600
080008ae:  00f09bff     bl       #0x80017e8  ; rcu_periph_clock_enable
080008b2:  4ff40063     mov.w    r3, #0x800
080008b6:  0322         movs     r2, #3
080008b8:  4821         movs     r1, #0x48
080008ba:  0548         ldr      r0, [pc, #0x14]  ; 0x40010800 GPIOA
080008bc:  00f098fd     bl       #0x80013f0  ; gpio_init
080008c0:  4ff48053     mov.w    r3, #0x1000
080008c4:  0322         movs     r2, #3
080008c6:  1821         movs     r1, #0x18
080008c8:  0148         ldr      r0, [pc, #4]  ; 0x40010800 GPIOA
080008ca:  00f091fd     bl       #0x80013f0  ; gpio_init
080008ce:  10bd         pop      {r4, pc}
080008d0:  40010800      .word  0x40010800  GPIOA

; -------- 0x080008d4 can_init  callers=['0x80005b2'] --------
080008d4:  f0b5         push     {r4, r5, r6, r7, lr}
080008d6:  0246         mov      r2, r0
080008d8:  4ff6ff73     movw     r3, #0xffff
080008dc:  0020         movs     r0, #0
080008de:  1468         ldr      r4, [r2]
080008e0:  24f00204     bic      r4, r4, #2
080008e4:  1460         str      r4, [r2]
080008e6:  1468         ldr      r4, [r2]
080008e8:  44f00104     orr      r4, r4, #1
080008ec:  1460         str      r4, [r2]
080008ee:  00e0         b        #0x80008f2
080008f0:  5b1e         subs     r3, r3, #1
080008f2:  5468         ldr      r4, [r2, #4]
080008f4:  04f00104     and      r4, r4, #1
080008f8:  0cb9         cbnz     r4, #0x80008fe
080008fa:  002b         cmp      r3, #0
080008fc:  f8d1         bne      #0x80008f0
080008fe:  5468         ldr      r4, [r2, #4]
08000900:  04f00104     and      r4, r4, #1
08000904:  0cb9         cbnz     r4, #0x800090a
08000906:  0020         movs     r0, #0
08000908:  7fe0         b        #0x8000a0a
0800090a:  0c78         ldrb     r4, [r1]
0800090c:  4ff04045     mov.w    r5, #-0x40000000
08000910:  05ea8474     and.w    r4, r5, r4, lsl #30
08000914:  4d78         ldrb     r5, [r1, #1]
08000916:  4ff0f856     mov.w    r6, #0x1f000000
0800091a:  06ea0565     and.w    r5, r6, r5, lsl #24
0800091e:  2c43         orrs     r4, r5
08000920:  8d78         ldrb     r5, [r1, #2]
08000922:  4ff47026     mov.w    r6, #0xf0000
08000926:  06ea0545     and.w    r5, r6, r5, lsl #16
0800092a:  8e78         ldrb     r6, [r1, #2]
0800092c:  4ff4e057     mov.w    r7, #0x1c00
08000930:  07ea8616     and.w    r6, r7, r6, lsl #6
08000934:  3543         orrs     r5, r6
08000936:  2c43         orrs     r4, r5
08000938:  cd78         ldrb     r5, [r1, #3]
0800093a:  be02         lsls     r6, r7, #0xa
0800093c:  06ea0555     and.w    r5, r6, r5, lsl #20
08000940:  ce78         ldrb     r6, [r1, #3]
08000942:  4ff4c047     mov.w    r7, #0x6000
08000946:  07ea8626     and.w    r6, r7, r6, lsl #10
0800094a:  3543         orrs     r5, r6
0800094c:  2c43         orrs     r4, r5
0800094e:  4d89         ldrh     r5, [r1, #0xa]
08000950:  6d1e         subs     r5, r5, #1
08000952:  c5f30905     ubfx     r5, r5, #0, #0xa
08000956:  2c43         orrs     r4, r5
08000958:  d461         str      r4, [r2, #0x1c]
0800095a:  0c79         ldrb     r4, [r1, #4]
0800095c:  012c         cmp      r4, #1
0800095e:  04d1         bne      #0x800096a
08000960:  1468         ldr      r4, [r2]
08000962:  44f08004     orr      r4, r4, #0x80
08000966:  1460         str      r4, [r2]
08000968:  03e0         b        #0x8000972
0800096a:  1468         ldr      r4, [r2]
0800096c:  24f08004     bic      r4, r4, #0x80
08000970:  1460         str      r4, [r2]
08000972:  4c79         ldrb     r4, [r1, #5]
08000974:  012c         cmp      r4, #1
08000976:  04d1         bne      #0x8000982
08000978:  1468         ldr      r4, [r2]
0800097a:  44f04004     orr      r4, r4, #0x40
0800097e:  1460         str      r4, [r2]
08000980:  03e0         b        #0x800098a
08000982:  1468         ldr      r4, [r2]
08000984:  24f04004     bic      r4, r4, #0x40
08000988:  1460         str      r4, [r2]
0800098a:  8c79         ldrb     r4, [r1, #6]
0800098c:  012c         cmp      r4, #1
0800098e:  04d1         bne      #0x800099a
08000990:  1468         ldr      r4, [r2]
08000992:  44f02004     orr      r4, r4, #0x20
08000996:  1460         str      r4, [r2]
08000998:  03e0         b        #0x80009a2
0800099a:  1468         ldr      r4, [r2]
0800099c:  24f02004     bic      r4, r4, #0x20
080009a0:  1460         str      r4, [r2]
080009a2:  cc79         ldrb     r4, [r1, #7]
080009a4:  012c         cmp      r4, #1
080009a6:  04d1         bne      #0x80009b2
080009a8:  1468         ldr      r4, [r2]
080009aa:  24f01004     bic      r4, r4, #0x10
080009ae:  1460         str      r4, [r2]
080009b0:  03e0         b        #0x80009ba
080009b2:  1468         ldr      r4, [r2]
080009b4:  44f01004     orr      r4, r4, #0x10
080009b8:  1460         str      r4, [r2]
080009ba:  0c7a         ldrb     r4, [r1, #8]
080009bc:  012c         cmp      r4, #1
080009be:  04d1         bne      #0x80009ca
080009c0:  1468         ldr      r4, [r2]
080009c2:  44f00804     orr      r4, r4, #8
080009c6:  1460         str      r4, [r2]
080009c8:  03e0         b        #0x80009d2
080009ca:  1468         ldr      r4, [r2]
080009cc:  24f00804     bic      r4, r4, #8
080009d0:  1460         str      r4, [r2]
080009d2:  4c7a         ldrb     r4, [r1, #9]
080009d4:  012c         cmp      r4, #1
080009d6:  04d1         bne      #0x80009e2
080009d8:  1468         ldr      r4, [r2]
080009da:  44f00404     orr      r4, r4, #4
080009de:  1460         str      r4, [r2]
080009e0:  03e0         b        #0x80009ea
080009e2:  1468         ldr      r4, [r2]
080009e4:  24f00404     bic      r4, r4, #4
080009e8:  1460         str      r4, [r2]
080009ea:  1468         ldr      r4, [r2]
080009ec:  24f00104     bic      r4, r4, #1
080009f0:  1460         str      r4, [r2]
080009f2:  4ff6ff73     movw     r3, #0xffff
080009f6:  00e0         b        #0x80009fa
080009f8:  5b1e         subs     r3, r3, #1
080009fa:  5468         ldr      r4, [r2, #4]
080009fc:  04f00104     and      r4, r4, #1
08000a00:  0cb1         cbz      r4, #0x8000a06
08000a02:  002b         cmp      r3, #0
08000a04:  f8d1         bne      #0x80009f8
08000a06:  03b1         cbz      r3, #0x8000a0a
08000a08:  0120         movs     r0, #1
08000a0a:  f0bd         pop      {r4, r5, r6, r7, pc}

; -------- 0x08000a0c can_interrupt_enable  callers=['0x80005e0'] --------
08000a0c:  4269         ldr      r2, [r0, #0x14]
08000a0e:  0a43         orrs     r2, r1
08000a10:  4261         str      r2, [r0, #0x14]
08000a12:  7047         bx       lr

; -------- 0x08000a14 can_receive  callers=['0x80001b8'] --------
08000a14:  f8b5         push     {r3, r4, r5, r6, r7, lr}
08000a16:  0026         movs     r6, #0
08000a18:  0025         movs     r5, #0
08000a1a:  00f5d877     add.w    r7, r0, #0x1b0
08000a1e:  07eb0117     add.w    r7, r7, r1, lsl #4
08000a22:  3f68         ldr      r7, [r7]
08000a24:  07f00407     and      r7, r7, #4
08000a28:  1772         strb     r7, [r2, #8]
08000a2a:  177a         ldrb     r7, [r2, #8]
08000a2c:  3fb9         cbnz     r7, #0x8000a3e
08000a2e:  00f5d877     add.w    r7, r0, #0x1b0
08000a32:  07eb0117     add.w    r7, r7, r1, lsl #4
08000a36:  3f68         ldr      r7, [r7]
08000a38:  7f0d         lsrs     r7, r7, #0x15
08000a3a:  1760         str      r7, [r2]
08000a3c:  06e0         b        #0x8000a4c
08000a3e:  00f5d877     add.w    r7, r0, #0x1b0
08000a42:  07eb0117     add.w    r7, r7, r1, lsl #4
08000a46:  3f68         ldr      r7, [r7]
08000a48:  ff08         lsrs     r7, r7, #3
08000a4a:  5760         str      r7, [r2, #4]
08000a4c:  00f5d877     add.w    r7, r0, #0x1b0
08000a50:  07eb0117     add.w    r7, r7, r1, lsl #4
08000a54:  3f68         ldr      r7, [r7]
08000a56:  07f00207     and      r7, r7, #2
08000a5a:  5772         strb     r7, [r2, #9]
08000a5c:  00f5da77     add.w    r7, r0, #0x1b4
08000a60:  07eb0117     add.w    r7, r7, r1, lsl #4
08000a64:  3f68         ldr      r7, [r7]
08000a66:  3f0a         lsrs     r7, r7, #8
08000a68:  82f84b70     strb.w   r7, [r2, #0x4b]
08000a6c:  00f5da77     add.w    r7, r0, #0x1b4
08000a70:  07eb0117     add.w    r7, r7, r1, lsl #4
08000a74:  3f68         ldr      r7, [r7]
08000a76:  07f08007     and      r7, r7, #0x80
08000a7a:  82f84c70     strb.w   r7, [r2, #0x4c]
08000a7e:  92f84c70     ldrb.w   r7, [r2, #0x4c]
08000a82:  efbb         cbnz     r7, #0x8000b00
08000a84:  00f5da77     add.w    r7, r0, #0x1b4
08000a88:  07eb0117     add.w    r7, r7, r1, lsl #4
08000a8c:  3f68         ldr      r7, [r7]
08000a8e:  07f00f07     and      r7, r7, #0xf
08000a92:  9772         strb     r7, [r2, #0xa]
08000a94:  00f5dc77     add.w    r7, r0, #0x1b8
08000a98:  07eb0117     add.w    r7, r7, r1, lsl #4
08000a9c:  3f68         ldr      r7, [r7]
08000a9e:  d772         strb     r7, [r2, #0xb]
08000aa0:  00f5dc77     add.w    r7, r0, #0x1b8
08000aa4:  07eb0117     add.w    r7, r7, r1, lsl #4
08000aa8:  3f68         ldr      r7, [r7]
08000aaa:  4fea172c     lsr.w    ip, r7, #8
08000aae:  82f80cc0     strb.w   ip, [r2, #0xc]
08000ab2:  00f5dc77     add.w    r7, r0, #0x1b8
08000ab6:  07eb0117     add.w    r7, r7, r1, lsl #4
08000aba:  3f68         ldr      r7, [r7]
08000abc:  4fea174c     lsr.w    ip, r7, #0x10
08000ac0:  82f80dc0     strb.w   ip, [r2, #0xd]
08000ac4:  00f5dc77     add.w    r7, r0, #0x1b8
08000ac8:  07eb0117     add.w    r7, r7, r1, lsl #4
08000acc:  3f68         ldr      r7, [r7]
08000ace:  4fea176c     lsr.w    ip, r7, #0x18
08000ad2:  82f80ec0     strb.w   ip, [r2, #0xe]
08000ad6:  00f5de77     add.w    r7, r0, #0x1bc
08000ada:  07eb0117     add.w    r7, r7, r1, lsl #4
08000ade:  3f68         ldr      r7, [r7]
08000ae0:  d773         strb     r7, [r2, #0xf]
08000ae2:  00f5de77     add.w    r7, r0, #0x1bc
08000ae6:  07eb0117     add.w    r7, r7, r1, lsl #4
08000aea:  3f68         ldr      r7, [r7]
08000aec:  4fea172c     lsr.w    ip, r7, #8
08000af0:  82f810c0     strb.w   ip, [r2, #0x10]
08000af4:  00f5de77     add.w    r7, r0, #0x1bc
08000af8:  07eb0117     add.w    r7, r7, r1, lsl #4
08000afc:  3f68         ldr      r7, [r7]
08000afe:  00e0         b        #0x8000b02
08000b00:  0de0         b        #0x8000b1e
08000b02:  4fea174c     lsr.w    ip, r7, #0x10
08000b06:  82f811c0     strb.w   ip, [r2, #0x11]
08000b0a:  00f5de77     add.w    r7, r0, #0x1bc
08000b0e:  07eb0117     add.w    r7, r7, r1, lsl #4
08000b12:  3f68         ldr      r7, [r7]
08000b14:  4fea176c     lsr.w    ip, r7, #0x18
08000b18:  82f812c0     strb.w   ip, [r2, #0x12]
08000b1c:  4fe0         b        #0x8000bbe
08000b1e:  076a         ldr      r7, [r0, #0x20]
08000b20:  07f00106     and      r6, r7, #1
08000b24:  002e         cmp      r6, #0
08000b26:  48d0         beq      #0x8000bba
08000b28:  00f5da77     add.w    r7, r0, #0x1b4
08000b2c:  07eb0117     add.w    r7, r7, r1, lsl #4
08000b30:  3f68         ldr      r7, [r7]
08000b32:  07f00f05     and      r5, r7, #0xf
08000b36:  082d         cmp      r5, #8
08000b38:  01d8         bhi      #0x8000b3e
08000b3a:  9572         strb     r5, [r2, #0xa]
08000b3c:  06e0         b        #0x8000b4c
08000b3e:  a5f10907     sub.w    r7, r5, #9
08000b42:  dff890c0     ldr.w    ip, [pc, #0x90]
08000b46:  1cf80770     ldrb.w   r7, [ip, r7]
08000b4a:  9772         strb     r7, [r2, #0xa]
08000b4c:  00f5da77     add.w    r7, r0, #0x1b4
08000b50:  07eb0117     add.w    r7, r7, r1, lsl #4
08000b54:  3f68         ldr      r7, [r7]
08000b56:  c7f34017     ubfx     r7, r7, #5, #1
08000b5a:  82f84d70     strb.w   r7, [r2, #0x4d]
08000b5e:  00f5da77     add.w    r7, r0, #0x1b4
08000b62:  07eb0117     add.w    r7, r7, r1, lsl #4
08000b66:  3f68         ldr      r7, [r7]
08000b68:  c7f30017     ubfx     r7, r7, #4, #1
08000b6c:  82f84e70     strb.w   r7, [r2, #0x4e]
08000b70:  977a         ldrb     r7, [r2, #0xa]
08000b72:  bb08         lsrs     r3, r7, #2
08000b74:  012b         cmp      r3, #1
08000b76:  04d1         bne      #0x8000b82
08000b78:  977a         ldrb     r7, [r2, #0xa]
08000b7a:  042f         cmp      r7, #4
08000b7c:  01d0         beq      #0x8000b82
08000b7e:  5f1c         adds     r7, r3, #1
08000b80:  fbb2         uxtb     r3, r7
08000b82:  02f10b07     add.w    r7, r2, #0xb
08000b86:  0097         str      r7, [sp]
08000b88:  3bb9         cbnz     r3, #0x8000b9a
08000b8a:  00f5dc77     add.w    r7, r0, #0x1b8
08000b8e:  07eb0117     add.w    r7, r7, r1, lsl #4
08000b92:  3c68         ldr      r4, [r7]
08000b94:  009f         ldr      r7, [sp]
08000b96:  3c60         str      r4, [r7]
08000b98:  11e0         b        #0x8000bbe
08000b9a:  0be0         b        #0x8000bb4
08000b9c:  00f5dc77     add.w    r7, r0, #0x1b8
08000ba0:  07eb0117     add.w    r7, r7, r1, lsl #4
08000ba4:  3c68         ldr      r4, [r7]
08000ba6:  009f         ldr      r7, [sp]
08000ba8:  3c60         str      r4, [r7]
08000baa:  009f         ldr      r7, [sp]
08000bac:  3f1d         adds     r7, r7, #4
08000bae:  0097         str      r7, [sp]
08000bb0:  5f1e         subs     r7, r3, #1
08000bb2:  fbb2         uxtb     r3, r7
08000bb4:  002b         cmp      r3, #0
08000bb6:  f1d1         bne      #0x8000b9c
08000bb8:  01e0         b        #0x8000bbe
08000bba:  00bf         nop      
08000bbc:  fee7         b        #0x8000bbc
08000bbe:  21b9         cbnz     r1, #0x8000bca
08000bc0:  c768         ldr      r7, [r0, #0xc]
08000bc2:  47f02007     orr      r7, r7, #0x20
08000bc6:  c760         str      r7, [r0, #0xc]
08000bc8:  03e0         b        #0x8000bd2
08000bca:  0769         ldr      r7, [r0, #0x10]
08000bcc:  47f02007     orr      r7, r7, #0x20
08000bd0:  0761         str      r7, [r0, #0x10]
08000bd2:  f8bd         pop      {r3, r4, r5, r6, r7, pc}
08000bd4:  080021e8      .word  0x080021e8  flash 0x080021e8

; -------- 0x08000bd8 can_transmit  callers=['0x8000e92'] --------
08000bd8:  2de9f841     push.w   {r3, r4, r5, r6, r7, r8, lr}
08000bdc:  0346         mov      r3, r0
08000bde:  0a46         mov      r2, r1
08000be0:  0021         movs     r1, #0
08000be2:  0024         movs     r4, #0
08000be4:  0026         movs     r6, #0
08000be6:  0027         movs     r7, #0
08000be8:  0025         movs     r5, #0
08000bea:  9868         ldr      r0, [r3, #8]
08000bec:  00f08060     and      r0, r0, #0x4000000
08000bf0:  b0f1806f     cmp.w    r0, #0x4000000
08000bf4:  00d1         bne      #0x8000bf8
08000bf6:  10e0         b        #0x8000c1a
08000bf8:  9868         ldr      r0, [r3, #8]
08000bfa:  00f00060     and      r0, r0, #0x8000000
08000bfe:  b0f1006f     cmp.w    r0, #0x8000000
08000c02:  01d1         bne      #0x8000c08
08000c04:  0121         movs     r1, #1
08000c06:  08e0         b        #0x8000c1a
08000c08:  9868         ldr      r0, [r3, #8]
08000c0a:  00f08050     and      r0, r0, #0x10000000
08000c0e:  b0f1805f     cmp.w    r0, #0x10000000
08000c12:  01d1         bne      #0x8000c18
08000c14:  0221         movs     r1, #2
08000c16:  00e0         b        #0x8000c1a
08000c18:  0321         movs     r1, #3
08000c1a:  0329         cmp      r1, #3
08000c1c:  02d1         bne      #0x8000c24
08000c1e:  0320         movs     r0, #3
08000c20:  bde8f881     pop.w    {r3, r4, r5, r6, r7, r8, pc}
08000c24:  03f5c070     add.w    r0, r3, #0x180
08000c28:  00eb0110     add.w    r0, r0, r1, lsl #4
08000c2c:  0068         ldr      r0, [r0]
08000c2e:  00f0010c     and      ip, r0, #1
08000c32:  03f5c070     add.w    r0, r3, #0x180
08000c36:  00eb0110     add.w    r0, r0, r1, lsl #4
08000c3a:  c0f800c0     str.w    ip, [r0]
08000c3e:  107a         ldrb     r0, [r2, #8]
08000c40:  b8b9         cbnz     r0, #0x8000c72
08000c42:  1088         ldrh     r0, [r2]
08000c44:  dff8fcc1     ldr.w    ip, [pc, #0x1fc]
08000c48:  0cea4050     and.w    r0, ip, r0, lsl #21
08000c4c:  92f809c0     ldrb.w   ip, [r2, #9]
08000c50:  40ea0c00     orr.w    r0, r0, ip
08000c54:  03f5c07c     add.w    ip, r3, #0x180
08000c58:  0ceb011c     add.w    ip, ip, r1, lsl #4
08000c5c:  dcf800c0     ldr.w    ip, [ip]
08000c60:  40ea0c00     orr.w    r0, r0, ip
08000c64:  03f5c07c     add.w    ip, r3, #0x180
08000c68:  0ceb011c     add.w    ip, ip, r1, lsl #4
08000c6c:  ccf80000     str.w    r0, [ip]
08000c70:  1ae0         b        #0x8000ca8
08000c72:  6ff0070c     mvn      ip, #7
08000c76:  5068         ldr      r0, [r2, #4]
08000c78:  0ceac000     and.w    r0, ip, r0, lsl #3
08000c7c:  92f808c0     ldrb.w   ip, [r2, #8]
08000c80:  40ea0c00     orr.w    r0, r0, ip
08000c84:  92f809c0     ldrb.w   ip, [r2, #9]
08000c88:  40ea0c00     orr.w    r0, r0, ip
08000c8c:  03f5c07c     add.w    ip, r3, #0x180
08000c90:  0ceb011c     add.w    ip, ip, r1, lsl #4
08000c94:  dcf800c0     ldr.w    ip, [ip]
08000c98:  40ea0c00     orr.w    r0, r0, ip
08000c9c:  03f5c07c     add.w    ip, r3, #0x180
08000ca0:  0ceb011c     add.w    ip, ip, r1, lsl #4
08000ca4:  ccf80000     str.w    r0, [ip]
08000ca8:  92f84b00     ldrb.w   r0, [r2, #0x4b]
08000cac:  f0bb         cbnz     r0, #0x8000d2c
08000cae:  03f5c270     add.w    r0, r3, #0x184
08000cb2:  00eb0110     add.w    r0, r0, r1, lsl #4
08000cb6:  0068         ldr      r0, [r0]
08000cb8:  20f00f0c     bic      ip, r0, #0xf
08000cbc:  03f5c270     add.w    r0, r3, #0x184
08000cc0:  00eb0110     add.w    r0, r0, r1, lsl #4
08000cc4:  c0f800c0     str.w    ip, [r0]
08000cc8:  03f5c270     add.w    r0, r3, #0x184
08000ccc:  00eb0110     add.w    r0, r0, r1, lsl #4
08000cd0:  0068         ldr      r0, [r0]
08000cd2:  92f80ac0     ldrb.w   ip, [r2, #0xa]
08000cd6:  40ea0c00     orr.w    r0, r0, ip
08000cda:  03f5c27c     add.w    ip, r3, #0x184
08000cde:  0ceb011c     add.w    ip, ip, r1, lsl #4
08000ce2:  ccf80000     str.w    r0, [ip]
08000ce6:  907b         ldrb     r0, [r2, #0xe]
08000ce8:  4ff07f4c     mov.w    ip, #-0x1000000
08000cec:  0cea0060     and.w    r0, ip, r0, lsl #24
08000cf0:  92f80dc0     ldrb.w   ip, [r2, #0xd]
08000cf4:  4ff47f08     mov.w    r8, #0xff0000
08000cf8:  08ea0c4c     and.w    ip, r8, ip, lsl #16
08000cfc:  40ea0c00     orr.w    r0, r0, ip
08000d00:  92f80cc0     ldrb.w   ip, [r2, #0xc]
08000d04:  4ff47f48     mov.w    r8, #0xff00
08000d08:  08ea0c2c     and.w    ip, r8, ip, lsl #8
08000d0c:  40ea0c00     orr.w    r0, r0, ip
08000d10:  92f80bc0     ldrb.w   ip, [r2, #0xb]
08000d14:  40ea0c00     orr.w    r0, r0, ip
08000d18:  03f5c47c     add.w    ip, r3, #0x188
08000d1c:  0ceb011c     add.w    ip, ip, r1, lsl #4
08000d20:  ccf80000     str.w    r0, [ip]
08000d24:  907c         ldrb     r0, [r2, #0x12]
08000d26:  4ff07f4c     mov.w    ip, #-0x1000000
08000d2a:  00e0         b        #0x8000d2e
08000d2c:  1ce0         b        #0x8000d68
08000d2e:  0cea0060     and.w    r0, ip, r0, lsl #24
08000d32:  92f811c0     ldrb.w   ip, [r2, #0x11]
08000d36:  4ff47f08     mov.w    r8, #0xff0000
08000d3a:  08ea0c4c     and.w    ip, r8, ip, lsl #16
08000d3e:  40ea0c00     orr.w    r0, r0, ip
08000d42:  92f810c0     ldrb.w   ip, [r2, #0x10]
08000d46:  4ff47f48     mov.w    r8, #0xff00
08000d4a:  08ea0c2c     and.w    ip, r8, ip, lsl #8
08000d4e:  40ea0c00     orr.w    r0, r0, ip
08000d52:  92f80fc0     ldrb.w   ip, [r2, #0xf]
08000d56:  40ea0c00     orr.w    r0, r0, ip
08000d5a:  03f5c67c     add.w    ip, r3, #0x18c
08000d5e:  0ceb011c     add.w    ip, ip, r1, lsl #4
08000d62:  ccf80000     str.w    r0, [ip]
08000d66:  5ee0         b        #0x8000e26
08000d68:  186a         ldr      r0, [r3, #0x20]
08000d6a:  00f00107     and      r7, r0, #1
08000d6e:  002f         cmp      r7, #0
08000d70:  57d0         beq      #0x8000e22
08000d72:  907a         ldrb     r0, [r2, #0xa]
08000d74:  0828         cmp      r0, #8
08000d76:  02d8         bhi      #0x8000d7e
08000d78:  907a         ldrb     r0, [r2, #0xa]
08000d7a:  0543         orrs     r5, r0
08000d7c:  17e0         b        #0x8000dae
08000d7e:  0024         movs     r4, #0
08000d80:  0ae0         b        #0x8000d98
08000d82:  907a         ldrb     r0, [r2, #0xa]
08000d84:  dff8c0c0     ldr.w    ip, [pc, #0xc0]
08000d88:  1cf804c0     ldrb.w   ip, [ip, r4]
08000d8c:  6045         cmp      r0, ip
08000d8e:  01d1         bne      #0x8000d94
08000d90:  0126         movs     r6, #1
08000d92:  03e0         b        #0x8000d9c
08000d94:  601c         adds     r0, r4, #1
08000d96:  c4b2         uxtb     r4, r0
08000d98:  072c         cmp      r4, #7
08000d9a:  f2d3         blo      #0x8000d82
08000d9c:  00bf         nop      
08000d9e:  012e         cmp      r6, #1
08000da0:  03d1         bne      #0x8000daa
08000da2:  04f10900     add.w    r0, r4, #9
08000da6:  0543         orrs     r5, r0
08000da8:  01e0         b        #0x8000dae
08000daa:  00bf         nop      
08000dac:  fee7         b        #0x8000dac
08000dae:  92f84c00     ldrb.w   r0, [r2, #0x4c]
08000db2:  4001         lsls     r0, r0, #5
08000db4:  92f84dc0     ldrb.w   ip, [r2, #0x4d]
08000db8:  40ea0c10     orr.w    r0, r0, ip, lsl #4
08000dbc:  92f84bc0     ldrb.w   ip, [r2, #0x4b]
08000dc0:  40eacc10     orr.w    r0, r0, ip, lsl #7
08000dc4:  0543         orrs     r5, r0
08000dc6:  03f5c270     add.w    r0, r3, #0x184
08000dca:  00eb0110     add.w    r0, r0, r1, lsl #4
08000dce:  0560         str      r5, [r0]
08000dd0:  907a         ldrb     r0, [r2, #0xa]
08000dd2:  8408         lsrs     r4, r0, #2
08000dd4:  012c         cmp      r4, #1
08000dd6:  04d1         bne      #0x8000de2
08000dd8:  907a         ldrb     r0, [r2, #0xa]
08000dda:  0428         cmp      r0, #4
08000ddc:  01d0         beq      #0x8000de2
08000dde:  601c         adds     r0, r4, #1
08000de0:  c4b2         uxtb     r4, r0
08000de2:  02f10b00     add.w    r0, r2, #0xb
08000de6:  0090         str      r0, [sp]
08000de8:  4cb9         cbnz     r4, #0x8000dfe
08000dea:  0098         ldr      r0, [sp]
08000dec:  d0f800c0     ldr.w    ip, [r0]
08000df0:  03f5c470     add.w    r0, r3, #0x188
08000df4:  00eb0110     add.w    r0, r0, r1, lsl #4
08000df8:  c0f800c0     str.w    ip, [r0]
08000dfc:  13e0         b        #0x8000e26
08000dfe:  0de0         b        #0x8000e1c
08000e00:  0098         ldr      r0, [sp]
08000e02:  d0f800c0     ldr.w    ip, [r0]
08000e06:  03f5c470     add.w    r0, r3, #0x188
08000e0a:  00eb0110     add.w    r0, r0, r1, lsl #4
08000e0e:  c0f800c0     str.w    ip, [r0]
08000e12:  0098         ldr      r0, [sp]
08000e14:  001d         adds     r0, r0, #4
08000e16:  0090         str      r0, [sp]
08000e18:  601e         subs     r0, r4, #1
08000e1a:  c4b2         uxtb     r4, r0
08000e1c:  002c         cmp      r4, #0
08000e1e:  efd1         bne      #0x8000e00
08000e20:  01e0         b        #0x8000e26
08000e22:  00bf         nop      
08000e24:  fee7         b        #0x8000e24
08000e26:  03f5c070     add.w    r0, r3, #0x180
08000e2a:  00eb0110     add.w    r0, r0, r1, lsl #4
08000e2e:  0068         ldr      r0, [r0]
08000e30:  40f0010c     orr      ip, r0, #1
08000e34:  03f5c070     add.w    r0, r3, #0x180
08000e38:  00eb0110     add.w    r0, r0, r1, lsl #4
08000e3c:  c0f800c0     str.w    ip, [r0]
08000e40:  0846         mov      r0, r1
08000e42:  ede6         b        #0x8000c20
08000e44:  ffe00000      .word  0xffe00000  
08000e48:  080021e8      .word  0x080021e8  flash 0x080021e8

; -------- 0x08000e4c can_send_payload  callers=['0x8001154', '0x800131c'] --------
08000e4c:  70b5         push     {r4, r5, r6, lr}
08000e4e:  94b0         sub      sp, #0x50
08000e50:  0646         mov      r6, r0
08000e52:  0c46         mov      r4, r1
08000e54:  0025         movs     r5, #0
08000e56:  082c         cmp      r4, #8
08000e58:  01dd         ble      #0x8000e5e
08000e5a:  14b0         add      sp, #0x50
08000e5c:  70bd         pop      {r4, r5, r6, pc}
08000e5e:  6946         mov      r1, sp
08000e60:  0320         movs     r0, #3
08000e62:  00f01df8     bl       #0x8000ea0  ; can_struct_init
08000e66:  40f22130     movw     r0, #0x321
08000e6a:  0090         str      r0, [sp]
08000e6c:  0020         movs     r0, #0
08000e6e:  0190         str      r0, [sp, #4]
08000e70:  8df80900     strb.w   r0, [sp, #9]
08000e74:  8df80800     strb.w   r0, [sp, #8]
08000e78:  8df80a40     strb.w   r4, [sp, #0xa]
08000e7c:  0025         movs     r5, #0
08000e7e:  04e0         b        #0x8000e8a
08000e80:  715d         ldrb     r1, [r6, r5]
08000e82:  0df10b00     add.w    r0, sp, #0xb
08000e86:  4155         strb     r1, [r0, r5]
08000e88:  6d1c         adds     r5, r5, #1
08000e8a:  a542         cmp      r5, r4
08000e8c:  f8db         blt      #0x8000e80
08000e8e:  6946         mov      r1, sp
08000e90:  0248         ldr      r0, [pc, #8]  ; 0x40006400 CAN
08000e92:  fff7a1fe     bl       #0x8000bd8  ; can_transmit
08000e96:  00bf         nop      
08000e98:  dfe7         b        #0x8000e5a
08000e9a:  00            .byte
08000e9b:  00            .byte
08000e9c:  40006400      .word  0x40006400  CAN

; -------- 0x08000ea0 can_struct_init  callers=['0x8000e62', '0x8001512', '0x8000586', '0x8000744'] --------
08000ea0:  10b5         push     {r4, lr}
08000ea2:  0246         mov      r2, r0
08000ea4:  09b9         cbnz     r1, #0x8000eaa
08000ea6:  00bf         nop      
08000ea8:  fee7         b        #0x8000ea8
08000eaa:  052a         cmp      r2, #5
08000eac:  65d2         bhs      #0x8000f7a
08000eae:  dfe802f0     tbb      [pc, r2]

; -------- 0x08000eb2   callers=[] --------
08000eb2:  0315         asrs     r3, r0, #0x14
08000eb4:  2134         adds     r4, #0x21

; -------- 0x08000eb6   callers=[] --------
08000eb6:  4b00         lsls     r3, r1, #1

; -------- 0x08000eb8   callers=[] --------
08000eb8:  0023         movs     r3, #0
08000eba:  4b71         strb     r3, [r1, #5]
08000ebc:  cb71         strb     r3, [r1, #7]
08000ebe:  8b71         strb     r3, [r1, #6]
08000ec0:  4ff48063     mov.w    r3, #0x400
08000ec4:  4b81         strh     r3, [r1, #0xa]
08000ec6:  0023         movs     r3, #0

; -------- 0x08000ec8   callers=[] --------
08000ec8:  0b72         strb     r3, [r1, #8]
08000eca:  4b70         strb     r3, [r1, #1]
08000ecc:  0223         movs     r3, #2
08000ece:  8b70         strb     r3, [r1, #2]
08000ed0:  0023         movs     r3, #0
08000ed2:  cb70         strb     r3, [r1, #3]
08000ed4:  0b71         strb     r3, [r1, #4]
08000ed6:  4b72         strb     r3, [r1, #9]
08000ed8:  0b70         strb     r3, [r1]
08000eda:  50e0         b        #0x8000f7e

; -------- 0x08000edc   callers=[] --------
08000edc:  0123         movs     r3, #1
08000ede:  cb81         strh     r3, [r1, #0xe]
08000ee0:  0023         movs     r3, #0
08000ee2:  0b74         strb     r3, [r1, #0x10]
08000ee4:  0b81         strh     r3, [r1, #8]
08000ee6:  0b80         strh     r3, [r1]
08000ee8:  4b80         strh     r3, [r1, #2]
08000eea:  8b80         strh     r3, [r1, #4]
08000eec:  cb80         strh     r3, [r1, #6]
08000eee:  8b81         strh     r3, [r1, #0xc]
08000ef0:  4b81         strh     r3, [r1, #0xa]
08000ef2:  44e0         b        #0x8000f7e

; -------- 0x08000ef4   callers=[] --------
08000ef4:  4ff48063     mov.w    r3, #0x400

; -------- 0x08000ef8   callers=[] --------
08000ef8:  8b82         strh     r3, [r1, #0x14]
08000efa:  0023         movs     r3, #0
08000efc:  0b74         strb     r3, [r1, #0x10]
08000efe:  0223         movs     r3, #2
08000f00:  4b74         strb     r3, [r1, #0x11]
08000f02:  0123         movs     r3, #1
08000f04:  8b74         strb     r3, [r1, #0x12]
08000f06:  0023         movs     r3, #0
08000f08:  8b70         strb     r3, [r1, #2]
08000f0a:  cb60         str      r3, [r1, #0xc]
08000f0c:  0123         movs     r3, #1
08000f0e:  4b70         strb     r3, [r1, #1]
08000f10:  0023         movs     r3, #0
08000f12:  0b70         strb     r3, [r1]
08000f14:  8b60         str      r3, [r1, #8]
08000f16:  4b60         str      r3, [r1, #4]
08000f18:  31e0         b        #0x8000f7e

; -------- 0x08000f1a   callers=[] --------
08000f1a:  0023         movs     r3, #0
08000f1c:  4b31         adds     r1, #0x4b
08000f1e:  4b70         strb     r3, [r1, #1]
08000f20:  8b70         strb     r3, [r1, #2]
08000f22:  01f84b39     strb     r3, [r1], #-0x4b
08000f26:  0020         movs     r0, #0
08000f28:  05e0         b        #0x8000f36
08000f2a:  0024         movs     r4, #0
08000f2c:  01f10b03     add.w    r3, r1, #0xb
08000f30:  1c54         strb     r4, [r3, r0]
08000f32:  431c         adds     r3, r0, #1
08000f34:  d8b2         uxtb     r0, r3
08000f36:  4028         cmp      r0, #0x40
08000f38:  f7d3         blo      #0x8000f2a
08000f3a:  0023         movs     r3, #0
08000f3c:  8b72         strb     r3, [r1, #0xa]
08000f3e:  4b60         str      r3, [r1, #4]
08000f40:  0b72         strb     r3, [r1, #8]
08000f42:  4b72         strb     r3, [r1, #9]
08000f44:  0b60         str      r3, [r1]
08000f46:  1ae0         b        #0x8000f7e

; -------- 0x08000f48   callers=[] --------
08000f48:  0023         movs     r3, #0
08000f4a:  4c31         adds     r1, #0x4c
08000f4c:  4b70         strb     r3, [r1, #1]
08000f4e:  8b70         strb     r3, [r1, #2]

; -------- 0x08000f50   callers=[] --------
08000f50:  01f84c39     strb     r3, [r1], #-0x4c
08000f54:  0020         movs     r0, #0
08000f56:  05e0         b        #0x8000f64
08000f58:  0024         movs     r4, #0
08000f5a:  01f10b03     add.w    r3, r1, #0xb
08000f5e:  1c54         strb     r4, [r3, r0]
08000f60:  431c         adds     r3, r0, #1
08000f62:  d8b2         uxtb     r0, r3
08000f64:  4028         cmp      r0, #0x40
08000f66:  f7d3         blo      #0x8000f58
08000f68:  0023         movs     r3, #0
08000f6a:  8b72         strb     r3, [r1, #0xa]
08000f6c:  4b60         str      r3, [r1, #4]
08000f6e:  0b72         strb     r3, [r1, #8]
08000f70:  81f84b30     strb.w   r3, [r1, #0x4b]
08000f74:  4b72         strb     r3, [r1, #9]
08000f76:  0b60         str      r3, [r1]

; -------- 0x08000f78   callers=[] --------
08000f78:  01e0         b        #0x8000f7e
08000f7a:  00bf         nop      
08000f7c:  fee7         b        #0x8000f7c
08000f7e:  00bf         nop      
08000f80:  10bd         pop      {r4, pc}

; -------- 0x08000f82   callers=['0x8000850', '0x8000870'] --------
08000f82:  10b5         push     {r4, lr}
08000f84:  0246         mov      r2, r0
08000f86:  0b46         mov      r3, r1
08000f88:  0020         movs     r0, #0
08000f8a:  4ff6ff71     movw     r1, #0xffff
08000f8e:  012b         cmp      r3, #1
08000f90:  17d1         bne      #0x8000fc2

; -------- 0x08000f92   callers=[] --------
08000f92:  1468         ldr      r4, [r2]

; -------- 0x08000f94   callers=[] --------
08000f94:  24f00204     bic      r4, r4, #2
08000f98:  1460         str      r4, [r2]
08000f9a:  1468         ldr      r4, [r2]
08000f9c:  44f00104     orr      r4, r4, #1
08000fa0:  1460         str      r4, [r2]
08000fa2:  00e0         b        #0x8000fa6
08000fa4:  491e         subs     r1, r1, #1
08000fa6:  5468         ldr      r4, [r2, #4]
08000fa8:  04f00104     and      r4, r4, #1
08000fac:  0cb9         cbnz     r4, #0x8000fb2
08000fae:  0029         cmp      r1, #0
08000fb0:  f8d1         bne      #0x8000fa4

; -------- 0x08000fb2   callers=[] --------
08000fb2:  5468         ldr      r4, [r2, #4]

; -------- 0x08000fb4   callers=[] --------
08000fb4:  04f00104     and      r4, r4, #1
08000fb8:  0cb9         cbnz     r4, #0x8000fbe
08000fba:  0020         movs     r0, #0
08000fbc:  34e0         b        #0x8001028
08000fbe:  0120         movs     r0, #1
08000fc0:  32e0         b        #0x8001028
08000fc2:  022b         cmp      r3, #2
08000fc4:  13d1         bne      #0x8000fee
08000fc6:  1468         ldr      r4, [r2]

; -------- 0x08000fc8   callers=[] --------
08000fc8:  24f00304     bic      r4, r4, #3
08000fcc:  1460         str      r4, [r2]
08000fce:  00e0         b        #0x8000fd2
08000fd0:  491e         subs     r1, r1, #1
08000fd2:  5468         ldr      r4, [r2, #4]
08000fd4:  04f00304     and      r4, r4, #3
08000fd8:  0cb1         cbz      r4, #0x8000fde
08000fda:  0029         cmp      r1, #0
08000fdc:  f8d1         bne      #0x8000fd0
08000fde:  5468         ldr      r4, [r2, #4]
08000fe0:  04f00304     and      r4, r4, #3
08000fe4:  0cb1         cbz      r4, #0x8000fea
08000fe6:  0020         movs     r0, #0
08000fe8:  1ee0         b        #0x8001028
08000fea:  0120         movs     r0, #1
08000fec:  1ce0         b        #0x8001028
08000fee:  042b         cmp      r3, #4
08000ff0:  19d1         bne      #0x8001026
08000ff2:  1468         ldr      r4, [r2]
08000ff4:  24f00104     bic      r4, r4, #1
08000ff8:  1460         str      r4, [r2]
08000ffa:  1468         ldr      r4, [r2]
08000ffc:  44f00204     orr      r4, r4, #2
08001000:  1460         str      r4, [r2]
08001002:  00e0         b        #0x8001006
08001004:  491e         subs     r1, r1, #1
08001006:  5468         ldr      r4, [r2, #4]
08001008:  04f00204     and      r4, r4, #2
0800100c:  022c         cmp      r4, #2
0800100e:  01d0         beq      #0x8001014
08001010:  0029         cmp      r1, #0
08001012:  f7d1         bne      #0x8001004
08001014:  5468         ldr      r4, [r2, #4]
08001016:  04f00204     and      r4, r4, #2
0800101a:  022c         cmp      r4, #2
0800101c:  01d0         beq      #0x8001022
0800101e:  0020         movs     r0, #0
08001020:  02e0         b        #0x8001028
08001022:  0120         movs     r0, #1
08001024:  00e0         b        #0x8001028
08001026:  0020         movs     r0, #0
08001028:  10bd         pop      {r4, pc}
0800102a:  00            .byte
0800102b:  00            .byte

; -------- 0x0800102c can_dispatch  callers=['0x80001bc'] --------
0800102c:  2de9fc41     push.w   {r2, r3, r4, r5, r6, r7, r8, lr}
08001030:  0026         movs     r6, #0
08001032:  0020         movs     r0, #0
08001034:  0090         str      r0, [sp]
08001036:  0190         str      r0, [sp, #4]
08001038:  494c         ldr      r4, [pc, #0x124]  ; 0x20000043 SRAM 0x20000043
0800103a:  0027         movs     r7, #0
0800103c:  0025         movs     r5, #0
0800103e:  a4f10b00     sub.w    r0, r4, #0xb
08001042:  c07a         ldrb     r0, [r0, #0xb]
08001044:  a038         subs     r0, #0xa0
08001046:  1728         cmp      r0, #0x17

; -------- 0x08001048   callers=[] --------
08001048:  7fd2         bhs      #0x800114a
0800104a:  dfe800f0     tbb      [pc, r0]

; -------- 0x0800104e   callers=[] --------
0800104e:  0c1b         subs     r4, r1, r4

; -------- 0x08001050   callers=[] --------
08001050:  1c26         movs     r6, #0x1c
08001052:  2736         adds     r6, #0x27
08001054:  407e         ldrb     r0, [r0, #0x19]
08001056:  7e7e         ldrb     r6, [r7, #0x19]
08001058:  7e7e         ldrb     r6, [r7, #0x19]
0800105a:  7e7e         ldrb     r6, [r7, #0x19]
0800105c:  7e7e         ldrb     r6, [r7, #0x19]
0800105e:  4154         strb     r1, [r0, r1]
08001060:  5f60         str      r7, [r3, #4]
08001062:  6172         strb     r1, [r4, #9]
08001064:  7300         lsls     r3, r6, #1

; -------- 0x08001066   callers=[] --------
08001066:  a020         movs     r0, #0xa0
08001068:  8df80000     strb.w   r0, [sp]
0800106c:  0120         movs     r0, #1
0800106e:  8df80100     strb.w   r0, [sp, #1]
08001072:  8df80200     strb.w   r0, [sp, #2]
08001076:  8df80300     strb.w   r0, [sp, #3]
0800107a:  8df80400     strb.w   r0, [sp, #4]
0800107e:  0126         movs     r6, #1
08001080:  0527         movs     r7, #5
08001082:  63e0         b        #0x800114c

; -------- 0x08001084   callers=[] --------
08001084:  62e0         b        #0x800114c

; -------- 0x08001086   callers=[] --------
08001086:  a220         movs     r0, #0xa2
08001088:  8df80000     strb.w   r0, [sp]
0800108c:  3548         ldr      r0, [pc, #0xd4]  ; 0x2000000c SRAM 0x2000000c

; -------- 0x0800108e   callers=[] --------
0800108e:  0068         ldr      r0, [r0]
08001090:  cdf80100     str.w    r0, [sp, #1]
08001094:  0126         movs     r6, #1
08001096:  0527         movs     r7, #5
08001098:  58e0         b        #0x800114c

; -------- 0x0800109a   callers=[] --------
0800109a:  57e0         b        #0x800114c

; -------- 0x0800109c   callers=[] --------
0800109c:  a420         movs     r0, #0xa4
0800109e:  8df80000     strb.w   r0, [sp]
080010a2:  3148         ldr      r0, [pc, #0xc4]  ; 0x20000014 SRAM 0x20000014
080010a4:  0078         ldrb     r0, [r0]
080010a6:  8df80100     strb.w   r0, [sp, #1]
080010aa:  2f48         ldr      r0, [pc, #0xbc]  ; 0x20000014 SRAM 0x20000014
080010ac:  0088         ldrh     r0, [r0]
080010ae:  000a         lsrs     r0, r0, #8
080010b0:  8df80200     strb.w   r0, [sp, #2]
080010b4:  0126         movs     r6, #1
080010b6:  0327         movs     r7, #3
080010b8:  48e0         b        #0x800114c

; -------- 0x080010ba   callers=[] --------
080010ba:  a520         movs     r0, #0xa5
080010bc:  8df80000     strb.w   r0, [sp]
080010c0:  2a48         ldr      r0, [pc, #0xa8]  ; 0x20000016 SRAM 0x20000016
080010c2:  0078         ldrb     r0, [r0]
080010c4:  8df80100     strb.w   r0, [sp, #1]
080010c8:  0126         movs     r6, #1
080010ca:  0227         movs     r7, #2
080010cc:  3ee0         b        #0x800114c

; -------- 0x080010ce   callers=[] --------
080010ce:  3de0         b        #0x800114c

; -------- 0x080010d0   callers=[] --------
080010d0:  a578         ldrb     r5, [r4, #2]
080010d2:  6078         ldrb     r0, [r4, #1]
080010d4:  00eb0520     add.w    r0, r0, r5, lsl #8
080010d8:  85b2         uxth     r5, r0
080010da:  2348         ldr      r0, [pc, #0x8c]  ; 0x20000014 SRAM 0x20000014
080010dc:  0088         ldrh     r0, [r0]
080010de:  a842         cmp      r0, r5
080010e0:  08d0         beq      #0x80010f4
080010e2:  e078         ldrb     r0, [r4, #3]
080010e4:  2279         ldrb     r2, [r4, #4]
080010e6:  40ea0221     orr.w    r1, r0, r2, lsl #8
080010ea:  2846         mov      r0, r5
080010ec:  00f032fc     bl       #0x8001954  ; pwm_set_freq_and_duty
080010f0:  1d48         ldr      r0, [pc, #0x74]  ; 0x20000014 SRAM 0x20000014
080010f2:  0580         strh     r5, [r0]
080010f4:  2ae0         b        #0x800114c

; -------- 0x080010f6   callers=[] --------
080010f6:  6578         ldrb     r5, [r4, #1]
080010f8:  1c48         ldr      r0, [pc, #0x70]  ; 0x20000016 SRAM 0x20000016
080010fa:  0078         ldrb     r0, [r0]
080010fc:  8542         cmp      r5, r0
080010fe:  04d0         beq      #0x800110a
08001100:  2846         mov      r0, r5
08001102:  00f047fc     bl       #0x8001994  ; pwm_set_duty
08001106:  1949         ldr      r1, [pc, #0x64]  ; 0x20000016 SRAM 0x20000016
08001108:  0d70         strb     r5, [r1]
0800110a:  1fe0         b        #0x800114c

; -------- 0x0800110c   callers=[] --------
0800110c:  1ee0         b        #0x800114c

; -------- 0x0800110e   callers=[] --------
0800110e:  1de0         b        #0x800114c

; -------- 0x08001110   callers=[] --------
08001110:  6578         ldrb     r5, [r4, #1]
08001112:  35b1         cbz      r5, #0x8001122
08001114:  0120         movs     r0, #1
08001116:  00f0dbff     bl       #0x80020d0  ; fan_pb6_write
0800111a:  0120         movs     r0, #1
0800111c:  1449         ldr      r1, [pc, #0x50]  ; 0x20000001 SRAM 0x20000001
0800111e:  0870         strb     r0, [r1]
08001120:  05e0         b        #0x800112e
08001122:  0020         movs     r0, #0
08001124:  00f0d4ff     bl       #0x80020d0  ; fan_pb6_write
08001128:  0020         movs     r0, #0
0800112a:  1149         ldr      r1, [pc, #0x44]  ; 0x20000001 SRAM 0x20000001
0800112c:  0870         strb     r0, [r1]
0800112e:  0de0         b        #0x800114c
08001130:  e00be00b      .word  0xe00be00b  

; -------- 0x08001134   callers=[] --------
08001134:  6078         ldrb     r0, [r4, #1]
08001136:  0f49         ldr      r1, [pc, #0x3c]  ; 0x20000018 SRAM 0x20000018
08001138:  0880         strh     r0, [r1]
0800113a:  a078         ldrb     r0, [r4, #2]
0800113c:  0988         ldrh     r1, [r1]
0800113e:  41ea0020     orr.w    r0, r1, r0, lsl #8
08001142:  00b2         sxth     r0, r0
08001144:  0b49         ldr      r1, [pc, #0x2c]  ; 0x20000018 SRAM 0x20000018
08001146:  0880         strh     r0, [r1]
08001148:  00e0         b        #0x800114c

; -------- 0x0800114a   callers=[] --------
0800114a:  00bf         nop      
0800114c:  00bf         nop      
0800114e:  1eb1         cbz      r6, #0x8001158
08001150:  3946         mov      r1, r7
08001152:  6846         mov      r0, sp
08001154:  fff77afe     bl       #0x8000e4c  ; can_send_payload
08001158:  0020         movs     r0, #0
0800115a:  bde8fc81     pop.w    {r2, r3, r4, r5, r6, r7, r8, pc}
0800115e:  0000         movs     r0, r0
08001160:  4300         lsls     r3, r0, #1
08001162:  0020         movs     r0, #0
08001164:  0c00         movs     r4, r1
08001166:  0020         movs     r0, #0

; -------- 0x08001168   callers=[] --------
08001168:  1400         movs     r4, r2
0800116a:  0020         movs     r0, #0
0800116c:  1600         movs     r6, r2
0800116e:  0020         movs     r0, #0
08001170:  0100         movs     r1, r0
08001172:  0020         movs     r0, #0
08001174:  1800         movs     r0, r3
08001176:  0020         movs     r0, #0

; -------- 0x08001178   callers=['0x8000388'] --------
08001178:  0349         ldr      r1, [pc, #0xc]  ; 0x20000028 SRAM 0x20000028
0800117a:  0860         str      r0, [r1]
0800117c:  00bf         nop      
0800117e:  0249         ldr      r1, [pc, #8]  ; 0x20000028 SRAM 0x20000028
08001180:  0968         ldr      r1, [r1]
08001182:  0029         cmp      r1, #0
08001184:  fbd1         bne      #0x800117e
08001186:  7047         bx       lr
08001188:  20000028      .word  0x20000028  SRAM 0x20000028

; -------- 0x0800118c   callers=['0x800020a'] --------
0800118c:  0448         ldr      r0, [pc, #0x10]  ; 0x20000028 SRAM 0x20000028

; -------- 0x0800118e   callers=[] --------
0800118e:  0068         ldr      r0, [r0]
08001190:  20b1         cbz      r0, #0x800119c
08001192:  0348         ldr      r0, [pc, #0xc]  ; 0x20000028 SRAM 0x20000028
08001194:  0068         ldr      r0, [r0]
08001196:  401e         subs     r0, r0, #1
08001198:  0149         ldr      r1, [pc, #4]  ; 0x20000028 SRAM 0x20000028
0800119a:  0860         str      r0, [r1]
0800119c:  7047         bx       lr
0800119e:  00            .byte
0800119f:  00            .byte
080011a0:  20000028      .word  0x20000028  SRAM 0x20000028

; -------- 0x080011a4 can_btr_from_baud  callers=['0x8000860'] --------
080011a4:  2de9f05f     push.w   {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
080011a8:  0746         mov      r7, r0
080011aa:  0024         movs     r4, #0
080011ac:  a246         mov      sl, r4
080011ae:  0220         movs     r0, #2
080011b0:  00f05afa     bl       #0x8001668  ; rcu_clock_freq_get
080011b4:  b0fbf7f6     udiv     r6, r0, r7
080011b8:  1820         movs     r0, #0x18
080011ba:  b6fbf0f5     udiv     r5, r6, r0
080011be:  4fea960b     lsr.w    fp, r6, #2
080011c2:  0fe0         b        #0x80011e4
080011c4:  6d1c         adds     r5, r5, #1
080011c6:  1624         movs     r4, #0x16
080011c8:  09e0         b        #0x80011de
080011ca:  e01c         adds     r0, r4, #3
080011cc:  691c         adds     r1, r5, #1
080011ce:  00fb01f9     mul      sb, r0, r1
080011d2:  b145         cmp      sb, r6
080011d4:  02d1         bne      #0x80011dc
080011d6:  4ff0010a     mov.w    sl, #1
080011da:  02e0         b        #0x80011e2
080011dc:  641e         subs     r4, r4, #1
080011de:  002c         cmp      r4, #0
080011e0:  f3d1         bne      #0x80011ca
080011e2:  00bf         nop      
080011e4:  baf1000f     cmp.w    sl, #0
080011e8:  01d1         bne      #0x80011ee
080011ea:  5d45         cmp      r5, fp
080011ec:  ead3         blo      #0x80011c4
080011ee:  baf1000f     cmp.w    sl, #0
080011f2:  14d0         beq      #0x800121e
080011f4:  0d48         ldr      r0, [pc, #0x34]  ; 0x080021f0 flash 0x080021f0
080011f6:  00ebc400     add.w    r0, r0, r4, lsl #3
080011fa:  8088         ldrh     r0, [r0, #4]
080011fc:  4ff4e001     mov.w    r1, #0x700000
08001200:  01ea0050     and.w    r0, r1, r0, lsl #20
08001204:  0949         ldr      r1, [pc, #0x24]  ; 0x080021f0 flash 0x080021f0
08001206:  31f83410     ldrh.w   r1, [r1, r4, lsl #3]
0800120a:  4ff47022     mov.w    r2, #0xf0000
0800120e:  02ea0141     and.w    r1, r2, r1, lsl #16
08001212:  0843         orrs     r0, r1
08001214:  c5f30901     ubfx     r1, r5, #0, #0xa
08001218:  40ea0108     orr.w    r8, r0, r1
0800121c:  02e0         b        #0x8001224
0800121e:  00bf         nop      
08001220:  00bf         nop      
08001222:  fee7         b        #0x8001222
08001224:  4046         mov      r0, r8
08001226:  bde8f09f     pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0800122a:  0000         movs     r0, r0
0800122c:  f021         movs     r1, #0xf0
0800122e:  0008         lsrs     r0, r0, #0x20

; -------- 0x08001230 periodic_status_A1  callers=['0x800157a'] --------
08001230:  00b5         push     {lr}
08001232:  2ded028b     vpush    {d8}
08001236:  83b0         sub      sp, #0xc
08001238:  0020         movs     r0, #0
0800123a:  0190         str      r0, [sp, #4]
0800123c:  0290         str      r0, [sp, #8]

; -------- 0x0800123e   callers=[] --------
0800123e:  9fed3d0a     vldr     s0, [pc, #0xf4]
08001242:  b0ee408a     vmov.f32 s16, s0
08001246:  00f005fb     bl       #0x8001854  ; adc_read_temperature_C
0800124a:  b0ee408a     vmov.f32 s16, s0
0800124e:  9fed390a     vldr     s0, [pc, #0xe4]
08001252:  38ee000a     vadd.f32 s0, s16, s0
08001256:  3848         ldr      r0, [pc, #0xe0]  ; 0x2000000c SRAM 0x2000000c
08001258:  80ed000a     vstr     s0, [r0]
0800125c:  00f026f9     bl       #0x80014ac  ; stub_bx_lr
08001260:  00f038fc     bl       #0x8001ad4  ; millis
08001264:  3549         ldr      r1, [pc, #0xd4]  ; 0x2000001c SRAM 0x2000001c
08001266:  0968         ldr      r1, [r1]
08001268:  8842         cmp      r0, r1
0800126a:  5ed3         blo      #0x800132a
0800126c:  a120         movs     r0, #0xa1
0800126e:  8df80400     strb.w   r0, [sp, #4]
08001272:  3348         ldr      r0, [pc, #0xcc]  ; 0x20000000 SRAM 0x20000000
08001274:  0178         ldrb     r1, [r0]
08001276:  9df80500     ldrb.w   r0, [sp, #5]
0800127a:  61f30000     bfi      r0, r1, #0, #1
0800127e:  8df80500     strb.w   r0, [sp, #5]
08001282:  3048         ldr      r0, [pc, #0xc0]  ; 0x20000001 SRAM 0x20000001
08001284:  0178         ldrb     r1, [r0]
08001286:  9df80500     ldrb.w   r0, [sp, #5]
0800128a:  61f34100     bfi      r0, r1, #1, #1
0800128e:  8df80500     strb.w   r0, [sp, #5]
08001292:  2d48         ldr      r0, [pc, #0xb4]  ; 0x20000002 SRAM 0x20000002
08001294:  0078         ldrb     r0, [r0]
08001296:  08b1         cbz      r0, #0x800129c
08001298:  0120         movs     r0, #1
0800129a:  00e0         b        #0x800129e
0800129c:  0020         movs     r0, #0
0800129e:  9df80510     ldrb.w   r1, [sp, #5]
080012a2:  60f38201     bfi      r1, r0, #2, #1
080012a6:  8df80510     strb.w   r1, [sp, #5]
080012aa:  2848         ldr      r0, [pc, #0xa0]  ; 0x20000010 SRAM 0x20000010
080012ac:  90ed000a     vldr     s0, [r0]
080012b0:  b5eec00a     vcmpe.f32 s0, #0
080012b4:  f1ee10fa     vmrs     apsr_nzcv, fpscr
080012b8:  01d0         beq      #0x80012be
080012ba:  0120         movs     r0, #1
080012bc:  00e0         b        #0x80012c0
080012be:  0020         movs     r0, #0
080012c0:  9df80510     ldrb.w   r1, [sp, #5]
080012c4:  60f34511     bfi      r1, r0, #5, #1
080012c8:  8df80510     strb.w   r1, [sp, #5]
080012cc:  2048         ldr      r0, [pc, #0x80]  ; 0x20000016 SRAM 0x20000016
080012ce:  0078         ldrb     r0, [r0]
080012d0:  0028         cmp      r0, #0
080012d2:  05dd         ble      #0x80012e0
080012d4:  1c48         ldr      r0, [pc, #0x70]  ; 0x20000002 SRAM 0x20000002
080012d6:  0078         ldrb     r0, [r0]
080012d8:  0028         cmp      r0, #0
080012da:  01dd         ble      #0x80012e0
080012dc:  0120         movs     r0, #1
080012de:  00e0         b        #0x80012e2
080012e0:  0020         movs     r0, #0
080012e2:  9df80510     ldrb.w   r1, [sp, #5]
080012e6:  60f3c301     bfi      r1, r0, #3, #1
080012ea:  8df80510     strb.w   r1, [sp, #5]
080012ee:  9df80500     ldrb.w   r0, [sp, #5]
080012f2:  20f01000     bic      r0, r0, #0x10
080012f6:  8df80500     strb.w   r0, [sp, #5]
080012fa:  9df80500     ldrb.w   r0, [sp, #5]
080012fe:  20f04000     bic      r0, r0, #0x40
08001302:  8df80500     strb.w   r0, [sp, #5]
08001306:  1248         ldr      r0, [pc, #0x48]  ; 0x20000016 SRAM 0x20000016
08001308:  0078         ldrb     r0, [r0]
0800130a:  8df80600     strb.w   r0, [sp, #6]
0800130e:  0a48         ldr      r0, [pc, #0x28]  ; 0x2000000c SRAM 0x2000000c
08001310:  90ed000a     vldr     s0, [r0]
08001314:  8ded020a     vstr     s0, [sp, #8]
08001318:  0821         movs     r1, #8
0800131a:  01a8         add      r0, sp, #4
0800131c:  fff796fd     bl       #0x8000e4c  ; can_send_payload
08001320:  00f0d8fb     bl       #0x8001ad4  ; millis
08001324:  1430         adds     r0, #0x14
08001326:  0549         ldr      r1, [pc, #0x14]  ; 0x2000001c SRAM 0x2000001c
08001328:  0860         str      r0, [r1]
0800132a:  03b0         add      sp, #0xc
0800132c:  bdec028b     vpop     {d8}
08001330:  00bd         pop      {pc}
08001332:  00            .byte
08001333:  00            .byte
08001334:  00000000      .word  0x00000000  
08001338:  2000000c      .word  0x2000000c  SRAM 0x2000000c
0800133c:  2000001c      .word  0x2000001c  SRAM 0x2000001c
08001340:  20000000      .word  0x20000000  SRAM 0x20000000
08001344:  20000001      .word  0x20000001  SRAM 0x20000001
08001348:  20000002      .word  0x20000002  SRAM 0x20000002
0800134c:  20000010      .word  0x20000010  SRAM 0x20000010
08001350:  20000016      .word  0x20000016  SRAM 0x20000016

; -------- 0x08001354 gpio_init_PB6_fan  callers=['0x8000538'] --------
08001354:  10b5         push     {r4, lr}
08001356:  4023         movs     r3, #0x40
08001358:  0222         movs     r2, #2
0800135a:  1021         movs     r1, #0x10
0800135c:  0148         ldr      r0, [pc, #4]  ; 0x40010c00 GPIOB
0800135e:  00f047f8     bl       #0x80013f0  ; gpio_init
08001362:  10bd         pop      {r4, pc}
08001364:  40010c00      .word  0x40010c00  GPIOB

; -------- 0x08001368 iwdg_configure  callers=['0x8001502'] --------
08001368:  30b5         push     {r4, r5, lr}
0800136a:  0246         mov      r2, r0
0800136c:  0b46         mov      r3, r1
0800136e:  164c         ldr      r4, [pc, #0x58]  ; 0x000fffff 
08001370:  0021         movs     r1, #0
08001372:  45f25550     movw     r0, #0x5555
08001376:  154d         ldr      r5, [pc, #0x54]  ; 0x40003000 IWDG
08001378:  2860         str      r0, [r5]
0800137a:  00bf         nop      
0800137c:  1348         ldr      r0, [pc, #0x4c]  ; 0x40003000 IWDG
0800137e:  c068         ldr      r0, [r0, #0xc]
08001380:  00f00101     and      r1, r0, #1
08001384:  601e         subs     r0, r4, #1
08001386:  041e         subs     r4, r0, #0
08001388:  01d0         beq      #0x800138e
0800138a:  0029         cmp      r1, #0
0800138c:  f6d1         bne      #0x800137c
0800138e:  09b1         cbz      r1, #0x8001394
08001390:  0020         movs     r0, #0
08001392:  30bd         pop      {r4, r5, pc}
08001394:  0d48         ldr      r0, [pc, #0x34]  ; 0x40003000 IWDG
08001396:  4360         str      r3, [r0, #4]
08001398:  0b4c         ldr      r4, [pc, #0x2c]  ; 0x000fffff 
0800139a:  00bf         nop      
0800139c:  0b48         ldr      r0, [pc, #0x2c]  ; 0x40003000 IWDG
0800139e:  c068         ldr      r0, [r0, #0xc]
080013a0:  00f00201     and      r1, r0, #2
080013a4:  601e         subs     r0, r4, #1
080013a6:  041e         subs     r4, r0, #0
080013a8:  01d0         beq      #0x80013ae
080013aa:  0029         cmp      r1, #0
080013ac:  f6d1         bne      #0x800139c
080013ae:  09b1         cbz      r1, #0x80013b4
080013b0:  0020         movs     r0, #0
080013b2:  eee7         b        #0x8001392
080013b4:  c2f30b00     ubfx     r0, r2, #0, #0xc
080013b8:  044d         ldr      r5, [pc, #0x10]  ; 0x40003000 IWDG
080013ba:  a860         str      r0, [r5, #8]
080013bc:  4af6aa20     movw     r0, #0xaaaa
080013c0:  2860         str      r0, [r5]
080013c2:  0120         movs     r0, #1
080013c4:  e5e7         b        #0x8001392
080013c6:  00            .byte
080013c7:  00            .byte
080013c8:  000fffff      .word  0x000fffff  
080013cc:  40003000      .word  0x40003000  IWDG

; -------- 0x080013d0 iwdg_reload  callers=['0x8001576'] --------
080013d0:  4af6aa20     movw     r0, #0xaaaa
080013d4:  0149         ldr      r1, [pc, #4]  ; 0x40003000 IWDG
080013d6:  0860         str      r0, [r1]
080013d8:  7047         bx       lr
080013da:  00            .byte
080013db:  00            .byte
080013dc:  40003000      .word  0x40003000  IWDG

; -------- 0x080013e0 iwdg_start  callers=['0x800150a'] --------
080013e0:  4cf6cc40     movw     r0, #0xcccc
080013e4:  0149         ldr      r1, [pc, #4]  ; 0x40003000 IWDG
080013e6:  0860         str      r0, [r1]
080013e8:  7047         bx       lr
080013ea:  00            .byte
080013eb:  00            .byte
080013ec:  40003000      .word  0x40003000  IWDG

; -------- 0x080013f0 gpio_init  callers=['0x8001dec', '0x80014c2', '0x8000346', '0x800135e', '0x80008bc', '0x80008ca'] --------
080013f0:  f0b5         push     {r4, r5, r6, r7, lr}
080013f2:  0446         mov      r4, r0
080013f4:  1646         mov      r6, r2
080013f6:  0025         movs     r5, #0
080013f8:  0022         movs     r2, #0
080013fa:  01f00f05     and      r5, r1, #0xf
080013fe:  01f01007     and      r7, r1, #0x10
08001402:  47b1         cbz      r7, #0x8001416
08001404:  042e         cmp      r6, #4
08001406:  05d1         bne      #0x8001414
08001408:  45f00305     orr      r5, r5, #3
0800140c:  e76b         ldr      r7, [r4, #0x3c]
0800140e:  1f43         orrs     r7, r3
08001410:  e763         str      r7, [r4, #0x3c]
08001412:  00e0         b        #0x8001416
08001414:  3543         orrs     r5, r6
08001416:  0020         movs     r0, #0
08001418:  1ee0         b        #0x8001458
0800141a:  0127         movs     r7, #1
0800141c:  8740         lsls     r7, r0
0800141e:  1f40         ands     r7, r3
08001420:  c7b1         cbz      r7, #0x8001454
08001422:  2268         ldr      r2, [r4]
08001424:  4fea800c     lsl.w    ip, r0, #2
08001428:  0f27         movs     r7, #0xf
0800142a:  07fa0cf7     lsl.w    r7, r7, ip
0800142e:  ba43         bics     r2, r7
08001430:  8700         lsls     r7, r0, #2
08001432:  05fa07f7     lsl.w    r7, r5, r7
08001436:  3a43         orrs     r2, r7
08001438:  2829         cmp      r1, #0x28
0800143a:  04d1         bne      #0x8001446
0800143c:  0127         movs     r7, #1
0800143e:  8740         lsls     r7, r0
08001440:  1f40         ands     r7, r3
08001442:  6761         str      r7, [r4, #0x14]
08001444:  05e0         b        #0x8001452
08001446:  4829         cmp      r1, #0x48
08001448:  03d1         bne      #0x8001452
0800144a:  0127         movs     r7, #1
0800144c:  8740         lsls     r7, r0
0800144e:  1f40         ands     r7, r3
08001450:  2761         str      r7, [r4, #0x10]
08001452:  2260         str      r2, [r4]
08001454:  471c         adds     r7, r0, #1
08001456:  b8b2         uxth     r0, r7
08001458:  0828         cmp      r0, #8
0800145a:  ded3         blo      #0x800141a
0800145c:  0820         movs     r0, #8
0800145e:  22e0         b        #0x80014a6
08001460:  0127         movs     r7, #1
08001462:  8740         lsls     r7, r0
08001464:  1f40         ands     r7, r3
08001466:  e7b1         cbz      r7, #0x80014a2
08001468:  6268         ldr      r2, [r4, #4]
0800146a:  a0f10807     sub.w    r7, r0, #8
0800146e:  4fea870c     lsl.w    ip, r7, #2
08001472:  0f27         movs     r7, #0xf
08001474:  07fa0cf7     lsl.w    r7, r7, ip
08001478:  ba43         bics     r2, r7
0800147a:  a0f10807     sub.w    r7, r0, #8
0800147e:  bf00         lsls     r7, r7, #2
08001480:  05fa07f7     lsl.w    r7, r5, r7
08001484:  3a43         orrs     r2, r7
08001486:  2829         cmp      r1, #0x28
08001488:  04d1         bne      #0x8001494
0800148a:  0127         movs     r7, #1
0800148c:  8740         lsls     r7, r0
0800148e:  1f40         ands     r7, r3
08001490:  6761         str      r7, [r4, #0x14]
08001492:  05e0         b        #0x80014a0
08001494:  4829         cmp      r1, #0x48
08001496:  03d1         bne      #0x80014a0
08001498:  0127         movs     r7, #1
0800149a:  8740         lsls     r7, r0
0800149c:  1f40         ands     r7, r3
0800149e:  2761         str      r7, [r4, #0x10]
080014a0:  6260         str      r2, [r4, #4]
080014a2:  471c         adds     r7, r0, #1
080014a4:  b8b2         uxth     r0, r7
080014a6:  1028         cmp      r0, #0x10
080014a8:  dad3         blo      #0x8001460
080014aa:  f0bd         pop      {r4, r5, r6, r7, pc}

; -------- 0x080014ac stub_bx_lr  callers=['0x800125c'] --------
080014ac:  7047         bx       lr
080014ae:  00            .byte
080014af:  00            .byte

; -------- 0x080014b0 gpio_init_PA6_led  callers=['0x8000540'] --------
080014b0:  10b5         push     {r4, lr}
080014b2:  40f20260     movw     r0, #0x602
080014b6:  00f097f9     bl       #0x80017e8  ; rcu_periph_clock_enable
080014ba:  4023         movs     r3, #0x40
080014bc:  0322         movs     r2, #3
080014be:  1021         movs     r1, #0x10
080014c0:  0348         ldr      r0, [pc, #0xc]  ; 0x40010800 GPIOA
080014c2:  fff795ff     bl       #0x80013f0  ; gpio_init
080014c6:  4020         movs     r0, #0x40
080014c8:  0149         ldr      r1, [pc, #4]  ; 0x40010800 GPIOA
080014ca:  1431         adds     r1, #0x14
080014cc:  0860         str      r0, [r1]
080014ce:  10bd         pop      {r4, pc}
080014d0:  40010800      .word  0x40010800  GPIOA

; -------- 0x080014d4 led_pa6_off  callers=['0x800156c'] --------
080014d4:  4020         movs     r0, #0x40
080014d6:  0149         ldr      r1, [pc, #4]  ; 0x40010814 GPIOA_BC/BRR
080014d8:  0860         str      r0, [r1]
080014da:  7047         bx       lr
080014dc:  40010814      .word  0x40010814  GPIOA_BC/BRR

; -------- 0x080014e0 led_pa6_on  callers=['0x8001506', '0x8001560'] --------
080014e0:  4020         movs     r0, #0x40
080014e2:  0149         ldr      r1, [pc, #4]  ; 0x40010810 GPIOA_BOP/BSRR
080014e4:  0860         str      r0, [r1]
080014e6:  7047         bx       lr
080014e8:  40010810      .word  0x40010810  GPIOA_BOP/BSRR

; -------- 0x080014ec main  callers=[] --------
080014ec:  00f0cafa     bl       #0x8001a84  ; systick_1ms_init
080014f0:  fff7caf9     bl       #0x8000888  ; can_gpio_clock_init
080014f4:  fff744f8     bl       #0x8000580  ; can_init_500k
080014f8:  fff71df8     bl       #0x8000536  ; gpio_board_init
080014fc:  0321         movs     r1, #3
080014fe:  4ff41670     mov.w    r0, #0x258
08001502:  fff731ff     bl       #0x8001368  ; iwdg_configure
08001506:  fff7ebff     bl       #0x80014e0  ; led_pa6_on
0800150a:  fff769ff     bl       #0x80013e0  ; iwdg_start
0800150e:  1c49         ldr      r1, [pc, #0x70]  ; 0x20000038 SRAM 0x20000038
08001510:  0420         movs     r0, #4
08001512:  fff7c5fc     bl       #0x8000ea0  ; can_struct_init
08001516:  00f05ffc     bl       #0x8001dd8  ; tim2_ch3_pwm_init
0800151a:  46f2a810     movw     r0, #0x61a8
0800151e:  1949         ldr      r1, [pc, #0x64]  ; 0x20000014 SRAM 0x20000014
08001520:  0880         strh     r0, [r1]
08001522:  0020         movs     r0, #0
08001524:  1849         ldr      r1, [pc, #0x60]  ; 0x20000016 SRAM 0x20000016
08001526:  0870         strb     r0, [r1]
08001528:  0846         mov      r0, r1
0800152a:  0178         ldrb     r1, [r0]
0800152c:  1548         ldr      r0, [pc, #0x54]  ; 0x20000014 SRAM 0x20000014
0800152e:  0088         ldrh     r0, [r0]
08001530:  00f010fa     bl       #0x8001954  ; pwm_set_freq_and_duty
08001534:  4ff08040     mov.w    r0, #0x40000000
08001538:  00f066fd     bl       #0x8002008  ; timer_enable
0800153c:  0120         movs     r0, #1
0800153e:  00f0c7fd     bl       #0x80020d0  ; fan_pb6_write
08001542:  1ce0         b        #0x800157e
08001544:  00f0c6fa     bl       #0x8001ad4  ; millis
08001548:  1049         ldr      r1, [pc, #0x40]  ; 0x20000020 SRAM 0x20000020
0800154a:  0968         ldr      r1, [r1]
0800154c:  8842         cmp      r0, r1
0800154e:  14d3         blo      #0x800157a
08001550:  00f0c0fa     bl       #0x8001ad4  ; millis
08001554:  c830         adds     r0, #0xc8
08001556:  0d49         ldr      r1, [pc, #0x34]  ; 0x20000020 SRAM 0x20000020
08001558:  0860         str      r0, [r1]
0800155a:  0d48         ldr      r0, [pc, #0x34]  ; 0x20000024 SRAM 0x20000024
0800155c:  0078         ldrb     r0, [r0]
0800155e:  28b1         cbz      r0, #0x800156c
08001560:  fff7beff     bl       #0x80014e0  ; led_pa6_on
08001564:  0020         movs     r0, #0
08001566:  0a49         ldr      r1, [pc, #0x28]  ; 0x20000024 SRAM 0x20000024
08001568:  0870         strb     r0, [r1]
0800156a:  04e0         b        #0x8001576
0800156c:  fff7b2ff     bl       #0x80014d4  ; led_pa6_off
08001570:  0120         movs     r0, #1
08001572:  0749         ldr      r1, [pc, #0x1c]  ; 0x20000024 SRAM 0x20000024
08001574:  0870         strb     r0, [r1]
08001576:  fff72bff     bl       #0x80013d0  ; iwdg_reload
0800157a:  fff759fe     bl       #0x8001230  ; periodic_status_A1
0800157e:  e1e7         b        #0x8001544
08001580:  20000038      .word  0x20000038  SRAM 0x20000038
08001584:  20000014      .word  0x20000014  SRAM 0x20000014
08001588:  20000016      .word  0x20000016  SRAM 0x20000016
0800158c:  20000020      .word  0x20000020  SRAM 0x20000020
08001590:  20000024      .word  0x20000024  SRAM 0x20000024

; -------- 0x08001594 nvic_enable_irq  callers=['0x80005d8'] --------
08001594:  2de9f041     push.w   {r4, r5, r6, r7, r8, lr}
08001598:  0346         mov      r3, r0
0800159a:  0d46         mov      r5, r1
0800159c:  1646         mov      r6, r2
0800159e:  0024         movs     r4, #0
080015a0:  0027         movs     r7, #0
080015a2:  a046         mov      r8, r4
080015a4:  2448         ldr      r0, [pc, #0x90]  ; 0xe000ed0c AIRCR
080015a6:  0068         ldr      r0, [r0]
080015a8:  00f4e060     and      r0, r0, #0x700
080015ac:  b0f5a06f     cmp.w    r0, #0x500
080015b0:  15d0         beq      #0x80015de
080015b2:  06dc         bgt      #0x80015c2
080015b4:  b0f5407f     cmp.w    r0, #0x300
080015b8:  18d0         beq      #0x80015ec
080015ba:  b0f5806f     cmp.w    r0, #0x400
080015be:  19d1         bne      #0x80015f4
080015c0:  10e0         b        #0x80015e4
080015c2:  b0f5c06f     cmp.w    r0, #0x600
080015c6:  06d0         beq      #0x80015d6
080015c8:  b0f5e06f     cmp.w    r0, #0x700
080015cc:  12d1         bne      #0x80015f4
080015ce:  0027         movs     r7, #0
080015d0:  4ff00408     mov.w    r8, #4
080015d4:  15e0         b        #0x8001602
080015d6:  0127         movs     r7, #1
080015d8:  4ff00308     mov.w    r8, #3
080015dc:  11e0         b        #0x8001602
080015de:  0227         movs     r7, #2
080015e0:  b846         mov      r8, r7
080015e2:  0ee0         b        #0x8001602
080015e4:  0327         movs     r7, #3
080015e6:  4ff00108     mov.w    r8, #1
080015ea:  0ae0         b        #0x8001602
080015ec:  0427         movs     r7, #4
080015ee:  4ff00008     mov.w    r8, #0
080015f2:  06e0         b        #0x8001602
080015f4:  4ff4a060     mov.w    r0, #0x500
080015f8:  00f022f8     bl       #0x8001640
080015fc:  0227         movs     r7, #2
080015fe:  b846         mov      r8, r7
08001600:  00bf         nop      
08001602:  00bf         nop      
08001604:  c7f10400     rsb.w    r0, r7, #4
08001608:  05fa00f4     lsl.w    r4, r5, r0
0800160c:  c8f10401     rsb.w    r1, r8, #4
08001610:  0f20         movs     r0, #0xf
08001612:  c840         lsrs     r0, r1
08001614:  3040         ands     r0, r6
08001616:  0443         orrs     r4, r0
08001618:  2401         lsls     r4, r4, #4
0800161a:  0848         ldr      r0, [pc, #0x20]  ; 0xe000e400 NVIC_IPR
0800161c:  c454         strb     r4, [r0, r3]
0800161e:  03f01f01     and      r1, r3, #0x1f
08001622:  0120         movs     r0, #1
08001624:  8840         lsls     r0, r1
08001626:  5911         asrs     r1, r3, #5
08001628:  8900         lsls     r1, r1, #2
0800162a:  01f1e021     add.w    r1, r1, #-0x1fff2000
0800162e:  c1f80001     str.w    r0, [r1, #0x100]
08001632:  bde8f081     pop.w    {r4, r5, r6, r7, r8, pc}
08001636:  0000         movs     r0, r0
08001638:  0ced00e0     stc      p0, c14, [ip, #-0]
0800163c:  00e4         b        #0x8000e40
0800163e:  00            .byte
0800163f:  e0            .byte

; -------- 0x08001640   callers=['0x80015f8'] --------
08001640:  0249         ldr      r1, [pc, #8]  ; 0x05fa0000 
08001642:  0143         orrs     r1, r0
08001644:  024a         ldr      r2, [pc, #8]  ; 0xe000ed0c AIRCR
08001646:  1160         str      r1, [r2]
08001648:  7047         bx       lr
0800164a:  00            .byte
0800164b:  00            .byte
0800164c:  05fa0000      .word  0x05fa0000  
08001650:  e000ed0c      .word  0xe000ed0c  AIRCR

; -------- 0x08001654   callers=['0x800025a'] --------
08001654:  024a         ldr      r2, [pc, #8]  ; 0x1fffff80 
08001656:  0a40         ands     r2, r1
08001658:  0243         orrs     r2, r0
0800165a:  024b         ldr      r3, [pc, #8]  ; 0xe000ed08 VTOR
0800165c:  1a60         str      r2, [r3]
0800165e:  7047         bx       lr
08001660:  1fffff80      .word  0x1fffff80  
08001664:  e000ed08      .word  0xe000ed08  VTOR

; -------- 0x08001668 rcu_clock_freq_get  callers=['0x80011b0'] --------
08001668:  2de9f14f     push.w   {r0, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0800166c:  8eb0         sub      sp, #0x38
0800166e:  0020         movs     r0, #0
08001670:  0c90         str      r0, [sp, #0x30]
08001672:  55a0         adr      r0, #0x154
08001674:  90e8004c     ldm.w    r0, {sl, fp, lr}
08001678:  c068         ldr      r0, [r0, #0xc]
0800167a:  cde905be     strd     fp, lr, [sp, #0x14]
0800167e:  cdf810a0     str.w    sl, [sp, #0x10]
08001682:  0790         str      r0, [sp, #0x1c]
08001684:  51a0         adr      r0, #0x144
08001686:  d0f804a0     ldr.w    sl, [r0, #4]
0800168a:  0068         ldr      r0, [r0]
0800168c:  cde9020a     strd     r0, sl, [sp, #8]
08001690:  0ff2381a     addw     sl, pc, #0x138
08001694:  dae9000a     ldrd     r0, sl, [sl]
08001698:  cde9000a     strd     r0, sl, [sp]
0800169c:  4e48         ldr      r0, [pc, #0x138]  ; 0x40021000 RCU
0800169e:  4068         ldr      r0, [r0, #4]
080016a0:  c0f38100     ubfx     r0, r0, #2, #2
080016a4:  0d90         str      r0, [sp, #0x34]
080016a6:  0d98         ldr      r0, [sp, #0x34]
080016a8:  20b1         cbz      r0, #0x80016b4
080016aa:  0128         cmp      r0, #1
080016ac:  04d0         beq      #0x80016b8
080016ae:  0228         cmp      r0, #2
080016b0:  56d1         bne      #0x8001760
080016b2:  03e0         b        #0x80016bc
080016b4:  494a         ldr      r2, [pc, #0x124]  ; 0x007a1200 const 8000000
080016b6:  55e0         b        #0x8001764
080016b8:  484a         ldr      r2, [pc, #0x120]  ; 0x007a1200 const 8000000
080016ba:  53e0         b        #0x8001764
080016bc:  4648         ldr      r0, [pc, #0x118]  ; 0x40021000 RCU
080016be:  4068         ldr      r0, [r0, #4]
080016c0:  00f48039     and      sb, r0, #0x10000
080016c4:  b9f5803f     cmp.w    sb, #0x10000
080016c8:  2fd1         bne      #0x800172a
080016ca:  4348         ldr      r0, [pc, #0x10c]  ; 0x40021000 RCU
080016cc:  c06a         ldr      r0, [r0, #0x2c]
080016ce:  00f08040     and      r0, r0, #0x40000000
080016d2:  0b90         str      r0, [sp, #0x2c]
080016d4:  0b98         ldr      r0, [sp, #0x2c]
080016d6:  08b9         cbnz     r0, #0x80016dc
080016d8:  4049         ldr      r1, [pc, #0x100]  ; 0x007a1200 const 8000000
080016da:  00e0         b        #0x80016de
080016dc:  4049         ldr      r1, [pc, #0x100]  ; 0x02dc6c00 const 48000000
080016de:  3e48         ldr      r0, [pc, #0xf8]  ; 0x40021000 RCU
080016e0:  c06a         ldr      r0, [r0, #0x2c]
080016e2:  00f48030     and      r0, r0, #0x10000
080016e6:  0a90         str      r0, [sp, #0x28]
080016e8:  0a98         ldr      r0, [sp, #0x28]
080016ea:  b0f5803f     cmp.w    r0, #0x10000
080016ee:  12d1         bne      #0x8001716
080016f0:  3948         ldr      r0, [pc, #0xe4]  ; 0x40021000 RCU
080016f2:  c06a         ldr      r0, [r0, #0x2c]
080016f4:  c0f30310     ubfx     r0, r0, #4, #4
080016f8:  401c         adds     r0, r0, #1
080016fa:  0890         str      r0, [sp, #0x20]
080016fc:  3648         ldr      r0, [pc, #0xd8]  ; 0x40021000 RCU
080016fe:  c06a         ldr      r0, [r0, #0x2c]
08001700:  c0f30320     ubfx     r0, r0, #8, #4
08001704:  871c         adds     r7, r0, #2
08001706:  112f         cmp      r7, #0x11
08001708:  00d1         bne      #0x800170c
0800170a:  1427         movs     r7, #0x14
0800170c:  0898         ldr      r0, [sp, #0x20]
0800170e:  b1fbf0f0     udiv     r0, r1, r0
08001712:  00fb07f1     mul      r1, r0, r7
08001716:  3048         ldr      r0, [pc, #0xc0]  ; 0x40021000 RCU
08001718:  c06a         ldr      r0, [r0, #0x2c]
0800171a:  00f00f00     and      r0, r0, #0xf
0800171e:  401c         adds     r0, r0, #1
08001720:  0990         str      r0, [sp, #0x24]
08001722:  0998         ldr      r0, [sp, #0x24]
08001724:  b1fbf0f1     udiv     r1, r1, r0
08001728:  00e0         b        #0x800172c
0800172a:  2e49         ldr      r1, [pc, #0xb8]  ; 0x003d0900 const 4000000
0800172c:  2a48         ldr      r0, [pc, #0xa8]  ; 0x40021000 RCU
0800172e:  4068         ldr      r0, [r0, #4]
08001730:  c0f38343     ubfx     r3, r0, #0x12, #4
08001734:  2848         ldr      r0, [pc, #0xa0]  ; 0x40021000 RCU
08001736:  4068         ldr      r0, [r0, #4]
08001738:  00f00050     and      r0, r0, #0x20000000
0800173c:  08b1         cbz      r0, #0x8001742
0800173e:  43f01003     orr      r3, r3, #0x10
08001742:  0f2b         cmp      r3, #0xf
08001744:  01d2         bhs      #0x800174a
08001746:  9b1c         adds     r3, r3, #2
08001748:  00e0         b        #0x800174c
0800174a:  5b1c         adds     r3, r3, #1
0800174c:  01fb03f2     mul      r2, r1, r3
08001750:  0f2b         cmp      r3, #0xf
08001752:  04d1         bne      #0x800175e
08001754:  01eb4100     add.w    r0, r1, r1, lsl #1
08001758:  4000         lsls     r0, r0, #1
0800175a:  00eb5102     add.w    r2, r0, r1, lsr #1
0800175e:  01e0         b        #0x8001764
08001760:  1e4a         ldr      r2, [pc, #0x78]  ; 0x007a1200 const 8000000
08001762:  00bf         nop      
08001764:  00bf         nop      
08001766:  1c48         ldr      r0, [pc, #0x70]  ; 0x40021000 RCU
08001768:  4068         ldr      r0, [r0, #4]
0800176a:  c0f30315     ubfx     r5, r0, #4, #4
0800176e:  04a8         add      r0, sp, #0x10
08001770:  465d         ldrb     r6, [r0, r5]
08001772:  22fa06f4     lsr.w    r4, r2, r6
08001776:  1848         ldr      r0, [pc, #0x60]  ; 0x40021000 RCU
08001778:  4068         ldr      r0, [r0, #4]
0800177a:  c0f30225     ubfx     r5, r0, #8, #3
0800177e:  02a8         add      r0, sp, #8
08001780:  465d         ldrb     r6, [r0, r5]
08001782:  24fa06fc     lsr.w    ip, r4, r6
08001786:  1448         ldr      r0, [pc, #0x50]  ; 0x40021000 RCU
08001788:  4068         ldr      r0, [r0, #4]
0800178a:  c0f3c225     ubfx     r5, r0, #0xb, #3
0800178e:  1df80560     ldrb.w   r6, [sp, r5]
08001792:  24fa06f8     lsr.w    r8, r4, r6
08001796:  0e98         ldr      r0, [sp, #0x38]
08001798:  30b1         cbz      r0, #0x80017a8
0800179a:  0128         cmp      r0, #1
0800179c:  06d0         beq      #0x80017ac
0800179e:  0228         cmp      r0, #2
080017a0:  06d0         beq      #0x80017b0
080017a2:  0328         cmp      r0, #3
080017a4:  0ad1         bne      #0x80017bc
080017a6:  06e0         b        #0x80017b6
080017a8:  0c92         str      r2, [sp, #0x30]
080017aa:  08e0         b        #0x80017be
080017ac:  0c94         str      r4, [sp, #0x30]
080017ae:  06e0         b        #0x80017be
080017b0:  cdf830c0     str.w    ip, [sp, #0x30]
080017b4:  03e0         b        #0x80017be
080017b6:  cdf83080     str.w    r8, [sp, #0x30]
080017ba:  00e0         b        #0x80017be
080017bc:  00bf         nop      
080017be:  00bf         nop      
080017c0:  0c98         ldr      r0, [sp, #0x30]
080017c2:  0fb0         add      sp, #0x3c
080017c4:  bde8f08f     pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
080017c8:  0000         movs     r0, r0
080017ca:  0000         movs     r0, r0
080017cc:  0000         movs     r0, r0
080017ce:  0000         movs     r0, r0
080017d0:  0102         lsls     r1, r0, #8
080017d2:  0304         lsls     r3, r0, #0x10
080017d4:  0607         lsls     r6, r0, #0x1c
080017d6:  0809         lsrs     r0, r1, #4
080017d8:  0010         asrs     r0, r0, #0x20
080017da:  0240         ands     r2, r0
080017dc:  0012         asrs     r0, r0, #8
080017de:  7a00         lsls     r2, r7, #1
080017e0:  006c         ldr      r0, [r0, #0x40]
080017e2:  dc02         lsls     r4, r3, #0xb
080017e4:  0009         lsrs     r0, r0, #4
080017e6:  3d00         movs     r5, r7

; -------- 0x080017e8 rcu_periph_clock_enable  callers=['0x8001de0', '0x80014b6', '0x800034e', '0x800088e', '0x8000896', '0x800089e', '0x80008a6', '0x80008ae'] --------
080017e8:  064a         ldr      r2, [pc, #0x18]  ; 0x40021000 RCU
080017ea:  02eb9011     add.w    r1, r2, r0, lsr #6
080017ee:  0968         ldr      r1, [r1]
080017f0:  00f01f03     and      r3, r0, #0x1f
080017f4:  0122         movs     r2, #1
080017f6:  9a40         lsls     r2, r3
080017f8:  1143         orrs     r1, r2
080017fa:  024b         ldr      r3, [pc, #8]  ; 0x40021000 RCU
080017fc:  03eb9012     add.w    r2, r3, r0, lsr #6
08001800:  1160         str      r1, [r2]
08001802:  7047         bx       lr
08001804:  40021000      .word  0x40021000  RCU

; -------- 0x08001808 rcu_periph_clock_disable_or_reset?  callers=['0x8001f34', '0x8001f22', '0x8001f0e', '0x8001fca', '0x8001f6a', '0x8001f58', '0x8001f46', '0x8001f7e', '0x8001efc', '0x8001fee', '0x8001fb6', '0x8001fa4', '0x8001f90', '0x8001fdc', '0x8000606', '0x8000618'] --------
08001808:  064a         ldr      r2, [pc, #0x18]  ; 0x40021000 RCU
0800180a:  02eb9011     add.w    r1, r2, r0, lsr #6
0800180e:  0968         ldr      r1, [r1]
08001810:  00f01f03     and      r3, r0, #0x1f
08001814:  0122         movs     r2, #1
08001816:  9a40         lsls     r2, r3
08001818:  9143         bics     r1, r2
0800181a:  024b         ldr      r3, [pc, #8]  ; 0x40021000 RCU
0800181c:  03eb9012     add.w    r2, r3, r0, lsr #6
08001820:  1160         str      r1, [r2]
08001822:  7047         bx       lr
08001824:  40021000      .word  0x40021000  RCU

; -------- 0x08001828 rcu_periph_reset_disable?  callers=['0x8001f2c', '0x8001f1a', '0x8001f06', '0x8001fc2', '0x8001f62', '0x8001f50', '0x8001f3e', '0x8001f76', '0x8001ef4', '0x8001fe6', '0x8001fae', '0x8001f9c', '0x8001f88', '0x8001fd4', '0x80005fe', '0x8000610'] --------
08001828:  064a         ldr      r2, [pc, #0x18]  ; 0x40021000 RCU
0800182a:  02eb9011     add.w    r1, r2, r0, lsr #6
0800182e:  0968         ldr      r1, [r1]
08001830:  00f01f03     and      r3, r0, #0x1f
08001834:  0122         movs     r2, #1
08001836:  9a40         lsls     r2, r3
08001838:  1143         orrs     r1, r2
0800183a:  024b         ldr      r3, [pc, #8]  ; 0x40021000 RCU
0800183c:  03eb9012     add.w    r2, r3, r0, lsr #6
08001840:  1160         str      r1, [r2]
08001842:  7047         bx       lr
08001844:  40021000      .word  0x40021000  RCU

; -------- 0x08001848   callers=['0x8001868'] --------
08001848:  10b5         push     {r4, lr}
0800184a:  0020         movs     r0, #0
0800184c:  fef758fd     bl       #0x8000300  ; adc_read_channel
08001850:  10bd         pop      {r4, pc}
08001852:  00            .byte
08001853:  00            .byte

; -------- 0x08001854 adc_read_temperature_C  callers=['0x8001246'] --------
08001854:  10b5         push     {r4, lr}
08001856:  2ded028b     vpush    {d8}
0800185a:  9fed100a     vldr     s0, [pc, #0x40]
0800185e:  b0ee408a     vmov.f32 s16, s0
08001862:  0024         movs     r4, #0
08001864:  00bf         nop      
08001866:  0ae0         b        #0x800187e
08001868:  fff7eeff     bl       #0x8001848
0800186c:  00ee100a     vmov     s0, r0
08001870:  b8ee400a     vcvt.f32.u32 s0, s0
08001874:  30ee080a     vadd.f32 s0, s0, s16
08001878:  b0ee408a     vmov.f32 s16, s0
0800187c:  641c         adds     r4, r4, #1
0800187e:  082c         cmp      r4, #8
08001880:  f2db         blt      #0x8001868
08001882:  bdeec80a     vcvt.s32.f32 s0, s16
08001886:  10ee100a     vmov     r0, s0
0800188a:  00f009f8     bl       #0x80018a0  ; thermistor_lookup
0800188e:  b0ee408a     vmov.f32 s16, s0
08001892:  b0ee480a     vmov.f32 s0, s16
08001896:  bdec028b     vpop     {d8}
0800189a:  10bd         pop      {r4, pc}
0800189c:  00000000      .word  0x00000000  

; -------- 0x080018a0 thermistor_lookup  callers=['0x800188a'] --------
080018a0:  f0b5         push     {r4, r5, r6, r7, lr}
080018a2:  0146         mov      r1, r0
080018a4:  0020         movs     r0, #0
080018a6:  4026         movs     r6, #0x40
080018a8:  0120         movs     r0, #1
080018aa:  42e0         b        #0x8001932
080018ac:  471e         subs     r7, r0, #1
080018ae:  dff8a0c0     ldr.w    ip, [pc, #0xa0]
080018b2:  3cf92720     ldrsh.w  r2, [ip, r7, lsl #2]
080018b6:  6746         mov      r7, ip
080018b8:  37f92030     ldrsh.w  r3, [r7, r0, lsl #2]
080018bc:  9142         cmp      r1, r2
080018be:  08dc         bgt      #0x80018d2
080018c0:  07eb8007     add.w    r7, r7, r0, lsl #2
080018c4:  b7f90270     ldrsh.w  r7, [r7, #2]
080018c8:  00ee107a     vmov     s0, r7
080018cc:  b8eec00a     vcvt.f32.s32 s0, s0
080018d0:  f0bd         pop      {r4, r5, r6, r7, pc}
080018d2:  9142         cmp      r1, r2
080018d4:  27dd         ble      #0x8001926
080018d6:  9942         cmp      r1, r3
080018d8:  25da         bge      #0x8001926
080018da:  471e         subs     r7, r0, #1
080018dc:  dff870c0     ldr.w    ip, [pc, #0x70]
080018e0:  0ceb8707     add.w    r7, ip, r7, lsl #2
080018e4:  b7f90240     ldrsh.w  r4, [r7, #2]
080018e8:  6746         mov      r7, ip
080018ea:  07eb8007     add.w    r7, r7, r0, lsl #2
080018ee:  b7f90250     ldrsh.w  r5, [r7, #2]
080018f2:  8f1a         subs     r7, r1, r2
080018f4:  00ee107a     vmov     s0, r7
080018f8:  f8eec00a     vcvt.f32.s32 s1, s0
080018fc:  2f1b         subs     r7, r5, r4
080018fe:  00ee107a     vmov     s0, r7
08001902:  b8eec00a     vcvt.f32.s32 s0, s0
08001906:  20ee801a     vmul.f32 s2, s1, s0
0800190a:  9f1a         subs     r7, r3, r2
0800190c:  00ee107a     vmov     s0, r7
08001910:  b8eec00a     vcvt.f32.s32 s0, s0
08001914:  c1ee000a     vdiv.f32 s1, s2, s0
08001918:  00ee104a     vmov     s0, r4
0800191c:  b8eec00a     vcvt.f32.s32 s0, s0
08001920:  30ee800a     vadd.f32 s0, s1, s0
08001924:  d4e7         b        #0x80018d0
08001926:  9942         cmp      r1, r3
08001928:  00dd         ble      #0x800192c
0800192a:  00e0         b        #0x800192e
0800192c:  00bf         nop      
0800192e:  471c         adds     r7, r0, #1
08001930:  f8b2         uxtb     r0, r7
08001932:  4028         cmp      r0, #0x40
08001934:  badb         blt      #0x80018ac
08001936:  771e         subs     r7, r6, #1
08001938:  dff814c0     ldr.w    ip, [pc, #0x14]
0800193c:  0ceb8707     add.w    r7, ip, r7, lsl #2
08001940:  b7f90270     ldrsh.w  r7, [r7, #2]
08001944:  00ee107a     vmov     s0, r7
08001948:  b8eec00a     vcvt.f32.s32 s0, s0
0800194c:  c0e7         b        #0x80018d0
0800194e:  00            .byte
0800194f:  00            .byte
08001950:  080020e8      .word  0x080020e8  flash 0x080020e8

; -------- 0x08001954 pwm_set_freq_and_duty  callers=['0x80010ec', '0x8001530'] --------
08001954:  70b5         push     {r4, r5, r6, lr}
08001956:  0546         mov      r5, r0
08001958:  0c46         mov      r4, r1
0800195a:  0c48         ldr      r0, [pc, #0x30]  ; 0x000f4240 const 1000000
0800195c:  b0fbf5f0     udiv     r0, r0, r5
08001960:  0b49         ldr      r1, [pc, #0x2c]  ; 0x20000034 SRAM 0x20000034
08001962:  0860         str      r0, [r1]
08001964:  0846         mov      r0, r1
08001966:  0088         ldrh     r0, [r0]
08001968:  81b2         uxth     r1, r0
0800196a:  4ff08040     mov.w    r0, #0x40000000
0800196e:  00f0c4f8     bl       #0x8001afa  ; timer_set_arr
08001972:  0748         ldr      r0, [pc, #0x1c]  ; 0x20000034 SRAM 0x20000034
08001974:  0068         ldr      r0, [r0]
08001976:  6043         muls     r0, r4, r0
08001978:  ff21         movs     r1, #0xff
0800197a:  b0fbf1f0     udiv     r0, r0, r1
0800197e:  84b2         uxth     r4, r0
08001980:  2246         mov      r2, r4
08001982:  0221         movs     r1, #2
08001984:  4807         lsls     r0, r1, #0x1d
08001986:  00f0def9     bl       #0x8001d46  ; timer_set_compare
0800198a:  70bd         pop      {r4, r5, r6, pc}
0800198c:  000f4240      .word  0x000f4240  const 1000000
08001990:  20000034      .word  0x20000034  SRAM 0x20000034

; -------- 0x08001994 pwm_set_duty  callers=['0x8001102'] --------
08001994:  70b5         push     {r4, r5, r6, lr}
08001996:  0446         mov      r4, r0
08001998:  0025         movs     r5, #0
0800199a:  ff2c         cmp      r4, #0xff
0800199c:  00dd         ble      #0x80019a0
0800199e:  ff24         movs     r4, #0xff
080019a0:  0548         ldr      r0, [pc, #0x14]  ; 0x20000034 SRAM 0x20000034
080019a2:  0068         ldr      r0, [r0]
080019a4:  6043         muls     r0, r4, r0
080019a6:  ff21         movs     r1, #0xff
080019a8:  b0fbf1f5     udiv     r5, r0, r1
080019ac:  2a46         mov      r2, r5
080019ae:  0221         movs     r1, #2
080019b0:  4807         lsls     r0, r1, #0x1d
080019b2:  00f0c8f9     bl       #0x8001d46  ; timer_set_compare
080019b6:  70bd         pop      {r4, r5, r6, pc}
080019b8:  20000034      .word  0x20000034  SRAM 0x20000034

; -------- 0x080019bc rcu_pll_120mhz  callers=['0x8001a7e'] --------
080019bc:  0020         movs     r0, #0
080019be:  0021         movs     r1, #0
080019c0:  2a4a         ldr      r2, [pc, #0xa8]  ; 0x40021000 RCU
080019c2:  1268         ldr      r2, [r2]
080019c4:  42f00102     orr      r2, r2, #1
080019c8:  284b         ldr      r3, [pc, #0xa0]  ; 0x40021000 RCU
080019ca:  1a60         str      r2, [r3]
080019cc:  00bf         nop      
080019ce:  401c         adds     r0, r0, #1
080019d0:  264a         ldr      r2, [pc, #0x98]  ; 0x40021000 RCU
080019d2:  1268         ldr      r2, [r2]
080019d4:  02f00201     and      r1, r2, #2
080019d8:  11b9         cbnz     r1, #0x80019e0
080019da:  b0f5a06f     cmp.w    r0, #0x500
080019de:  f6d1         bne      #0x80019ce
080019e0:  224a         ldr      r2, [pc, #0x88]  ; 0x40021000 RCU
080019e2:  1268         ldr      r2, [r2]
080019e4:  02f00202     and      r2, r2, #2
080019e8:  0ab9         cbnz     r2, #0x80019ee
080019ea:  00bf         nop      
080019ec:  fee7         b        #0x80019ec
080019ee:  204a         ldr      r2, [pc, #0x80]  ; 0x40022000 FMC
080019f0:  1268         ldr      r2, [r2]
080019f2:  22f00702     bic      r2, r2, #7
080019f6:  d21c         adds     r2, r2, #3
080019f8:  1d4b         ldr      r3, [pc, #0x74]  ; 0x40022000 FMC
080019fa:  1a60         str      r2, [r3]
080019fc:  1b4a         ldr      r2, [pc, #0x6c]  ; 0x40021000 RCU
080019fe:  5268         ldr      r2, [r2, #4]
08001a00:  1a4b         ldr      r3, [pc, #0x68]  ; 0x40021000 RCU
08001a02:  5a60         str      r2, [r3, #4]
08001a04:  1a46         mov      r2, r3
08001a06:  5268         ldr      r2, [r2, #4]
08001a08:  5a60         str      r2, [r3, #4]
08001a0a:  1a46         mov      r2, r3
08001a0c:  5268         ldr      r2, [r2, #4]
08001a0e:  42f48062     orr      r2, r2, #0x400
08001a12:  5a60         str      r2, [r3, #4]
08001a14:  1a46         mov      r2, r3
08001a16:  5268         ldr      r2, [r2, #4]
08001a18:  164b         ldr      r3, [pc, #0x58]  ; 0xdfc3ffff 
08001a1a:  1a40         ands     r2, r3
08001a1c:  134b         ldr      r3, [pc, #0x4c]  ; 0x40021000 RCU
08001a1e:  5a60         str      r2, [r3, #4]
08001a20:  1a46         mov      r2, r3
08001a22:  5268         ldr      r2, [r2, #4]
08001a24:  144b         ldr      r3, [pc, #0x50]  ; 0x20340000 
08001a26:  1a43         orrs     r2, r3
08001a28:  104b         ldr      r3, [pc, #0x40]  ; 0x40021000 RCU
08001a2a:  5a60         str      r2, [r3, #4]
08001a2c:  1a46         mov      r2, r3
08001a2e:  1268         ldr      r2, [r2]
08001a30:  42f08072     orr      r2, r2, #0x1000000
08001a34:  1a60         str      r2, [r3]
08001a36:  00bf         nop      
08001a38:  0c4a         ldr      r2, [pc, #0x30]  ; 0x40021000 RCU
08001a3a:  1268         ldr      r2, [r2]
08001a3c:  02f00072     and      r2, r2, #0x2000000
08001a40:  002a         cmp      r2, #0
08001a42:  f9d0         beq      #0x8001a38
08001a44:  094a         ldr      r2, [pc, #0x24]  ; 0x40021000 RCU
08001a46:  5268         ldr      r2, [r2, #4]
08001a48:  22f00302     bic      r2, r2, #3
08001a4c:  074b         ldr      r3, [pc, #0x1c]  ; 0x40021000 RCU
08001a4e:  5a60         str      r2, [r3, #4]
08001a50:  1a46         mov      r2, r3
08001a52:  5268         ldr      r2, [r2, #4]
08001a54:  42f00202     orr      r2, r2, #2
08001a58:  5a60         str      r2, [r3, #4]
08001a5a:  00bf         nop      
08001a5c:  034a         ldr      r2, [pc, #0xc]  ; 0x40021000 RCU
08001a5e:  5268         ldr      r2, [r2, #4]
08001a60:  02f00802     and      r2, r2, #8
08001a64:  002a         cmp      r2, #0
08001a66:  f9d0         beq      #0x8001a5c
08001a68:  7047         bx       lr
08001a6a:  00            .byte
08001a6b:  00            .byte
08001a6c:  40021000      .word  0x40021000  RCU
08001a70:  40022000      .word  0x40022000  FMC
08001a74:  dfc3ffff      .word  0xdfc3ffff  
08001a78:  20340000      .word  0x20340000  

; -------- 0x08001a7c system_clock_config  callers=['0x8000250'] --------
08001a7c:  10b5         push     {r4, lr}
08001a7e:  fff79dff     bl       #0x80019bc  ; rcu_pll_120mhz
08001a82:  10bd         pop      {r4, pc}

; -------- 0x08001a84 systick_1ms_init  callers=['0x80014ec'] --------
08001a84:  10b5         push     {r4, lr}
08001a86:  1248         ldr      r0, [pc, #0x48]  ; 0x20000030 SRAM 0x20000030
08001a88:  0068         ldr      r0, [r0]
08001a8a:  4ff47a71     mov.w    r1, #0x3e8
08001a8e:  b0fbf1f4     udiv     r4, r0, r1
08001a92:  601e         subs     r0, r4, #1
08001a94:  b0f1807f     cmp.w    r0, #0x1000000
08001a98:  01d3         blo      #0x8001a9e
08001a9a:  0120         movs     r0, #1
08001a9c:  0fe0         b        #0x8001abe
08001a9e:  601e         subs     r0, r4, #1
08001aa0:  4ff0e021     mov.w    r1, #-0x1fff2000
08001aa4:  4861         str      r0, [r1, #0x14]
08001aa6:  0f21         movs     r1, #0xf
08001aa8:  4ff0ff30     mov.w    r0, #-1
08001aac:  fef796fb     bl       #0x80001dc
08001ab0:  0020         movs     r0, #0
08001ab2:  4ff0e021     mov.w    r1, #-0x1fff2000
08001ab6:  8861         str      r0, [r1, #0x18]
08001ab8:  0720         movs     r0, #7
08001aba:  0861         str      r0, [r1, #0x10]
08001abc:  0020         movs     r0, #0
08001abe:  08b1         cbz      r0, #0x8001ac4
08001ac0:  00bf         nop      
08001ac2:  fee7         b        #0x8001ac2
08001ac4:  0021         movs     r1, #0
08001ac6:  481e         subs     r0, r1, #1
08001ac8:  fef788fb     bl       #0x80001dc
08001acc:  10bd         pop      {r4, pc}
08001ace:  00            .byte
08001acf:  00            .byte
08001ad0:  20000030      .word  0x20000030  SRAM 0x20000030

; -------- 0x08001ad4 millis  callers=['0x8001260', '0x8001320', '0x8001544', '0x8001550'] --------
08001ad4:  0148         ldr      r0, [pc, #4]  ; 0x2000002c SRAM 0x2000002c
08001ad6:  0068         ldr      r0, [r0]
08001ad8:  7047         bx       lr
08001ada:  00            .byte
08001adb:  00            .byte
08001adc:  2000002c      .word  0x2000002c  SRAM 0x2000002c

; -------- 0x08001ae0 systick_inc_millis  callers=['0x800020e'] --------
08001ae0:  0248         ldr      r0, [pc, #8]  ; 0x2000002c SRAM 0x2000002c
08001ae2:  0068         ldr      r0, [r0]
08001ae4:  401c         adds     r0, r0, #1
08001ae6:  0149         ldr      r1, [pc, #4]  ; 0x2000002c SRAM 0x2000002c
08001ae8:  0860         str      r0, [r1]
08001aea:  7047         bx       lr
08001aec:  2000002c      .word  0x2000002c  SRAM 0x2000002c

; -------- 0x08001af0 timer_enable_arpe  callers=['0x8001e78'] --------
08001af0:  0168         ldr      r1, [r0]
08001af2:  41f08001     orr      r1, r1, #0x80
08001af6:  0160         str      r1, [r0]
08001af8:  7047         bx       lr

; -------- 0x08001afa timer_set_arr  callers=['0x800196e'] --------
08001afa:  c162         str      r1, [r0, #0x2c]
08001afc:  7047         bx       lr
08001afe:  00            .byte
08001aff:  00            .byte

; -------- 0x08001b00 timer_oc_init  callers=['0x8001e50'] --------
08001b00:  10b5         push     {r4, lr}
08001b02:  31b1         cbz      r1, #0x8001b12
08001b04:  0129         cmp      r1, #1
08001b06:  3fd0         beq      #0x8001b88
08001b08:  0229         cmp      r1, #2
08001b0a:  7dd0         beq      #0x8001c08
08001b0c:  0329         cmp      r1, #3
08001b0e:  7cd1         bne      #0x8001c0a
08001b10:  bfe0         b        #0x8001c92
08001b12:  036a         ldr      r3, [r0, #0x20]
08001b14:  23f00103     bic      r3, r3, #1
08001b18:  0362         str      r3, [r0, #0x20]
08001b1a:  036a         ldr      r3, [r0, #0x20]
08001b1c:  1488         ldrh     r4, [r2]
08001b1e:  2343         orrs     r3, r4
08001b20:  0362         str      r3, [r0, #0x20]
08001b22:  036a         ldr      r3, [r0, #0x20]
08001b24:  23f00203     bic      r3, r3, #2
08001b28:  0362         str      r3, [r0, #0x20]
08001b2a:  036a         ldr      r3, [r0, #0x20]
08001b2c:  9488         ldrh     r4, [r2, #4]
08001b2e:  2343         orrs     r3, r4
08001b30:  0362         str      r3, [r0, #0x20]
08001b32:  6c4b         ldr      r3, [pc, #0x1b0]  ; 0x40012c00 TIM1
08001b34:  9842         cmp      r0, r3
08001b36:  02d0         beq      #0x8001b3e
08001b38:  6b4b         ldr      r3, [pc, #0x1ac]  ; 0x40013400 TIM8
08001b3a:  9842         cmp      r0, r3
08001b3c:  1fd1         bne      #0x8001b7e
08001b3e:  036a         ldr      r3, [r0, #0x20]
08001b40:  23f00403     bic      r3, r3, #4
08001b44:  0362         str      r3, [r0, #0x20]
08001b46:  036a         ldr      r3, [r0, #0x20]
08001b48:  5488         ldrh     r4, [r2, #2]
08001b4a:  2343         orrs     r3, r4
08001b4c:  0362         str      r3, [r0, #0x20]
08001b4e:  036a         ldr      r3, [r0, #0x20]
08001b50:  23f00803     bic      r3, r3, #8
08001b54:  0362         str      r3, [r0, #0x20]
08001b56:  036a         ldr      r3, [r0, #0x20]
08001b58:  d488         ldrh     r4, [r2, #6]
08001b5a:  2343         orrs     r3, r4
08001b5c:  0362         str      r3, [r0, #0x20]
08001b5e:  4368         ldr      r3, [r0, #4]
08001b60:  23f48073     bic      r3, r3, #0x100
08001b64:  4360         str      r3, [r0, #4]
08001b66:  4368         ldr      r3, [r0, #4]
08001b68:  1489         ldrh     r4, [r2, #8]
08001b6a:  2343         orrs     r3, r4
08001b6c:  4360         str      r3, [r0, #4]
08001b6e:  4368         ldr      r3, [r0, #4]
08001b70:  23f40073     bic      r3, r3, #0x200
08001b74:  4360         str      r3, [r0, #4]
08001b76:  4368         ldr      r3, [r0, #4]
08001b78:  5489         ldrh     r4, [r2, #0xa]
08001b7a:  2343         orrs     r3, r4
08001b7c:  4360         str      r3, [r0, #4]
08001b7e:  8369         ldr      r3, [r0, #0x18]
08001b80:  23f00303     bic      r3, r3, #3
08001b84:  8361         str      r3, [r0, #0x18]
08001b86:  abe0         b        #0x8001ce0
08001b88:  036a         ldr      r3, [r0, #0x20]
08001b8a:  23f01003     bic      r3, r3, #0x10
08001b8e:  0362         str      r3, [r0, #0x20]
08001b90:  036a         ldr      r3, [r0, #0x20]
08001b92:  1488         ldrh     r4, [r2]
08001b94:  43ea0413     orr.w    r3, r3, r4, lsl #4
08001b98:  0362         str      r3, [r0, #0x20]
08001b9a:  036a         ldr      r3, [r0, #0x20]
08001b9c:  23f02003     bic      r3, r3, #0x20
08001ba0:  0362         str      r3, [r0, #0x20]
08001ba2:  036a         ldr      r3, [r0, #0x20]
08001ba4:  9488         ldrh     r4, [r2, #4]
08001ba6:  43ea0413     orr.w    r3, r3, r4, lsl #4
08001baa:  0362         str      r3, [r0, #0x20]
08001bac:  4d4b         ldr      r3, [pc, #0x134]  ; 0x40012c00 TIM1
08001bae:  9842         cmp      r0, r3
08001bb0:  02d0         beq      #0x8001bb8
08001bb2:  4d4b         ldr      r3, [pc, #0x134]  ; 0x40013400 TIM8
08001bb4:  9842         cmp      r0, r3
08001bb6:  23d1         bne      #0x8001c00
08001bb8:  036a         ldr      r3, [r0, #0x20]
08001bba:  23f04003     bic      r3, r3, #0x40
08001bbe:  0362         str      r3, [r0, #0x20]
08001bc0:  036a         ldr      r3, [r0, #0x20]
08001bc2:  5488         ldrh     r4, [r2, #2]
08001bc4:  43ea0413     orr.w    r3, r3, r4, lsl #4
08001bc8:  0362         str      r3, [r0, #0x20]
08001bca:  036a         ldr      r3, [r0, #0x20]
08001bcc:  23f08003     bic      r3, r3, #0x80
08001bd0:  0362         str      r3, [r0, #0x20]
08001bd2:  036a         ldr      r3, [r0, #0x20]
08001bd4:  d488         ldrh     r4, [r2, #6]
08001bd6:  43ea0413     orr.w    r3, r3, r4, lsl #4
08001bda:  0362         str      r3, [r0, #0x20]
08001bdc:  4368         ldr      r3, [r0, #4]
08001bde:  23f48063     bic      r3, r3, #0x400
08001be2:  4360         str      r3, [r0, #4]
08001be4:  4368         ldr      r3, [r0, #4]
08001be6:  1489         ldrh     r4, [r2, #8]
08001be8:  43ea8403     orr.w    r3, r3, r4, lsl #2
08001bec:  4360         str      r3, [r0, #4]
08001bee:  4368         ldr      r3, [r0, #4]
08001bf0:  23f40063     bic      r3, r3, #0x800
08001bf4:  4360         str      r3, [r0, #4]
08001bf6:  4368         ldr      r3, [r0, #4]
08001bf8:  5489         ldrh     r4, [r2, #0xa]
08001bfa:  43ea8403     orr.w    r3, r3, r4, lsl #2
08001bfe:  4360         str      r3, [r0, #4]
08001c00:  8369         ldr      r3, [r0, #0x18]
08001c02:  23f44073     bic      r3, r3, #0x300
08001c06:  01e0         b        #0x8001c0c
08001c08:  02e0         b        #0x8001c10
08001c0a:  68e0         b        #0x8001cde
08001c0c:  8361         str      r3, [r0, #0x18]
08001c0e:  67e0         b        #0x8001ce0
08001c10:  036a         ldr      r3, [r0, #0x20]
08001c12:  23f48073     bic      r3, r3, #0x100
08001c16:  0362         str      r3, [r0, #0x20]
08001c18:  036a         ldr      r3, [r0, #0x20]
08001c1a:  1488         ldrh     r4, [r2]
08001c1c:  43ea0423     orr.w    r3, r3, r4, lsl #8
08001c20:  0362         str      r3, [r0, #0x20]
08001c22:  036a         ldr      r3, [r0, #0x20]
08001c24:  23f40073     bic      r3, r3, #0x200
08001c28:  0362         str      r3, [r0, #0x20]
08001c2a:  036a         ldr      r3, [r0, #0x20]
08001c2c:  9488         ldrh     r4, [r2, #4]
08001c2e:  43ea0423     orr.w    r3, r3, r4, lsl #8
08001c32:  0362         str      r3, [r0, #0x20]
08001c34:  2b4b         ldr      r3, [pc, #0xac]  ; 0x40012c00 TIM1
08001c36:  9842         cmp      r0, r3
08001c38:  02d0         beq      #0x8001c40
08001c3a:  2b4b         ldr      r3, [pc, #0xac]  ; 0x40013400 TIM8
08001c3c:  9842         cmp      r0, r3
08001c3e:  23d1         bne      #0x8001c88
08001c40:  036a         ldr      r3, [r0, #0x20]
08001c42:  23f48063     bic      r3, r3, #0x400
08001c46:  0362         str      r3, [r0, #0x20]
08001c48:  036a         ldr      r3, [r0, #0x20]
08001c4a:  5488         ldrh     r4, [r2, #2]
08001c4c:  43ea0423     orr.w    r3, r3, r4, lsl #8
08001c50:  0362         str      r3, [r0, #0x20]
08001c52:  036a         ldr      r3, [r0, #0x20]
08001c54:  23f40063     bic      r3, r3, #0x800
08001c58:  0362         str      r3, [r0, #0x20]
08001c5a:  036a         ldr      r3, [r0, #0x20]
08001c5c:  d488         ldrh     r4, [r2, #6]
08001c5e:  43ea0423     orr.w    r3, r3, r4, lsl #8
08001c62:  0362         str      r3, [r0, #0x20]
08001c64:  4368         ldr      r3, [r0, #4]
08001c66:  23f48053     bic      r3, r3, #0x1000
08001c6a:  4360         str      r3, [r0, #4]
08001c6c:  4368         ldr      r3, [r0, #4]
08001c6e:  1489         ldrh     r4, [r2, #8]
08001c70:  43ea0413     orr.w    r3, r3, r4, lsl #4
08001c74:  4360         str      r3, [r0, #4]
08001c76:  4368         ldr      r3, [r0, #4]
08001c78:  23f40053     bic      r3, r3, #0x2000
08001c7c:  4360         str      r3, [r0, #4]
08001c7e:  4368         ldr      r3, [r0, #4]
08001c80:  5489         ldrh     r4, [r2, #0xa]
08001c82:  43ea0413     orr.w    r3, r3, r4, lsl #4
08001c86:  4360         str      r3, [r0, #4]
08001c88:  c369         ldr      r3, [r0, #0x1c]
08001c8a:  23f00303     bic      r3, r3, #3
08001c8e:  c361         str      r3, [r0, #0x1c]
08001c90:  26e0         b        #0x8001ce0
08001c92:  036a         ldr      r3, [r0, #0x20]
08001c94:  23f48053     bic      r3, r3, #0x1000
08001c98:  0362         str      r3, [r0, #0x20]
08001c9a:  036a         ldr      r3, [r0, #0x20]
08001c9c:  1488         ldrh     r4, [r2]
08001c9e:  43ea0433     orr.w    r3, r3, r4, lsl #12
08001ca2:  0362         str      r3, [r0, #0x20]
08001ca4:  036a         ldr      r3, [r0, #0x20]
08001ca6:  23f40053     bic      r3, r3, #0x2000
08001caa:  0362         str      r3, [r0, #0x20]
08001cac:  036a         ldr      r3, [r0, #0x20]
08001cae:  9488         ldrh     r4, [r2, #4]
08001cb0:  43ea0433     orr.w    r3, r3, r4, lsl #12
08001cb4:  0362         str      r3, [r0, #0x20]
08001cb6:  0b4b         ldr      r3, [pc, #0x2c]  ; 0x40012c00 TIM1
08001cb8:  9842         cmp      r0, r3
08001cba:  02d0         beq      #0x8001cc2
08001cbc:  0a4b         ldr      r3, [pc, #0x28]  ; 0x40013400 TIM8
08001cbe:  9842         cmp      r0, r3
08001cc0:  08d1         bne      #0x8001cd4
08001cc2:  4368         ldr      r3, [r0, #4]
08001cc4:  23f48043     bic      r3, r3, #0x4000
08001cc8:  4360         str      r3, [r0, #4]
08001cca:  4368         ldr      r3, [r0, #4]
08001ccc:  1489         ldrh     r4, [r2, #8]
08001cce:  43ea8413     orr.w    r3, r3, r4, lsl #6
08001cd2:  4360         str      r3, [r0, #4]
08001cd4:  c369         ldr      r3, [r0, #0x1c]
08001cd6:  23f44073     bic      r3, r3, #0x300
08001cda:  c361         str      r3, [r0, #0x1c]
08001cdc:  00e0         b        #0x8001ce0
08001cde:  00bf         nop      
08001ce0:  00bf         nop      
08001ce2:  10bd         pop      {r4, pc}
08001ce4:  40012c00      .word  0x40012c00  TIM1
08001ce8:  40013400      .word  0x40013400  TIM8

; -------- 0x08001cec timer_set_ocm  callers=['0x8001e66'] --------
08001cec:  31b1         cbz      r1, #0x8001cfc
08001cee:  0129         cmp      r1, #1
08001cf0:  0cd0         beq      #0x8001d0c
08001cf2:  0229         cmp      r1, #2
08001cf4:  13d0         beq      #0x8001d1e
08001cf6:  0329         cmp      r1, #3
08001cf8:  22d1         bne      #0x8001d40
08001cfa:  18e0         b        #0x8001d2e
08001cfc:  8369         ldr      r3, [r0, #0x18]
08001cfe:  23f07003     bic      r3, r3, #0x70
08001d02:  8361         str      r3, [r0, #0x18]
08001d04:  8369         ldr      r3, [r0, #0x18]
08001d06:  1343         orrs     r3, r2
08001d08:  8361         str      r3, [r0, #0x18]
08001d0a:  1ae0         b        #0x8001d42
08001d0c:  8369         ldr      r3, [r0, #0x18]
08001d0e:  23f4e043     bic      r3, r3, #0x7000
08001d12:  8361         str      r3, [r0, #0x18]
08001d14:  8369         ldr      r3, [r0, #0x18]
08001d16:  43ea0223     orr.w    r3, r3, r2, lsl #8
08001d1a:  8361         str      r3, [r0, #0x18]
08001d1c:  11e0         b        #0x8001d42
08001d1e:  c369         ldr      r3, [r0, #0x1c]
08001d20:  23f07003     bic      r3, r3, #0x70
08001d24:  c361         str      r3, [r0, #0x1c]
08001d26:  c369         ldr      r3, [r0, #0x1c]
08001d28:  1343         orrs     r3, r2
08001d2a:  c361         str      r3, [r0, #0x1c]
08001d2c:  09e0         b        #0x8001d42
08001d2e:  c369         ldr      r3, [r0, #0x1c]
08001d30:  23f4e043     bic      r3, r3, #0x7000
08001d34:  c361         str      r3, [r0, #0x1c]
08001d36:  c369         ldr      r3, [r0, #0x1c]
08001d38:  43ea0223     orr.w    r3, r3, r2, lsl #8
08001d3c:  c361         str      r3, [r0, #0x1c]
08001d3e:  00e0         b        #0x8001d42
08001d40:  00bf         nop      
08001d42:  00bf         nop      
08001d44:  7047         bx       lr

; -------- 0x08001d46 timer_set_compare  callers=['0x80019b2', '0x8001986', '0x8001e5c'] --------
08001d46:  31b1         cbz      r1, #0x8001d56
08001d48:  0129         cmp      r1, #1
08001d4a:  06d0         beq      #0x8001d5a
08001d4c:  0229         cmp      r1, #2
08001d4e:  06d0         beq      #0x8001d5e
08001d50:  0329         cmp      r1, #3
08001d52:  08d1         bne      #0x8001d66
08001d54:  05e0         b        #0x8001d62
08001d56:  4263         str      r2, [r0, #0x34]
08001d58:  06e0         b        #0x8001d68
08001d5a:  8263         str      r2, [r0, #0x38]
08001d5c:  04e0         b        #0x8001d68
08001d5e:  c263         str      r2, [r0, #0x3c]
08001d60:  02e0         b        #0x8001d68
08001d62:  0264         str      r2, [r0, #0x40]
08001d64:  00e0         b        #0x8001d68
08001d66:  00bf         nop      
08001d68:  00bf         nop      
08001d6a:  7047         bx       lr

; -------- 0x08001d6c   callers=['0x8001e70'] --------
08001d6c:  31b1         cbz      r1, #0x8001d7c
08001d6e:  0129         cmp      r1, #1
08001d70:  0cd0         beq      #0x8001d8c
08001d72:  0229         cmp      r1, #2
08001d74:  13d0         beq      #0x8001d9e
08001d76:  0329         cmp      r1, #3
08001d78:  22d1         bne      #0x8001dc0
08001d7a:  18e0         b        #0x8001dae
08001d7c:  8369         ldr      r3, [r0, #0x18]
08001d7e:  23f00803     bic      r3, r3, #8
08001d82:  8361         str      r3, [r0, #0x18]
08001d84:  8369         ldr      r3, [r0, #0x18]
08001d86:  1343         orrs     r3, r2
08001d88:  8361         str      r3, [r0, #0x18]
08001d8a:  1ae0         b        #0x8001dc2
08001d8c:  8369         ldr      r3, [r0, #0x18]
08001d8e:  23f40063     bic      r3, r3, #0x800
08001d92:  8361         str      r3, [r0, #0x18]
08001d94:  8369         ldr      r3, [r0, #0x18]
08001d96:  43ea0223     orr.w    r3, r3, r2, lsl #8
08001d9a:  8361         str      r3, [r0, #0x18]
08001d9c:  11e0         b        #0x8001dc2
08001d9e:  c369         ldr      r3, [r0, #0x1c]
08001da0:  23f00803     bic      r3, r3, #8
08001da4:  c361         str      r3, [r0, #0x1c]
08001da6:  c369         ldr      r3, [r0, #0x1c]
08001da8:  1343         orrs     r3, r2
08001daa:  c361         str      r3, [r0, #0x1c]
08001dac:  09e0         b        #0x8001dc2
08001dae:  c369         ldr      r3, [r0, #0x1c]
08001db0:  23f40063     bic      r3, r3, #0x800
08001db4:  c361         str      r3, [r0, #0x1c]
08001db6:  c369         ldr      r3, [r0, #0x1c]
08001db8:  43ea0223     orr.w    r3, r3, r2, lsl #8
08001dbc:  c361         str      r3, [r0, #0x1c]
08001dbe:  00e0         b        #0x8001dc2
08001dc0:  00bf         nop      
08001dc2:  00bf         nop      
08001dc4:  7047         bx       lr

; -------- 0x08001dc6   callers=['0x8001e2a'] --------
08001dc6:  0021         movs     r1, #0
08001dc8:  0180         strh     r1, [r0]
08001dca:  4180         strh     r1, [r0, #2]
08001dcc:  8180         strh     r1, [r0, #4]
08001dce:  c180         strh     r1, [r0, #6]
08001dd0:  0181         strh     r1, [r0, #8]
08001dd2:  4181         strh     r1, [r0, #0xa]
08001dd4:  7047         bx       lr
08001dd6:  00            .byte
08001dd7:  00            .byte

; -------- 0x08001dd8 tim2_ch3_pwm_init  callers=['0x8001516'] --------
08001dd8:  00b5         push     {lr}
08001dda:  87b0         sub      sp, #0x1c
08001ddc:  4ff4e060     mov.w    r0, #0x700
08001de0:  fff702fd     bl       #0x80017e8  ; rcu_periph_clock_enable
08001de4:  0423         movs     r3, #4
08001de6:  0322         movs     r2, #3
08001de8:  1821         movs     r1, #0x18
08001dea:  2548         ldr      r0, [pc, #0x94]  ; 0x40010800 GPIOA
08001dec:  fff700fb     bl       #0x80013f0  ; gpio_init
08001df0:  4ff08040     mov.w    r0, #0x40000000
08001df4:  00f046f8     bl       #0x8001e84
08001df8:  6846         mov      r0, sp
08001dfa:  00f05df9     bl       #0x80020b8
08001dfe:  7720         movs     r0, #0x77
08001e00:  adf80000     strh.w   r0, [sp]
08001e04:  0020         movs     r0, #0
08001e06:  adf80200     strh.w   r0, [sp, #2]
08001e0a:  adf80400     strh.w   r0, [sp, #4]
08001e0e:  43f67f60     movw     r0, #0x3e7f
08001e12:  0290         str      r0, [sp, #8]
08001e14:  0020         movs     r0, #0
08001e16:  adf80c00     strh.w   r0, [sp, #0xc]
08001e1a:  8df80e00     strb.w   r0, [sp, #0xe]
08001e1e:  6946         mov      r1, sp
08001e20:  4ff08040     mov.w    r0, #0x40000000
08001e24:  00f0f6f8     bl       #0x8002014  ; timer_timebase_init
08001e28:  04a8         add      r0, sp, #0x10
08001e2a:  fff7ccff     bl       #0x8001dc6
08001e2e:  0120         movs     r0, #1
08001e30:  adf81000     strh.w   r0, [sp, #0x10]
08001e34:  0020         movs     r0, #0
08001e36:  adf81200     strh.w   r0, [sp, #0x12]
08001e3a:  adf81400     strh.w   r0, [sp, #0x14]
08001e3e:  adf81600     strh.w   r0, [sp, #0x16]
08001e42:  adf81800     strh.w   r0, [sp, #0x18]
08001e46:  adf81a00     strh.w   r0, [sp, #0x1a]
08001e4a:  04aa         add      r2, sp, #0x10
08001e4c:  0221         movs     r1, #2
08001e4e:  4807         lsls     r0, r1, #0x1d
08001e50:  fff756fe     bl       #0x8001b00  ; timer_oc_init
08001e54:  42f6e062     movw     r2, #0x2ee0
08001e58:  0221         movs     r1, #2
08001e5a:  4807         lsls     r0, r1, #0x1d
08001e5c:  fff773ff     bl       #0x8001d46  ; timer_set_compare
08001e60:  6022         movs     r2, #0x60
08001e62:  0221         movs     r1, #2
08001e64:  4807         lsls     r0, r1, #0x1d
08001e66:  fff741ff     bl       #0x8001cec  ; timer_set_ocm
08001e6a:  0022         movs     r2, #0
08001e6c:  0221         movs     r1, #2
08001e6e:  4807         lsls     r0, r1, #0x1d
08001e70:  fff77cff     bl       #0x8001d6c
08001e74:  4ff08040     mov.w    r0, #0x40000000
08001e78:  fff73afe     bl       #0x8001af0  ; timer_enable_arpe
08001e7c:  07b0         add      sp, #0x1c
08001e7e:  00bd         pop      {pc}
08001e80:  40010800      .word  0x40010800  GPIOA

; -------- 0x08001e84   callers=['0x8001df4'] --------
08001e84:  10b5         push     {r4, lr}
08001e86:  0446         mov      r4, r0
08001e88:  5c49         ldr      r1, [pc, #0x170]  ; 0x40001c00 
08001e8a:  601a         subs     r0, r4, r1
08001e8c:  8c42         cmp      r4, r1
08001e8e:  6fd0         beq      #0x8001f70
08001e90:  19dc         bgt      #0x8001ec6
08001e92:  5b49         ldr      r1, [pc, #0x16c]  ; 0x40000c00 TIM5
08001e94:  a4eb0100     sub.w    r0, r4, r1
08001e98:  8c42         cmp      r4, r1
08001e9a:  4ed0         beq      #0x8001f3a
08001e9c:  09dc         bgt      #0x8001eb2
08001e9e:  b4f1804f     cmp.w    r4, #0x40000000
08001ea2:  2ed0         beq      #0x8001f02
08001ea4:  5748         ldr      r0, [pc, #0x15c]  ; 0xbffffc00 
08001ea6:  2044         add      r0, r4
08001ea8:  a0b3         cbz      r0, #0x8001f14
08001eaa:  b0f5806f     cmp.w    r0, #0x400
08001eae:  72d1         bne      #0x8001f96
08001eb0:  3ae0         b        #0x8001f28
08001eb2:  b0f5806f     cmp.w    r0, #0x400
08001eb6:  49d0         beq      #0x8001f4c
08001eb8:  b0f5006f     cmp.w    r0, #0x800
08001ebc:  4fd0         beq      #0x8001f5e
08001ebe:  b0f5406f     cmp.w    r0, #0xc00
08001ec2:  f4d1         bne      #0x8001eae
08001ec4:  7be0         b        #0x8001fbe
08001ec6:  b0f5983f     cmp.w    r0, #0x13000
08001eca:  5bd0         beq      #0x8001f84
08001ecc:  09dc         bgt      #0x8001ee2
08001ece:  b0f5806f     cmp.w    r0, #0x400
08001ed2:  73d0         beq      #0x8001fbc
08001ed4:  b0f5883f     cmp.w    r0, #0x11000
08001ed8:  0ad0         beq      #0x8001ef0
08001eda:  b0f58c3f     cmp.w    r0, #0x11800
08001ede:  5ad1         bne      #0x8001f96
08001ee0:  47e0         b        #0x8001f72
08001ee2:  b0f59a3f     cmp.w    r0, #0x13400
08001ee6:  57d0         beq      #0x8001f98
08001ee8:  b0f59c3f     cmp.w    r0, #0x13800
08001eec:  53d1         bne      #0x8001f96
08001eee:  5ce0         b        #0x8001faa
08001ef0:  40f20b30     movw     r0, #0x30b
08001ef4:  fff798fc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001ef8:  40f20b30     movw     r0, #0x30b
08001efc:  fff784fc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001f00:  79e0         b        #0x8001ff6
08001f02:  4ff48060     mov.w    r0, #0x400
08001f06:  fff78ffc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001f0a:  4ff48060     mov.w    r0, #0x400
08001f0e:  fff77bfc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001f12:  70e0         b        #0x8001ff6
08001f14:  ffe7         b        #0x8001f16
08001f16:  40f20140     movw     r0, #0x401
08001f1a:  fff785fc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001f1e:  40f20140     movw     r0, #0x401
08001f22:  fff771fc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001f26:  66e0         b        #0x8001ff6
08001f28:  40f20240     movw     r0, #0x402
08001f2c:  fff77cfc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001f30:  40f20240     movw     r0, #0x402
08001f34:  fff768fc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001f38:  5de0         b        #0x8001ff6
08001f3a:  40f20340     movw     r0, #0x403
08001f3e:  fff773fc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001f42:  40f20340     movw     r0, #0x403
08001f46:  fff75ffc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001f4a:  54e0         b        #0x8001ff6
08001f4c:  40f20440     movw     r0, #0x404
08001f50:  fff76afc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001f54:  40f20440     movw     r0, #0x404
08001f58:  fff756fc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001f5c:  4be0         b        #0x8001ff6
08001f5e:  40f20540     movw     r0, #0x405
08001f62:  fff761fc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001f66:  40f20540     movw     r0, #0x405
08001f6a:  fff74dfc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001f6e:  42e0         b        #0x8001ff6
08001f70:  2ee0         b        #0x8001fd0
08001f72:  40f20d30     movw     r0, #0x30d
08001f76:  fff757fc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001f7a:  40f20d30     movw     r0, #0x30d
08001f7e:  fff743fc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001f82:  38e0         b        #0x8001ff6
08001f84:  40f21330     movw     r0, #0x313
08001f88:  fff74efc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001f8c:  40f21330     movw     r0, #0x313
08001f90:  fff73afc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001f94:  2fe0         b        #0x8001ff6
08001f96:  2de0         b        #0x8001ff4
08001f98:  4ff44570     mov.w    r0, #0x314
08001f9c:  fff744fc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001fa0:  4ff44570     mov.w    r0, #0x314
08001fa4:  fff730fc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001fa8:  25e0         b        #0x8001ff6
08001faa:  40f21530     movw     r0, #0x315
08001fae:  fff73bfc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001fb2:  40f21530     movw     r0, #0x315
08001fb6:  fff727fc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001fba:  1ce0         b        #0x8001ff6
08001fbc:  11e0         b        #0x8001fe2
08001fbe:  40f20640     movw     r0, #0x406
08001fc2:  fff731fc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001fc6:  40f20640     movw     r0, #0x406
08001fca:  fff71dfc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001fce:  12e0         b        #0x8001ff6
08001fd0:  40f20740     movw     r0, #0x407
08001fd4:  fff728fc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001fd8:  40f20740     movw     r0, #0x407
08001fdc:  fff714fc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001fe0:  09e0         b        #0x8001ff6
08001fe2:  4ff48160     mov.w    r0, #0x408
08001fe6:  fff71ffc     bl       #0x8001828  ; rcu_periph_reset_disable?
08001fea:  4ff48160     mov.w    r0, #0x408
08001fee:  fff70bfc     bl       #0x8001808  ; rcu_periph_clock_disable_or_reset?
08001ff2:  00e0         b        #0x8001ff6
08001ff4:  00bf         nop      
08001ff6:  00bf         nop      
08001ff8:  10bd         pop      {r4, pc}
08001ffa:  00            .byte
08001ffb:  00            .byte
08001ffc:  40001c00      .word  0x40001c00  
08002000:  40000c00      .word  0x40000c00  TIM5
08002004:  bffffc00      .word  0xbffffc00  

; -------- 0x08002008 timer_enable  callers=['0x8001538'] --------
08002008:  0168         ldr      r1, [r0]
0800200a:  41f00101     orr      r1, r1, #1
0800200e:  0160         str      r1, [r0]
08002010:  7047         bx       lr
08002012:  00            .byte
08002013:  00            .byte

; -------- 0x08002014 timer_timebase_init  callers=['0x8001e24'] --------
08002014:  0a88         ldrh     r2, [r1]
08002016:  8262         str      r2, [r0, #0x28]
08002018:  204a         ldr      r2, [pc, #0x80]  ; 0x40012c00 TIM1
0800201a:  9042         cmp      r0, r2
0800201c:  0ed0         beq      #0x800203c
0800201e:  b0f1804f     cmp.w    r0, #0x40000000
08002022:  0bd0         beq      #0x800203c
08002024:  1e4a         ldr      r2, [pc, #0x78]  ; 0x40000400 TIM3
08002026:  9042         cmp      r0, r2
08002028:  08d0         beq      #0x800203c
0800202a:  1e4a         ldr      r2, [pc, #0x78]  ; 0x40000800 TIM4
0800202c:  9042         cmp      r0, r2
0800202e:  05d0         beq      #0x800203c
08002030:  1d4a         ldr      r2, [pc, #0x74]  ; 0x40000c00 TIM5
08002032:  9042         cmp      r0, r2
08002034:  02d0         beq      #0x800203c
08002036:  1d4a         ldr      r2, [pc, #0x74]  ; 0x40013400 TIM8
08002038:  9042         cmp      r0, r2
0800203a:  0fd1         bne      #0x800205c
0800203c:  0268         ldr      r2, [r0]
0800203e:  22f07002     bic      r2, r2, #0x70
08002042:  0260         str      r2, [r0]
08002044:  0268         ldr      r2, [r0]
08002046:  8b78         ldrb     r3, [r1, #2]
08002048:  03f06003     and      r3, r3, #0x60
0800204c:  1a43         orrs     r2, r3
0800204e:  0260         str      r2, [r0]
08002050:  0268         ldr      r2, [r0]
08002052:  0b79         ldrb     r3, [r1, #4]
08002054:  03f01003     and      r3, r3, #0x10
08002058:  1a43         orrs     r2, r3
0800205a:  0260         str      r2, [r0]
0800205c:  8a68         ldr      r2, [r1, #8]
0800205e:  c262         str      r2, [r0, #0x2c]
08002060:  134a         ldr      r2, [pc, #0x4c]  ; 0x40001000 TIM6
08002062:  9042         cmp      r0, r2
08002064:  0cd0         beq      #0x8002080
08002066:  134a         ldr      r2, [pc, #0x4c]  ; 0x40001400 TIM7
08002068:  9042         cmp      r0, r2
0800206a:  09d0         beq      #0x8002080
0800206c:  0268         ldr      r2, [r0]
0800206e:  22f44072     bic      r2, r2, #0x300
08002072:  0260         str      r2, [r0]
08002074:  0268         ldr      r2, [r0]
08002076:  8b89         ldrh     r3, [r1, #0xc]
08002078:  03f44073     and      r3, r3, #0x300
0800207c:  1a43         orrs     r2, r3
0800207e:  0260         str      r2, [r0]
08002080:  064a         ldr      r2, [pc, #0x18]  ; 0x40012c00 TIM1
08002082:  9042         cmp      r0, r2
08002084:  02d0         beq      #0x800208c
08002086:  094a         ldr      r2, [pc, #0x24]  ; 0x40013400 TIM8
08002088:  9042         cmp      r0, r2
0800208a:  01d1         bne      #0x8002090
0800208c:  8a7b         ldrb     r2, [r1, #0xe]
0800208e:  0263         str      r2, [r0, #0x30]
08002090:  4269         ldr      r2, [r0, #0x14]
08002092:  42f00102     orr      r2, r2, #1
08002096:  4261         str      r2, [r0, #0x14]
08002098:  7047         bx       lr
0800209a:  00            .byte
0800209b:  00            .byte
0800209c:  40012c00      .word  0x40012c00  TIM1
080020a0:  40000400      .word  0x40000400  TIM3
080020a4:  40000800      .word  0x40000800  TIM4
080020a8:  40000c00      .word  0x40000c00  TIM5
080020ac:  40013400      .word  0x40013400  TIM8
080020b0:  40001000      .word  0x40001000  TIM6
080020b4:  40001400      .word  0x40001400  TIM7

; -------- 0x080020b8   callers=['0x8001dfa'] --------
080020b8:  0021         movs     r1, #0
080020ba:  0180         strh     r1, [r0]
080020bc:  4180         strh     r1, [r0, #2]
080020be:  8180         strh     r1, [r0, #4]
080020c0:  4ff6ff71     movw     r1, #0xffff
080020c4:  8160         str      r1, [r0, #8]
080020c6:  0021         movs     r1, #0
080020c8:  8181         strh     r1, [r0, #0xc]
080020ca:  8173         strb     r1, [r0, #0xe]
080020cc:  7047         bx       lr
080020ce:  00            .byte
080020cf:  00            .byte

; -------- 0x080020d0 fan_pb6_write  callers=['0x8001116', '0x8001124', '0x800153e'] --------
080020d0:  18b1         cbz      r0, #0x80020da
080020d2:  4021         movs     r1, #0x40
080020d4:  034a         ldr      r2, [pc, #0xc]  ; 0x40010c10 GPIOB_BOP/BSRR
080020d6:  1160         str      r1, [r2]
080020d8:  03e0         b        #0x80020e2
080020da:  4021         movs     r1, #0x40
080020dc:  014a         ldr      r2, [pc, #4]  ; 0x40010c10 GPIOB_BOP/BSRR
080020de:  121d         adds     r2, r2, #4
080020e0:  1160         str      r1, [r2]
080020e2:  7047         bx       lr
080020e4:  40010c10      .word  0x40010c10  GPIOB_BOP/BSRR
080020e8:  012c02e0      .word  0x012c02e0  
080020ec:  01270320      .word  0x01270320  
080020f0:  01220360      .word  0x01220360  
080020f4:  011d0380      .word  0x011d0380  
080020f8:  011803e0      .word  0x011803e0  
080020fc:  01130420      .word  0x01130420  
08002100:  010e0460      .word  0x010e0460  
08002104:  010904c0      .word  0x010904c0  
08002108:  01040520      .word  0x01040520  
0800210c:  00ff0580      .word  0x00ff0580  
08002110:  00fa0600      .word  0x00fa0600  
08002114:  00f50680      .word  0x00f50680  
08002118:  00f00700      .word  0x00f00700  
0800211c:  00eb07a0      .word  0x00eb07a0  
08002120:  00e60840      .word  0x00e60840  
08002124:  00e108e0      .word  0x00e108e0  
08002128:  00dc09c0      .word  0x00dc09c0  
0800212c:  00d70a80      .word  0x00d70a80  
08002130:  00d20b80      .word  0x00d20b80  
08002134:  00cd0c80      .word  0x00cd0c80  
08002138:  00c80da0      .word  0x00c80da0  
0800213c:  00c30f00      .word  0x00c30f00  
08002140:  00be1060      .word  0x00be1060  
08002144:  00b911e0      .word  0x00b911e0  
08002148:  00b41380      .word  0x00b41380  
0800214c:  00af1560      .word  0x00af1560  
08002150:  00aa1760      .word  0x00aa1760  
08002154:  00a519a0      .word  0x00a519a0  
08002158:  00a01c00      .word  0x00a01c00  
0800215c:  009b1ea0      .word  0x009b1ea0  
08002160:  00962180      .word  0x00962180  
08002164:  009124a0      .word  0x009124a0  
08002168:  008c2800      .word  0x008c2800  
0800216c:  00872b80      .word  0x00872b80  
08002170:  00822f60      .word  0x00822f60  
08002174:  007d3360      .word  0x007d3360  
08002178:  007837a0      .word  0x007837a0  
0800217c:  00733c00      .word  0x00733c00  
08002180:  006e4080      .word  0x006e4080  
08002184:  00694520      .word  0x00694520  
08002188:  006449e0      .word  0x006449e0  
0800218c:  005f4e80      .word  0x005f4e80  
08002190:  005a5320      .word  0x005a5320  
08002194:  005557c0      .word  0x005557c0  
08002198:  00505c20      .word  0x00505c20  
0800219c:  004b6040      .word  0x004b6040  
080021a0:  00466420      .word  0x00466420  
080021a4:  004167c0      .word  0x004167c0  
080021a8:  003c6b20      .word  0x003c6b20  
080021ac:  00376e20      .word  0x00376e20  
080021b0:  003270e0      .word  0x003270e0  
080021b4:  002d7340      .word  0x002d7340  
080021b8:  00287560      .word  0x00287560  
080021bc:  00237740      .word  0x00237740  
080021c0:  001e78c0      .word  0x001e78c0  
080021c4:  00197a20      .word  0x00197a20  
080021c8:  00147b20      .word  0x00147b20  
080021cc:  000f7c20      .word  0x000f7c20  
080021d0:  000a7ce0      .word  0x000a7ce0  
080021d4:  00057d80      .word  0x00057d80  
080021d8:  00007e00      .word  0x00007e00  
080021dc:  fffb7e80      .word  0xfffb7e80  
080021e0:  fff67f00      .word  0xfff67f00  
080021e4:  fff17f80      .word  0xfff17f80  
080021e8:  1814100c      .word  0x1814100c  
080021ec:  00403020      .word  0x00403020  
080021f0:  00000000      .word  0x00000000  
080021f4:  00000000      .word  0x00000000  
080021f8:  00000001      .word  0x00000001  
080021fc:  00000000      .word  0x00000000  
08002200:  00000002      .word  0x00000002  
08002204:  00000000      .word  0x00000000  
08002208:  00000003      .word  0x00000003  
0800220c:  00000000      .word  0x00000000  
08002210:  00000003      .word  0x00000003  
08002214:  00000001      .word  0x00000001  
08002218:  00000004      .word  0x00000004  
0800221c:  00000001      .word  0x00000001  
08002220:  00000005      .word  0x00000005  
08002224:  00000001      .word  0x00000001  
08002228:  00000006      .word  0x00000006  
0800222c:  00000001      .word  0x00000001  
08002230:  00000006      .word  0x00000006  
08002234:  00000002      .word  0x00000002  
08002238:  00000007      .word  0x00000007  
0800223c:  00000002      .word  0x00000002  
08002240:  00000008      .word  0x00000008  
08002244:  00000002      .word  0x00000002  
08002248:  00000009      .word  0x00000009  
0800224c:  00000002      .word  0x00000002  
08002250:  00000009      .word  0x00000009  
08002254:  00000003      .word  0x00000003  
08002258:  0000000a      .word  0x0000000a  
0800225c:  00000003      .word  0x00000003  
08002260:  0000000b      .word  0x0000000b  
08002264:  00000003      .word  0x00000003  
08002268:  0000000c      .word  0x0000000c  
0800226c:  00000003      .word  0x00000003  
08002270:  0000000d      .word  0x0000000d  
08002274:  00000003      .word  0x00000003  
08002278:  0000000d      .word  0x0000000d  
0800227c:  00000004      .word  0x00000004  
08002280:  0000000e      .word  0x0000000e  
08002284:  00000004      .word  0x00000004  
08002288:  0000000f      .word  0x0000000f  
0800228c:  00000004      .word  0x00000004  
08002290:  0000000f      .word  0x0000000f  
08002294:  00000005      .word  0x00000005  
08002298:  0000000f      .word  0x0000000f  
0800229c:  00000006      .word  0x00000006  
080022a0:  0000000f      .word  0x0000000f  
080022a4:  00000007      .word  0x00000007  
080022a8:  080022c8      .word  0x080022c8  flash 0x080022c8
080022ac:  20000000      .word  0x20000000  SRAM 0x20000000
080022b0:  00000038      .word  0x00000038  
080022b4:  08000270      .word  0x08000270  flash 0x08000270
080022b8:  08002300      .word  0x08002300  flash 0x08002300
080022bc:  20000038      .word  0x20000038  SRAM 0x20000038
080022c0:  00000450      .word  0x00000450  
080022c4:  08000280      .word  0x08000280  flash 0x08000280
080022c8:  00000000      .word  0x00000000  
080022cc:  00000000      .word  0x00000000  
080022d0:  00000000      .word  0x00000000  
080022d4:  00000000      .word  0x00000000  
080022d8:  00000000      .word  0x00000000  
080022dc:  00000000      .word  0x00000000  
080022e0:  00000000      .word  0x00000000  
080022e4:  00000000      .word  0x00000000  
080022e8:  00000000      .word  0x00000000  
080022ec:  00000000      .word  0x00000000  
080022f0:  00000000      .word  0x00000000  
080022f4:  00000000      .word  0x00000000  
080022f8:  07270e00      .word  0x07270e00  const 120000000
080022fc:  000007d0      .word  0x000007d0  
