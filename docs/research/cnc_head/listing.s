; Annotated listing of the IVI CNC-head STM32F103 flash image (AutoQuad ESC32 v1.5.0 base)
; Base 0x08000000, used 0x08000000-0x0800aaff, rest 0xFF.
; SHA-256 05df3c1a24a263a19c431d48612d849c9649c0125160765a6173ab3a866d5035
; Capstone Thumb/M-class recursive descent. TBB/TBH cases followed. Peripheral literals annotated.

; -------- vector table --------
08000000:  20002678    .word  0x20002678  SP
08000004:  080002ad    .word  0x080002ad  Reset
08000008:  080002b5    .word  0x080002b5  NMI
0800000c:  08004245    .word  0x08004245  HardFault -> HardFault_Handler_fet_panic
08000010:  080042f1    .word  0x080042f1  MemManage
08000014:  08003251    .word  0x08003251  BusFault
08000018:  08005289    .word  0x08005289  UsageFault
0800001c:  00000000    .word  0x00000000  Rsv7
08000020:  00000000    .word  0x00000000  Rsv8
08000024:  00000000    .word  0x00000000  Rsv9
08000028:  00000000    .word  0x00000000  Rsv10
0800002c:  080002bf    .word  0x080002bf  SVCall
08000030:  080002c1    .word  0x080002c1  DebugMon
08000034:  00000000    .word  0x00000000  Rsv13
08000038:  080002c3    .word  0x080002c3  PendSV
0800003c:  080046ad    .word  0x080046ad  SysTick -> SysTick_Handler_runWatchDog_can_poll
08000040:  080002c7    .word  0x080002c7  WWDG
08000044:  080043b9    .word  0x080043b9  PVD -> PVD_IRQHandler
08000048:  080002c7    .word  0x080002c7  TAMPER
0800004c:  080002c7    .word  0x080002c7  RTC
08000050:  080002c7    .word  0x080002c7  FLASH
08000054:  080002c7    .word  0x080002c7  RCC
08000058:  080002c7    .word  0x080002c7  EXTI0
0800005c:  080002c7    .word  0x080002c7  EXTI1
08000060:  080002c7    .word  0x080002c7  EXTI2
08000064:  080002c7    .word  0x080002c7  EXTI3
08000068:  080002c7    .word  0x080002c7  EXTI4
0800006c:  0800390d    .word  0x0800390d  DMA1_CH1 -> DMA1_Channel1_IRQHandler_adc
08000070:  080002c7    .word  0x080002c7  DMA1_CH2
08000074:  080002c7    .word  0x080002c7  DMA1_CH3
08000078:  08003c91    .word  0x08003c91  DMA1_CH4
0800007c:  080002c7    .word  0x080002c7  DMA1_CH5
08000080:  080002c7    .word  0x080002c7  DMA1_CH6
08000084:  080002c7    .word  0x080002c7  DMA1_CH7
08000088:  080002c7    .word  0x080002c7  ADC1_2
0800008c:  080002c7    .word  0x080002c7  USB_HP_CAN_TX
08000090:  080002c7    .word  0x080002c7  USB_LP_CAN_RX0
08000094:  080002c7    .word  0x080002c7  CAN_RX1
08000098:  080002c7    .word  0x080002c7  CAN_SCE
0800009c:  080002c7    .word  0x080002c7  EXTI9_5
080000a0:  080002c7    .word  0x080002c7  TIM1_BRK
080000a4:  080002c7    .word  0x080002c7  TIM1_UP
080000a8:  080002c7    .word  0x080002c7  TIM1_TRG_COM
080000ac:  080048b5    .word  0x080048b5  TIM1_CC -> TIM1_CC_IRQHandler_pwm_input
080000b0:  08004961    .word  0x08004961  TIM2 -> TIM2_IRQHandler_timer
080000b4:  080002c7    .word  0x080002c7  TIM3
080000b8:  080002c7    .word  0x080002c7  TIM4
080000bc:  080002c7    .word  0x080002c7  I2C1_EV
080000c0:  080002c7    .word  0x080002c7  I2C1_ER
080000c4:  080002c7    .word  0x080002c7  I2C2_EV
080000c8:  080002c7    .word  0x080002c7  I2C2_ER
080000cc:  080002c7    .word  0x080002c7  SPI1
080000d0:  080002c7    .word  0x080002c7  SPI2
080000d4:  08004dc9    .word  0x08004dc9  USART1 -> USART1_IRQHandler_ivi_frames
080000d8:  080002c7    .word  0x080002c7  USART2
080000dc:  080002c7    .word  0x080002c7  USART3
080000e0:  080002c7    .word  0x080002c7  EXTI15_10
080000e4:  080002c7    .word  0x080002c7  RTCAlarm
080000e8:  080002c7    .word  0x080002c7  USBWakeUp
080000ec:  080002c7    .word  0x080002c7  flash
080000f0:  080002c7    .word  0x080002c7  flash
080000f4:  080002c7    .word  0x080002c7  flash
080000f8:  080002c7    .word  0x080002c7  flash
080000fc:  080002c7    .word  0x080002c7  flash
08000100:  080002c7    .word  0x080002c7  flash
08000104:  080002c7    .word  0x080002c7  flash
08000108:  080002c7    .word  0x080002c7  flash
0800010c:  080002c7    .word  0x080002c7  flash
08000110:  080002c7    .word  0x080002c7  flash
08000114:  080002c7    .word  0x080002c7  flash
08000118:  080002c7    .word  0x080002c7  flash
0800011c:  080002c7    .word  0x080002c7  flash
08000120:  080002c7    .word  0x080002c7  flash
08000124:  080002c7    .word  0x080002c7  flash
08000128:  080002c7    .word  0x080002c7  flash
0800012c:  080002c7    .word  0x080002c7  flash

; ======== sub_08000130
08000130:  00f002f8    bl       #0x8000138
08000134:  00f09df8    bl       #0x8000272

; ======== sub_08000138  called from 8000130
08000138:  0aa0        adr      r0, #0x28
0800013a:  90e8000c    ldm.w    r0, {sl, fp}
0800013e:  8244        add      sl, r0
08000140:  8344        add      fp, r0
08000142:  aaf10107    sub.w    r7, sl, #1
08000146:  da45        cmp      sl, fp
08000148:  01d1        bne      #0x800014e
0800014a:  00f092f8    bl       #0x8000272
0800014e:  aff2090e    subw     lr, pc, #9
08000152:  bae80f00    ldm.w    sl!, {r0, r1, r2, r3}
08000156:  13f0010f    tst.w    r3, #1
0800015a:  18bf        it       ne
0800015c:  fb1a        subs     r3, r7, r3
0800015e:  43f00103    orr      r3, r3, #1
08000162:  1847        bx       r3
08000164:  0000a6d4    .word  0x0000a6d4  
08000168:  0000a6f4    .word  0x0000a6f4  
0800016c:  f04f440a    .word  0xf04f440a  
08000170:  f8100c00    .word  0xf8100c00  
08000174:  f0133b01    .word  0xf0133b01  
08000178:  bf080407    .word  0xbf080407  float -0.531311
0800017c:  4b01f810    .word  0x4b01f810  float 8.51765e+06
08000180:  bf08111d    .word  0xbf08111d  float -0.531511
08000184:  5b01f810    .word  0x5b01f810  
08000188:  d0051e64    .word  0xd0051e64  
0800018c:  6b01f810    .word  0x6b01f810  
08000190:  f8011e64    .word  0xf8011e64  
08000194:  d1f96b01    .word  0xd1f96b01  
08000198:  0f08f013    .word  0x0f08f013  
0800019c:  f810bf1e    .word  0xf810bf1e  
080001a0:  1cad4b01    .word  0x1cad4b01  
080001a4:  d1091b0c    .word  0xd1091b0c  
080001a8:  bf581e6d    .word  0xbf581e6d  float -0.844214
080001ac:  cb01f801    .word  0xcb01f801  float -8.51763e+06
080001b0:  e005d5fa    .word  0xe005d5fa  
080001b4:  6b01f814    .word  0x6b01f814  
080001b8:  6b01f801    .word  0x6b01f801  
080001bc:  d5f91e6d    .word  0xd5f91e6d  
080001c0:  d3d64291    .word  0xd3d64291  
080001c4:  00004770    .word  0x00004770  
080001c8:  24002300    .word  0x24002300  
080001cc:  26002500    .word  0x26002500  
080001d0:  bf283a10    .word  0xbf283a10  float -0.657136
080001d4:  d8fbc178    .word  0xd8fbc178  
080001d8:  bf280752    .word  0xbf280752  float -0.656362
080001dc:  bf48c130    .word  0xbf48c130  float -0.784198
080001e0:  4770600b    .word  0x4770600b  float 61536

; ======== sub_080001e4  called from 800077a
080001e4:  6e29        cmp      r1, #0x6e
080001e6:  00f04781    beq.w    #0x8000478
080001ea:  7029        cmp      r1, #0x70
080001ec:  00f01282    beq.w    #0x8000614
080001f0:  6629        cmp      r1, #0x66
080001f2:  09f04186    beq.w    #0x8009e78
080001f6:  6529        cmp      r1, #0x65
080001f8:  09f03e86    beq.w    #0x8009e78
080001fc:  6729        cmp      r1, #0x67
080001fe:  09f03b86    beq.w    #0x8009e78
08000202:  6129        cmp      r1, #0x61
08000204:  09f03a86    beq.w    #0x8009e7c
08000208:  6929        cmp      r1, #0x69
0800020a:  00f0f980    beq.w    #0x8000400
0800020e:  6429        cmp      r1, #0x64
08000210:  00f0f680    beq.w    #0x8000400
08000214:  7529        cmp      r1, #0x75
08000216:  00f0f380    beq.w    #0x8000400
0800021a:  6f29        cmp      r1, #0x6f
0800021c:  00f09e81    beq.w    #0x800055c
08000220:  7829        cmp      r1, #0x78
08000222:  00f0ea81    beq.w    #0x80005fa
08000226:  0368        ldr      r3, [r0]
08000228:  db09        lsrs     r3, r3, #7
0800022a:  28bf        it       hs
0800022c:  41f08001    orr      r1, r1, #0x80
08000230:  6329        cmp      r1, #0x63
08000232:  01f01681    beq.w    #0x8001462
08000236:  7329        cmp      r1, #0x73
08000238:  01f01b81    beq.w    #0x8001472
0800023c:  e329        cmp      r1, #0xe3
0800023e:  01f02681    beq.w    #0x800148e
08000242:  0020        movs     r0, #0
08000244:  7047        bx       lr

; ======== sub_08000246  called from 8000278
08000246:  1fb5        push     {r0, r1, r2, r3, r4, lr}
08000248:  9de80300    ldm.w    sp, {r0, r1}
0800024c:  01f060fc    bl       #0x8001b10
08000250:  01f03efc    bl       #0x8001ad0
08000254:  0400        movs     r4, r0
08000256:  0020        movs     r0, #0
08000258:  0021        movs     r1, #0
0800025a:  09f045f8    bl       #0x80092e8
0800025e:  401c        adds     r0, r0, #1
08000260:  6060        str      r0, [r4, #4]
08000262:  0020        movs     r0, #0
08000264:  0021        movs     r1, #0
08000266:  09f029f8    bl       #0x80092bc
0800026a:  e060        str      r0, [r4, #0xc]
0800026c:  1fbd        pop      {r0, r1, r2, r3, r4, pc}

; ======== sub_0800026e  called from 8000286
0800026e:  10b5        push     {r4, lr}
08000270:  10bd        pop      {r4, pc}

; ======== sub_08000272  called from 8000134,800014a
08000272:  01f069ff    bl       #0x8002148
08000276:  1146        mov      r1, r2
08000278:  fff7e5ff    bl       #0x8000246
0800027c:  07f004fc    bl       #0x8007a88  ; main
08000280:  02f0ccf9    bl       #0x800261c
08000284:  03b4        push     {r0, r1}
08000286:  fff7f2ff    bl       #0x800026e
0800028a:  03bc        pop      {r0, r1}
0800028c:  02f058fa    bl       #0x8002740

; ======== sub_08000290  called from 8007b8c
08000290:  00b5        push     {lr}
08000292:  00bf        nop      
08000294:  00bf        nop      
08000296:  00bf        nop      
08000298:  00bf        nop      
0800029a:  00bd        pop      {pc}

; ======== sub_0800029c  called from 8008512
0800029c:  00b5        push     {lr}
0800029e:  0248        ldr      r0, [pc, #8]  ; =0x1ffff000 
080002a0:  d0f800d0    ldr.w    sp, [r0]
080002a4:  4068        ldr      r0, [r0, #4]
080002a6:  0047        bx       r0
080002a8:  1ffff000    .word  0x1ffff000  

; ======== sub_080002ac  [vector Reset]
080002ac:  0948        ldr      r0, [pc, #0x24]  ; =0x8004855 SystemInit
080002ae:  8047        blx      r0
080002b0:  0948        ldr      r0, [pc, #0x24]  ; =0x8000131 flash
080002b2:  0047        bx       r0

; ======== sub_080002b4  [vector NMI]
080002b4:  fee7        b        #0x80002b4
080002b6:  e7fe        .short 0xe7fe
080002b8:  e7fee7fe    .word  0xe7fee7fe  
080002bc:  e7fe        .short 0xe7fe

; ======== sub_080002be  [vector SVCall]
080002be:  fee7        b        #0x80002be

; ======== sub_080002c0  [vector DebugMon]
080002c0:  fee7        b        #0x80002c0

; ======== sub_080002c2  [vector PendSV]
080002c2:  fee7        b        #0x80002c2
080002c4:  e7fe        .short 0xe7fe

; ======== sub_080002c6  [vector WWDG,TAMPER,RTC,FLASH,RCC,EXTI0,EXTI1,EXTI2,EXTI3,EXTI4,DMA1_CH2,DMA1_CH3,DMA1_CH5,DMA1_CH6,DMA1_CH7,ADC1_2,USB_HP_CAN_TX,USB_LP_CAN_RX0,CAN_RX1,CAN_SCE,EXTI9_5,TIM1_BRK,TIM1_UP,TIM1_TRG_COM,TIM3,TIM4,I2C1_EV,I2C1_ER,I2C2_EV,I2C2_ER,SPI1,SPI2,USART2,USART3,EXTI15_10,RTCAlarm,USBWakeUp]
080002c6:  fee7        b        #0x80002c6

; ======== sub_080002c8  called from 8002160
080002c8:  0448        ldr      r0, [pc, #0x10]  ; =0x20002078 SRAM
080002ca:  0549        ldr      r1, [pc, #0x14]  ; =0x20002678 SRAM
080002cc:  054a        ldr      r2, [pc, #0x14]  ; =0x20002278 SRAM
080002ce:  064b        ldr      r3, [pc, #0x18]  ; =0x20002278 SRAM
080002d0:  7047        bx       lr
080002d2:  0000        .short 0x0000
080002d4:  08004855    .word  0x08004855  SystemInit
080002d8:  08000131    .word  0x08000131  flash
080002dc:  20002078    .word  0x20002078  SRAM
080002e0:  20002678    .word  0x20002678  SRAM
080002e4:  20002278    .word  0x20002278  SRAM
080002e8:  20002278    .word  0x20002278  SRAM

; ======== sub_080002ec  called from 8006f02
080002ec:  70b5        push     {r4, r5, r6, lr}
080002ee:  a0fb0140    umull    r4, r0, r0, r1
080002f2:  b4f18051    subs.w   r1, r4, #0x10000000
080002f6:  70f10000    sbcs     r0, r0, #0
080002fa:  24bf        itt      hs
080002fc:  0020        movs     r0, #0
080002fe:  70bd        pop      {r4, r5, r6, pc}
08000300:  f0004620    .word  0xf0004620  
08000304:  0005fc59    .word  0x0005fc59  
08000308:  4621bf1c    .word  0x4621bf1c  float 10351.8
0800030c:  fc2ff000    .word  0xfc2ff000  
08000310:  bd704628    .word  0xbd704628  

; ======== sub_08000314  called from 8006b38,8006af8
08000314:  0fb4        push     {r0, r1, r2, r3}
08000316:  1cb5        push     {r2, r3, r4, lr}
08000318:  074b        ldr      r3, [pc, #0x1c]  ; =0x1125 
0800031a:  06aa        add      r2, sp, #0x18
0800031c:  7b44        add      r3, pc
0800031e:  6946        mov      r1, sp
08000320:  0090        str      r0, [sp]
08000322:  0598        ldr      r0, [sp, #0x14]
08000324:  01f07bf8    bl       #0x800141e
08000328:  0020        movs     r0, #0
0800032a:  6946        mov      r1, sp
0800032c:  01f08af8    bl       #0x8001444
08000330:  1cbc        pop      {r2, r3, r4}
08000332:  5df814fb    ldr      pc, [sp], #0x14
08000336:  0000        .short 0x0000
08000338:  00001125    .word  0x00001125  
0800033c:  4604b570    .word  0x4604b570  float 8493.36
08000340:  68006985    .word  0x68006985  
08000344:  d50106c1    .word  0xd50106c1  
08000348:  e0002630    .word  0xe0002630  
0800034c:  07c02620    .word  0x07c02620  
08000350:  bd70d007    .word  0xbd70d007  
08000354:  2101e9d4    .word  0x2101e9d4  
08000358:  47904630    .word  0x47904630  float 73868.4
0800035c:  1c406a20    .word  0x1c406a20  
08000360:  1e6d6220    .word  0x1e6d6220  
08000364:  bd70d5f6    .word  0xbd70d5f6  
08000368:  4604b570    .word  0x4604b570  float 8493.36
0800036c:  78006985    .word  0x78006985  
08000370:  d10707c0    .word  0xd10707c0  
08000374:  e9d4bd70    .word  0xe9d4bd70  
08000378:  20202101    .word  0x20202101  
0800037c:  6a204790    .word  0x6a204790  
08000380:  62201c40    .word  0x62201c40  
08000384:  d5f61e6d    .word  0xd5f61e6d  
08000388:  6809bd70    .word  0x6809bd70  
0800038c:  d501054a    .word  0xd501054a  
08000390:  4770b240    .word  0x4770b240  float 61618.2
08000394:  d5fc05c9    .word  0xd5fc05c9  
08000398:  4770b200    .word  0x4770b200  float 61618
0800039c:  054a6809    .word  0x054a6809  
080003a0:  b2c0d501    .word  0xb2c0d501  
080003a4:  05c94770    .word  0x05c94770  
080003a8:  b280d5fc    .word  0xb280d5fc  
080003ac:  b5704770    .word  0xb5704770  
080003b0:  4605460c    .word  0x4605460c  float 8529.51
080003b4:  d0052a01    .word  0xd0052a01  
080003b8:  06807828    .word  0x06807828  
080003bc:  69ead500    .word  0x69ead500  
080003c0:  e0022300    .word  0xe0022300  
080003c4:  e0052301    .word  0xe0052301  
080003c8:  42931c5b    .word  0x42931c5b  float 73.5554
080003cc:  5ce0d202    .word  0x5ce0d202  
080003d0:  d1f92800    .word  0xd1f92800  
080003d4:  18e669a8    .word  0x18e669a8  
080003d8:  61a81ac0    .word  0x61a81ac0  
080003dc:  44186a28    .word  0x44186a28  float 609.659
080003e0:  46286228    .word  0x46286228  float 10776.5
080003e4:  ffaaf7ff    .word  0xffaaf7ff  
080003e8:  e9d5e004    .word  0xe9d5e004  
080003ec:  f8142101    .word  0xf8142101  
080003f0:  47900b01    .word  0x47900b01  float 73750
080003f4:  d3f842b4    .word  0xd3f842b4  
080003f8:  f7ff4628    .word  0xf7ff4628  
080003fc:  bd70ffb5    .word  0xbd70ffb5  
08000400:  41f0e92d    .word  0x41f0e92d  float 30.1139
08000404:  24004606    .word  0x24004606  
08000408:  29756810    .word  0x29756810  
0800040c:  a5164631    .word  0xa5164631  
08000410:  f7ffd010    .word  0xf7ffd010  
08000414:  2800ffba    .word  0x2800ffba  
08000418:  4240da02    .word  0x4240da02  float 48.2129
0800041c:  e007a513    .word  0xe007a513  
08000420:  078a6831    .word  0x078a6831  
08000424:  a512d501    .word  0xa512d501  
08000428:  0749e002    .word  0x0749e002  
0800042c:  a511d504    .word  0xa511d504  
08000430:  e0012401    .word  0xe0012401  
08000434:  ffb2f7ff    .word  0xffb2f7ff  
08000438:  220a2100    .word  0x220a2100  
0800043c:  0724f106    .word  0x0724f106  
08000440:  fbb0e009    .word  0xfbb0e009  
08000444:  fbb0fcf2    .word  0xfbb0fcf2  
08000448:  fb02f3f2    .word  0xfb02f3f2  
0800044c:  3030001c    .word  0x3030001c  
08000450:  46185478    .word  0x46185478  float 9749.12
08000454:  28001c49    .word  0x28001c49  
08000458:  4623d1f3    .word  0x4623d1f3  float 10484.5
0800045c:  4630462a    .word  0x4630462a  float 11281.5
08000460:  41f0e8bd    .word  0x41f0e8bd  float 30.1136
08000464:  bbeff000    .word  0xbbeff000  
08000468:  00000000    .word  0x00000000  
0800046c:  0000002d    .word  0x0000002d  
08000470:  0000002b    .word  0x0000002b  
08000474:  00000020    .word  0x00000020  
08000478:  68026811    .word  0x68026811  
0800047c:  05536a00    .word  0x05536a00  
08000480:  7008d501    .word  0x7008d501  
08000484:  05d3e00a    .word  0x05d3e00a  
08000488:  8008d501    .word  0x8008d501  
0800048c:  0613e006    .word  0x0613e006  
08000490:  17c2d503    .word  0x17c2d503  
08000494:  0200e9c1    .word  0x0200e9c1  
08000498:  6008e000    .word  0x6008e000  
0800049c:  47702001    .word  0x47702001  float 61472
080004a0:  5fffe92d    .word  0x5fffe92d  
080004a4:  468a4615    .word  0x468a4615  float 17699
080004a8:  f8df4604    .word  0xf8df4604  
080004ac:  44f880ac    .word  0x44f880ac  float 1988.02
080004b0:  e9d82700    .word  0xe9d82700  
080004b4:  463e1000    .word  0x463e1000  float 12164
080004b8:  1000e9cd    .word  0x1000e9cd  
080004bc:  f83ae010    .word  0xf83ae010  
080004c0:  466a1016    .word  0x466a1016  float 14980
080004c4:  f001a802    .word  0xf001a802  
080004c8:  1c41faaf    .word  0x1c41faaf  
080004cc:  7821d007    .word  0x7821d007  
080004d0:  d5030689    .word  0xd5030689  
080004d4:  183969e2    .word  0x183969e2  
080004d8:  d80d4291    .word  0xd80d4291  
080004dc:  1c764407    .word  0x1c764407  
080004e0:  06807820    .word  0x06807820  
080004e4:  69e0d502    .word  0x69e0d502  
080004e8:  dd0542b8    .word  0xdd0542b8  
080004ec:  dbe642ae    .word  0xdbe642ae  
080004f0:  0016f83a    .word  0x0016f83a  
080004f4:  d1e22800    .word  0xd1e22800  
080004f8:  1bc069a0    .word  0x1bc069a0  
080004fc:  462061a0    .word  0x462061a0  float 10264.4
08000500:  ff1cf7ff    .word  0xff1cf7ff  
08000504:  1000e9d8    .word  0x1000e9d8  
08000508:  1000e9cd    .word  0x1000e9cd  
0800050c:  e0172000    .word  0xe0172000  
08000510:  1018f83a    .word  0x1018f83a  
08000514:  a802466a    .word  0xa802466a  
08000518:  fa86f001    .word  0xfa86f001  
0800051c:  3ffff1b0    .word  0x3ffff1b0  float 1.99956
08000520:  d00b4681    .word  0xd00b4681  
08000524:  f10d2500    .word  0xf10d2500  
08000528:  e0050b08    .word  0xe0050b08  
0800052c:  2101e9d4    .word  0x2101e9d4  
08000530:  0005f81b    .word  0x0005f81b  
08000534:  1c6d4790    .word  0x1c6d4790  
08000538:  d3f7454d    .word  0xd3f7454d  
0800053c:  0001f108    .word  0x0001f108  
08000540:  468042b0    .word  0x468042b0  float 16417.3
08000544:  6a20dbe4    .word  0x6a20dbe4  
08000548:  62204438    .word  0x62204438  
0800054c:  f7ff4620    .word  0xf7ff4620  
08000550:  e8bdff0b    .word  0xe8bdff0b  
08000554:  00009fff    .word  0x00009fff  
08000558:  00009d5e    .word  0x00009d5e  
0800055c:  4604b570    .word  0x4604b570  float 8493.36
08000560:  68104621    .word  0x68104621  
08000564:  ff1af7ff    .word  0xff1af7ff  
08000568:  f1042100    .word  0xf1042100  
0800056c:  e0050524    .word  0xe0050524  
08000570:  0207f000    .word  0x0207f000  
08000574:  08c03230    .word  0x08c03230  
08000578:  1c49546a    .word  0x1c49546a  
0800057c:  d1f72800    .word  0xd1f72800  
08000580:  23006820    .word  0x23006820  
08000584:  0705a207    .word  0x0705a207  
08000588:  0680d507    .word  0x0680d507  
0800058c:  b121d400    .word  0xb121d400  
08000590:  230169e0    .word  0x230169e0  
08000594:  1e40a204    .word  0x1e40a204  
08000598:  462061e0    .word  0x462061e0  float 10264.5
0800059c:  4070e8bd    .word  0x4070e8bd  float 3.76421
080005a0:  bb51f000    .word  0xbb51f000  
080005a4:  00000000    .word  0x00000000  
080005a8:  00000030    .word  0x00000030  
080005ac:  460db4f0    .word  0x460db4f0  float 9069.23
080005b0:  05098801    .word  0x05098801  
080005b4:  4c1bd502    .word  0x4c1bd502  float 4.08504e+07
080005b8:  e002447c    .word  0xe002447c  
080005bc:  447c4c19    .word  0x447c4c19  float 1009.19
080005c0:  2100340e    .word  0x2100340e  
080005c4:  0324f100    .word  0x0324f100  
080005c8:  f002e005    .word  0xf002e005  
080005cc:  0912060f    .word  0x0912060f  
080005d0:  545e5da6    .word  0x545e5da6  
080005d4:  2a001c49    .word  0x2a001c49  
080005d8:  7802d1f7    .word  0x7802d1f7  
080005dc:  07122300    .word  0x07122300  
080005e0:  2d70d504    .word  0x2d70d504  
080005e4:  b109d006    .word  0xb109d006  
080005e8:  34112302    .word  0x34112302  
080005ec:  bcf04622    .word  0xbcf04622  
080005f0:  bb29f000    .word  0xbb29f000  
080005f4:  34102301    .word  0x34102301  
080005f8:  b570e7f8    .word  0xb570e7f8  
080005fc:  460d4604    .word  0x460d4604  float 9041.5
08000600:  68104621    .word  0x68104621  
08000604:  fecaf7ff    .word  0xfecaf7ff  
08000608:  46294602    .word  0x46294602  float 10833.5
0800060c:  e8bd4620    .word  0xe8bd4620  
08000610:  e7cb4070    .word  0xe7cb4070  
08000614:  68126803    .word  0x68126803  
08000618:  0320f043    .word  0x0320f043  
0800061c:  23086003    .word  0x23086003  
08000620:  e7c361c3    .word  0xe7c361c3  
08000624:  00009c5c    .word  0x00009c5c  

; ======== sub_08000628  called from 8001436
08000628:  2de9f05f    push.w   {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0800062c:  8946        mov      sb, r1
0800062e:  0446        mov      r4, r0
08000630:  4ff0000a    mov.w    sl, #0
08000634:  dff874b1    ldr.w    fp, [pc, #0x174]  ; =0x9c04 
08000638:  fb44        add      fp, pc
0800063a:  c0f820a0    str.w    sl, [r0, #0x20]
0800063e:  2046        mov      r0, r4
08000640:  e168        ldr      r1, [r4, #0xc]
08000642:  8847        blx      r1
08000644:  0028        cmp      r0, #0
08000646:  74d0        beq      #0x8000732
08000648:  2528        cmp      r0, #0x25
0800064a:  06d0        beq      #0x800065a
0800064c:  d4e90121    ldrd     r2, r1, [r4, #4]
08000650:  9047        blx      r2
08000652:  206a        ldr      r0, [r4, #0x20]
08000654:  401c        adds     r0, r0, #1
08000656:  2062        str      r0, [r4, #0x20]
08000658:  f1e7        b        #0x800063e
0800065a:  0026        movs     r6, #0
0800065c:  5f46        mov      r7, fp
0800065e:  2046        mov      r0, r4
08000660:  e168        ldr      r1, [r4, #0xc]
08000662:  8847        blx      r1
08000664:  2028        cmp      r0, #0x20
08000666:  0546        mov      r5, r0
08000668:  07db        blt      #0x800067a
0800066a:  312d        cmp      r5, #0x31
0800066c:  05d2        bhs      #0x800067a
0800066e:  7819        adds     r0, r7, r5
08000670:  10f8200c    ldrb     r0, [r0, #-0x20]
08000674:  08b1        cbz      r0, #0x800067a
08000676:  0643        orrs     r6, r0
08000678:  f1e7        b        #0x800065e
0800067a:  b007        lsls     r0, r6, #0x1e
0800067c:  01d5        bpl      #0x8000682
0800067e:  26f00406    bic      r6, r6, #4
08000682:  c4f81ca0    str.w    sl, [r4, #0x1c]
08000686:  0027        movs     r7, #0
08000688:  c4f818a0    str.w    sl, [r4, #0x18]
0800068c:  2a2d        cmp      r5, #0x2a
0800068e:  09d0        beq      #0x80006a4
08000690:  2846        mov      r0, r5
08000692:  04f0c5ff    bl       #0x8005620
08000696:  38b3        cbz      r0, #0x80006e8
08000698:  04eb8708    add.w    r8, r4, r7, lsl #2
0800069c:  303d        subs     r5, #0x30
0800069e:  c8f81850    str.w    r5, [r8, #0x18]
080006a2:  19e0        b        #0x80006d8
080006a4:  59f8041b    ldr      r1, [sb], #4
080006a8:  2046        mov      r0, r4
080006aa:  04eb8702    add.w    r2, r4, r7, lsl #2
080006ae:  9161        str      r1, [r2, #0x18]
080006b0:  e168        ldr      r1, [r4, #0xc]
080006b2:  8847        blx      r1
080006b4:  012f        cmp      r7, #1
080006b6:  0546        mov      r5, r0
080006b8:  18d1        bne      #0x80006ec
080006ba:  e069        ldr      r0, [r4, #0x1c]
080006bc:  0028        cmp      r0, #0
080006be:  20da        bge      #0x8000702
080006c0:  26f02006    bic      r6, r6, #0x20
080006c4:  1de0        b        #0x8000702
080006c6:  d8f81800    ldr.w    r0, [r8, #0x18]
080006ca:  00eb8000    add.w    r0, r0, r0, lsl #2
080006ce:  05eb4000    add.w    r0, r5, r0, lsl #1
080006d2:  3038        subs     r0, #0x30
080006d4:  c8f81800    str.w    r0, [r8, #0x18]
080006d8:  2046        mov      r0, r4
080006da:  e168        ldr      r1, [r4, #0xc]
080006dc:  8847        blx      r1
080006de:  0546        mov      r5, r0
080006e0:  04f09eff    bl       #0x8005620
080006e4:  0028        cmp      r0, #0
080006e6:  eed1        bne      #0x80006c6
080006e8:  012f        cmp      r7, #1
080006ea:  0ad0        beq      #0x8000702
080006ec:  2e2d        cmp      r5, #0x2e
080006ee:  08d1        bne      #0x8000702
080006f0:  2046        mov      r0, r4
080006f2:  e168        ldr      r1, [r4, #0xc]
080006f4:  8847        blx      r1
080006f6:  7f1c        adds     r7, r7, #1
080006f8:  0546        mov      r5, r0
080006fa:  022f        cmp      r7, #2
080006fc:  46f02006    orr      r6, r6, #0x20
08000700:  c4db        blt      #0x800068c
08000702:  a069        ldr      r0, [r4, #0x18]
08000704:  0028        cmp      r0, #0
08000706:  03da        bge      #0x8000710
08000708:  4042        rsbs     r0, r0, #0
0800070a:  46f00106    orr      r6, r6, #1
0800070e:  a061        str      r0, [r4, #0x18]
08000710:  f007        lsls     r0, r6, #0x1f
08000712:  01d0        beq      #0x8000718
08000714:  26f01006    bic      r6, r6, #0x10
08000718:  6c2d        cmp      r5, #0x6c
0800071a:  0bd0        beq      #0x8000734
0800071c:  682d        cmp      r5, #0x68
0800071e:  09d0        beq      #0x8000734
08000720:  4c2d        cmp      r5, #0x4c
08000722:  39d0        beq      #0x8000798
08000724:  6a2d        cmp      r5, #0x6a
08000726:  35d0        beq      #0x8000794
08000728:  742d        cmp      r5, #0x74
0800072a:  35d0        beq      #0x8000798
0800072c:  7a2d        cmp      r5, #0x7a
0800072e:  33d0        beq      #0x8000798
08000730:  16e0        b        #0x8000760
08000732:  38e0        b        #0x80007a6
08000734:  e168        ldr      r1, [r4, #0xc]
08000736:  2f46        mov      r7, r5
08000738:  2046        mov      r0, r4
0800073a:  8847        blx      r1
0800073c:  b842        cmp      r0, r7
0800073e:  0546        mov      r5, r0
08000740:  09d1        bne      #0x8000756
08000742:  6c2f        cmp      r7, #0x6c
08000744:  26d0        beq      #0x8000794
08000746:  4ff48060    mov.w    r0, #0x400
0800074a:  e168        ldr      r1, [r4, #0xc]
0800074c:  0643        orrs     r6, r0
0800074e:  2046        mov      r0, r4
08000750:  8847        blx      r1
08000752:  0546        mov      r5, r0
08000754:  04e0        b        #0x8000760
08000756:  6c2f        cmp      r7, #0x6c
08000758:  1ad0        beq      #0x8000790
0800075a:  4ff48070    mov.w    r0, #0x100
0800075e:  0643        orrs     r6, r0
08000760:  0db3        cbz      r5, #0x80007a6
08000762:  a5f14100    sub.w    r0, r5, #0x41
08000766:  1928        cmp      r0, #0x19
08000768:  02d8        bhi      #0x8000770
0800076a:  2035        adds     r5, #0x20
0800076c:  46f40066    orr      r6, r6, #0x800
08000770:  4a46        mov      r2, sb
08000772:  2946        mov      r1, r5
08000774:  2046        mov      r0, r4
08000776:  2660        str      r6, [r4]
08000778:  4e46        mov      r6, sb
0800077a:  fff733fd    bl       #0x80001e4
0800077e:  80b1        cbz      r0, #0x80007a2
08000780:  0128        cmp      r0, #1
08000782:  0bd0        beq      #0x800079c
08000784:  f61d        adds     r6, r6, #7
08000786:  26f00700    bic      r0, r6, #7
0800078a:  00f10809    add.w    sb, r0, #8
0800078e:  56e7        b        #0x800063e
08000790:  4020        movs     r0, #0x40
08000792:  e4e7        b        #0x800075e
08000794:  8020        movs     r0, #0x80
08000796:  d8e7        b        #0x800074a
08000798:  0020        movs     r0, #0
0800079a:  d6e7        b        #0x800074a
0800079c:  06f10409    add.w    sb, r6, #4
080007a0:  4de7        b        #0x800063e
080007a2:  2846        mov      r0, r5
080007a4:  52e7        b        #0x800064c
080007a6:  206a        ldr      r0, [r4, #0x20]
080007a8:  bde8f09f    pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
080007ac:  00009c04    .word  0x00009c04  
080007b0:  b500b40f    .word  0xb500b40f  
080007b4:  a910b08d    .word  0xa910b08d  
080007b8:  91009009    .word  0x91009009  
080007bc:  f04f900b    .word  0xf04f900b  
080007c0:  900a30ff    .word  0x900a30ff  
080007c4:  900c2000    .word  0x900c2000  
080007c8:  44784806    .word  0x44784806  float 993.125
080007cc:  48069006    .word  0x48069006  float 137792
080007d0:  466a4478    .word  0x466a4478  float 14993.1
080007d4:  990f9007    .word  0x990f9007  
080007d8:  f001a809    .word  0xf001a809  
080007dc:  b00df8f5    .word  0xb00df8f5  
080007e0:  fb14f85d    .word  0xfb14f85d  
080007e4:  0000121b    .word  0x0000121b  
080007e8:  00001233    .word  0x00001233  
080007ec:  5fffe92d    .word  0x5fffe92d  
080007f0:  f04f461d    .word  0xf04f461d  
080007f4:  46913bff    .word  0x46913bff  float 18590
080007f8:  0800f04f    .word  0x0800f04f  
080007fc:  e9d5465f    .word  0xe9d5465f  
08000800:  69a94601    .word  0x69a94601  
08000804:  1c7f9801    .word  0x1c7f9801  
08000808:  6a294788    .word  0x6a294788  
0800080c:  47884682    .word  0x47884682  float 69773
08000810:  d1f62800    .word  0xd1f62800  
08000814:  3ffff1ba    .word  0x3ffff1ba  float 1.99956
08000818:  2e00d00c    .word  0x2e00d00c  
0800081c:  64c0f424    .word  0x64c0f424  
08000820:  0660dd19    .word  0x0660dd19  
08000824:  f1bad514    .word  0xf1bad514  
08000828:  d0090f2b    .word  0xd0090f2b  
0800082c:  0f2df1ba    .word  0x0f2df1ba  
08000830:  e003d10e    .word  0xe003d10e  
08000834:  b0044658    .word  0xb0044658  
08000838:  9ff0e8bd    .word  0x9ff0e8bd  
0800083c:  6480f444    .word  0x6480f444  
08000840:  980169a9    .word  0x980169a9  
08000844:  47881c7f    .word  0x47881c7f  float 69689
08000848:  46821e76    .word  0x46821e76  float 16655.2
0800084c:  dd022e00    .word  0xdd022e00  
08000850:  0f30f1ba    .word  0x0f30f1ba  
08000854:  f1b9d003    .word  0xf1b9d003  
08000858:  d0260f00    .word  0xd0260f00  
0800085c:  69a9e032    .word  0x69a9e032  
08000860:  98011e76    .word  0x98011e76  
08000864:  f4441c7f    .word  0xf4441c7f  
08000868:  47887400    .word  0x47887400  float 69864
0800086c:  46822e00    .word  0x46822e00  float 16663
08000870:  f1badd05    .word  0xf1badd05  
08000874:  d0060f78    .word  0xd0060f78  
08000878:  0f58f1ba    .word  0x0f58f1ba  
0800087c:  f1b9d003    .word  0xf1b9d003  
08000880:  d0100f00    .word  0xd0100f00  
08000884:  f1b9e01e    .word  0xf1b9e01e  
08000888:  d0020f00    .word  0xd0020f00  
0800088c:  0f10f1b9    .word  0x0f10f1b9  
08000890:  69a9d118    .word  0x69a9d118  
08000894:  98011e76    .word  0x98011e76  
08000898:  f4241c7f    .word  0xf4241c7f  
0800089c:  47887400    .word  0x47887400  float 69864
080008a0:  20104682    .word  0x20104682  
080008a4:  2008e002    .word  0x2008e002  
080008a8:  200ae000    .word  0x200ae000  
080008ac:  e0094681    .word  0xe0094681  
080008b0:  fb0869a9    .word  0xfb0869a9  
080008b4:  1e760809    .word  0x1e760809  
080008b8:  1c7f9801    .word  0x1c7f9801  
080008bc:  7400f444    .word  0x7400f444  
080008c0:  46824788    .word  0x46824788  float 16675.8
080008c4:  dd052e00    .word  0xdd052e00  
080008c8:  46504649    .word  0x46504649  float 13329.6
080008cc:  fdebf000    .word  0xfdebf000  
080008d0:  daed2800    .word  0xdaed2800  
080008d4:  980169e9    .word  0x980169e9  
080008d8:  05a04788    .word  0x05a04788  
080008dc:  f06fd402    .word  0xf06fd402  
080008e0:  e7a80001    .word  0xe7a80001  
080008e4:  d12507e0    .word  0xd12507e0  
080008e8:  d5130660    .word  0xd5130660  
080008ec:  d5020560    .word  0xd5020560  
080008f0:  0000f1c8    .word  0x0000f1c8  
080008f4:  4640e000    .word  0x4640e000  float 12344
080008f8:  1d0a6829    .word  0x1d0a6829  
080008fc:  6809602a    .word  0x6809602a  
08000900:  d5010522    .word  0xd5010522  
08000904:  e0157008    .word  0xe0157008  
08000908:  d5010722    .word  0xd5010722  
0800090c:  e0118008    .word  0xe0118008  
08000910:  e00f6008    .word  0xe00f6008  
08000914:  1d016828    .word  0x1d016828  
08000918:  68006029    .word  0x68006029  
0800091c:  d5020521    .word  0xd5020521  
08000920:  8000f880    .word  0x8000f880  
08000924:  0721e006    .word  0x0721e006  
08000928:  f8a0d502    .word  0xf8a0d502  
0800092c:  e0018000    .word  0xe0018000  
08000930:  8000f8c0    .word  0x8000f8c0  
08000934:  e77e4638    .word  0xe77e4638  
08000938:  5fffe92d    .word  0x5fffe92d  
0800093c:  0800f04f    .word  0x0800f04f  
08000940:  46144699    .word  0x46144699  float 9489.65
08000944:  69914646    .word  0x69914646  
08000948:  a701e9d2    .word  0xa701e9d2  
0800094c:  b038f8dd    .word  0xb038f8dd  
08000950:  47889801    .word  0x47889801  float 69936
08000954:  ea594605    .word  0xea594605  
08000958:  d005000b    .word  0xd005000b  
0800095c:  69a1e009    .word  0x69a1e009  
08000960:  1c769801    .word  0x1c769801  
08000964:  46054788    .word  0x46054788  float 8529.88
08000968:  46286a21    .word  0x46286a21  float 10778.5
0800096c:  28004788    .word  0x28004788  
08000970:  1c68d1f5    .word  0x1c68d1f5  
08000974:  ea5fd003    .word  0xea5fd003  
08000978:  d00570ca    .word  0xd00570ca  
0800097c:  f04fe015    .word  0xf04fe015  
08000980:  b00430ff    .word  0xb00430ff  
08000984:  9ff0e8bd    .word  0x9ff0e8bd  
08000988:  1d016820    .word  0x1d016820  
0800098c:  f8d06021    .word  0xf8d06021  
08000990:  e00a8000    .word  0xe00a8000  
08000994:  70caea5f    .word  0x70caea5f  
08000998:  f808d101    .word  0xf808d101  
0800099c:  69a15b01    .word  0x69a15b01  
080009a0:  98011c76    .word  0x98011c76  
080009a4:  47881e7f    .word  0x47881e7f  float 69693
080009a8:  2f004605    .word  0x2f004605  
080009ac:  1c68dd1a    .word  0x1c68dd1a  
080009b0:  f1b9d018    .word  0xf1b9d018  
080009b4:  d00d0f00    .word  0xd00d0f00  
080009b8:  eb0517e8    .word  0xeb0517e8  
080009bc:  114260d0    .word  0x114260d0  
080009c0:  001ff020    .word  0x001ff020  
080009c4:  1022f859    .word  0x1022f859  
080009c8:  20011a2a    .word  0x20011a2a  
080009cc:  42014090    .word  0x42014090  bit-band TIM4+0x204 bit 4
080009d0:  e007d1e0    .word  0xe007d1e0  
080009d4:  0f00f1bb    .word  0x0f00f1bb  
080009d8:  4628d1dc    .word  0x4628d1dc  float 10804.5
080009dc:  47886a21    .word  0x47886a21  float 69844.3
080009e0:  d0d72800    .word  0xd0d72800  
080009e4:  980169e1    .word  0x980169e1  
080009e8:  f1bb4788    .word  0xf1bb4788  
080009ec:  d1070f00    .word  0xd1070f00  
080009f0:  dd052e00    .word  0xdd052e00  
080009f4:  70caea5f    .word  0x70caea5f  
080009f8:  2100d102    .word  0x2100d102  
080009fc:  1000f888    .word  0x1000f888  
08000a00:  42b868a0    .word  0x42b868a0  float 92.2043
08000a04:  f1bbdd03    .word  0xf1bbdd03  
08000a08:  d0030f00    .word  0xd0030f00  
08000a0c:  f06fb117    .word  0xf06fb117  
08000a10:  e7b60001    .word  0xe7b60001  
08000a14:  e7b44630    .word  0xe7b44630  

; ======== sub_08000a18  called from 8007fc6
08000a18:  40ea0103    orr.w    r3, r0, r1
08000a1c:  10b5        push     {r4, lr}
08000a1e:  9b07        lsls     r3, r3, #0x1e
08000a20:  0fd1        bne      #0x8000a42
08000a22:  042a        cmp      r2, #4
08000a24:  0dd3        blo      #0x8000a42
08000a26:  10c8        ldm      r0!, {r4}
08000a28:  08c9        ldm      r1!, {r3}
08000a2a:  121f        subs     r2, r2, #4
08000a2c:  9c42        cmp      r4, r3
08000a2e:  f8d0        beq      #0x8000a22
08000a30:  20ba        rev      r0, r4
08000a32:  19ba        rev      r1, r3
08000a34:  8842        cmp      r0, r1
08000a36:  01d9        bls      #0x8000a3c
08000a38:  0120        movs     r0, #1
08000a3a:  10bd        pop      {r4, pc}
08000a3c:  4ff0ff30    mov.w    r0, #-1
08000a40:  10bd        pop      {r4, pc}
08000a42:  1ab1        cbz      r2, #0x8000a4c
08000a44:  d307        lsls     r3, r2, #0x1f
08000a46:  03d0        beq      #0x8000a50
08000a48:  521c        adds     r2, r2, #1
08000a4a:  07e0        b        #0x8000a5c
08000a4c:  0020        movs     r0, #0
08000a4e:  10bd        pop      {r4, pc}
08000a50:  10f8013b    ldrb     r3, [r0], #1
08000a54:  11f8014b    ldrb     r4, [r1], #1
08000a58:  1b1b        subs     r3, r3, r4
08000a5a:  07d1        bne      #0x8000a6c
08000a5c:  10f8013b    ldrb     r3, [r0], #1
08000a60:  11f8014b    ldrb     r4, [r1], #1
08000a64:  1b1b        subs     r3, r3, r4
08000a66:  01d1        bne      #0x8000a6c
08000a68:  921e        subs     r2, r2, #2
08000a6a:  f1d1        bne      #0x8000a50
08000a6c:  1846        mov      r0, r3
08000a6e:  10bd        pop      {r4, pc}
08000a70:  41f0e92d    .word  0x41f0e92d  float 30.1139
08000a74:  46904605    .word  0x46904605  float 18467
08000a78:  2000460e    .word  0x2000460e  SRAM
08000a7c:  e0004604    .word  0xe0004604  
08000a80:  45441c64    .word  0x45441c64  float 3137.77
08000a84:  5d28d20b    .word  0x5d28d20b  
08000a88:  f8d0f000    .word  0xf8d0f000  
08000a8c:  5d304607    .word  0x5d304607  
08000a90:  f8ccf000    .word  0xf8ccf000  
08000a94:  d1021a38    .word  0xd1021a38  
08000a98:  29005d29    .word  0x29005d29  
08000a9c:  e8bdd1f0    .word  0xe8bdd1f0  
08000aa0:  e92d81f0    .word  0xe92d81f0  
08000aa4:  460e41f0    .word  0x460e41f0  float 9104.48
08000aa8:  24004605    .word  0x24004605  
08000aac:  1c64e000    .word  0x1c64e000  
08000ab0:  f0005d28    .word  0xf0005d28  
08000ab4:  4607f8bb    .word  0x4607f8bb  float 8702.18
08000ab8:  f0005d30    .word  0xf0005d30  
08000abc:  1a38f8b7    .word  0x1a38f8b7  
08000ac0:  5d29d102    .word  0x5d29d102  
08000ac4:  d1f22900    .word  0xd1f22900  
08000ac8:  81f0e8bd    .word  0x81f0e8bd  
08000acc:  1c43b510    .word  0x1c43b510  
08000ad0:  f810e002    .word  0xf810e002  
08000ad4:  b1711b01    .word  0xb1711b01  
08000ad8:  d1fa0781    .word  0xd1fa0781  
08000adc:  3201f04f    .word  0x3201f04f  
08000ae0:  1a8cc802    .word  0x1a8cc802  
08000ae4:  ea14438c    .word  0xea14438c  
08000ae8:  d0f911c2    .word  0xd0f911c2  
08000aec:  060a1ac0    .word  0x060a1ac0  
08000af0:  1ec0d003    .word  0x1ec0d003  
08000af4:  1ac0bd10    .word  0x1ac0bd10  
08000af8:  040abd10    .word  0x040abd10  
08000afc:  1e80d001    .word  0x1e80d001  
08000b00:  0209bd10    .word  0x0209bd10  
08000b04:  1e40d0fc    .word  0x1e40d0fc  
08000b08:  bd10        .short 0xbd10

; ======== sub_08000b0a  called from 8006e18
08000b0a:  10b5        push     {r4, lr}
08000b0c:  203a        subs     r2, #0x20
08000b0e:  c0f00b80    blo.w    #0x8000b28
08000b12:  b1e81850    ldm.w    r1!, {r3, r4, ip, lr}
08000b16:  203a        subs     r2, #0x20
08000b18:  a0e81850    stm.w    r0!, {r3, r4, ip, lr}
08000b1c:  b1e81850    ldm.w    r1!, {r3, r4, ip, lr}
08000b20:  a0e81850    stm.w    r0!, {r3, r4, ip, lr}
08000b24:  bff4f5af    bhs.w    #0x8000b12
08000b28:  5fea027c    lsls.w   ip, r2, #0x1c
08000b2c:  24bf        itt      hs
08000b2e:  b1e81850    ldm.w    r1!, {r3, r4, ip, lr}
08000b32:  a0e81850    stm.w    r0!, {r3, r4, ip, lr}
08000b36:  44bf        itt      mi
08000b38:  18c9        ldm      r1!, {r3, r4}
08000b3a:  18c0        stm      r0!, {r3, r4}
08000b3c:  bde81040    pop.w    {r4, lr}
08000b40:  5fea827c    lsls.w   ip, r2, #0x1e
08000b44:  24bf        itt      hs
08000b46:  51f8043b    ldr      r3, [r1], #4
08000b4a:  40f8043b    str      r3, [r0], #4
08000b4e:  08bf        it       eq
08000b50:  7047        bx       lr
08000b52:  d207        lsls     r2, r2, #0x1f
08000b54:  28bf        it       hs
08000b56:  31f8023b    ldrh     r3, [r1], #2
08000b5a:  48bf        it       mi
08000b5c:  11f8012b    ldrb     r2, [r1], #1
08000b60:  28bf        it       hs
08000b62:  20f8023b    strh     r3, [r0], #2
08000b66:  48bf        it       mi
08000b68:  00f8012b    strb     r2, [r0], #1
08000b6c:  7047        bx       lr

; ======== sub_08000b6e  called from 8006bf0
08000b6e:  4ff00002    mov.w    r2, #0
08000b72:  0429        cmp      r1, #4
08000b74:  c0f01280    blo.w    #0x8000b9c
08000b78:  10f0030c    ands     ip, r0, #3
08000b7c:  00f07687    beq.w    #0x8001a6c
08000b80:  ccf1040c    rsb.w    ip, ip, #4
08000b84:  bcf1020f    cmp.w    ip, #2
08000b88:  18bf        it       ne
08000b8a:  00f8012b    strb     r2, [r0], #1
08000b8e:  a8bf        it       ge
08000b90:  20f8022b    strh     r2, [r0], #2
08000b94:  a1eb0c01    sub.w    r1, r1, ip
08000b98:  00f068bf    b.w      #0x8001a6c
08000b9c:  5feac17c    lsls.w   ip, r1, #0x1f
08000ba0:  24bf        itt      hs
08000ba2:  00f8012b    strb     r2, [r0], #1
08000ba6:  00f8012b    strb     r2, [r0], #1
08000baa:  48bf        it       mi
08000bac:  00f8012b    strb     r2, [r0], #1
08000bb0:  7047        bx       lr
08000bb2:  4770        .short 0x4770
08000bb4:  47704770    .word  0x47704770  float 61511.4
08000bb8:  4606b570    .word  0x4606b570  float 8621.36
08000bbc:  ff84f000    .word  0xff84f000  
08000bc0:  f1066805    .word  0xf1066805  
08000bc4:  f020000b    .word  0xf020000b  
08000bc8:  42b40407    .word  0x42b40407  float 90.0079
08000bcc:  2000bf9c    .word  0x2000bf9c  
08000bd0:  462bbd70    .word  0x462bbd70  float 10991.4
08000bd4:  b1ba686a    .word  0xb1ba686a  
08000bd8:  42a06810    .word  0x42a06810  float 80.2032
08000bdc:  f104d310    .word  0xf104d310  
08000be0:  42880108    .word  0x42880108  float 68.002
08000be4:  6850bf3c    .word  0x6850bf3c  
08000be8:  d3076058    .word  0xd3076058  
08000bec:  19106851    .word  0x19106851  
08000bf0:  68116041    .word  0x68116041  
08000bf4:  60011b09    .word  0x60011b09  
08000bf8:  60146058    .word  0x60146058  
08000bfc:  bd701d10    .word  0xbd701d10  
08000c00:  68524613    .word  0x68524613  
08000c04:  d1e72a00    .word  0xd1e72a00  
08000c08:  46284621    .word  0x46284621  float 10769.5
08000c0c:  ff6cf000    .word  0xff6cf000  
08000c10:  d1de2800    .word  0xd1de2800  
08000c14:  b510bd70    .word  0xb510bd70  
08000c18:  ff5ef000    .word  0xff5ef000  
08000c1c:  bd106800    .word  0xbd106800  

; ======== sub_08000c20  called from 8009050,8005502,800552e,8008fe0,8007a54,8007a6a
08000c20:  10b5        push     {r4, lr}
08000c22:  0446        mov      r4, r0
08000c24:  00f058ff    bl       #0x8001ad8
08000c28:  0460        str      r4, [r0]
08000c2a:  10bd        pop      {r4, pc}
08000c2c:  4604b510    .word  0x4604b510  float 8493.27
08000c30:  ff42f000    .word  0xff42f000  
08000c34:  5d006800    .word  0x5d006800  
08000c38:  d50206c0    .word  0xd50206c0  
08000c3c:  0020f104    .word  0x0020f104  
08000c40:  4620bd10    .word  0x4620bd10  float 10287.3
08000c44:  e92dbd10    .word  0xe92dbd10  
08000c48:  460d47f0    .word  0x460d47f0  float 9041.98
08000c4c:  46924699    .word  0x46924699  float 18723.3
08000c50:  f1004604    .word  0xf1004604  
08000c54:  68010824    .word  0x68010824  
08000c58:  d5040688    .word  0xd5040688  
08000c5c:  f02169e0    .word  0xf02169e0  
08000c60:  60210110    .word  0x60210110  
08000c64:  2001e000    .word  0x2001e000  
08000c68:  dd0142a8    .word  0xdd0142a8  
08000c6c:  e0001b47    .word  0xe0001b47  
08000c70:  69a12700    .word  0x69a12700  
08000c74:  eb02197a    .word  0xeb02197a  
08000c78:  1a080009    .word  0x1a080009  
08000c7c:  782061a0    .word  0x782061a0  
08000c80:  d40206c0    .word  0xd40206c0  
08000c84:  f7ff4620    .word  0xf7ff4620  
08000c88:  2600fb59    .word  0x2600fb59  
08000c8c:  e9d4e008    .word  0xe9d4e008  
08000c90:  f81a2101    .word  0xf81a2101  
08000c94:  47900006    .word  0x47900006  float 73728
08000c98:  1c406a20    .word  0x1c406a20  
08000c9c:  62201c76    .word  0x62201c76  
08000ca0:  dbf4454e    .word  0xdbf4454e  
08000ca4:  06c07820    .word  0x06c07820  
08000ca8:  4620d50a    .word  0x4620d50a  float 10293.3
08000cac:  fb46f7ff    .word  0xfb46f7ff  
08000cb0:  e9d4e006    .word  0xe9d4e006  
08000cb4:  20302101    .word  0x20302101  
08000cb8:  6a204790    .word  0x6a204790  
08000cbc:  62201c40    .word  0x62201c40  
08000cc0:  f1a71e38    .word  0xf1a71e38  
08000cc4:  dcf40701    .word  0xdcf40701  
08000cc8:  e9d4e007    .word  0xe9d4e007  
08000ccc:  f8182101    .word  0xf8182101  
08000cd0:  47900005    .word  0x47900005  float 73728
08000cd4:  1c406a20    .word  0x1c406a20  
08000cd8:  1e286220    .word  0x1e286220  
08000cdc:  0501f1a5    .word  0x0501f1a5  
08000ce0:  4620dcf3    .word  0x4620dcf3  float 10295.2
08000ce4:  fb40f7ff    .word  0xfb40f7ff  
08000ce8:  06007820    .word  0x06007820  
08000cec:  2002d502    .word  0x2002d502  
08000cf0:  87f0e8bd    .word  0x87f0e8bd  
08000cf4:  e7fb2001    .word  0xe7fb2001  
08000cf8:  e92d4770    .word  0xe92d4770  
08000cfc:  460c4fff    .word  0x460c4fff  float 8980
08000d00:  f04f461e    .word  0xf04f461e  
08000d04:  b08b37ff    .word  0xb08b37ff  
08000d08:  0100e9d2    .word  0x0100e9d2  
08000d0c:  8060f8dd    .word  0x8060f8dd  
08000d10:  468a900a    .word  0x468a900a  float 17736
08000d14:  550af3c1    .word  0x550af3c1  
08000d18:  463db905    .word  0x463db905  float 12142.3
08000d1c:  46082100    .word  0x46082100  float 8712.25
08000d20:  0000f04f    .word  0x0000f04f  
08000d24:  0f00f1ba    .word  0x0f00f1ba  
08000d28:  0040f400    .word  0x0040f400  
08000d2c:  eb00da05    .word  0xeb00da05  
08000d30:  f44f0080    .word  0xf44f0080  
08000d34:  ea010140    .word  0xea010140  
08000d38:  ea4f0050    .word  0xea4f0050  
08000d3c:  f1b95990    .word  0xf1b95990  
08000d40:  dd000f01    .word  0xdd000f01  
08000d44:  980a46b9    .word  0x980a46b9  
08000d48:  004aea50    .word  0x004aea50  
08000d4c:  f644d00e    .word  0xf644d00e  
08000d50:  f2a55010    .word  0xf2a55010  
08000d54:  434535ff    .word  0x434535ff  float 197.211
08000d58:  f1b8142f    .word  0xf1b8142f  
08000d5c:  d01e0f00    .word  0xd01e0f00  
08000d60:  1e294275    .word  0x1e294275  
08000d64:  f1c9dd1e    .word  0xf1c9dd1e  
08000d68:  e01c0200    .word  0xe01c0200  
08000d6c:  0f01f1b8    .word  0x0f01f1b8  
08000d70:  0000f04f    .word  0x0000f04f  
08000d74:  2130d001    .word  0x2130d001  
08000d78:  43f2e003    .word  0x43f2e003  float 485.75
08000d7c:  5421e005    .word  0x5421e005  
08000d80:  42b01c40    .word  0x42b01c40  float 88.0552
08000d84:  4630dbfb    .word  0x4630dbfb  float 11319
08000d88:  21002200    .word  0x21002200  
08000d8c:  990b5421    .word  0x990b5421  
08000d90:  8008f8c1    .word  0x8008f8c1  
08000d94:  2000e9c1    .word  0x2000e9c1  
08000d98:  e8bdb00f    .word  0xe8bdb00f  
08000d9c:  1bbd8ff0    .word  0x1bbd8ff0  
08000da0:  e7de1c6d    .word  0xe7de1c6d  
08000da4:  da00464a    .word  0xda00464a  
08000da8:  a8064269    .word  0xa8064269  
08000dac:  f956f001    .word  0xf956f001  
08000db0:  e893ab06    .word  0xe893ab06  
08000db4:  ab030007    .word  0xab030007  
08000db8:  0007e883    .word  0x0007e883  
08000dbc:  990a4650    .word  0x990a4650  
08000dc0:  fce4f001    .word  0xfce4f001  
08000dc4:  0007e88d    .word  0x0007e88d  
08000dc8:  5000f5a0    .word  0x5000f5a0  
08000dcc:  9000381f    .word  0x9000381f  
08000dd0:  2d009803    .word  0x2d009803  
08000dd4:  f242dd0a    .word  0xf242dd0a  
08000dd8:  464a011f    .word  0x464a011f  float 12928.3
08000ddc:  23004408    .word  0x23004408  
08000de0:  9003a903    .word  0x9003a903  
08000de4:  f0014668    .word  0xf0014668  
08000de8:  e009ff8f    .word  0xe009ff8f  
08000dec:  5000f5a0    .word  0x5000f5a0  
08000df0:  381f464a    .word  0x381f464a  
08000df4:  a9032300    .word  0xa9032300  
08000df8:  46689003    .word  0x46689003  float 14884
08000dfc:  ffaef001    .word  0xffaef001  
08000e00:  0007e88d    .word  0x0007e88d  
08000e04:  0c000400    .word  0x0c000400  
08000e08:  f04fd003    .word  0xf04fd003  
08000e0c:  084130ff    .word  0x084130ff  
08000e10:  4610e000    .word  0x4610e000  float 9272
08000e14:  0f00f1b8    .word  0x0f00f1b8  
08000e18:  2200d003    .word  0x2200d003  
08000e1c:  46159200    .word  0x46159200  float 9572.5
08000e20:  1e75e01e    .word  0x1e75e01e  
08000e24:  f000d405    .word  0xf000d405  
08000e28:  3230fed0    .word  0x3230fed0  
08000e2c:  1e6d5562    .word  0x1e6d5562  
08000e30:  46b3d5f9    .word  0x46b3d5f9  float 23019
08000e34:  43082201    .word  0x43082201  float 136.133
08000e38:  2200d002    .word  0x2200d002  
08000e3c:  e0041c7f    .word  0xe0041c7f  
08000e40:  28307820    .word  0x28307820  
08000e44:  2200d101    .word  0x2200d101  
08000e48:  2a001e7f    .word  0x2a001e7f  
08000e4c:  d0849709    .word  0xd0849709  
08000e50:  2d11e01d    .word  0x2d11e01d  
08000e54:  f000da07    .word  0xf000da07  
08000e58:  3230feb8    .word  0x3230feb8  
08000e5c:  1c6d5562    .word  0x1c6d5562  
08000e60:  0201ea50    .word  0x0201ea50  
08000e64:  4308d1f5    .word  0x4308d1f5  float 136.82
08000e68:  9800d002    .word  0x9800d002  
08000e6c:  e00eb1c8    .word  0xe00eb1c8  
08000e70:  1e682100    .word  0x1e682100  
08000e74:  5c23e005    .word  0x5c23e005  
08000e78:  54635c62    .word  0x54635c62  
08000e7c:  1e405422    .word  0x1e405422  
08000e80:  42811c49    .word  0x42811c49  float 64.5552
08000e84:  46abdbf7    .word  0x46abdbf7  float 21998
08000e88:  1e401ba8    .word  0x1e401ba8  
08000e8c:  20009009    .word  0x20009009  
08000e90:  000bf804    .word  0x000bf804  
08000e94:  9a09980b    .word  0x9a09980b  
08000e98:  8008f8c0    .word  0x8008f8c0  
08000e9c:  2b00e9c0    .word  0x2b00e9c0  
08000ea0:  2611e77a    .word  0x2611e77a  
08000ea4:  0800f04f    .word  0x0800f04f  
08000ea8:  e92de757    .word  0xe92de757  
08000eac:  46884ff0    .word  0x46884ff0  float 17448
08000eb0:  1dd24604    .word  0x1dd24604  
08000eb4:  0107f022    .word  0x0107f022  
08000eb8:  e9d1b091    .word  0xe9d1b091  
08000ebc:  e9cd0100    .word  0xe9cd0100  
08000ec0:  f004010a    .word  0xf004010a  
08000ec4:  4602f9f9    .word  0x4602f9f9  float 8382.49
08000ec8:  0fc0980b    .word  0x0fc0980b  
08000ecc:  202dd001    .word  0x202dd001  
08000ed0:  6820e007    .word  0x6820e007  
08000ed4:  d5010781    .word  0xd5010781  
08000ed8:  e002202b    .word  0xe002202b  
08000edc:  ea012120    .word  0xea012120  
08000ee0:  2a0300c0    .word  0x2a0300c0  
08000ee4:  d0019009    .word  0xd0019009  
08000ee8:  db052a07    .word  0xdb052a07  
08000eec:  46414603    .word  0x46414603  float 12369.5
08000ef0:  f0004620    .word  0xf0004620  
08000ef4:  e10bfeb9    .word  0xe10bfeb9  
08000ef8:  06807820    .word  0x06807820  
08000efc:  69e0d501    .word  0x69e0d501  
08000f00:  2006e000    .word  0x2006e000  
08000f04:  0f65f1b8    .word  0x0f65f1b8  
08000f08:  d0064681    .word  0xd0064681  
08000f0c:  0f66f1b8    .word  0x0f66f1b8  
08000f10:  f1b8d018    .word  0xf1b8d018  
08000f14:  d1700f67    .word  0xd1700f67  
08000f18:  2000e031    .word  0x2000e031  
08000f1c:  0f11f1b9    .word  0x0f11f1b9  
08000f20:  db019000    .word  0xdb019000  
08000f24:  e0012311    .word  0xe0012311  
08000f28:  0301f109    .word  0x0301f109  
08000f2c:  a901aa0a    .word  0xa901aa0a  
08000f30:  f7ffa80c    .word  0xf7ffa80c  
08000f34:  e9ddfee2    .word  0xe9ddfee2  
08000f38:  2600700c    .word  0x2600700c  
08000f3c:  0501f109    .word  0x0501f109  
08000f40:  e0474683    .word  0xe0474683  
08000f44:  464b2001    .word  0x464b2001  float 13000
08000f48:  f04f9000    .word  0xf04f9000  
08000f4c:  aa0a4700    .word  0xaa0a4700  
08000f50:  a80ca901    .word  0xa80ca901  
08000f54:  fed1f7ff    .word  0xfed1f7ff  
08000f58:  b00de9dd    .word  0xb00de9dd  
08000f5c:  465d990c    .word  0x465d990c  float 14182.3
08000f60:  b9102600    .word  0xb9102600  
08000f64:  0001f109    .word  0x0001f109  
08000f68:  ebb9180d    .word  0xebb9180d  
08000f6c:  d4030005    .word  0xd4030005  
08000f70:  36fff1c0    .word  0x36fff1c0  
08000f74:  0501f109    .word  0x0501f109  
08000f78:  0009eba5    .word  0x0009eba5  
08000f7c:  f1b9e02b    .word  0xf1b9e02b  
08000f80:  da010f01    .word  0xda010f01  
08000f84:  0901f04f    .word  0x0901f04f  
08000f88:  f1b92000    .word  0xf1b92000  
08000f8c:  90000f11    .word  0x90000f11  
08000f90:  dd014648    .word  0xdd014648  
08000f94:  e0002311    .word  0xe0002311  
08000f98:  aa0a4603    .word  0xaa0a4603  
08000f9c:  a80ca901    .word  0xa80ca901  
08000fa0:  feabf7ff    .word  0xfeabf7ff  
08000fa4:  700ce9dd    .word  0x700ce9dd  
08000fa8:  2600464d    .word  0x2600464d  
08000fac:  78204683    .word  0x78204683  
08000fb0:  d40a0700    .word  0xd40a0700  
08000fb4:  da0045ab    .word  0xda0045ab  
08000fb8:  a801465d    .word  0xa801465d  
08000fbc:  dd042d01    .word  0xdd042d01  
08000fc0:  f8111941    .word  0xf8111941  
08000fc4:  29301c01    .word  0x29301c01  
08000fc8:  454fd007    .word  0x454fd007  float 3325
08000fcc:  f117da02    .word  0xf117da02  
08000fd0:  da040f04    .word  0xda040f04  
08000fd4:  46822001    .word  0x46822001  float 16656
08000fd8:  1e6de00f    .word  0x1e6de00f  
08000fdc:  2f00e7ee    .word  0x2f00e7ee  
08000fe0:  1beddc02    .word  0x1beddc02  
08000fe4:  e003443e    .word  0xe003443e  
08000fe8:  42a81c78    .word  0x42a81c78  float 84.0556
08000fec:  1c7ddd00    .word  0x1c7ddd00  
08000ff0:  f1001bb8    .word  0xf1001bb8  
08000ff4:  f04f0a01    .word  0xf04f0a01  
08000ff8:  78204700    .word  0x78204700  
08000ffc:  d4030700    .word  0xd4030700  
08001000:  db0145aa    .word  0xdb0145aa  
08001004:  3afff04f    .word  0x3afff04f  
08001008:  f1b72100    .word  0xf1b72100  
0800100c:  f10d4f00    .word  0xf10d4f00  
08001010:  f88d0843    .word  0xf88d0843  
08001014:  d0241043    .word  0xd0241043  
08001018:  232b2002    .word  0x232b2002  
0800101c:  da012f00    .word  0xda012f00  
08001020:  232d427f    .word  0x232d427f  
08001024:  1e02210a    .word  0x1e02210a  
08001028:  0001f1a0    .word  0x0001f1a0  
0800102c:  b15fdc00    .word  0xb15fdc00  
08001030:  fcf1fb97    .word  0xfcf1fb97  
08001034:  f2f1fb97    .word  0xf2f1fb97  
08001038:  7c1cfb01    .word  0x7c1cfb01  
0800103c:  f10c4617    .word  0xf10c4617  
08001040:  f8080c30    .word  0xf8080c30  
08001044:  e7eecd01    .word  0xe7eecd01  
08001048:  0001f1a8    .word  0x0001f1a8  
0800104c:  88217003    .word  0x88217003  
08001050:  d5010509    .word  0xd5010509  
08001054:  e0002145    .word  0xe0002145  
08001058:  f1a02165    .word  0xf1a02165  
0800105c:  f8000801    .word  0xf8000801  
08001060:  98091c01    .word  0x98091c01  
08001064:  eba1a90f    .word  0xeba1a90f  
08001068:  1dff0708    .word  0x1dff0708  
0800106c:  2001b100    .word  0x2001b100  
08001070:  eb011941    .word  0xeb011941  
08001074:  69a170ea    .word  0x69a170ea  
08001078:  1a084438    .word  0x1a084438  
0800107c:  61a01e40    .word  0x61a01e40  
08001080:  06c07820    .word  0x06c07820  
08001084:  4620d402    .word  0x4620d402  float 10293
08001088:  f958f7ff    .word  0xf958f7ff  
0800108c:  b1289809    .word  0xb1289809  
08001090:  2101e9d4    .word  0x2101e9d4  
08001094:  6a204790    .word  0x6a204790  
08001098:  62201c40    .word  0x62201c40  
0800109c:  06c07820    .word  0x06c07820  
080010a0:  4620d522    .word  0x4620d522  float 10293.3
080010a4:  f94af7ff    .word  0xf94af7ff  
080010a8:  2e00e01e    .word  0x2e00e01e  
080010ac:  45b3db04    .word  0x45b3db04  float 5755.38
080010b0:  a801dd02    .word  0xa801dd02  
080010b4:  e0005d80    .word  0xe0005d80  
080010b8:  e9d42030    .word  0xe9d42030  
080010bc:  47902101    .word  0x47902101  float 73794
080010c0:  1c406a20    .word  0x1c406a20  
080010c4:  1c766220    .word  0x1c766220  
080010c8:  0001f1aa    .word  0x0001f1aa  
080010cc:  0a00ea5f    .word  0x0a00ea5f  
080010d0:  f000d10a    .word  0xf000d10a  
080010d4:  68c0fcfd    .word  0x68c0fcfd  
080010d8:  5c406801    .word  0x5c406801  
080010dc:  2101e9d4    .word  0x2101e9d4  
080010e0:  6a204790    .word  0x6a204790  
080010e4:  62201c40    .word  0x62201c40  
080010e8:  f1a51e28    .word  0xf1a51e28  
080010ec:  dcdc0501    .word  0xdcdc0501  
080010f0:  e9d4e007    .word  0xe9d4e007  
080010f4:  f8182101    .word  0xf8182101  
080010f8:  47900b01    .word  0x47900b01  float 73750
080010fc:  1c406a20    .word  0x1c406a20  
08001100:  1e386220    .word  0x1e386220  
08001104:  0701f1a7    .word  0x0701f1a7  
08001108:  4620dcf3    .word  0x4620dcf3  float 10295.2
0800110c:  f92cf7ff    .word  0xf92cf7ff  
08001110:  b0112003    .word  0xb0112003  
08001114:  0000e641    .word  0x0000e641  
08001118:  4ff0e92d    .word  0x4ff0e92d  
0800111c:  460d4604    .word  0x460d4604  float 9041.5
08001120:  f0221dd2    .word  0xf0221dd2  
08001124:  b0890007    .word  0xb0890007  
08001128:  9700e9d0    .word  0x9700e9d0  
0800112c:  46394648    .word  0x46394648  float 11857.6
08001130:  f8c2f004    .word  0xf8c2f004  
08001134:  0ff84602    .word  0x0ff84602  
08001138:  232dd001    .word  0x232dd001  
0800113c:  6820e007    .word  0x6820e007  
08001140:  d5010781    .word  0xd5010781  
08001144:  e002232b    .word  0xe002232b  
08001148:  ea012120    .word  0xea012120  
0800114c:  f88d03c0    .word  0xf88d03c0  
08001150:  b10b3020    .word  0xb10b3020  
08001154:  e0002001    .word  0xe0002001  
08001158:  2a032000    .word  0x2a032000  
0800115c:  d0014682    .word  0xd0014682  
08001160:  db042a07    .word  0xdb042a07  
08001164:  46204629    .word  0x46204629  float 10257.5
08001168:  fd7ef000    .word  0xfd7ef000  
0800116c:  7820e13f    .word  0x7820e13f  
08001170:  d4010680    .word  0xd4010680  
08001174:  e000250d    .word  0xe000250d  
08001178:  f3c769e5    .word  0xf3c769e5  
0800117c:  2d0d560a    .word  0x2d0d560a  
08001180:  2100da49    .word  0x2100da49  
08001184:  5b17ea4f    .word  0x5b17ea4f  
08001188:  f04f4608    .word  0xf04f4608  
0800118c:  2f000000    .word  0x2f000000  
08001190:  0040f400    .word  0x0040f400  
08001194:  eb00da07    .word  0xeb00da07  
08001198:  f44f0080    .word  0xf44f0080  
0800119c:  eb000140    .word  0xeb000140  
080011a0:  ea0170d0    .word  0xea0170d0  
080011a4:  15810060    .word  0x15810060  
080011a8:  dd012901    .word  0xdd012901  
080011ac:  31fff04f    .word  0x31fff04f  
080011b0:  ea4f2200    .word  0xea4f2200  
080011b4:  f1bc0c85    .word  0xf1bc0c85  
080011b8:  d3060f18    .word  0xd3060f18  
080011bc:  f1ac4613    .word  0xf1ac4613  
080011c0:  f04f0018    .word  0xf04f0018  
080011c4:  40c25280    .word  0x40c25280  float 6.07257
080011c8:  f44fe003    .word  0xf44fe003  
080011cc:  fa231380    .word  0xfa231380  
080011d0:  f10cf30c    .word  0xf10cf30c  
080011d4:  f1bc0c0c    .word  0xf1bc0c0c  
080011d8:  d3040f20    .word  0xd3040f20  
080011dc:  0c20f1ac    .word  0x0c20f1ac  
080011e0:  f00cfa09    .word  0xf00cfa09  
080011e4:  fa07e001    .word  0xfa07e001  
080011e8:  2900f00c    .word  0x2900f00c  
080011ec:  4800f04f    .word  0x4800f04f  float 132033
080011f0:  b918dd01    .word  0xb918dd01  
080011f4:  d10ee00f    .word  0xd10ee00f  
080011f8:  d30c4540    .word  0xd30c4540  
080011fc:  0902eb19    .word  0x0902eb19  
08001200:  b921415f    .word  0xb921415f  
08001204:  d1024540    .word  0xd1024540  
08001208:  ea29439f    .word  0xea29439f  
0800120c:  ebbb0902    .word  0xebbb0902  
08001210:  d0005f17    .word  0xd0005f17  
08001214:  88201c76    .word  0x88201c76  
08001218:  d5020500    .word  0xd5020500  
0800121c:  4478487b    .word  0x4478487b  float 993.133
08001220:  487ae002    .word  0x487ae002  float 256896
08001224:  38194478    .word  0x38194478  
08001228:  2330aa08    .word  0x2330aa08  
0800122c:  300af802    .word  0x300af802  
08001230:  f10a7c03    .word  0xf10a7c03  
08001234:  2e000101    .word  0x2e000101  
08001238:  0a02f10a    .word  0x0a02f10a  
0800123c:  466a5453    .word  0x466a5453  float 14997.1
08001240:  f04fdc02    .word  0xf04fdc02  
08001244:  e0010130    .word  0xe0010130  
08001248:  0131f04f    .word  0x0131f04f  
0800124c:  0801f04f    .word  0x0801f04f  
08001250:  1000f88d    .word  0x1000f88d  
08001254:  f2a6d002    .word  0xf2a6d002  
08001258:  e00336ff    .word  0xe00336ff  
0800125c:  0147ea59    .word  0x0147ea59  
08001260:  4e6bd000    .word  0x4e6bd000  float 9.89069e+08
08001264:  dc022d00    .word  0xdc022d00  
08001268:  07097821    .word  0x07097821  
0800126c:  f04fd504    .word  0xf04fd504  
08001270:  212e0802    .word  0x212e0802  
08001274:  1001f88d    .word  0x1001f88d  
08001278:  210046c4    .word  0x210046c4  
0800127c:  f3c7e00b    .word  0xf3c7e00b  
08001280:  013f4303    .word  0x013f4303  
08001284:  1c495cc3    .word  0x1c495cc3  
08001288:  f8021e6d    .word  0xf8021e6d  
0800128c:  29053008    .word  0x29053008  
08001290:  0801f108    .word  0x0801f108  
08001294:  2d00da01    .word  0x2d00da01  
08001298:  2100dcf1    .word  0x2100dcf1  
0800129c:  eb00e00c    .word  0xeb00e00c  
080012a0:  1c497319    .word  0x1c497319  
080012a4:  1e6d781b    .word  0x1e6d781b  
080012a8:  f8022908    .word  0xf8022908  
080012ac:  ea4f3008    .word  0xea4f3008  
080012b0:  f1081909    .word  0xf1081909  
080012b4:  da010801    .word  0xda010801  
080012b8:  dcf02d00    .word  0xdcf02d00  
080012bc:  068b6821    .word  0x068b6821  
080012c0:  e016d502    .word  0xe016d502  
080012c4:  0801f1a8    .word  0x0801f1a8  
080012c8:  dd0545e0    .word  0xdd0545e0  
080012cc:  0308eb02    .word  0x0308eb02  
080012d0:  3c01f813    .word  0x3c01f813  
080012d4:  d0f52b30    .word  0xd0f52b30  
080012d8:  0f00f1b8    .word  0x0f00f1b8  
080012dc:  eb02dd09    .word  0xeb02dd09  
080012e0:  f8130308    .word  0xf8130308  
080012e4:  2b2e3c01    .word  0x2b2e3c01  
080012e8:  0709d103    .word  0x0709d103  
080012ec:  f1a8d401    .word  0xf1a8d401  
080012f0:  2d000801    .word  0x2d000801  
080012f4:  213edd05    .word  0x213edd05  
080012f8:  1008f802    .word  0x1008f802  
080012fc:  f1081e6d    .word  0xf1081e6d  
08001300:  7c400801    .word  0x7c400801  
08001304:  f8022e00    .word  0xf8022e00  
08001308:  f1080008    .word  0xf1080008  
0800130c:  da040801    .word  0xda040801  
08001310:  4276202d    .word  0x4276202d  float 61.5314
08001314:  0008f802    .word  0x0008f802  
08001318:  202be002    .word  0x202be002  
0800131c:  0008f802    .word  0x0008f802  
08001320:  f44f210a    .word  0xf44f210a  
08001324:  4286707a    .word  0x4286707a  float 67.2197
08001328:  0801f108    .word  0x0801f108  
0800132c:  fb96db0b    .word  0xfb96db0b  
08001330:  3330f3f0    .word  0x3330f3f0  
08001334:  3008f802    .word  0x3008f802  
08001338:  f3f0fb96    .word  0xf3f0fb96  
0800133c:  0801f108    .word  0x0801f108  
08001340:  6613fb00    .word  0x6613fb00  
08001344:  2e64e001    .word  0x2e64e001  
08001348:  2064db0c    .word  0x2064db0c  
0800134c:  f3f0fb96    .word  0xf3f0fb96  
08001350:  f8023330    .word  0xf8023330  
08001354:  fb963008    .word  0xfb963008  
08001358:  f108f3f0    .word  0xf108f3f0  
0800135c:  fb000801    .word  0xfb000801  
08001360:  e0016613    .word  0xe0016613  
08001364:  db062e0a    .word  0xdb062e0a  
08001368:  f0f1fb96    .word  0xf0f1fb96  
0800136c:  f8023030    .word  0xf8023030  
08001370:  f1080008    .word  0xf1080008  
08001374:  fb960801    .word  0xfb960801  
08001378:  fb01f0f1    .word  0xfb01f0f1  
0800137c:  30306010    .word  0x30306010  
08001380:  0008f802    .word  0x0008f802  
08001384:  f10869a1    .word  0xf10869a1  
08001388:  eb080801    .word  0xeb080801  
0800138c:  eb020205    .word  0xeb020205  
08001390:  1a08000a    .word  0x1a08000a  
08001394:  782061a0    .word  0x782061a0  
08001398:  d40206c0    .word  0xd40206c0  
0800139c:  f7fe4620    .word  0xf7fe4620  
080013a0:  6a21ffcd    .word  0x6a21ffcd  
080013a4:  eb01ae08    .word  0xeb01ae08  
080013a8:  6220000a    .word  0x6220000a  
080013ac:  e9d4e004    .word  0xe9d4e004  
080013b0:  f8162101    .word  0xf8162101  
080013b4:  47900b01    .word  0x47900b01  float 73750
080013b8:  0a01f1ba    .word  0x0a01f1ba  
080013bc:  7820d2f7    .word  0x7820d2f7  
080013c0:  d50206c0    .word  0xd50206c0  
080013c4:  f7fe4620    .word  0xf7fe4620  
080013c8:  466effb9    .word  0x466effb9  float 15295.9
080013cc:  f816e009    .word  0xf816e009  
080013d0:  283e0b01    .word  0x283e0b01  
080013d4:  e9d4d00f    .word  0xe9d4d00f  
080013d8:  47902101    .word  0x47902101  float 73794
080013dc:  1c406a20    .word  0x1c406a20  
080013e0:  f1b86220    .word  0xf1b86220  
080013e4:  d2f20801    .word  0xd2f20801  
080013e8:  f7fe4620    .word  0xf7fe4620  
080013ec:  b009ffbd    .word  0xb009ffbd  
080013f0:  e8bd2003    .word  0xe8bd2003  
080013f4:  6a208ff0    .word  0x6a208ff0  
080013f8:  62204428    .word  0x62204428  
080013fc:  e9d4e003    .word  0xe9d4e003  
08001400:  20302101    .word  0x20302101  
08001404:  1e6d4790    .word  0x1e6d4790  
08001408:  e7f8d3eb    .word  0xe7f8d3eb  
0800140c:  00009042    .word  0x00009042  
08001410:  fffffc02    .word  0xfffffc02  
08001414:  1c4a6901    .word  0x1c4a6901  
08001418:  78086102    .word  0x78086102  
0800141c:  4770        .short 0x4770

; ======== sub_0800141e  called from 8000324
0800141e:  00b5        push     {lr}
08001420:  8fb0        sub      sp, #0x3c
08001422:  cde90131    strd     r3, r1, [sp, #4]
08001426:  0021        movs     r1, #0
08001428:  0591        str      r1, [sp, #0x14]
0800142a:  0549        ldr      r1, [pc, #0x14]  ; =0xffffffe5 
0800142c:  7944        add      r1, pc
0800142e:  cde90310    strd     r1, r0, [sp, #0xc]
08001432:  1146        mov      r1, r2
08001434:  6846        mov      r0, sp
08001436:  fff7f7f8    bl       #0x8000628
0800143a:  0fb0        add      sp, #0x3c
0800143c:  00bd        pop      {pc}
0800143e:  0000        .short 0x0000
08001440:  ffffffe5    .word  0xffffffe5  

; ======== sub_08001444  called from 800032c
08001444:  0a68        ldr      r2, [r1]
08001446:  02f8010b    strb     r0, [r2], #1
0800144a:  0a60        str      r2, [r1]
0800144c:  7047        bx       lr
0800144e:  b510        .short 0xb510
08001450:  b1136943    .word  0xb1136943  
08001454:  8000f3af    .word  0x8000f3af  
08001458:  f7fee001    .word  0xf7fee001  
0800145c:  2001ffa8    .word  0x2001ffa8  
08001460:  7812bd10    .word  0x7812bd10  
08001464:  0124f100    .word  0x0124f100  
08001468:  2200700a    .word  0x2200700a  
0800146c:  2201704a    .word  0x2201704a  
08001470:  6811e7ed    .word  0x6811e7ed  
08001474:  32fff04f    .word  0x32fff04f  
08001478:  b510e7e9    .word  0xb510e7e9  
0800147c:  b1136943    .word  0xb1136943  
08001480:  8000f3af    .word  0x8000f3af  
08001484:  f7ffe001    .word  0xf7ffe001  
08001488:  2001f80b    .word  0x2001f80b  
0800148c:  8812bd10    .word  0x8812bd10  
08001490:  0124f100    .word  0x0124f100  
08001494:  22008482    .word  0x22008482  
08001498:  220184c2    .word  0x220184c2  
0800149c:  6811e7ed    .word  0x6811e7ed  
080014a0:  32fff04f    .word  0x32fff04f  
080014a4:  e7e9        .short 0xe7e9

; ======== sub_080014a6  called from 8002212,80022ea,800230a
080014a6:  3a28        cmp      r0, #0x3a
080014a8:  00d2        bhs      #0x80014ac
080014aa:  3038        subs     r0, #0x30
080014ac:  20f02002    bic      r2, r0, #0x20
080014b0:  412a        cmp      r2, #0x41
080014b2:  01d3        blo      #0x80014b8
080014b4:  a2f13700    sub.w    r0, r2, #0x37
080014b8:  8842        cmp      r0, r1
080014ba:  01d3        blo      #0x80014c0
080014bc:  4ff0ff30    mov.w    r0, #-1
080014c0:  7047        bx       lr
080014c2:  0000        .short 0x0000
080014c4:  4fffe92d    .word  0x4fffe92d  
080014c8:  b08b4606    .word  0xb08b4606  
080014cc:  28ff7808    .word  0x28ff7808  
080014d0:  1c49d006    .word  0x1c49d006  
080014d4:  d005282d    .word  0xd005282d  
080014d8:  f04f2400    .word  0xf04f2400  
080014dc:  e0080900    .word  0xe0080900  
080014e0:  e00c2000    .word  0xe00c2000  
080014e4:  e7f82401    .word  0xe7f82401  
080014e8:  0389eb09    .word  0x0389eb09  
080014ec:  eb001c49    .word  0xeb001c49  
080014f0:  78080943    .word  0x78080943  
080014f4:  d1f728ff    .word  0xd1f728ff  
080014f8:  f1c9b114    .word  0xf1c9b114  
080014fc:  46810000    .word  0x46810000  float 16512
08001500:  25007810    .word  0x25007810  
08001504:  46aa462c    .word  0x46aa462c  float 21795.1
08001508:  282d4629    .word  0x282d4629  
0800150c:  282bd001    .word  0x282bd001  
08001510:  1c52d104    .word  0x1c52d104  
08001514:  d013282d    .word  0xd013282d  
08001518:  46822000    .word  0x46822000  float 16656
0800151c:  7810468b    .word  0x7810468b  
08001520:  d00f28ff    .word  0xd00f28ff  
08001524:  0c00f04f    .word  0x0c00f04f  
08001528:  1c52210a    .word  0x1c52210a  
0800152c:  7801fba5    .word  0x7801fba5  
08001530:  8101fb04    .word  0x8101fb04  
08001534:  110cfb05    .word  0x110cfb05  
08001538:  eb4b19c5    .word  0xeb4b19c5  
0800153c:  e7ee0401    .word  0xe7ee0401  
08001540:  e7ea2001    .word  0xe7ea2001  
08001544:  46082100    .word  0x46082100  float 8712.25
08001548:  0000f04f    .word  0x0000f04f  
0800154c:  0f00f1ba    .word  0x0f00f1ba  
08001550:  eb00d002    .word  0xeb00d002  
08001554:  08400080    .word  0x08400080  
08001558:  5781f3c0    .word  0x5781f3c0  
0800155c:  dd012f01    .word  0xdd012f01  
08001560:  37fff04f    .word  0x37fff04f  
08001564:  ea55990e    .word  0xea55990e  
08001568:  eb090004    .word  0xeb090004  
0800156c:  d00b0801    .word  0xd00b0801  
08001570:  0902f04f    .word  0x0902f04f  
08001574:  7ffaf518    .word  0x7ffaf518  
08001578:  ea4fda16    .word  0xea4fda16  
0800157c:  2f0070ca    .word  0x2f0070ca  
08001580:  dd086070    .word  0xdd086070  
08001584:  e0072001    .word  0xe0072001  
08001588:  70caea4f    .word  0x70caea4f  
0800158c:  b000e9c6    .word  0xb000e9c6  
08001590:  e8bdb00f    .word  0xe8bdb00f  
08001594:  20008ff0    .word  0x20008ff0  
08001598:  f0006030    .word  0xf0006030  
0800159c:  f8c0fa9d    .word  0xf8c0fa9d  
080015a0:  21189000    .word  0x21189000  
080015a4:  e0164608    .word  0xe0164608  
080015a8:  7ffaf5b8    .word  0x7ffaf5b8  
080015ac:  2f00dd18    .word  0x2f00dd18  
080015b0:  48f7da02    .word  0x48f7da02  float 507600
080015b4:  e0014478    .word  0xe0014478  
080015b8:  447848f6    .word  0x447848f6  float 993.14
080015bc:  1000e9d0    .word  0x1000e9d0  
080015c0:  1000e9c6    .word  0x1000e9c6  
080015c4:  70caea40    .word  0x70caea40  
080015c8:  f0006070    .word  0xf0006070  
080015cc:  f8c0fa85    .word  0xf8c0fa85  
080015d0:  21149000    .word  0x21149000  
080015d4:  b00f4608    .word  0xb00f4608  
080015d8:  4ff0e8bd    .word  0x4ff0e8bd  
080015dc:  bc49f008    .word  0xbc49f008  
080015e0:  46082100    .word  0x46082100  float 8712.25
080015e4:  0000f04f    .word  0x0000f04f  
080015e8:  0100f1b8    .word  0x0100f1b8  
080015ec:  da029009    .word  0xda029009  
080015f0:  0200f1c7    .word  0x0200f1c7  
080015f4:  463ae000    .word  0x463ae000  float 11960
080015f8:  f1c8da01    .word  0xf1c8da01  
080015fc:  a8060100    .word  0xa8060100  
08001600:  fd2cf000    .word  0xfd2cf000  
08001604:  e893ab06    .word  0xe893ab06  
08001608:  ab030007    .word  0xab030007  
0800160c:  0007e883    .word  0x0007e883  
08001610:  003ef244    .word  0x003ef244  
08001614:  0104ea5b    .word  0x0104ea5b  
08001618:  46589000    .word  0x46589000  float 13860
0800161c:  f244d104    .word  0xf244d104  
08001620:  462c011e    .word  0x462c011e  float 11008.3
08001624:  9100465d    .word  0x9100465d  
08001628:  04090c21    .word  0x04090c21  
0800162c:  d1064301    .word  0xd1064301  
08001630:  04249900    .word  0x04249900  
08001634:  4415ea44    .word  0x4415ea44  float 599.66
08001638:  3910042d    .word  0x3910042d  
0800163c:  f0049100    .word  0xf0049100  
08001640:  4301417f    .word  0x4301417f  float 129.256
08001644:  9900d106    .word  0x9900d106  
08001648:  ea440224    .word  0xea440224  
0800164c:  022d6415    .word  0x022d6415  
08001650:  91003908    .word  0x91003908  
08001654:  4170f004    .word  0x4170f004  float 15.0586
08001658:  d1064301    .word  0xd1064301  
0800165c:  01249900    .word  0x01249900  
08001660:  7415ea44    .word  0x7415ea44  
08001664:  1f09012d    .word  0x1f09012d  
08001668:  f0049100    .word  0xf0049100  
0800166c:  43014140    .word  0x43014140  float 129.255
08001670:  9900d106    .word  0x9900d106  
08001674:  ea4400a4    .word  0xea4400a4  
08001678:  00ad7495    .word  0x00ad7495  
0800167c:  91001e89    .word  0x91001e89  
08001680:  4100f004    .word  0x4100f004  float 8.0586
08001684:  d1044308    .word  0xd1044308  
08001688:  196d9800    .word  0x196d9800  
0800168c:  1e404164    .word  0x1e404164  
08001690:  f04f9000    .word  0xf04f9000  
08001694:  463a0301    .word  0x463a0301  float 11904.8
08001698:  f1b84668    .word  0xf1b84668  
0800169c:  e9cd0f00    .word  0xe9cd0f00  
080016a0:  a9034501    .word  0xa9034501  
080016a4:  f001dd02    .word  0xf001dd02  
080016a8:  e001fb6e    .word  0xe001fb6e  
080016ac:  fb41f001    .word  0xfb41f001  
080016b0:  0f00f1ba    .word  0x0f00f1ba  
080016b4:  460d4604    .word  0x460d4604  float 9041.5
080016b8:  f084d001    .word  0xf084d001  
080016bc:  21004400    .word  0x21004400  
080016c0:  f04f4608    .word  0xf04f4608  
080016c4:  99090000    .word  0x99090000  
080016c8:  77fff240    .word  0x77fff240  
080016cc:  f0104048    .word  0xf0104048  
080016d0:  d1070f0c    .word  0xd1070f0c  
080016d4:  4000f024    .word  0x4000f024  float 2.01466
080016d8:  d0034328    .word  0xd0034328  
080016dc:  500af3c4    .word  0x500af3c4  
080016e0:  d11242b8    .word  0xd11242b8  
080016e4:  f9f8f000    .word  0xf9f8f000  
080016e8:  9000f8c0    .word  0x9000f8c0  
080016ec:  500af3c4    .word  0x500af3c4  
080016f0:  d10a42b8    .word  0xd10a42b8  
080016f4:  447848a8    .word  0x447848a8  float 993.135
080016f8:  1000e9d0    .word  0x1000e9d0  
080016fc:  1000e9c6    .word  0x1000e9c6  
08001700:  4100f004    .word  0x4100f004  float 8.0586
08001704:  60704308    .word  0x60704308  
08001708:  e9c6e742    .word  0xe9c6e742  
0800170c:  e73f5400    .word  0xe73f5400  
08001710:  4fffe92d    .word  0x4fffe92d  
08001714:  f04f461f    .word  0xf04f461f  
08001718:  f04f0a00    .word  0xf04f0a00  
0800171c:  464538ff    .word  0x464538ff  float 12622.2
08001720:  e9d7b091    .word  0xe9d7b091  
08001724:  f8cd4601    .word  0xf8cd4601  
08001728:  f000a03c    .word  0xf000a03c  
0800172c:  68c0f9d1    .word  0x68c0f9d1  
08001730:  5c406801    .word  0x5c406801  
08001734:  69b99010    .word  0x69b99010  
08001738:  1c6d9812    .word  0x1c6d9812  
0800173c:  6a394788    .word  0x6a394788  
08001740:  47884681    .word  0x47884681  float 69773
08001744:  d1f62800    .word  0xd1f62800  
08001748:  3ffff1b9    .word  0x3ffff1b9  float 1.99956
0800174c:  2e00d00a    .word  0x2e00d00a  
08001750:  64d0f424    .word  0x64d0f424  
08001754:  f1b9dd11    .word  0xf1b9dd11  
08001758:  d0080f2b    .word  0xd0080f2b  
0800175c:  0f2df1b9    .word  0x0f2df1b9  
08001760:  e002d10b    .word  0xe002d10b  
08001764:  b0154640    .word  0xb0154640  
08001768:  f444e713    .word  0xf444e713  
0800176c:  69b96480    .word  0x69b96480  
08001770:  1c6d9812    .word  0x1c6d9812  
08001774:  1e764788    .word  0x1e764788  
08001778:  05604681    .word  0x05604681  
0800177c:  d501a904    .word  0xd501a904  
08001780:  e000202d    .word  0xe000202d  
08001784:  2e00202b    .word  0x2e00202b  
08001788:  0b01f101    .word  0x0b01f101  
0800178c:  0830f10d    .word  0x0830f10d  
08001790:  0010f88d    .word  0x0010f88d  
08001794:  f1b9dd3f    .word  0xf1b9dd3f  
08001798:  d0080f69    .word  0xd0080f69  
0800179c:  0f49f1b9    .word  0x0f49f1b9  
080017a0:  f1b9d005    .word  0xf1b9d005  
080017a4:  d0020f6e    .word  0xd0020f6e  
080017a8:  0f4ef1b9    .word  0x0f4ef1b9  
080017ac:  463bd11c    .word  0x463bd11c  float 12020.3
080017b0:  9500a801    .word  0x9500a801  
080017b4:  0250e880    .word  0x0250e880  
080017b8:  1212e9dd    .word  0x1212e9dd  
080017bc:  0002f06f    .word  0x0002f06f  
080017c0:  fbe8f008    .word  0xfbe8f008  
080017c4:  d1ce1cc1    .word  0xd1ce1cc1  
080017c8:  69b9e00e    .word  0x69b9e00e  
080017cc:  1c6d9812    .word  0x1c6d9812  
080017d0:  46814788    .word  0x46814788  float 16547.8
080017d4:  1e769813    .word  0x1e769813  
080017d8:  7400f444    .word  0x7400f444  
080017dc:  980f6005    .word  0x980f6005  
080017e0:  2e001c40    .word  0x2e001c40  
080017e4:  dd16900f    .word  0xdd16900f  
080017e8:  0f30f1b9    .word  0x0f30f1b9  
080017ec:  f1b9d0ed    .word  0xf1b9d0ed  
080017f0:  d0020f78    .word  0xd0020f78  
080017f4:  0f58f1b9    .word  0x0f58f1b9  
080017f8:  980fd10d    .word  0x980fd10d  
080017fc:  d10a2801    .word  0xd10a2801  
08001800:  e9cd463b    .word  0xe9cd463b  
08001804:  e9dd5400    .word  0xe9dd5400  
08001808:  1f001212    .word  0x1f001212  
0800180c:  f0089602    .word  0xf0089602  
08001810:  1cc1fbbf    .word  0x1cc1fbbf  
08001814:  9910d1a7    .word  0x9910d1a7  
08001818:  d13e4589    .word  0xd13e4589  
0800181c:  0480f044    .word  0x0480f044  
08001820:  9913e006    .word  0x9913e006  
08001824:  f1aa1c68    .word  0xf1aa1c68  
08001828:  f4440a01    .word  0xf4440a01  
0800182c:  60087400    .word  0x60087400  
08001830:  1c6d69b9    .word  0x1c6d69b9  
08001834:  1e769812    .word  0x1e769812  
08001838:  28304788    .word  0x28304788  
0800183c:  d0f04681    .word  0xd0f04681  
08001840:  9910e02b    .word  0x9910e02b  
08001844:  d1054589    .word  0xd1054589  
08001848:  d4030620    .word  0xd4030620  
0800184c:  f0441e76    .word  0xf0441e76  
08001850:  e0180480    .word  0xe0180480  
08001854:  f0034648    .word  0xf0034648  
08001858:  b308fee3    .word  0xb308fee3  
0800185c:  f10d1e76    .word  0xf10d1e76  
08001860:  458b0123    .word  0x458b0123  float 4448.14
08001864:  7400f444    .word  0x7400f444  
08001868:  f1a9d208    .word  0xf1a9d208  
0800186c:  f80b0030    .word  0xf80b0030  
08001870:  06200b01    .word  0x06200b01  
08001874:  f1aad507    .word  0xf1aad507  
08001878:  e0030001    .word  0xe0030001  
0800187c:  d4020620    .word  0xd4020620  
08001880:  0001f10a    .word  0x0001f10a  
08001884:  05a04682    .word  0x05a04682  
08001888:  9913d502    .word  0x9913d502  
0800188c:  60081c68    .word  0x60081c68  
08001890:  981269b9    .word  0x981269b9  
08001894:  47881c6d    .word  0x47881c6d  float 69688.9
08001898:  2e004681    .word  0x2e004681  
0800189c:  e053dcd1    .word  0xe053dcd1  
080018a0:  dd512e00    .word  0xdd512e00  
080018a4:  0f65f1b9    .word  0x0f65f1b9  
080018a8:  f1b9d002    .word  0xf1b9d002  
080018ac:  d14b0f45    .word  0xd14b0f45  
080018b0:  d54905a0    .word  0xd54905a0  
080018b4:  1c6d69b9    .word  0x1c6d69b9  
080018b8:  1e769812    .word  0x1e769812  
080018bc:  7440f424    .word  0x7440f424  
080018c0:  2e004788    .word  0x2e004788  
080018c4:  dd0c4681    .word  0xdd0c4681  
080018c8:  d004282b    .word  0xd004282b  
080018cc:  0f2df1b9    .word  0x0f2df1b9  
080018d0:  f444d107    .word  0xf444d107  
080018d4:  69b97480    .word  0x69b97480  
080018d8:  1c6d9812    .word  0x1c6d9812  
080018dc:  1e764788    .word  0x1e764788  
080018e0:  05e04681    .word  0x05e04681  
080018e4:  212dd501    .word  0x212dd501  
080018e8:  212be000    .word  0x212be000  
080018ec:  1b01f808    .word  0x1b01f808  
080018f0:  8000f8cd    .word  0x8000f8cd  
080018f4:  1e76e021    .word  0x1e76e021  
080018f8:  0139f10d    .word  0x0139f10d  
080018fc:  f4444588    .word  0xf4444588  
08001900:  d20c7400    .word  0xd20c7400  
08001904:  0030f1a9    .word  0x0030f1a9  
08001908:  00fff010    .word  0x00fff010  
0800190c:  0000f888    .word  0x0000f888  
08001910:  9900d102    .word  0x9900d102  
08001914:  d9094588    .word  0xd9094588  
08001918:  0801f108    .word  0x0801f108  
0800191c:  05e0e006    .word  0x05e0e006  
08001920:  481ed501    .word  0x481ed501  float 162644
08001924:  f242e001    .word  0xf242e001  
08001928:  4682700f    .word  0x4682700f  float 16696
0800192c:  981269b9    .word  0x981269b9  
08001930:  47881c6d    .word  0x47881c6d  float 69688.9
08001934:  98134681    .word  0x98134681  
08001938:  2e006005    .word  0x2e006005  
0800193c:  4648dd04    .word  0x4648dd04  float 12855.3
08001940:  fe6ef003    .word  0xfe6ef003  
08001944:  d1d62800    .word  0xd1d62800  
08001948:  981269f9    .word  0x981269f9  
0800194c:  20ff4788    .word  0x20ff4788  
08001950:  f88b4653    .word  0xf88b4653  
08001954:  f8880000    .word  0xf8880000  
08001958:  20000000    .word  0x20000000  SRAM
0800195c:  900b900a    .word  0x900b900a  
08001960:  a90caa04    .word  0xa90caa04  
08001964:  f7ffa80a    .word  0xf7ffa80a  
08001968:  05a0fdad    .word  0x05a0fdad  
0800196c:  f06fd402    .word  0xf06fd402  
08001970:  e6f80001    .word  0xe6f80001  
08001974:  0f24f014    .word  0x0f24f014  
08001978:  07e0d012    .word  0x07e0d012  
0800197c:  6838d11c    .word  0x6838d11c  
08001980:  120ae9dd    .word  0x120ae9dd  
08001984:  603b1d03    .word  0x603b1d03  
08001988:  e9c06800    .word  0xe9c06800  
0800198c:  e0131200    .word  0xe0131200  
08001990:  000092a8    .word  0x000092a8  
08001994:  0000929a    .word  0x0000929a  
08001998:  0000915e    .word  0x0000915e  
0800199c:  ffffd8f1    .word  0xffffd8f1  
080019a0:  4668a90a    .word  0x4668a90a  float 14890.3
080019a4:  fccaf003    .word  0xfccaf003  
080019a8:  d10507e0    .word  0xd10507e0  
080019ac:  9a006838    .word  0x9a006838  
080019b0:  60391d01    .word  0x60391d01  
080019b4:  60026800    .word  0x60026800  
080019b8:  e6d44628    .word  0xe6d44628  
080019bc:  44116802    .word  0x44116802  float 581.625
080019c0:  60017813    .word  0x60017813  
080019c4:  47704618    .word  0x47704618  float 61510.1
080019c8:  490560d1    .word  0x490560d1  float 546317
080019cc:  61514479    .word  0x61514479  
080019d0:  44794904    .word  0x44794904  float 997.141
080019d4:  21006211    .word  0x21006211  
080019d8:  46116111    .word  0x46116111  float 9304.27
080019dc:  b984f000    .word  0xb984f000  
080019e0:  ffffffed    .word  0xffffffed  
080019e4:  0000027f    .word  0x0000027f  
080019e8:  b1426842    .word  0xb1426842  
080019ec:  f8116801    .word  0xf8116801  
080019f0:  b1233b01    .word  0xb1233b01  
080019f4:  e9c01e52    .word  0xe9c01e52  
080019f8:  46181200    .word  0x46181200  float 9732.5
080019fc:  21014770    .word  0x21014770  
08001a00:  1e8860c1    .word  0x1e8860c1  
08001a04:  68424770    .word  0x68424770  
08001a08:  68c3b15a    .word  0x68c3b15a  
08001a0c:  b9436801    .word  0xb9436801  
08001a10:  428b6883    .word  0x428b6883  float 69.7041
08001a14:  1e49d005    .word  0x1e49d005  
08001a18:  e9c01c52    .word  0xe9c01c52  
08001a1c:  20001200    .word  0x20001200  SRAM
08001a20:  f04f4770    .word  0xf04f4770  
08001a24:  477030ff    .word  0x477030ff  float 61489
08001a28:  4616b570    .word  0x4616b570  float 9645.36
08001a2c:  4605460c    .word  0x4605460c  float 8529.51
08001a30:  f842f000    .word  0xf842f000  
08001a34:  f8936803    .word  0xf8936803  
08001a38:  28010101    .word  0x28010101  
08001a3c:  2cffd006    .word  0x2cffd006  
08001a40:  5d18d80f    .word  0x5d18d80f  
08001a44:  2001b168    .word  0x2001b168  
08001a48:  bd70702c    .word  0xbd70702c  
08001a4c:  0107f8d3    .word  0x0107f8d3  
08001a50:  46214632    .word  0x46214632  float 10321.5
08001a54:  1307f203    .word  0x1307f203  
08001a58:  46284403    .word  0x46284403  float 10769
08001a5c:  4070e8bd    .word  0x4070e8bd  float 3.76421
08001a60:  f04f4718    .word  0xf04f4718  
08001a64:  bd7030ff    .word  0xbd7030ff  
08001a68:  0200f04f    .word  0x0200f04f  
08001a6c:  00b5        push     {lr}
08001a6e:  1346        mov      r3, r2
08001a70:  9446        mov      ip, r2
08001a72:  9646        mov      lr, r2
08001a74:  2039        subs     r1, #0x20
08001a76:  22bf        ittt     hs
08001a78:  a0e80c50    stm.w    r0!, {r2, r3, ip, lr}
08001a7c:  a0e80c50    stm.w    r0!, {r2, r3, ip, lr}
08001a80:  b1f12001    subs.w   r1, r1, #0x20
08001a84:  bff4f7af    bhs.w    #0x8001a76
08001a88:  0907        lsls     r1, r1, #0x1c
08001a8a:  28bf        it       hs
08001a8c:  a0e80c50    stm.w    r0!, {r2, r3, ip, lr}
08001a90:  48bf        it       mi
08001a92:  0cc0        stm      r0!, {r2, r3}
08001a94:  5df804eb    ldr      lr, [sp], #4
08001a98:  8900        lsls     r1, r1, #2
08001a9a:  28bf        it       hs
08001a9c:  40f8042b    str      r2, [r0], #4
08001aa0:  08bf        it       eq
08001aa2:  7047        bx       lr
08001aa4:  48bf        it       mi
08001aa6:  20f8022b    strh     r2, [r0], #2
08001aaa:  11f0804f    tst.w    r1, #0x40000000
08001aae:  18bf        it       ne
08001ab0:  00f8012b    strb     r2, [r0], #1
08001ab4:  7047        bx       lr
08001ab6:  0000        .short 0x0000
08001ab8:  f000b510    .word  0xf000b510  
08001abc:  1d00f809    .word  0x1d00f809  
08001ac0:  bf00bd10    .word  0xbf00bd10  float -0.502885
08001ac4:  00007825    .word  0x00007825  

; ======== sub_08001ac8  called from 8001b44,8001b82
08001ac8:  0048        ldr      r0, [pc, #0]  ; =0x2000201c SRAM
08001aca:  7047        bx       lr
08001acc:  2000201c    .word  0x2000201c  SRAM

; ======== sub_08001ad0  called from 8000250
08001ad0:  0048        ldr      r0, [pc, #0]  ; =0x20002034 SRAM
08001ad2:  7047        bx       lr
08001ad4:  20002034    .word  0x20002034  SRAM

; ======== sub_08001ad8  called from 8000c24
08001ad8:  0048        ldr      r0, [pc, #0]  ; =0x20002014 SRAM
08001ada:  7047        bx       lr
08001adc:  20002014    .word  0x20002014  SRAM
08001ae0:  47704770    .word  0x47704770  float 61511.4
08001ae4:  47704770    .word  0x47704770  float 61511.4
08001ae8:  4604b538    .word  0x4604b538  float 8493.3
08001aec:  2000460a    .word  0x2000460a  SRAM
08001af0:  f3af4669    .word  0xf3af4669  
08001af4:  28008000    .word  0x28008000  
08001af8:  bd38bf08    .word  0xbd38bf08  
08001afc:  99004602    .word  0x99004602  
08001b00:  f0004620    .word  0xf0004620  
08001b04:  2001fb46    .word  0x2001fb46  
08001b08:  2001bd38    .word  0x2001bd38  
08001b0c:  bd8ff000    .word  0xbd8ff000  

; ======== sub_08001b10  called from 800024c
08001b10:  f8b5        push     {r3, r4, r5, r6, r7, lr}
08001b12:  aff30080    nop.w    
08001b16:  0546        mov      r5, r0
08001b18:  0020        movs     r0, #0
08001b1a:  0c46        mov      r4, r1
08001b1c:  1020        movs     r0, #0x10
08001b1e:  00bf        nop      
08001b20:  0646        mov      r6, r0
08001b22:  a819        adds     r0, r5, r6
08001b24:  a042        cmp      r0, r4
08001b26:  0dd9        bls      #0x8001b44
08001b28:  3246        mov      r2, r6
08001b2a:  6946        mov      r1, sp
08001b2c:  0020        movs     r0, #0
08001b2e:  aff30080    nop.w    
08001b32:  0700        movs     r7, r0
08001b34:  08bf        it       eq
08001b36:  00f07afd    bl       #0x800262e
08001b3a:  0098        ldr      r0, [sp]
08001b3c:  a042        cmp      r0, r4
08001b3e:  18bf        it       ne
08001b40:  0546        mov      r5, r0
08001b42:  c419        adds     r4, r0, r7
08001b44:  fff7c0ff    bl       #0x8001ac8
08001b48:  0560        str      r5, [r0]
08001b4a:  0746        mov      r7, r0
08001b4c:  f01d        adds     r0, r6, #7
08001b4e:  20f00700    bic      r0, r0, #7
08001b52:  4619        adds     r6, r0, r5
08001b54:  2846        mov      r0, r5
08001b56:  00f00af8    bl       #0x8001b6e
08001b5a:  b442        cmp      r4, r6
08001b5c:  08bf        it       eq
08001b5e:  f8bd        pop      {r3, r4, r5, r6, r7, pc}
08001b60:  a21b        subs     r2, r4, r6
08001b62:  3146        mov      r1, r6
08001b64:  3868        ldr      r0, [r7]
08001b66:  bde8f840    pop.w    {r3, r4, r5, r6, r7, lr}
08001b6a:  00f012bb    b.w      #0x8002192

; ======== sub_08001b6e  called from 8001b56
08001b6e:  0021        movs     r1, #0
08001b70:  0160        str      r1, [r0]
08001b72:  c0e90110    strd     r1, r0, [r0, #4]
08001b76:  7047        bx       lr
08001b78:  47702010    .word  0x47702010  float 61472.1
08001b7c:  70b5        push     {r4, r5, r6, lr}
08001b7e:  0446        mov      r4, r0
08001b80:  051f        subs     r5, r0, #4
08001b82:  fff7a1ff    bl       #0x8001ac8
08001b86:  0068        ldr      r0, [r0]
08001b88:  002c        cmp      r4, #0
08001b8a:  14bf        ite      ne
08001b8c:  4468        ldr      r4, [r0, #4]
08001b8e:  70bd        pop      {r4, r5, r6, pc}
08001b90:  bf182c00    .word  0xbf182c00  float -0.594421
08001b94:  bf3c42ac    .word  0xbf3c42ac  float -0.735392
08001b98:  68644620    .word  0x68644620  
08001b9c:  6801d3f8    .word  0x6801d3f8  
08001ba0:  42aa180a    .word  0x42aa180a  float 85.047
08001ba4:  6045bf18    .word  0x6045bf18  
08001ba8:  682ad103    .word  0x682ad103  
08001bac:  44114605    .word  0x44114605  float 581.094
08001bb0:  68286001    .word  0x68286001  
08001bb4:  42a11941    .word  0x42a11941  float 80.5493
08001bb8:  606cbf1c    .word  0x606cbf1c  
08001bbc:  6861bd70    .word  0x6861bd70  
08001bc0:  68216069    .word  0x68216069  
08001bc4:  60284408    .word  0x60284408  
08001bc8:  b530bd70    .word  0xb530bd70  
08001bcc:  020af1b0    .word  0x020af1b0  
08001bd0:  0e90ea4f    .word  0x0e90ea4f  
08001bd4:  0300f171    .word  0x0300f171  
08001bd8:  7e81ea4e    .word  0x7e81ea4e  
08001bdc:  000eebb0    .word  0x000eebb0  
08001be0:  0191eb61    .word  0x0191eb61  
08001be4:  1e10ea4f    .word  0x1e10ea4f  
08001be8:  7e01ea4e    .word  0x7e01ea4e  
08001bec:  000eeb10    .word  0x000eeb10  
08001bf0:  1111eb41    .word  0x1111eb41  
08001bf4:  2e10ea4f    .word  0x2e10ea4f  
08001bf8:  6e01ea4e    .word  0x6e01ea4e  
08001bfc:  000eeb10    .word  0x000eeb10  
08001c00:  2111eb41    .word  0x2111eb41  
08001c04:  4e10ea4f    .word  0x4e10ea4f  float 6.07819e+08
08001c08:  4e01ea4e    .word  0x4e01ea4e  float 5.44904e+08
08001c0c:  000eeb10    .word  0x000eeb10  
08001c10:  4111eb41    .word  0x4111eb41  float 9.11994
08001c14:  f1411840    .word  0xf1411840  
08001c18:  ea4f0100    .word  0xea4f0100  
08001c1c:  ea4000d0    .word  0xea4000d0  
08001c20:  ea4f7041    .word  0xea4f7041  
08001c24:  eb1001d1    .word  0xeb1001d1  
08001c28:  ea4f0580    .word  0xea4f0580  
08001c2c:  ea440481    .word  0xea440481  
08001c30:  eb447490    .word  0xeb447490  
08001c34:  196d0401    .word  0x196d0401  
08001c38:  0404eb44    .word  0x0404eb44  
08001c3c:  41a31b52    .word  0x41a31b52  float 20.3883
08001c40:  0300f04f    .word  0x0300f04f  
08001c44:  320abf48    .word  0x320abf48  
08001c48:  bd30d500    .word  0xbd30d500  
08001c4c:  f1411c40    .word  0xf1411c40  
08001c50:  bd300100    .word  0xbd300100  
08001c54:  4604b510    .word  0x4604b510  float 8493.27
08001c58:  ff2ef7ff    .word  0xff2ef7ff  
08001c5c:  5d006800    .word  0x5d006800  
08001c60:  0001f000    .word  0x0001f000  
08001c64:  0000bd10    .word  0x0000bd10  
08001c68:  41f0e92d    .word  0x41f0e92d  float 30.1139
08001c6c:  4604461f    .word  0x4604461f  float 8465.53
08001c70:  68012603    .word  0x68012603  
08001c74:  f4012a07    .word  0xf4012a07  
08001c78:  db046000    .word  0xdb046000  
08001c7c:  a516b108    .word  0xa516b108  
08001c80:  a516e005    .word  0xa516e005  
08001c84:  b108e003    .word  0xb108e003  
08001c88:  e000a515    .word  0xe000a515  
08001c8c:  f021a515    .word  0xf021a515  
08001c90:  60200010    .word  0x60200010  
08001c94:  1ec069a0    .word  0x1ec069a0  
08001c98:  b10f61a0    .word  0xb10f61a0  
08001c9c:  61a01e40    .word  0x61a01e40  
08001ca0:  f7fe4620    .word  0xf7fe4620  
08001ca4:  b14ffb4b    .word  0xb14ffb4b  
08001ca8:  2101e9d4    .word  0x2101e9d4  
08001cac:  47904638    .word  0x47904638  float 73868.4
08001cb0:  1c406a20    .word  0x1c406a20  
08001cb4:  1cc06220    .word  0x1cc06220  
08001cb8:  e0066220    .word  0xe0066220  
08001cbc:  e7fa6a20    .word  0xe7fa6a20  
08001cc0:  2101e9d4    .word  0x2101e9d4  
08001cc4:  0b01f815    .word  0x0b01f815  
08001cc8:  1e764790    .word  0x1e764790  
08001ccc:  4620d2f8    .word  0x4620d2f8  float 10292.7
08001cd0:  fb4af7fe    .word  0xfb4af7fe  
08001cd4:  81f0e8bd    .word  0x81f0e8bd  
08001cd8:  004e414e    .word  0x004e414e  
08001cdc:  006e616e    .word  0x006e616e  
08001ce0:  00464e49    .word  0x00464e49  
08001ce4:  00666e69    .word  0x00666e69  
08001ce8:  4ff3e92d    .word  0x4ff3e92d  
08001cec:  0a00f04f    .word  0x0a00f04f  
08001cf0:  4656460c    .word  0x4656460c  float 13713.5
08001cf4:  2001b08d    .word  0x2001b08d  
08001cf8:  f101900c    .word  0xf101900c  
08001cfc:  900b000c    .word  0x900b000c  
08001d00:  980b6962    .word  0x980b6962  
08001d04:  47902101    .word  0x47902101  float 73794
08001d08:  d02d1e05    .word  0xd02d1e05  
08001d0c:  d02c2d25    .word  0xd02c2d25  
08001d10:  47886a21    .word  0x47886a21  float 69844.3
08001d14:  6962b1c0    .word  0x6962b1c0  
08001d18:  2101980b    .word  0x2101980b  
08001d1c:  6a214790    .word  0x6a214790  
08001d20:  28004788    .word  0x28004788  
08001d24:  6962d1f7    .word  0x6962d1f7  
08001d28:  980b1e41    .word  0x980b1e41  
08001d2c:  e0004790    .word  0xe0004790  
08001d30:  69a11c76    .word  0x69a11c76  
08001d34:  4788980d    .word  0x4788980d  float 69936.1
08001d38:  47886a21    .word  0x47886a21  float 69844.3
08001d3c:  d1f72800    .word  0xd1f72800  
08001d40:  980d69e1    .word  0x980d69e1  
08001d44:  e7db4788    .word  0xe7db4788  
08001d48:  980d69a1    .word  0x980d69a1  
08001d4c:  42a84788    .word  0x42a84788  float 84.1397
08001d50:  d1014607    .word  0xd1014607  
08001d54:  e7d31c76    .word  0xe7d31c76  
08001d58:  980d69e1    .word  0x980d69e1  
08001d5c:  1c7f4788    .word  0x1c7f4788  
08001d60:  f1bad102    .word  0xf1bad102  
08001d64:  d06f0f00    .word  0xd06f0f00  
08001d68:  6962e16b    .word  0x6962e16b  
08001d6c:  2700980b    .word  0x2700980b  
08001d70:  4639463d    .word  0x4639463d  float 11857.6
08001d74:  282a4790    .word  0x282a4790  
08001d78:  6962d104    .word  0x6962d104  
08001d7c:  2101980b    .word  0x2101980b  
08001d80:  25014790    .word  0x25014790  
08001d84:  82d0f8df    .word  0x82d0f8df  
08001d88:  980b6962    .word  0x980b6962  
08001d8c:  47902101    .word  0x47902101  float 73794
08001d90:  0130f1a0    .word  0x0130f1a0  
08001d94:  d20a290a    .word  0xd20a290a  
08001d98:  dce54547    .word  0xdce54547  
08001d9c:  0187eb07    .word  0x0187eb07  
08001da0:  0741eb00    .word  0x0741eb00  
08001da4:  d4df3f30    .word  0xd4df3f30  
08001da8:  0510f045    .word  0x0510f045  
08001dac:  06e9e7ec    .word  0x06e9e7ec  
08001db0:  f06fd401    .word  0xf06fd401  
08001db4:  286c4700    .word  0x286c4700  
08001db8:  284cd00a    .word  0x284cd00a  
08001dbc:  2868d014    .word  0x2868d014  
08001dc0:  286ad015    .word  0x286ad015  
08001dc4:  2874d00d    .word  0x2874d00d  
08001dc8:  287ad01c    .word  0x287ad01c  
08001dcc:  e01dd01a    .word  0xe01dd01a  
08001dd0:  980b6962    .word  0x980b6962  
08001dd4:  47902101    .word  0x47902101  float 73794
08001dd8:  d002286c    .word  0xd002286c  
08001ddc:  0504f045    .word  0x0504f045  
08001de0:  f045e014    .word  0xf045e014  
08001de4:  e00d0502    .word  0xe00d0502  
08001de8:  0520f045    .word  0x0520f045  
08001dec:  6962e00a    .word  0x6962e00a  
08001df0:  2101980b    .word  0x2101980b  
08001df4:  28684790    .word  0x28684790  
08001df8:  f045d002    .word  0xf045d002  
08001dfc:  e0050508    .word  0xe0050508  
08001e00:  6500f445    .word  0x6500f445  
08001e04:  980b6962    .word  0x980b6962  
08001e08:  47902101    .word  0x47902101  float 73794
08001e0c:  5701e9c4    .word  0x5701e9c4  
08001e10:  d03d2865    .word  0xd03d2865  
08001e14:  2858dc19    .word  0x2858dc19  
08001e18:  dc0cd07a    .word  0xdc0cd07a  
08001e1c:  d0372845    .word  0xd0372845  
08001e20:  2825dc04    .word  0x2825dc04  
08001e24:  2841d026    .word  0x2841d026  
08001e28:  e031d19e    .word  0xe031d19e  
08001e2c:  d02f2846    .word  0xd02f2846  
08001e30:  d1992847    .word  0xd1992847  
08001e34:  285be02c    .word  0x285be02c  
08001e38:  2861d077    .word  0x2861d077  
08001e3c:  2863d028    .word  0x2863d028  
08001e40:  2864d07c    .word  0x2864d07c  
08001e44:  e05ad123    .word  0xe05ad123  
08001e48:  286fe0f6    .word  0x286fe0f6  
08001e4c:  dc08d048    .word  0xdc08d048  
08001e50:  d01d2866    .word  0xd01d2866  
08001e54:  d01b2867    .word  0xd01b2867  
08001e58:  d0212869    .word  0xd0212869  
08001e5c:  d116286e    .word  0xd116286e  
08001e60:  2870e027    .word  0x2870e027  
08001e64:  2873d045    .word  0x2873d045  
08001e68:  2875d068    .word  0x2875d068  
08001e6c:  2878d047    .word  0x2878d047  
08001e70:  e04dd10d    .word  0xe04dd10d  
08001e74:  980d69a1    .word  0x980d69a1  
08001e78:  28254788    .word  0x28254788  
08001e7c:  f43f4605    .word  0xf43f4605  
08001e80:  69e1af69    .word  0x69e1af69  
08001e84:  4788980d    .word  0x4788980d  float 69936.1
08001e88:  f43f1c6d    .word  0xf43f1c6d  
08001e8c:  e0d8af6a    .word  0xe0d8af6a  
08001e90:  4623990d    .word  0x4623990d  float 10470.3
08001e94:  f06f466a    .word  0xf06f466a  
08001e98:  f0080001    .word  0xf0080001  
08001e9c:  e0c5f877    .word  0xe0c5f877  
08001ea0:  0040f045    .word  0x0040f045  
08001ea4:  f04f4623    .word  0xf04f4623  
08001ea8:  60600200    .word  0x60600200  
08001eac:  d43607a8    .word  0xd43607a8  
08001eb0:  07e8e03e    .word  0x07e8e03e  
08001eb4:  af47f47f    .word  0xaf47f47f  
08001eb8:  1d016820    .word  0x1d016820  
08001ebc:  68006021    .word  0x68006021  
08001ec0:  d5010529    .word  0xd5010529  
08001ec4:  e71b7006    .word  0xe71b7006  
08001ec8:  d5010729    .word  0xd5010729  
08001ecc:  e7178006    .word  0xe7178006  
08001ed0:  d50307a9    .word  0xd50307a9  
08001ed4:  e9c017f1    .word  0xe9c017f1  
08001ed8:  e7116100    .word  0xe7116100  
08001edc:  e70f6006    .word  0xe70f6006  
08001ee0:  0040f045    .word  0x0040f045  
08001ee4:  f04f4623    .word  0xf04f4623  
08001ee8:  60600208    .word  0x60600208  
08001eec:  d41607a8    .word  0xd41607a8  
08001ef0:  f640e01e    .word  0xf640e01e  
08001ef4:  ea25010e    .word  0xea25010e  
08001ef8:  60600001    .word  0x60600001  
08001efc:  f045e016    .word  0xf045e016  
08001f00:  46230040    .word  0x46230040  float 10432.1
08001f04:  020af04f    .word  0x020af04f  
08001f08:  07a86060    .word  0x07a86060  
08001f0c:  e00fd407    .word  0xe00fd407  
08001f10:  0040f045    .word  0x0040f045  
08001f14:  07a86060    .word  0x07a86060  
08001f18:  4623d508    .word  0x4623d508  float 10485.3
08001f1c:  990d2210    .word  0x990d2210  
08001f20:  0001f06f    .word  0x0001f06f  
08001f24:  8000f3af    .word  0x8000f3af  
08001f28:  e007e080    .word  0xe007e080  
08001f2c:  46232210    .word  0x46232210  float 10440.5
08001f30:  f06f990d    .word  0xf06f990d  
08001f34:  f7fe0001    .word  0xf7fe0001  
08001f38:  e077fc59    .word  0xe077fc59  
08001f3c:  0900f04f    .word  0x0900f04f  
08001f40:  464f2863    .word  0x464f2863  float 13258.1
08001f44:  464b46c8    .word  0x464b46c8  float 13009.7
08001f48:  d00246cb    .word  0xd00246cb  
08001f4c:  d006285b    .word  0xd006285b  
08001f50:  06e8e038    .word  0x06e8e038  
08001f54:  2001d401    .word  0x2001d401  
08001f58:  270160a0    .word  0x270160a0  
08001f5c:  6962e032    .word  0x6962e032  
08001f60:  b00cf8d4    .word  0xb00cf8d4  
08001f64:  2101980b    .word  0x2101980b  
08001f68:  285e4790    .word  0x285e4790  
08001f6c:  f04fd107    .word  0xf04fd107  
08001f70:  46490901    .word  0x46490901  float 12866.3
08001f74:  f8d46962    .word  0xf8d46962  
08001f78:  980bb00c    .word  0x980bb00c  
08001f7c:  69214790    .word  0x69214790  
08001f80:  2100b939    .word  0x2100b939  
08001f84:  ab03460a    .word  0xab03460a  
08001f88:  2021f843    .word  0x2021f843  
08001f8c:  29081c49    .word  0x29081c49  
08001f90:  b3d8dbfa    .word  0xb3d8dbfa  
08001f94:  b3496921    .word  0xb3496921  
08001f98:  0801f108    .word  0x0801f108  
08001f9c:  980b6962    .word  0x980b6962  
08001fa0:  47902101    .word  0x47902101  float 73794
08001fa4:  d1f4285d    .word  0xd1f4285d  
08001fa8:  0f00f1b9    .word  0x0f00f1b9  
08001fac:  2000d009    .word  0x2000d009  
08001fb0:  f851a903    .word  0xf851a903  
08001fb4:  43d22020    .word  0x43d22020  float 420.251
08001fb8:  2020f841    .word  0x2020f841  
08001fbc:  28081c40    .word  0x28081c40  
08001fc0:  ab03dbf7    .word  0xab03dbf7  
08001fc4:  28006920    .word  0x28006920  
08001fc8:  ea4f7920    .word  0xea4f7920  
08001fcc:  d01e7040    .word  0xd01e7040  
08001fd0:  4622465b    .word  0x4622465b  float 10385.6
08001fd4:  8000f8cd    .word  0x8000f8cd  
08001fd8:  9701e9cd    .word  0x9701e9cd  
08001fdc:  2800990d    .word  0x2800990d  
08001fe0:  0001f06f    .word  0x0001f06f  
08001fe4:  f3afda20    .word  0xf3afda20  
08001fe8:  e01f8000    .word  0xe01f8000  
08001fec:  aa0317c1    .word  0xaa0317c1  
08001ff0:  61d1eb00    .word  0x61d1eb00  
08001ff4:  f021114b    .word  0xf021114b  
08001ff8:  eb02011f    .word  0xeb02011f  
08001ffc:  1a410283    .word  0x1a410283  
08002000:  20016813    .word  0x20016813  
08002004:  43034088    .word  0x43034088  float 131.252
08002008:  e7c76013    .word  0xe7c76013  
0800200c:  990de019    .word  0x990de019  
08002010:  28004622    .word  0x28004622  
08002014:  0001f06f    .word  0x0001f06f  
08002018:  da029700    .word  0xda029700  
0800201c:  8000f3af    .word  0x8000f3af  
08002020:  f7fee004    .word  0xf7fee004  
08002024:  e001fc89    .word  0xe001fc89  
08002028:  8000f3af    .word  0x8000f3af  
0800202c:  da0a2800    .word  0xda0a2800  
08002030:  d1061c40    .word  0xd1061c40  
08002034:  b120980c    .word  0xb120980c  
08002038:  30fff04f    .word  0x30fff04f  
0800203c:  e8bdb00f    .word  0xe8bdb00f  
08002040:  46508ff0    .word  0x46508ff0  float 13348
08002044:  07e9e7fa    .word  0x07e9e7fa  
08002048:  f10ad101    .word  0xf10ad101  
0800204c:  44060a01    .word  0x44060a01  float 536.156
08002050:  900c2000    .word  0x900c2000  
08002054:  0000e654    .word  0x0000e654  
08002058:  0ccccccc    .word  0x0ccccccc  
0800205c:  47f0e92d    .word  0x47f0e92d  float 123346
08002060:  46164681    .word  0x46164681  float 9617.63
08002064:  4835b08a    .word  0x4835b08a  float 186050
08002068:  c80d4478    .word  0xc80d4478  float -144658
0800206c:  000de88d    .word  0x000de88d  
08002070:  44784832    .word  0x44784832  float 993.128
08002074:  ac031c80    .word  0xac031c80  
08002078:  e884c80d    .word  0xe884c80d  
0800207c:  f641000d    .word  0xf641000d  
08002080:  4408309b    .word  0x4408309b  float 544.759
08002084:  fb902137    .word  0xfb902137  
08002088:  fb90f2f1    .word  0xfb90f2f1  
0800208c:  f1a5f5f1    .word  0xf1a5f5f1  
08002090:  fb010580    .word  0xfb010580  
08002094:  3c1b0412    .word  0x3c1b0412  
08002098:  4264d502    .word  0x4264d502  float 57.208
0800209c:  e0002001    .word  0xe0002001  
080020a0:  f8df2000    .word  0xf8df2000  
080020a4:  4680a098    .word  0x4680a098  float 16464.3
080020a8:  44fa2700    .word  0x44fa2700  float 2001.22
080020ac:  0abef1aa    .word  0x0abef1aa  
080020b0:  07e0e00e    .word  0x07e0e00e  
080020b4:  4632d00a    .word  0x4632d00a  float 11444
080020b8:  eb074668    .word  0xeb074668  
080020bc:  23010147    .word  0x23010147  
080020c0:  0181eb0a    .word  0x0181eb0a  
080020c4:  fe4af000    .word  0xfe4af000  
080020c8:  0007e88d    .word  0x0007e88d  
080020cc:  1c7f1064    .word  0x1c7f1064  
080020d0:  d1ee2c00    .word  0xd1ee2c00  
080020d4:  447f4f19    .word  0x447f4f19  float 1021.24
080020d8:  e0193fae    .word  0xe0193fae  
080020dc:  d01507e8    .word  0xd01507e8  
080020e0:  1004eb07    .word  0x1004eb07  
080020e4:  0a18f10d    .word  0x0a18f10d  
080020e8:  000ee890    .word  0x000ee890  
080020ec:  000ee88a    .word  0x000ee88a  
080020f0:  42f068c0    .word  0x42f068c0  float 120.205
080020f4:  1998d101    .word  0x1998d101  
080020f8:  46329008    .word  0x46329008  float 11428
080020fc:  a9062301    .word  0xa9062301  
08002100:  f000a803    .word  0xf000a803  
08002104:  ab03fe2b    .word  0xab03fe2b  
08002108:  0007e883    .word  0x0007e883  
0800210c:  1c64106d    .word  0x1c64106d  
08002110:  d1e32d00    .word  0xd1e32d00  
08002114:  0301f04f    .word  0x0301f04f  
08002118:  46694632    .word  0x46694632  float 14929.5
0800211c:  0f00f1b8    .word  0x0f00f1b8  
08002120:  d002a803    .word  0xd002a803  
08002124:  fdf0f000    .word  0xfdf0f000  
08002128:  f000e001    .word  0xf000e001  
0800212c:  e9c9fe17    .word  0xe9c9fe17  
08002130:  f8c90100    .word  0xf8c90100  
08002134:  b00a2008    .word  0xb00a2008  
08002138:  87f0e8bd    .word  0x87f0e8bd  
0800213c:  000082a8    .word  0x000082a8  

; ======== sub_08002140  called from 800214a
08002140:  0048        ldr      r0, [pc, #0]  ; =0x20002014 SRAM
08002142:  7047        bx       lr
08002144:  20002014    .word  0x20002014  SRAM

; ======== sub_08002148  called from 8000272
08002148:  7546        mov      r5, lr
0800214a:  fff7f9ff    bl       #0x8002140
0800214e:  ae46        mov      lr, r5
08002150:  0500        movs     r5, r0
08002152:  6946        mov      r1, sp
08002154:  5346        mov      r3, sl
08002156:  20f00700    bic      r0, r0, #7
0800215a:  8546        mov      sp, r0
0800215c:  18b0        add      sp, #0x60
0800215e:  20b5        push     {r5, lr}
08002160:  fef7b2f8    bl       #0x80002c8
08002164:  bde82040    pop.w    {r5, lr}
08002168:  4ff00006    mov.w    r6, #0
0800216c:  4ff00007    mov.w    r7, #0
08002170:  4ff00008    mov.w    r8, #0
08002174:  4ff0000b    mov.w    fp, #0
08002178:  21f00701    bic      r1, r1, #7
0800217c:  ac46        mov      ip, r5
0800217e:  ace8c009    stm.w    ip!, {r6, r7, r8, fp}
08002182:  ace8c009    stm.w    ip!, {r6, r7, r8, fp}
08002186:  ace8c009    stm.w    ip!, {r6, r7, r8, fp}
0800218a:  ace8c009    stm.w    ip!, {r6, r7, r8, fp}
0800218e:  8d46        mov      sp, r1
08002190:  7047        bx       lr
08002192:  0346        mov      r3, r0
08002194:  4068        ldr      r0, [r0, #4]
08002196:  8c46        mov      ip, r1
08002198:  0028        cmp      r0, #0
0800219a:  18bf        it       ne
0800219c:  8842        cmp      r0, r1
0800219e:  3cbf        itt      lo
080021a0:  0346        mov      r3, r0
080021a2:  4068        ldr      r0, [r0, #4]
080021a4:  f8d3        blo      #0x8002198
080021a6:  1868        ldr      r0, [r3]
080021a8:  1844        add      r0, r3
080021aa:  8842        cmp      r0, r1
080021ac:  07d0        beq      #0x80021be
080021ae:  0cf10300    add.w    r0, ip, #3
080021b2:  20f00700    bic      r0, r0, #7
080021b6:  001d        adds     r0, r0, #4
080021b8:  411a        subs     r1, r0, r1
080021ba:  521a        subs     r2, r2, r1
080021bc:  0146        mov      r1, r0
080021be:  081d        adds     r0, r1, #4
080021c0:  0a60        str      r2, [r1]
080021c2:  fff7dbbc    b.w      #0x8001b7c
080021c6:  0000        movs     r0, r0
080021c8:  2de9ff4f    push.w   {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
080021cc:  1f46        mov      r7, r3
080021ce:  4ff03c09    mov.w    sb, #0x3c
080021d2:  87b0        sub      sp, #0x1c
080021d4:  4ff00042    mov.w    r2, #-0x80000000
080021d8:  dde91410    ldrd     r1, r0, [sp, #0x50]
080021dc:  01f10108    add.w    r8, r1, #1
080021e0:  ddf858a0    ldr.w    sl, [sp, #0x58]
080021e4:  02ea4050    and.w    r0, r2, r0, lsl #21
080021e8:  0390        str      r0, [sp, #0xc]
080021ea:  0020        movs     r0, #0
080021ec:  0590        str      r0, [sp, #0x14]
080021ee:  8346        mov      fp, r0
080021f0:  0546        mov      r5, r0
080021f2:  0446        mov      r4, r0
080021f4:  0490        str      r0, [sp, #0x10]
080021f6:  b969        ldr      r1, [r7, #0x18]
080021f8:  461e        subs     r6, r0, #1
080021fa:  0898        ldr      r0, [sp, #0x20]
080021fc:  8847        blx      r1
080021fe:  aaf1010a    sub.w    sl, sl, #1
08002202:  0290        str      r0, [sp, #8]
08002204:  baf1000f    cmp.w    sl, #0
08002208:  3bdd        ble      #0x8002282
0800220a:  0298        ldr      r0, [sp, #8]
0800220c:  2e28        cmp      r0, #0x2e
0800220e:  15d0        beq      #0x800223c
08002210:  1021        movs     r1, #0x10
08002212:  fff748f9    bl       #0x80014a6
08002216:  0028        cmp      r0, #0
08002218:  2edb        blt      #0x8002278
0800221a:  4ff0010b    mov.w    fp, #1
0800221e:  0599        ldr      r1, [sp, #0x14]
08002220:  0143        orrs     r1, r0
08002222:  17d0        beq      #0x8002254
08002224:  b9f1000f    cmp.w    sb, #0
08002228:  0bdb        blt      #0x8002242
0800222a:  4a46        mov      r2, sb
0800222c:  c117        asrs     r1, r0, #0x1f
0800222e:  00f046fa    bl       #0x80026be
08002232:  0543        orrs     r5, r0
08002234:  0c43        orrs     r4, r1
08002236:  a9f10409    sub.w    sb, sb, #4
0800223a:  05e0        b        #0x8002248
0800223c:  0120        movs     r0, #1
0800223e:  0490        str      r0, [sp, #0x10]
08002240:  0be0        b        #0x800225a
08002242:  08b1        cbz      r0, #0x8002248
08002244:  45f00105    orr      r5, r5, #1
08002248:  0120        movs     r0, #1
0800224a:  0590        str      r0, [sp, #0x14]
0800224c:  0498        ldr      r0, [sp, #0x10]
0800224e:  20b9        cbnz     r0, #0x800225a
08002250:  361d        adds     r6, r6, #4
08002252:  02e0        b        #0x800225a
08002254:  0498        ldr      r0, [sp, #0x10]
08002256:  00b1        cbz      r0, #0x800225a
08002258:  361f        subs     r6, r6, #4
0800225a:  b969        ldr      r1, [r7, #0x18]
0800225c:  0898        ldr      r0, [sp, #0x20]
0800225e:  08f10108    add.w    r8, r8, #1
08002262:  8847        blx      r1
08002264:  bbf1000f    cmp.w    fp, #0
08002268:  aaf1010a    sub.w    sl, sl, #1
0800226c:  0290        str      r0, [sp, #8]
0800226e:  c9d0        beq      #0x8002204
08002270:  0999        ldr      r1, [sp, #0x24]
08002272:  c1f80080    str.w    r8, [r1]
08002276:  c5e7        b        #0x8002204
08002278:  0298        ldr      r0, [sp, #8]
0800227a:  7028        cmp      r0, #0x70
0800227c:  08d0        beq      #0x8002290
0800227e:  5028        cmp      r0, #0x50
08002280:  06d0        beq      #0x8002290
08002282:  f969        ldr      r1, [r7, #0x1c]
08002284:  0898        ldr      r0, [sp, #0x20]
08002286:  8847        blx      r1
08002288:  bbf1000f    cmp.w    fp, #0
0800228c:  14d0        beq      #0x80022b8
0800228e:  4fe0        b        #0x8002330
08002290:  0020        movs     r0, #0
08002292:  0290        str      r0, [sp, #8]
08002294:  0120        movs     r0, #1
08002296:  bbf1000f    cmp.w    fp, #0
0800229a:  0490        str      r0, [sp, #0x10]
0800229c:  09d0        beq      #0x80022b2
0800229e:  b969        ldr      r1, [r7, #0x18]
080022a0:  0898        ldr      r0, [sp, #0x20]
080022a2:  08f10108    add.w    r8, r8, #1
080022a6:  8847        blx      r1
080022a8:  aaf10109    sub.w    sb, sl, #1
080022ac:  b9f1000f    cmp.w    sb, #0
080022b0:  07dc        bgt      #0x80022c2
080022b2:  f969        ldr      r1, [r7, #0x1c]
080022b4:  0898        ldr      r0, [sp, #0x20]
080022b6:  8847        blx      r1
080022b8:  6ff00100    mvn      r0, #1
080022bc:  0bb0        add      sp, #0x2c
080022be:  bde8f08f    pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
080022c2:  2b28        cmp      r0, #0x2b
080022c4:  04d0        beq      #0x80022d0
080022c6:  2d28        cmp      r0, #0x2d
080022c8:  0cd1        bne      #0x80022e4
080022ca:  4ff0ff30    mov.w    r0, #-1
080022ce:  0490        str      r0, [sp, #0x10]
080022d0:  b969        ldr      r1, [r7, #0x18]
080022d2:  0898        ldr      r0, [sp, #0x20]
080022d4:  08f10108    add.w    r8, r8, #1
080022d8:  8847        blx      r1
080022da:  a9f10109    sub.w    sb, sb, #1
080022de:  b9f1000f    cmp.w    sb, #0
080022e2:  e6dd        ble      #0x80022b2
080022e4:  411c        adds     r1, r0, #1
080022e6:  e4d0        beq      #0x80022b2
080022e8:  0a21        movs     r1, #0xa
080022ea:  fff7dcf8    bl       #0x80014a6
080022ee:  0028        cmp      r0, #0
080022f0:  dfdb        blt      #0x80022b2
080022f2:  0299        ldr      r1, [sp, #8]
080022f4:  08f10108    add.w    r8, r8, #1
080022f8:  01eb8101    add.w    r1, r1, r1, lsl #2
080022fc:  00eb4100    add.w    r0, r0, r1, lsl #1
08002300:  0290        str      r0, [sp, #8]
08002302:  b969        ldr      r1, [r7, #0x18]
08002304:  0898        ldr      r0, [sp, #0x20]
08002306:  8847        blx      r1
08002308:  0a21        movs     r1, #0xa
0800230a:  fff7ccf8    bl       #0x80014a6
0800230e:  099a        ldr      r2, [sp, #0x24]
08002310:  a9f10109    sub.w    sb, sb, #1
08002314:  b9f1000f    cmp.w    sb, #0
08002318:  c2f80080    str.w    r8, [r2]
0800231c:  01dd        ble      #0x8002322
0800231e:  0028        cmp      r0, #0
08002320:  e7da        bge      #0x80022f2
08002322:  f969        ldr      r1, [r7, #0x1c]
08002324:  0898        ldr      r0, [sp, #0x20]
08002326:  8847        blx      r1
08002328:  0499        ldr      r1, [sp, #0x10]
0800232a:  0298        ldr      r0, [sp, #8]
0800232c:  00fb0166    mla      r6, r0, r1, r6
08002330:  55ea0400    orrs.w   r0, r5, r4
08002334:  04d0        beq      #0x8002340
08002336:  04f04041    and      r1, r4, #0xc0000000
0800233a:  0900        movs     r1, r1
0800233c:  02d0        beq      #0x8002344
0800233e:  06e0        b        #0x800234e
08002340:  0398        ldr      r0, [sp, #0xc]
08002342:  98e0        b        #0x8002476
08002344:  a400        lsls     r4, r4, #2
08002346:  44ea9574    orr.w    r4, r4, r5, lsr #30
0800234a:  ad00        lsls     r5, r5, #2
0800234c:  b61e        subs     r6, r6, #2
0800234e:  04f00041    and      r1, r4, #0x80000000
08002352:  0800        movs     r0, r1
08002354:  02d1        bne      #0x800235c
08002356:  6d19        adds     r5, r5, r5
08002358:  6441        adcs     r4, r4
0800235a:  761e        subs     r6, r6, #1
0800235c:  1598        ldr      r0, [sp, #0x54]
0800235e:  10f0240f    tst.w    r0, #0x24
08002362:  03d0        beq      #0x800236c
08002364:  4ff00b09    mov.w    sb, #0xb
08002368:  5c48        ldr      r0, [pc, #0x170]  ; =0xfffffc02 
0800236a:  03e0        b        #0x8002374
0800236c:  4ff02809    mov.w    sb, #0x28
08002370:  6ff07d00    mvn      r0, #0x7d
08002374:  8246        mov      sl, r0
08002376:  5645        cmp      r6, sl
08002378:  07da        bge      #0x800238a
0800237a:  aaeb0601    sub.w    r1, sl, r6
0800237e:  8944        add      sb, r1
08002380:  b9f1410f    cmp.w    sb, #0x41
08002384:  01dd        ble      #0x800238a
08002386:  4ff04109    mov.w    sb, #0x41
0800238a:  0120        movs     r0, #1
0800238c:  0021        movs     r1, #0
0800238e:  a9f10102    sub.w    r2, sb, #1
08002392:  00f094f9    bl       #0x80026be
08002396:  0246        mov      r2, r0
08002398:  2840        ands     r0, r5
0800239a:  0b46        mov      r3, r1
0800239c:  2140        ands     r1, r4
0800239e:  0843        orrs     r0, r1
080023a0:  01d0        beq      #0x80023a6
080023a2:  0121        movs     r1, #1
080023a4:  00e0        b        #0x80023a8
080023a6:  0021        movs     r1, #0
080023a8:  501e        subs     r0, r2, #1
080023aa:  0291        str      r1, [sp, #8]
080023ac:  43f1ff31    adc      r1, r3, #-1
080023b0:  2840        ands     r0, r5
080023b2:  2140        ands     r1, r4
080023b4:  0843        orrs     r0, r1
080023b6:  01d0        beq      #0x80023bc
080023b8:  0120        movs     r0, #1
080023ba:  00e0        b        #0x80023be
080023bc:  0020        movs     r0, #0
080023be:  0299        ldr      r1, [sp, #8]
080023c0:  8346        mov      fp, r0
080023c2:  51ea0b01    orrs.w   r1, r1, fp
080023c6:  4fd0        beq      #0x8002468
080023c8:  0021        movs     r1, #0
080023ca:  0846        mov      r0, r1
080023cc:  4ff00000    mov.w    r0, #0
080023d0:  0399        ldr      r1, [sp, #0xc]
080023d2:  00f44000    and      r0, r0, #0xc00000
080023d6:  39b1        cbz      r1, #0x80023e8
080023d8:  00eb8000    add.w    r0, r0, r0, lsl #2
080023dc:  4ff44001    mov.w    r1, #0xc00000
080023e0:  00ebd070    add.w    r0, r0, r0, lsr #31
080023e4:  01ea6000    and.w    r0, r1, r0, asr #1
080023e8:  8015        asrs     r0, r0, #0x16
080023ea:  0128        cmp      r0, #1
080023ec:  02dd        ble      #0x80023f4
080023ee:  4ff0ff30    mov.w    r0, #-1
080023f2:  00e0        b        #0x80023f6
080023f4:  13d0        beq      #0x800241e
080023f6:  401c        adds     r0, r0, #1
080023f8:  36d0        beq      #0x8002468
080023fa:  0298        ldr      r0, [sp, #8]
080023fc:  60b3        cbz      r0, #0x8002458
080023fe:  bbf1000f    cmp.w    fp, #0
08002402:  0cd1        bne      #0x800241e
08002404:  4a46        mov      r2, sb
08002406:  0120        movs     r0, #1
08002408:  0021        movs     r1, #0
0800240a:  00f058f9    bl       #0x80026be
0800240e:  2840        ands     r0, r5
08002410:  2140        ands     r1, r4
08002412:  0843        orrs     r0, r1
08002414:  01d0        beq      #0x800241a
08002416:  0120        movs     r0, #1
08002418:  00e0        b        #0x800241c
0800241a:  0020        movs     r0, #0
0800241c:  e0b1        cbz      r0, #0x8002458
0800241e:  0120        movs     r0, #1
08002420:  4a46        mov      r2, sb
08002422:  0021        movs     r1, #0
08002424:  00f04bf9    bl       #0x80026be
08002428:  0346        mov      r3, r0
0800242a:  4019        adds     r0, r0, r5
0800242c:  0a46        mov      r2, r1
0800242e:  6141        adcs     r1, r4
08002430:  2d1a        subs     r5, r5, r0
08002432:  8c41        sbcs     r4, r1
08002434:  11d3        blo      #0x800245a
08002436:  b9f1400f    cmp.w    sb, #0x40
0800243a:  09dd        ble      #0x8002450
0800243c:  1598        ldr      r0, [sp, #0x54]
0800243e:  10f0240f    tst.w    r0, #0x24
08002442:  02d0        beq      #0x800244a
08002444:  aaf13406    sub.w    r6, sl, #0x34
08002448:  03e0        b        #0x8002452
0800244a:  aaf11706    sub.w    r6, sl, #0x17
0800244e:  00e0        b        #0x8002452
08002450:  761c        adds     r6, r6, #1
08002452:  0025        movs     r5, #0
08002454:  4ff00044    mov.w    r4, #-0x80000000
08002458:  06e0        b        #0x8002468
0800245a:  5b1e        subs     r3, r3, #1
0800245c:  42f1ff32    adc      r2, r2, #-1
08002460:  20ea0305    bic.w    r5, r0, r3
08002464:  21ea0204    bic.w    r4, r1, r2
08002468:  caf10100    rsb.w    r0, sl, #1
0800246c:  b042        cmp      r0, r6
0800246e:  06da        bge      #0x800247e
08002470:  1b49        ldr      r1, [pc, #0x6c]  ; =0x7ff00000 
08002472:  0398        ldr      r0, [sp, #0xc]
08002474:  0843        orrs     r0, r1
08002476:  0190        str      r0, [sp, #4]
08002478:  0020        movs     r0, #0
0800247a:  0090        str      r0, [sp]
0800247c:  0ee0        b        #0x800249c
0800247e:  039a        ldr      r2, [sp, #0xc]
08002480:  c4f3d321    ubfx     r1, r4, #0xb, #0x14
08002484:  e80a        lsrs     r0, r5, #0xb
08002486:  0a43        orrs     r2, r1
08002488:  1649        ldr      r1, [pc, #0x58]  ; =0x3ff00000 float 1.875
0800248a:  40ea4450    orr.w    r0, r0, r4, lsl #21
0800248e:  0a43        orrs     r2, r1
08002490:  3146        mov      r1, r6
08002492:  cde90002    strd     r0, r2, [sp]
08002496:  6846        mov      r0, sp
08002498:  03f06af8    bl       #0x8005570
0800249c:  1598        ldr      r0, [sp, #0x54]
0800249e:  10f0240f    tst.w    r0, #0x24
080024a2:  0bd0        beq      #0x80024bc
080024a4:  1598        ldr      r0, [sp, #0x54]
080024a6:  c007        lsls     r0, r0, #0x1f
080024a8:  15d1        bne      #0x80024d6
080024aa:  3868        ldr      r0, [r7]
080024ac:  dde90012    ldrd     r1, r2, [sp]
080024b0:  031d        adds     r3, r0, #4
080024b2:  3b60        str      r3, [r7]
080024b4:  0068        ldr      r0, [r0]
080024b6:  c0e90012    strd     r1, r2, [r0]
080024ba:  0ce0        b        #0x80024d6
080024bc:  02a8        add      r0, sp, #8
080024be:  6946        mov      r1, sp
080024c0:  02f03cff    bl       #0x800533c
080024c4:  1598        ldr      r0, [sp, #0x54]
080024c6:  c007        lsls     r0, r0, #0x1f
080024c8:  05d1        bne      #0x80024d6
080024ca:  3868        ldr      r0, [r7]
080024cc:  029a        ldr      r2, [sp, #8]
080024ce:  011d        adds     r1, r0, #4
080024d0:  3960        str      r1, [r7]
080024d2:  0068        ldr      r0, [r0]
080024d4:  0260        str      r2, [r0]
080024d6:  4046        mov      r0, r8
080024d8:  f0e6        b        #0x80022bc
080024da:  0000        .short 0x0000
080024dc:  fffffc02    .word  0xfffffc02  
080024e0:  7ff00000    .word  0x7ff00000  
080024e4:  3ff00000    .word  0x3ff00000  float 1.875
080024e8:  4fffe92d    .word  0x4fffe92d  
080024ec:  461d4692    .word  0x461d4692  float 10065.6
080024f0:  f04fb085    .word  0xf04fb085  
080024f4:  e9dd4100    .word  0xe9dd4100  
080024f8:  e9dd4b12    .word  0xe9dd4b12  
080024fc:  1e7f7214    .word  0x1e7f7214  
08002500:  504bea01    .word  0x504bea01  
08002504:  f0404941    .word  0xf0404941  
08002508:  ea4049ff    .word  0xea4049ff  
0800250c:  21000801    .word  0x21000801  
08002510:  0020f022    .word  0x0020f022  
08002514:  91042849    .word  0x91042849  
08002518:  284ed002    .word  0x284ed002  
0800251c:  e04cd028    .word  0xe04cd028  
08002520:  2601a03b    .word  0x2601a03b  
08002524:  e88dc807    .word  0xe88dc807  
08002528:  69a90007    .word  0x69a90007  
0800252c:  1c649806    .word  0x1c649806  
08002530:  1e7f4788    .word  0x1e7f4788  
08002534:  d4064601    .word  0xd4064601  
08002538:  0006f81d    .word  0x0006f81d  
0800253c:  f021b118    .word  0xf021b118  
08002540:  42810120    .word  0x42810120  float 64.5022
08002544:  69e9d00b    .word  0x69e9d00b  
08002548:  47889806    .word  0x47889806  float 69936
0800254c:  d0342e03    .word  0xd0342e03  
08002550:  d0322e08    .word  0xd0322e08  
08002554:  0001f06f    .word  0x0001f06f  
08002558:  e8bdb009    .word  0xe8bdb009  
0800255c:  1c768ff0    .word  0x1c768ff0  
08002560:  d0012e03    .word  0xd0012e03  
08002564:  d1e02e08    .word  0xd1e02e08  
08002568:  f8ca1c60    .word  0xf8ca1c60  
0800256c:  e7dc0000    .word  0xe7dc0000  
08002570:  980669a9    .word  0x980669a9  
08002574:  47881c64    .word  0x47881c64  float 69688.8
08002578:  d42a1e7f    .word  0xd42a1e7f  
0800257c:  0020f020    .word  0x0020f020  
08002580:  d1262841    .word  0xd1262841  
08002584:  980669a9    .word  0x980669a9  
08002588:  47881c64    .word  0x47881c64  float 69688.8
0800258c:  d4201e7f    .word  0xd4201e7f  
08002590:  0020f020    .word  0x0020f020  
08002594:  d11c284e    .word  0xd11c284e  
08002598:  980669a9    .word  0x980669a9  
0800259c:  47881c64    .word  0x47881c64  float 69688.8
080025a0:  f4481e7f    .word  0xf4481e7f  
080025a4:  f4492800    .word  0xf4492800  
080025a8:  f8ca0980    .word  0xf8ca0980  
080025ac:  d4014000    .word  0xd4014000  
080025b0:  d0062828    .word  0xd0062828  
080025b4:  980669e9    .word  0x980669e9  
080025b8:  ea5f4788    .word  0xea5f4788  
080025bc:  d01270cb    .word  0xd01270cb  
080025c0:  69a9e022    .word  0x69a9e022  
080025c4:  1c649806    .word  0x1c649806  
080025c8:  1e7f4788    .word  0x1e7f4788  
080025cc:  2800d401    .word  0x2800d401  
080025d0:  69e9da03    .word  0x69e9da03  
080025d4:  47889806    .word  0x47889806  float 69936
080025d8:  2829e7bc    .word  0x2829e7bc  
080025dc:  1c64d1f1    .word  0x1c64d1f1  
080025e0:  4000f8ca    .word  0x4000f8ca  float 2.01518
080025e4:  f01be7e9    .word  0xf01be7e9  
080025e8:  d0070f24    .word  0xd0070f24  
080025ec:  99046828    .word  0x99046828  
080025f0:  602b1d03    .word  0x602b1d03  
080025f4:  e9c06800    .word  0xe9c06800  
080025f8:  e0051800    .word  0xe0051800  
080025fc:  1d026828    .word  0x1d026828  
08002600:  6800602a    .word  0x6800602a  
08002604:  9000f8c0    .word  0x9000f8c0  
08002608:  e7a54620    .word  0xe7a54620  
0800260c:  7ff00000    .word  0x7ff00000  
08002610:  49464e49    .word  0x49464e49  float 812261
08002614:  5954494e    .word  0x5954494e  
08002618:  00000000    .word  0x00000000  

; ======== sub_0800261c  called from 8000280
0800261c:  10b5        push     {r4, lr}
0800261e:  0446        mov      r4, r0
08002620:  aff30080    nop.w    
08002624:  2046        mov      r0, r4
08002626:  bde81040    pop.w    {r4, lr}
0800262a:  fdf72bbe    b.w      #0x8000284

; ======== sub_0800262e  called from 8001b36
0800262e:  10b5        push     {r4, lr}
08002630:  00f05ef8    bl       #0x80026f0
08002634:  bde81040    pop.w    {r4, lr}
08002638:  00f054b8    b.w      #0x80026e4

; ======== sub_0800263c  called from 80092cc,80092f8
0800263c:  4ff0013c    mov.w    ip, #0x1010101
08002640:  50f8042b    ldr      r2, [r0], #4
08002644:  51f8043b    ldr      r3, [r1], #4
08002648:  9a42        cmp      r2, r3
0800264a:  21d1        bne      #0x8002690
0800264c:  a2eb0c03    sub.w    r3, r2, ip
08002650:  9343        bics     r3, r2
08002652:  13eacc13    ands.w   r3, r3, ip, lsl #7
08002656:  17d1        bne      #0x8002688
08002658:  50f8042b    ldr      r2, [r0], #4
0800265c:  51f8043b    ldr      r3, [r1], #4
08002660:  9a42        cmp      r2, r3
08002662:  15d1        bne      #0x8002690
08002664:  a2eb0c03    sub.w    r3, r2, ip
08002668:  9343        bics     r3, r2
0800266a:  13eacc13    ands.w   r3, r3, ip, lsl #7
0800266e:  0bd1        bne      #0x8002688
08002670:  50f8042b    ldr      r2, [r0], #4
08002674:  51f8043b    ldr      r3, [r1], #4
08002678:  9a42        cmp      r2, r3
0800267a:  09d1        bne      #0x8002690
0800267c:  a2eb0c03    sub.w    r3, r2, ip
08002680:  9343        bics     r3, r2
08002682:  13eacc13    ands.w   r3, r3, ip, lsl #7
08002686:  dbd0        beq      #0x8002640
08002688:  4ff00000    mov.w    r0, #0
0800268c:  7047        bx       lr
0800268e:  bf00        .short 0xbf00
08002690:  d01a        subs     r0, r2, r3
08002692:  01ba        rev      r1, r0
08002694:  b1fa81f1    clz      r1, r1
08002698:  01f01801    and      r1, r1, #0x18
0800269c:  22fa01f0    lsr.w    r0, r2, r1
080026a0:  cb40        lsrs     r3, r1
080026a2:  c1f12001    rsb.w    r1, r1, #0x20
080026a6:  dbb2        uxtb     r3, r3
080026a8:  c0b2        uxtb     r0, r0
080026aa:  c01a        subs     r0, r0, r3
080026ac:  2cfa01f3    lsr.w    r3, ip, r1
080026b0:  d11a        subs     r1, r2, r3
080026b2:  9143        bics     r1, r2
080026b4:  11eac311    ands.w   r1, r1, r3, lsl #7
080026b8:  e6d1        bne      #0x8002688
080026ba:  7047        bx       lr
080026bc:  4770        .short 0x4770

; ======== sub_080026be  called from 800222e,8002392,800240a,8002424
080026be:  b2f12003    subs.w   r3, r2, #0x20
080026c2:  0ad5        bpl      #0x80026da
080026c4:  c2f12003    rsb.w    r3, r2, #0x20
080026c8:  01fa02f1    lsl.w    r1, r1, r2
080026cc:  20fa03f3    lsr.w    r3, r0, r3
080026d0:  00fa02f0    lsl.w    r0, r0, r2
080026d4:  41ea0301    orr.w    r1, r1, r3
080026d8:  7047        bx       lr
080026da:  00fa03f1    lsl.w    r1, r0, r3
080026de:  4ff00000    mov.w    r0, #0
080026e2:  7047        bx       lr
080026e4:  0028        cmp      r0, #0
080026e6:  01d0        beq      #0x80026ec
080026e8:  00f02ab8    b.w      #0x8002740
080026ec:  7047        bx       lr
080026ee:  0000        .short 0x0000

; ======== sub_080026f0  called from 8002630
080026f0:  10b5        push     {r4, lr}
080026f2:  0128        cmp      r0, #1
080026f4:  05d0        beq      #0x8002702
080026f6:  0021        movs     r1, #0
080026f8:  03a0        adr      r0, #0xc
080026fa:  00f027f8    bl       #0x800274c
080026fe:  0120        movs     r0, #1
08002700:  10bd        pop      {r4, pc}
08002702:  09a1        adr      r1, #0x24
08002704:  f8e7        b        #0x80026f8
08002706:  0000        .short 0x0000
08002708:  52474953    .word  0x52474953  
0800270c:  4d454d54    .word  0x4d454d54  float 2.06886e+08
08002710:  754f203a    .word  0x754f203a  
08002714:  666f2074    .word  0x666f2074  
08002718:  61656820    .word  0x61656820  
0800271c:  656d2070    .word  0x656d2070  
08002720:  79726f6d    .word  0x79726f6d  
08002724:  00000000    .word  0x00000000  
08002728:  6548203a    .word  0x6548203a  
0800272c:  6d207061    .word  0x6d207061  
08002730:  726f6d65    .word  0x726f6d65  
08002734:  6f632079    .word  0x6f632079  
08002738:  70757272    .word  0x70757272  
0800273c:  00646574    .word  0x00646574  

; ======== sub_08002740  called from 800028c
08002740:  0149        ldr      r1, [pc, #4]  ; =0x20026 
08002742:  1820        movs     r0, #0x18
08002744:  abbe        bkpt     #0xab
08002746:  fee7        b        #0x8002746
08002748:  00020026    .word  0x00020026  

; ======== sub_0800274c  called from 80026fa
0800274c:  70b5        push     {r4, r5, r6, lr}
0800274e:  0546        mov      r5, r0
08002750:  0c46        mov      r4, r1
08002752:  0a20        movs     r0, #0xa
08002754:  00e0        b        #0x8002758
08002756:  6d1c        adds     r5, r5, #1
08002758:  00f011f8    bl       #0x800277e
0800275c:  35b1        cbz      r5, #0x800276c
0800275e:  2878        ldrb     r0, [r5]
08002760:  0028        cmp      r0, #0
08002762:  f8d1        bne      #0x8002756
08002764:  02e0        b        #0x800276c
08002766:  641c        adds     r4, r4, #1
08002768:  00f009f8    bl       #0x800277e
0800276c:  14b1        cbz      r4, #0x8002774
0800276e:  2078        ldrb     r0, [r4]
08002770:  0028        cmp      r0, #0
08002772:  f8d1        bne      #0x8002766
08002774:  bde87040    pop.w    {r4, r5, r6, lr}
08002778:  0a20        movs     r0, #0xa
0800277a:  aff30080    nop.w    

; ======== sub_0800277e  called from 8002758,8002768
0800277e:  08b5        push     {r3, lr}
08002780:  6946        mov      r1, sp
08002782:  8df80000    strb.w   r0, [sp]
08002786:  0320        movs     r0, #3
08002788:  abbe        bkpt     #0xab
0800278a:  08bd        pop      {r3, pc}
0800278c:  0c40ea5f    .word  0x0c40ea5f  
08002790:  f091bf08    .word  0xf091bf08  
08002794:  ea4f0f00    .word  0xea4f0f00  
08002798:  ea4f238c    .word  0xea4f238c  
0800279c:  ea4322c1    .word  0xea4322c1  
080027a0:  ea4f5151    .word  0xea4f5151  
080027a4:  bf18501c    .word  0xbf18501c  float -0.594972
080027a8:  40f0f500    .word  0x40f0f500  float 7.52991
080027ac:  0030ea4f    .word  0x0030ea4f  
080027b0:  f041bf18    .word  0xf041bf18  
080027b4:  ea5f4100    .word  0xea5f4100  
080027b8:  f0005c6c    .word  0xf0005c6c  
080027bc:  f1bc8029    .word  0xf1bc8029  
080027c0:  bf083fff    .word  0xbf083fff  float -0.532227
080027c4:  4080f040    .word  0x4080f040  float 4.02933
080027c8:  0c134770    .word  0x0c134770  
080027cc:  0412bf06    .word  0x0412bf06  
080027d0:  0c10f04f    .word  0x0c10f04f  
080027d4:  0c00f04f    .word  0x0c00f04f  
080027d8:  bf040e13    .word  0xbf040e13  float -0.51584
080027dc:  f10c0212    .word  0xf10c0212  
080027e0:  0f130c08    .word  0x0f130c08  
080027e4:  0112bf04    .word  0x0112bf04  
080027e8:  0c04f10c    .word  0x0c04f10c  
080027ec:  bf040f93    .word  0xbf040f93  float -0.515863
080027f0:  f10c0092    .word  0xf10c0092  
080027f4:  0fd30c02    .word  0x0fd30c02  
080027f8:  0052bf04    .word  0x0052bf04  
080027fc:  0c01f10c    .word  0x0c01f10c  
08002800:  f04f4611    .word  0xf04f4611  
08002804:  f1a00200    .word  0xf1a00200  
08002808:  eba0001f    .word  0xeba0001f  
0800280c:  4770000c    .word  0x4770000c  float 61440
08002810:  4f00f011    .word  0x4f00f011  
08002814:  4770bf08    .word  0x4770bf08  float 61631
08002818:  4100f031    .word  0x4100f031  float 8.05864
0800281c:  afd5f43f    .word  0xafd5f43f  
08002820:  bf060c0b    .word  0xbf060c0b  float -0.523621
08002824:  f04f0409    .word  0xf04f0409  
08002828:  f04f0c10    .word  0xf04f0c10  
0800282c:  0e0b0c00    .word  0x0e0b0c00  
08002830:  0209bf04    .word  0x0209bf04  
08002834:  0c08f10c    .word  0x0c08f10c  
08002838:  bf040f0b    .word  0xbf040f0b  float -0.515855
0800283c:  f10c0109    .word  0xf10c0109  
08002840:  0f8b0c04    .word  0x0f8b0c04  
08002844:  0089bf04    .word  0x0089bf04  
08002848:  0c02f10c    .word  0x0c02f10c  
0800284c:  bf040fcb    .word  0xbf040fcb  float -0.515866
08002850:  f10c0049    .word  0xf10c0049  
08002854:  f1cc0c01    .word  0xf1cc0c01  
08002858:  eba00320    .word  0xeba00320  
0800285c:  fa22000c    .word  0xfa22000c  
08002860:  fa02f303    .word  0xfa02f303  
08002864:  ea41f20c    .word  0xea41f20c  
08002868:  f1000103    .word  0xf1000103  
0800286c:  47700001    .word  0x47700001  float 61440
08002870:  4c7ff020    .word  0x4c7ff020  float 6.70926e+07
08002874:  0003ea80    .word  0x0003ea80  
08002878:  477ff023    .word  0x477ff023  float 65520.1
0800287c:  0307ebac    .word  0x0307ebac  
08002880:  537cf503    .word  0x537cf503  
08002884:  4000f000    .word  0x4000f000  float 2.01465
08002888:  03fff103    .word  0x03fff103  
0800288c:  4980e92d    .word  0x4980e92d  float 1.05604e+06
08002890:  4b15ea4f    .word  0x4b15ea4f  float 9.82485e+06
08002894:  ea4fb409    .word  0xea4fb409  
08002898:  ea254314    .word  0xea254314  
0800289c:  ea244e0b    .word  0xea244e0b  
080028a0:  f20f4803    .word  0xf20f4803  
080028a4:  eb062604    .word  0xeb062604  
080028a8:  08492713    .word  0x08492713  
080028ac:  ea5f783e    .word  0xea5f783e  
080028b0:  fb030232    .word  0xfb030232  
080028b4:  f5c76706    .word  0xf5c76706  
080028b8:  fb070700    .word  0xfb070700  
080028bc:  ea4ff606    .word  0xea4ff606  
080028c0:  ea4f3754    .word  0xea4f3754  
080028c4:  f10646d6    .word  0xf10646d6  
080028c8:  fb070602    .word  0xfb070602  
080028cc:  f1cc6c06    .word  0xf1cc6c06  
080028d0:  ea4f5c00    .word  0xea4f5c00  
080028d4:  ea2c471c    .word  0xea2c471c  
080028d8:  fb074c07    .word  0xfb074c07  
080028dc:  fb0cf406    .word  0xfb0cf406  
080028e0:  eb04f506    .word  0xeb04f506  
080028e4:  ea4f4615    .word  0xea4f4615  
080028e8:  bf341696    .word  0xbf341696  float -0.70347
080028ec:  f04f2000    .word  0xf04f2000  
080028f0:  ea4f4000    .word  0xea4f4000  
080028f4:  fb0637d1    .word  0xfb0637d1  
080028f8:  ea4ffc07    .word  0xea4ffc07  
080028fc:  fb0c4c1c    .word  0xfb0c4c1c  
08002900:  1bd2f70b    .word  0x1bd2f70b  
08002904:  f70cfb03    .word  0xf70cfb03  
08002908:  0107eb61    .word  0x0107eb61  
0800290c:  f70efb0c    .word  0xf70efb0c  
08002910:  4007ebb0    .word  0x4007ebb0  float 2.12376
08002914:  4217eb72    .word  0x4217eb72  float 37.9799
08002918:  f708fb0c    .word  0xf708fb0c  
0800291c:  eba2bf34    .word  0xeba2bf34  
08002920:  ebb24207    .word  0xebb24207  
08002924:  eb614207    .word  0xeb614207  
08002928:  ea4f4117    .word  0xea4f4117  
0800292c:  ea4f440c    .word  0xea4f440c  
08002930:  fb060791    .word  0xfb060791  
08002934:  ea4ffc07    .word  0xea4ffc07  
08002938:  fb0c4c1c    .word  0xfb0c4c1c  
0800293c:  ebb0f70b    .word  0xebb0f70b  
08002940:  eb7240c7    .word  0xeb7240c7  
08002944:  fb033257    .word  0xfb033257  
08002948:  bf34f70c    .word  0xbf34f70c  float -0.706895
0800294c:  42c7eba2    .word  0x42c7eba2  float 99.9602
08002950:  42c7ebb2    .word  0x42c7ebb2  float 99.9603
08002954:  3157eb61    .word  0x3157eb61  
08002958:  f70efb0c    .word  0xf70efb0c  
0800295c:  00c7ebb0    .word  0x00c7ebb0  
08002960:  7257eb72    .word  0x7257eb72  
08002964:  f708fb0c    .word  0xf708fb0c  
08002968:  eba2bf34    .word  0xeba2bf34  
0800296c:  ebb202c7    .word  0xebb202c7  
08002970:  eb6102c7    .word  0xeb6102c7  
08002974:  9f037157    .word  0x9f037157  
08002978:  6181ea4f    .word  0x6181ea4f  
0800297c:  1192ea41    .word  0x1192ea41  
08002980:  04cceb04    .word  0x04cceb04  
08002984:  37d1ea4f    .word  0x37d1ea4f  
08002988:  6282ea4f    .word  0x6282ea4f  
0800298c:  fc07fb06    .word  0xfc07fb06  
08002990:  1290ea42    .word  0x1290ea42  
08002994:  6080ea4f    .word  0x6080ea4f  
08002998:  4c1cea4f    .word  0x4c1cea4f  float 4.11344e+07
0800299c:  f70bfb0c    .word  0xf70bfb0c  
080029a0:  fb031bd2    .word  0xfb031bd2  
080029a4:  eb61f70c    .word  0xeb61f70c  
080029a8:  fb0c0107    .word  0xfb0c0107  
080029ac:  ebb0f70e    .word  0xebb0f70e  
080029b0:  eb724007    .word  0xeb724007  
080029b4:  fb0c4217    .word  0xfb0c4217  
080029b8:  bf34f708    .word  0xbf34f708  float -0.706894
080029bc:  4207eba2    .word  0x4207eba2  float 33.9801
080029c0:  4207ebb2    .word  0x4207ebb2  float 33.9802
080029c4:  4117eb61    .word  0x4117eb61  float 9.49497
080029c8:  558cea4f    .word  0x558cea4f  
080029cc:  0791ea4f    .word  0x0791ea4f  
080029d0:  249ceb04    .word  0x249ceb04  
080029d4:  fc07fb06    .word  0xfc07fb06  
080029d8:  4c1cea4f    .word  0x4c1cea4f  float 4.11344e+07
080029dc:  f70bfb0c    .word  0xf70bfb0c  
080029e0:  40c7ebb0    .word  0x40c7ebb0  float 6.24752
080029e4:  3257eb72    .word  0x3257eb72  
080029e8:  f70cfb03    .word  0xf70cfb03  
080029ec:  eba2bf34    .word  0xeba2bf34  
080029f0:  ebb242c7    .word  0xebb242c7  
080029f4:  eb6142c7    .word  0xeb6142c7  
080029f8:  fb0c3157    .word  0xfb0c3157  
080029fc:  ebb0f70e    .word  0xebb0f70e  
08002a00:  eb7200c7    .word  0xeb7200c7  
08002a04:  fb0c7257    .word  0xfb0c7257  
08002a08:  bf34f708    .word  0xbf34f708  float -0.706894
08002a0c:  02c7eba2    .word  0x02c7eba2  
08002a10:  02c7ebb2    .word  0x02c7ebb2  
08002a14:  7157eb61    .word  0x7157eb61  
08002a18:  254ceb15    .word  0x254ceb15  
08002a1c:  6181ea4f    .word  0x6181ea4f  
08002a20:  1192ea41    .word  0x1192ea41  
08002a24:  6282ea4f    .word  0x6282ea4f  
08002a28:  37d1ea4f    .word  0x37d1ea4f  
08002a2c:  1290ea42    .word  0x1290ea42  
08002a30:  fc07fb06    .word  0xfc07fb06  
08002a34:  0400f144    .word  0x0400f144  
08002a38:  6080ea4f    .word  0x6080ea4f  
08002a3c:  4c1cea4f    .word  0x4c1cea4f  float 4.11344e+07
08002a40:  f70bfb0c    .word  0xf70bfb0c  
08002a44:  fb031bd2    .word  0xfb031bd2  
08002a48:  eb61f70c    .word  0xeb61f70c  
08002a4c:  fb0c0107    .word  0xfb0c0107  
08002a50:  ebb0f70e    .word  0xebb0f70e  
08002a54:  eb724007    .word  0xeb724007  
08002a58:  fb0c4217    .word  0xfb0c4217  
08002a5c:  bf34f708    .word  0xbf34f708  float -0.706894
08002a60:  4207eba2    .word  0x4207eba2  float 33.9801
08002a64:  4207ebb2    .word  0x4207ebb2  float 33.9802
08002a68:  4117eb61    .word  0x4117eb61  float 9.49497
08002a6c:  151ceb15    .word  0x151ceb15  
08002a70:  3181ea4f    .word  0x3181ea4f  
08002a74:  4192ea41    .word  0x4192ea41  float 18.3644
08002a78:  3282ea4f    .word  0x3282ea4f  
08002a7c:  4290ea42    .word  0x4290ea42  float 72.4575
08002a80:  3080ea4f    .word  0x3080ea4f  
08002a84:  760cea4f    .word  0x760cea4f  
08002a88:  0400f144    .word  0x0400f144  
08002a8c:  4303ea48    .word  0x4303ea48  float 131.915
08002a90:  480bea4e    .word  0x480bea4e  float 143273
08002a94:  0e00f04f    .word  0x0e00f04f  
08002a98:  0c08ebb2    .word  0x0c08ebb2  
08002a9c:  0703eb71    .word  0x0703eb71  
08002aa0:  4662bf24    .word  0x4662bf24  float 14511.8
08002aa4:  eb4e4639    .word  0xeb4e4639  
08002aa8:  f04f0e0e    .word  0xf04f0e0e  
08002aac:  18000b00    .word  0x18000b00  
08002ab0:  41494152    .word  0x41494152  float 12.5784
08002ab4:  0b0beb4b    .word  0x0b0beb4b  
08002ab8:  0c08ebb2    .word  0x0c08ebb2  
08002abc:  0703eb71    .word  0x0703eb71  
08002ac0:  0b00f17b    .word  0x0b00f17b  
08002ac4:  4662bf24    .word  0x4662bf24  float 14511.8
08002ac8:  eb4e4639    .word  0xeb4e4639  
08002acc:  f04f0e0e    .word  0xf04f0e0e  
08002ad0:  18000b00    .word  0x18000b00  
08002ad4:  41494152    .word  0x41494152  float 12.5784
08002ad8:  0b0beb4b    .word  0x0b0beb4b  
08002adc:  0c08ebb2    .word  0x0c08ebb2  
08002ae0:  0703eb71    .word  0x0703eb71  
08002ae4:  0b00f17b    .word  0x0b00f17b  
08002ae8:  4662bf24    .word  0x4662bf24  float 14511.8
08002aec:  eb4e4639    .word  0xeb4e4639  
08002af0:  ea510e0e    .word  0xea510e0e  
08002af4:  bf180702    .word  0xbf180702  float -0.593857
08002af8:  0601f046    .word  0x0601f046  
08002afc:  760eeb16    .word  0x760eeb16  
08002b00:  0200f155    .word  0x0200f155  
08002b04:  0100f154    .word  0x0100f154  
08002b08:  e8bdd503    .word  0xe8bdd503  
08002b0c:  e8bd0189    .word  0xe8bd0189  
08002b10:  e8bd8800    .word  0xe8bd8800  
08002b14:  e8bd0189    .word  0xe8bd0189  
08002b18:  19b64800    .word  0x19b64800  
08002b1c:  eb414152    .word  0xeb414152  
08002b20:  f1a30101    .word  0xf1a30101  
08002b24:  47700301    .word  0x47700301  float 61443
08002b28:  7e7f8080    .word  0x7e7f8080  
08002b2c:  7a7b7c7d    .word  0x7a7b7c7d  
08002b30:  76777879    .word  0x76777879  
08002b34:  73747576    .word  0x73747576  
08002b38:  70717172    .word  0x70717172  
08002b3c:  6d6e6e6f    .word  0x6d6e6e6f  
08002b40:  6a6b6c6c    .word  0x6a6b6c6c  
08002b44:  6868696a    .word  0x6868696a  
08002b48:  65666667    .word  0x65666667  
08002b4c:  63636464    .word  0x63636464  
08002b50:  60616162    .word  0x60616162  
08002b54:  5e5f5f60    .word  0x5e5f5f60  
08002b58:  5c5d5d5e    .word  0x5c5d5d5e  
08002b5c:  5a5b5b5c    .word  0x5a5b5b5c  
08002b60:  5859595a    .word  0x5859595a  
08002b64:  56575758    .word  0x56575758  
08002b68:  55555556    .word  0x55555556  
08002b6c:  53535454    .word  0x53535454  
08002b70:  51525252    .word  0x51525252  
08002b74:  50505051    .word  0x50505051  
08002b78:  4e4f4f4f    .word  0x4e4f4f4f  float 8.6952e+08
08002b7c:  4d4d4d4e    .word  0x4d4d4d4e  float 2.15275e+08
08002b80:  4b4c4c4c    .word  0x4b4c4c4c  float 1.33889e+07
08002b84:  4a4a4b4b    .word  0x4a4a4b4b  float 3.31439e+06
08002b88:  4949494a    .word  0x4949494a  float 824469
08002b8c:  47484848    .word  0x47484848  float 51272.3
08002b90:  46474747    .word  0x46474747  float 12753.8
08002b94:  45454646    .word  0x45454646  float 3156.39
08002b98:  44444445    .word  0x44444445  float 785.067
08002b9c:  43434344    .word  0x43434344  float 195.263
08002ba0:  42424243    .word  0x42424243  float 48.5647
08002ba4:  41414142    .word  0x41414142  float 12.0784
08002ba8:  4606ea46    .word  0x4606ea46  float 8634.57
08002bac:  5370f5a3    .word  0x5370f5a3  
08002bb0:  4616ea4f    .word  0x4616ea4f  float 9658.58
08002bb4:  5642ea46    .word  0x5642ea46  
08002bb8:  22d2ea4f    .word  0x22d2ea4f  
08002bbc:  5241ea42    .word  0x5241ea42  
08002bc0:  ea4fb510    .word  0xea4fb510  
08002bc4:  f1a321d1    .word  0xf1a321d1  
08002bc8:  f0000301    .word  0xf0000301  
08002bcc:  f020f82f    .word  0xf020f82f  
08002bd0:  f1004000    .word  0xf1004000  
08002bd4:  f0000c02    .word  0xf0000c02  
08002bd8:  eb014700    .word  0xeb014700  
08002bdc:  46115000    .word  0x46115000  float 9300
08002be0:  6f00f5bc    .word  0x6f00f5bc  
08002be4:  0007ea40    .word  0x0007ea40  
08002be8:  bd10d200    .word  0xbd10d200  
08002bec:  0f00f1ba    .word  0x0f00f1ba  
08002bf0:  b51cd00a    .word  0xb51cd00a  
08002bf4:  f04fb403    .word  0xf04fb403  
08002bf8:  f04f0004    .word  0xf04f0004  
08002bfc:  f04f0104    .word  0xf04f0104  
08002c00:  bc0f0000    .word  0xbc0f0000  
08002c04:  4010e8bd    .word  0x4010e8bd  float 2.26421
08002c08:  0100f04f    .word  0x0100f04f  
08002c0c:  0f01f1bb    .word  0x0f01f1bb  
08002c10:  4804bfb9    .word  0x4804bfb9  float 135935
08002c14:  31fff04f    .word  0x31fff04f  
08002c18:  21004803    .word  0x21004803  
08002c1c:  0007ea40    .word  0x0007ea40  
08002c20:  bf00bd10    .word  0xbf00bd10  float -0.502885
08002c24:  7fefffff    .word  0x7fefffff  
08002c28:  7ff00000    .word  0x7ff00000  
08002c2c:  469c2b00    .word  0x469c2b00  float 19989.5
08002c30:  0077d430    .word  0x0077d430  
08002c34:  b51cd02b    .word  0xb51cd02b  
08002c38:  0737ea4f    .word  0x0737ea4f  
08002c3c:  f04fb403    .word  0xf04fb403  
08002c40:  f04f0010    .word  0xf04f0010  
08002c44:  f1ba0110    .word  0xf1ba0110  
08002c48:  d0060f00    .word  0xd0060f00  
08002c4c:  0f00f1bc    .word  0x0f00f1bc  
08002c50:  f040bfdc    .word  0xf040bfdc  
08002c54:  f0400008    .word  0xf0400008  
08002c58:  f04f0108    .word  0xf04f0108  
08002c5c:  bc0f0000    .word  0xbc0f0000  
08002c60:  4010e8bd    .word  0x4010e8bd  float 2.26421
08002c64:  0b01f10b    .word  0x0b01f10b  
08002c68:  0f01f1bb    .word  0x0f01f1bb  
08002c6c:  ea5fbf08    .word  0xea5fbf08  
08002c70:  bf220717    .word  0xbf220717  float -0.632921
08002c74:  0201f112    .word  0x0201f112  
08002c78:  0101f111    .word  0x0101f111  
08002c7c:  4100f04f    .word  0x4100f04f  float 8.05867
08002c80:  0300f143    .word  0x0300f143  
08002c84:  4000f000    .word  0x4000f000  float 2.01465
08002c88:  0000ea43    .word  0x0000ea43  
08002c8c:  d3f94770    .word  0xd3f94770  
08002c90:  e7d00857    .word  0xe7d00857  
08002c94:  4606ea46    .word  0x4606ea46  float 8634.57
08002c98:  0f40f113    .word  0x0f40f113  
08002c9c:  4616ea4f    .word  0x4616ea4f  float 9658.58
08002ca0:  f113dd1f    .word  0xf113dd1f  
08002ca4:  bfdf0f20    .word  0xbfdf0f20  float -1.74265
08002ca8:  460a4316    .word  0x460a4316  float 8848.77
08002cac:  33202100    .word  0x33202100  
08002cb0:  d0be425b    .word  0xd0be425b  
08002cb4:  0720f1c3    .word  0x0720f1c3  
08002cb8:  4606ea46    .word  0x4606ea46  float 8634.57
08002cbc:  f707fa02    .word  0xf707fa02  
08002cc0:  4616ea4f    .word  0x4616ea4f  float 9658.58
08002cc4:  0607ea46    .word  0x0607ea46  
08002cc8:  0720f1c3    .word  0x0720f1c3  
08002ccc:  f203fa22    .word  0xf203fa22  
08002cd0:  f707fa01    .word  0xf707fa01  
08002cd4:  f103fa21    .word  0xf103fa21  
08002cd8:  0300f04f    .word  0x0300f04f  
08002cdc:  0207ea42    .word  0x0207ea42  
08002ce0:  ea46e7a7    .word  0xea46e7a7  
08002ce4:  ea460602    .word  0xea460602  
08002ce8:  ea4f4606    .word  0xea4f4606  
08002cec:  ea464616    .word  0xea464616  
08002cf0:  bfbc0601    .word  0xbfbc0601  float -1.46893
08002cf4:  4606ea46    .word  0x4606ea46  float 8634.57
08002cf8:  f04f0c36    .word  0xf04f0c36  
08002cfc:  f04f0300    .word  0xf04f0300  
08002d00:  f04f0200    .word  0xf04f0200  
08002d04:  e7940100    .word  0xe7940100  
08002d08:  4c80e92d    .word  0x4c80e92d  float 6.75864e+07
08002d0c:  4693469a    .word  0x4693469a  float 18851.3
08002d10:  e891b470    .word  0xe891b470  
08002d14:  c8070038    .word  0xc8070038  float -138241
08002d18:  0c40ea31    .word  0x0c40ea31  
08002d1c:  ea34bf48    .word  0xea34bf48  
08002d20:  d5030c43    .word  0xd5030c43  
08002d24:  fda4f7ff    .word  0xfda4f7ff  
08002d28:  ff80f7ff    .word  0xff80f7ff  
08002d2c:  e8bdbcf0    .word  0xe8bdbcf0  
08002d30:  e92d8c00    .word  0xe92d8c00  
08002d34:  469a4c80    .word  0x469a4c80  float 19750.2
08002d38:  b4704693    .word  0xb4704693  
08002d3c:  0038e891    .word  0x0038e891  
08002d40:  ea31c807    .word  0xea31c807  
08002d44:  bf480c40    .word  0xbf480c40  float -0.781437
08002d48:  0c43ea34    .word  0x0c43ea34  
08002d4c:  f7ffd503    .word  0xf7ffd503  
08002d50:  f7fffd8f    .word  0xf7fffd8f  
08002d54:  bcf0ff29    .word  0xbcf0ff29  
08002d58:  8c00e8bd    .word  0x8c00e8bd  
08002d5c:  4c80e92d    .word  0x4c80e92d  float 6.75864e+07
08002d60:  4693469a    .word  0x4693469a  float 18851.3
08002d64:  e891b470    .word  0xe891b470  
08002d68:  c8070038    .word  0xc8070038  float -138241
08002d6c:  4f80f010    .word  0x4f80f010  
08002d70:  f013bf08    .word  0xf013bf08  
08002d74:  d1034f80    .word  0xd1034f80  
08002d78:  f81af000    .word  0xf81af000  
08002d7c:  ff56f7ff    .word  0xff56f7ff  
08002d80:  e8bdbcf0    .word  0xe8bdbcf0  
08002d84:  e92d8c00    .word  0xe92d8c00  
08002d88:  469a4c80    .word  0x469a4c80  float 19750.2
08002d8c:  b4704693    .word  0xb4704693  
08002d90:  0038e891    .word  0x0038e891  
08002d94:  f010c807    .word  0xf010c807  
08002d98:  bf084f80    .word  0xbf084f80  float -0.532463
08002d9c:  4f80f013    .word  0x4f80f013  
08002da0:  f000d103    .word  0xf000d103  
08002da4:  f7fff805    .word  0xf7fff805  
08002da8:  bcf0feff    .word  0xbcf0feff  
08002dac:  8c00e8bd    .word  0x8c00e8bd  
08002db0:  477ff020    .word  0x477ff020  float 65520.1
08002db4:  0003ea80    .word  0x0003ea80  
08002db8:  4c7ff023    .word  0x4c7ff023  float 6.70926e+07
08002dbc:  030ceb07    .word  0x030ceb07  
08002dc0:  537cf5a3    .word  0x537cf5a3  
08002dc4:  4000f000    .word  0x4000f000  float 2.01465
08002dc8:  03fef1a3    .word  0x03fef1a3  
08002dcc:  0f00f092    .word  0x0f00f092  
08002dd0:  80b3f000    .word  0x80b3f000  
08002dd4:  0f00f095    .word  0x0f00f095  
08002dd8:  8077f000    .word  0x8077f000  
08002ddc:  4901e92d    .word  0x4901e92d  float 532115
08002de0:  4011ea4f    .word  0x4011ea4f  float 2.27993
08002de4:  4614ea4f    .word  0x4614ea4f  float 9530.58
08002de8:  4800ea21    .word  0x4800ea21  float 132009
08002dec:  fc06fb00    .word  0xfc06fb00  
08002df0:  4706ea24    .word  0x4706ea24  float 34538.1
08002df4:  f606fb08    .word  0xf606fb08  
08002df8:  f808fb07    .word  0xf808fb07  
08002dfc:  f707fb00    .word  0xf707fb00  
08002e00:  4806eb18    .word  0x4806eb18  float 138156
08002e04:  4c16eb4c    .word  0x4c16eb4c  float 3.95625e+07
08002e08:  4b12ea4f    .word  0x4b12ea4f  float 9.62824e+06
08002e0c:  4807eb18    .word  0x4807eb18  float 139180
08002e10:  4615ea4f    .word  0x4615ea4f  float 9594.58
08002e14:  4017eb4c    .word  0x4017eb4c  float 2.37374
08002e18:  4e0bea22    .word  0x4e0bea22  float 5.86844e+08
08002e1c:  fc06fb0b    .word  0xfc06fb0b  
08002e20:  4706ea25    .word  0x4706ea25  float 34538.1
08002e24:  f606fb0e    .word  0xf606fb0e  
08002e28:  fe0efb07    .word  0xfe0efb07  
08002e2c:  f707fb0b    .word  0xf707fb0b  
08002e30:  4e06eb1e    .word  0x4e06eb1e  float 5.65889e+08
08002e34:  4c16eb4c    .word  0x4c16eb4c  float 3.95625e+07
08002e38:  0600f04f    .word  0x0600f04f  
08002e3c:  4e07eb1e    .word  0x4e07eb1e  float 5.70083e+08
08002e40:  4b17eb4c    .word  0x4b17eb4c  float 9.95617e+06
08002e44:  080beb18    .word  0x080beb18  
08002e48:  0000f140    .word  0x0000f140  
08002e4c:  0b0eeb18    .word  0x0b0eeb18  
08002e50:  0800eb58    .word  0x0800eb58  
08002e54:  0000f140    .word  0x0000f140  
08002e58:  f04f1a8f    .word  0xf04f1a8f  
08002e5c:  bf3c0100    .word  0xbf3c0100  float -0.73439
08002e60:  1b6643c9    .word  0x1b6643c9  
08002e64:  ebb5bf14    .word  0xebb5bf14  
08002e68:  21000c04    .word  0x21000c04  
08002e6c:  43c9bf3c    .word  0x43c9bf3c  float 403.494
08002e70:  ea4f1bf6    .word  0xea4f1bf6  
08002e74:  ea4e4417    .word  0xea4e4417  
08002e78:  ea270e8e    .word  0xea270e8e  
08002e7c:  ea4f4504    .word  0xea4f4504  
08002e80:  fb04471c    .word  0xfb04471c  
08002e84:  ea2c6207    .word  0xea2c6207  
08002e88:  fb054c07    .word  0xfb054c07  
08002e8c:  fb0cf707    .word  0xfb0cf707  
08002e90:  fb04f605    .word  0xfb04f605  
08002e94:  eb16fc0c    .word  0xeb16fc0c  
08002e98:  eb424607    .word  0xeb424607  
08002e9c:  eb164217    .word  0xeb164217  
08002ea0:  eb42460c    .word  0xeb42460c  
08002ea4:  eb1b421c    .word  0xeb1b421c  
08002ea8:  eb580606    .word  0xeb580606  
08002eac:  41410202    .word  0x41410202  float 12.063
08002eb0:  069eea46    .word  0x069eea46  
08002eb4:  e8bdd501    .word  0xe8bdd501  
08002eb8:  19b68901    .word  0x19b68901  
08002ebc:  eb414152    .word  0xeb414152  
08002ec0:  f1a30101    .word  0xf1a30101  
08002ec4:  e8bd0301    .word  0xe8bd0301  
08002ec8:  ea4f8901    .word  0xea4f8901  
08002ecc:  ea4f4514    .word  0xea4f4514  
08002ed0:  ea244711    .word  0xea244711  
08002ed4:  ea214605    .word  0xea214605  
08002ed8:  fb054c07    .word  0xfb054c07  
08002edc:  fb06f407    .word  0xfb06f407  
08002ee0:  fb0cf707    .word  0xfb0cf707  
08002ee4:  fb05f106    .word  0xfb05f106  
08002ee8:  eb11fc0c    .word  0xeb11fc0c  
08002eec:  eb444107    .word  0xeb444107  
08002ef0:  ea4f4417    .word  0xea4f4417  
08002ef4:  eb114712    .word  0xeb114712  
08002ef8:  eb44410c    .word  0xeb44410c  
08002efc:  ea22441c    .word  0xea22441c  
08002f00:  fb054c07    .word  0xfb054c07  
08002f04:  fb06f207    .word  0xfb06f207  
08002f08:  fb0cf707    .word  0xfb0cf707  
08002f0c:  fb05f606    .word  0xfb05f606  
08002f10:  eb16fc0c    .word  0xeb16fc0c  
08002f14:  eb424607    .word  0xeb424607  
08002f18:  eb164217    .word  0xeb164217  
08002f1c:  eb42460c    .word  0xeb42460c  
08002f20:  186a451c    .word  0x186a451c  
08002f24:  0100f154    .word  0x0100f154  
08002f28:  4770bf48    .word  0x4770bf48  float 61631.3
08002f2c:  415219b6    .word  0x415219b6  float 13.1313
08002f30:  0101eb41    .word  0x0101eb41  
08002f34:  0301f1a3    .word  0x0301f1a3  
08002f38:  f0954770    .word  0xf0954770  
08002f3c:  d0370f00    .word  0xd0370f00  
08002f40:  4211ea4f    .word  0x4211ea4f  float 36.4788
08002f44:  4714ea4f    .word  0x4714ea4f  float 38122.3
08002f48:  4602ea21    .word  0x4602ea21  float 8378.53
08002f4c:  4c07ea24    .word  0x4c07ea24  float 3.56292e+07
08002f50:  f107fb02    .word  0xf107fb02  
08002f54:  f707fb06    .word  0xf707fb06  
08002f58:  f406fb0c    .word  0xf406fb0c  
08002f5c:  fc0cfb02    .word  0xfc0cfb02  
08002f60:  4407eb14    .word  0x4407eb14  float 543.673
08002f64:  4117eb41    .word  0x4117eb41  float 9.49494
08002f68:  4715ea4f    .word  0x4715ea4f  float 38378.3
08002f6c:  440ceb14    .word  0x440ceb14  float 563.673
08002f70:  411ceb41    .word  0x411ceb41  float 9.80744
08002f74:  4c07ea25    .word  0x4c07ea25  float 3.56292e+07
08002f78:  f507fb02    .word  0xf507fb02  
08002f7c:  f707fb06    .word  0xf707fb06  
08002f80:  f606fb0c    .word  0xf606fb0c  
08002f84:  fc0cfb02    .word  0xfc0cfb02  
08002f88:  4607eb16    .word  0x4607eb16  float 8698.77
08002f8c:  4517eb45    .word  0x4517eb45  float 2430.7
08002f90:  460ceb16    .word  0x460ceb16  float 9018.77
08002f94:  421ceb45    .word  0x421ceb45  float 39.2298
08002f98:  f1511912    .word  0xf1511912  
08002f9c:  bf480100    .word  0xbf480100  float -0.781265
08002fa0:  19b64770    .word  0x19b64770  
08002fa4:  eb414152    .word  0xeb414152  
08002fa8:  f1a30101    .word  0xf1a30101  
08002fac:  47700301    .word  0x47700301  float 61443
08002fb0:  4514ea4f    .word  0x4514ea4f  float 2382.64
08002fb4:  4711ea4f    .word  0x4711ea4f  float 37354.3
08002fb8:  4605ea24    .word  0x4605ea24  float 8570.54
08002fbc:  4c07ea21    .word  0x4c07ea21  float 3.56292e+07
08002fc0:  f107fb05    .word  0xf107fb05  
08002fc4:  f707fb06    .word  0xf707fb06  
08002fc8:  f206fb0c    .word  0xf206fb0c  
08002fcc:  0600f04f    .word  0x0600f04f  
08002fd0:  fc0cfb05    .word  0xfc0cfb05  
08002fd4:  4207eb12    .word  0x4207eb12  float 33.9796
08002fd8:  4117eb41    .word  0x4117eb41  float 9.49494
08002fdc:  420ceb12    .word  0x420ceb12  bit-band CAN+0x358 bit 4
08002fe0:  411ceb51    .word  0x411ceb51  float 9.80745
08002fe4:  4770bf48    .word  0x4770bf48  float 61631.3
08002fe8:  eb411892    .word  0xeb411892  
08002fec:  f1a30101    .word  0xf1a30101  
08002ff0:  47700301    .word  0x47700301  float 61443

; ======== sub_08002ff4  called from 80058fc,800590c
08002ff4:  21b1        cbz      r1, #0x8003000
08002ff6:  8268        ldr      r2, [r0, #8]
08002ff8:  42f00102    orr      r2, r2, #1
08002ffc:  8260        str      r2, [r0, #8]
08002ffe:  03e0        b        #0x8003008
08003000:  8268        ldr      r2, [r0, #8]
08003002:  22f00102    bic      r2, r2, #1
08003006:  8260        str      r2, [r0, #8]
08003008:  7047        bx       lr

; ======== sub_0800300a  called from 8005862
0800300a:  21b1        cbz      r1, #0x8003016
0800300c:  8268        ldr      r2, [r0, #8]
0800300e:  42f48072    orr      r2, r2, #0x100
08003012:  8260        str      r2, [r0, #8]
08003014:  03e0        b        #0x800301e
08003016:  8268        ldr      r2, [r0, #8]
08003018:  22f48072    bic      r2, r2, #0x100
0800301c:  8260        str      r2, [r0, #8]
0800301e:  7047        bx       lr

; ======== sub_08003020  called from 80058f2
08003020:  21b1        cbz      r1, #0x800302c
08003022:  8268        ldr      r2, [r0, #8]
08003024:  42f48012    orr      r2, r2, #0x100000
08003028:  8260        str      r2, [r0, #8]
0800302a:  03e0        b        #0x8003034
0800302c:  8268        ldr      r2, [r0, #8]
0800302e:  22f48012    bic      r2, r2, #0x100000
08003032:  8260        str      r2, [r0, #8]
08003034:  7047        bx       lr

; ======== sub_08003036  called from 8005950,8005958
08003036:  21b1        cbz      r1, #0x8003042
08003038:  8268        ldr      r2, [r0, #8]
0800303a:  42f40042    orr      r2, r2, #0x8000
0800303e:  8260        str      r2, [r0, #8]
08003040:  03e0        b        #0x800304a
08003042:  8268        ldr      r2, [r0, #8]
08003044:  22f40042    bic      r2, r2, #0x8000
08003048:  8260        str      r2, [r0, #8]
0800304a:  7047        bx       lr

; ======== sub_0800304c  called from 8005964,800596e
0800304c:  0a46        mov      r2, r1
0800304e:  0021        movs     r1, #0
08003050:  8168        ldr      r1, [r0, #8]
08003052:  21f4e041    bic      r1, r1, #0x7000
08003056:  1143        orrs     r1, r2
08003058:  8160        str      r1, [r0, #8]
0800305a:  7047        bx       lr

; ======== sub_0800305c  called from 800564e
0800305c:  0146        mov      r1, r0
0800305e:  0020        movs     r0, #0
08003060:  8a68        ldr      r2, [r1, #8]
08003062:  02f00402    and      r2, r2, #4
08003066:  0ab1        cbz      r2, #0x800306c
08003068:  0120        movs     r0, #1
0800306a:  00e0        b        #0x800306e
0800306c:  0020        movs     r0, #0
0800306e:  7047        bx       lr

; ======== sub_08003070  called from 800563c
08003070:  0146        mov      r1, r0
08003072:  0020        movs     r0, #0
08003074:  8a68        ldr      r2, [r1, #8]
08003076:  02f00802    and      r2, r2, #8
0800307a:  0ab1        cbz      r2, #0x8003080
0800307c:  0120        movs     r0, #1
0800307e:  00e0        b        #0x8003082
08003080:  0020        movs     r0, #0
08003082:  7047        bx       lr

; ======== sub_08003084  called from 80057e8,800588a
08003084:  30b5        push     {r4, r5, lr}
08003086:  0246        mov      r2, r0
08003088:  0020        movs     r0, #0
0800308a:  0023        movs     r3, #0
0800308c:  5068        ldr      r0, [r2, #4]
0800308e:  0f4c        ldr      r4, [pc, #0x3c]  ; =0xfff0feff 
08003090:  2040        ands     r0, r4
08003092:  0d79        ldrb     r5, [r1, #4]
08003094:  0c68        ldr      r4, [r1]
08003096:  44ea0524    orr.w    r4, r4, r5, lsl #8
0800309a:  2043        orrs     r0, r4
0800309c:  5060        str      r0, [r2, #4]
0800309e:  9068        ldr      r0, [r2, #8]
080030a0:  0b4c        ldr      r4, [pc, #0x2c]  ; =0xfff1f7fd 
080030a2:  2040        ands     r0, r4
080030a4:  d1e90254    ldrd     r5, r4, [r1, #8]
080030a8:  2c43        orrs     r4, r5
080030aa:  4d79        ldrb     r5, [r1, #5]
080030ac:  44ea4504    orr.w    r4, r4, r5, lsl #1
080030b0:  2043        orrs     r0, r4
080030b2:  9060        str      r0, [r2, #8]
080030b4:  d06a        ldr      r0, [r2, #0x2c]
080030b6:  20f47000    bic      r0, r0, #0xf00000
080030ba:  0c7c        ldrb     r4, [r1, #0x10]
080030bc:  641e        subs     r4, r4, #1
080030be:  e4b2        uxtb     r4, r4
080030c0:  2343        orrs     r3, r4
080030c2:  40ea0350    orr.w    r0, r0, r3, lsl #20
080030c6:  d062        str      r0, [r2, #0x2c]
080030c8:  30bd        pop      {r4, r5, pc}
080030ca:  0000        .short 0x0000
080030cc:  fff0feff    .word  0xfff0feff  
080030d0:  fff1f7fd    .word  0xfff1f7fd  

; ======== sub_080030d4  called from 800593a,8005946
080030d4:  f0b5        push     {r4, r5, r6, r7, lr}
080030d6:  0446        mov      r4, r0
080030d8:  1546        mov      r5, r2
080030da:  0020        movs     r0, #0
080030dc:  0022        movs     r2, #0
080030de:  0026        movs     r6, #0
080030e0:  0929        cmp      r1, #9
080030e2:  11dd        ble      #0x8003108
080030e4:  e068        ldr      r0, [r4, #0xc]
080030e6:  a1f10a07    sub.w    r7, r1, #0xa
080030ea:  07eb470c    add.w    ip, r7, r7, lsl #1
080030ee:  0727        movs     r7, #7
080030f0:  07fa0cf2    lsl.w    r2, r7, ip
080030f4:  9043        bics     r0, r2
080030f6:  a1f10a07    sub.w    r7, r1, #0xa
080030fa:  07eb4707    add.w    r7, r7, r7, lsl #1
080030fe:  03fa07f2    lsl.w    r2, r3, r7
08003102:  1043        orrs     r0, r2
08003104:  e060        str      r0, [r4, #0xc]
08003106:  0ce0        b        #0x8003122
08003108:  2069        ldr      r0, [r4, #0x10]
0800310a:  01eb410c    add.w    ip, r1, r1, lsl #1
0800310e:  0727        movs     r7, #7
08003110:  07fa0cf2    lsl.w    r2, r7, ip
08003114:  9043        bics     r0, r2
08003116:  01eb4107    add.w    r7, r1, r1, lsl #1
0800311a:  03fa07f2    lsl.w    r2, r3, r7
0800311e:  1043        orrs     r0, r2
08003120:  2061        str      r0, [r4, #0x10]
08003122:  a06b        ldr      r0, [r4, #0x38]
08003124:  c0f30156    ubfx     r6, r0, #0x14, #2
08003128:  ef1c        adds     r7, r5, #3
0800312a:  06f1010c    add.w    ip, r6, #1
0800312e:  a7eb0c07    sub.w    r7, r7, ip
08003132:  07eb870c    add.w    ip, r7, r7, lsl #2
08003136:  1f27        movs     r7, #0x1f
08003138:  07fa0cf2    lsl.w    r2, r7, ip
0800313c:  9043        bics     r0, r2
0800313e:  ef1c        adds     r7, r5, #3
08003140:  06f1010c    add.w    ip, r6, #1
08003144:  a7eb0c07    sub.w    r7, r7, ip
08003148:  07eb8707    add.w    r7, r7, r7, lsl #2
0800314c:  01fa07f2    lsl.w    r2, r1, r7
08003150:  1043        orrs     r0, r2
08003152:  a063        str      r0, [r4, #0x38]
08003154:  f0bd        pop      {r4, r5, r6, r7, pc}

; ======== sub_08003156  called from 8005924,800592c
08003156:  10b5        push     {r4, lr}
08003158:  0a46        mov      r2, r1
0800315a:  0021        movs     r1, #0
0800315c:  0023        movs     r3, #0
0800315e:  816b        ldr      r1, [r0, #0x38]
08003160:  21f44011    bic      r1, r1, #0x300000
08003164:  531e        subs     r3, r2, #1
08003166:  41ea0351    orr.w    r1, r1, r3, lsl #20
0800316a:  8163        str      r1, [r0, #0x38]
0800316c:  10bd        pop      {r4, pc}

; ======== sub_0800316e  called from 80057f6,8005804,8005812,8005820,800582e,800583c,800584a,8005858
0800316e:  f0b5        push     {r4, r5, r6, r7, lr}
08003170:  0446        mov      r4, r0
08003172:  0d46        mov      r5, r1
08003174:  0020        movs     r0, #0
08003176:  0021        movs     r1, #0
08003178:  092d        cmp      r5, #9
0800317a:  11dd        ble      #0x80031a0
0800317c:  e068        ldr      r0, [r4, #0xc]
0800317e:  a5f10a06    sub.w    r6, r5, #0xa
08003182:  06eb4607    add.w    r7, r6, r6, lsl #1
08003186:  0726        movs     r6, #7
08003188:  06fa07f1    lsl.w    r1, r6, r7
0800318c:  8843        bics     r0, r1
0800318e:  a5f10a06    sub.w    r6, r5, #0xa
08003192:  06eb4606    add.w    r6, r6, r6, lsl #1
08003196:  03fa06f1    lsl.w    r1, r3, r6
0800319a:  0843        orrs     r0, r1
0800319c:  e060        str      r0, [r4, #0xc]
0800319e:  0ce0        b        #0x80031ba
080031a0:  2069        ldr      r0, [r4, #0x10]
080031a2:  05eb4507    add.w    r7, r5, r5, lsl #1
080031a6:  0726        movs     r6, #7
080031a8:  06fa07f1    lsl.w    r1, r6, r7
080031ac:  8843        bics     r0, r1
080031ae:  05eb4506    add.w    r6, r5, r5, lsl #1
080031b2:  03fa06f1    lsl.w    r1, r3, r6
080031b6:  0843        orrs     r0, r1
080031b8:  2061        str      r0, [r4, #0x10]
080031ba:  072a        cmp      r2, #7
080031bc:  0fda        bge      #0x80031de
080031be:  606b        ldr      r0, [r4, #0x34]
080031c0:  561e        subs     r6, r2, #1
080031c2:  06eb8607    add.w    r7, r6, r6, lsl #2
080031c6:  1f26        movs     r6, #0x1f
080031c8:  06fa07f1    lsl.w    r1, r6, r7
080031cc:  8843        bics     r0, r1
080031ce:  561e        subs     r6, r2, #1
080031d0:  06eb8606    add.w    r6, r6, r6, lsl #2
080031d4:  05fa06f1    lsl.w    r1, r5, r6
080031d8:  0843        orrs     r0, r1
080031da:  6063        str      r0, [r4, #0x34]
080031dc:  22e0        b        #0x8003224
080031de:  0d2a        cmp      r2, #0xd
080031e0:  0fda        bge      #0x8003202
080031e2:  206b        ldr      r0, [r4, #0x30]
080031e4:  d61f        subs     r6, r2, #7
080031e6:  06eb8607    add.w    r7, r6, r6, lsl #2
080031ea:  1f26        movs     r6, #0x1f
080031ec:  06fa07f1    lsl.w    r1, r6, r7
080031f0:  8843        bics     r0, r1
080031f2:  d61f        subs     r6, r2, #7
080031f4:  06eb8606    add.w    r6, r6, r6, lsl #2
080031f8:  05fa06f1    lsl.w    r1, r5, r6
080031fc:  0843        orrs     r0, r1
080031fe:  2063        str      r0, [r4, #0x30]
08003200:  10e0        b        #0x8003224
08003202:  e06a        ldr      r0, [r4, #0x2c]
08003204:  a2f10d06    sub.w    r6, r2, #0xd
08003208:  06eb8607    add.w    r7, r6, r6, lsl #2
0800320c:  1f26        movs     r6, #0x1f
0800320e:  06fa07f1    lsl.w    r1, r6, r7
08003212:  8843        bics     r0, r1
08003214:  a2f10d06    sub.w    r6, r2, #0xd
08003218:  06eb8606    add.w    r6, r6, r6, lsl #2
0800321c:  05fa06f1    lsl.w    r1, r5, r6
08003220:  0843        orrs     r0, r1
08003222:  e062        str      r0, [r4, #0x2c]
08003224:  f0bd        pop      {r4, r5, r6, r7, pc}

; ======== sub_08003226  called from 8005634
08003226:  8168        ldr      r1, [r0, #8]
08003228:  41f00801    orr      r1, r1, #8
0800322c:  8160        str      r1, [r0, #8]
0800322e:  7047        bx       lr

; ======== sub_08003230  called from 8005978
08003230:  21b1        cbz      r1, #0x800323c
08003232:  8268        ldr      r2, [r0, #8]
08003234:  42f4a002    orr      r2, r2, #0x500000
08003238:  8260        str      r2, [r0, #8]
0800323a:  03e0        b        #0x8003244
0800323c:  8268        ldr      r2, [r0, #8]
0800323e:  22f4a002    bic      r2, r2, #0x500000
08003242:  8260        str      r2, [r0, #8]
08003244:  7047        bx       lr

; ======== sub_08003246  called from 8005646
08003246:  8168        ldr      r1, [r0, #8]
08003248:  41f00401    orr      r1, r1, #4
0800324c:  8160        str      r1, [r0, #8]
0800324e:  7047        bx       lr

; ======== sub_08003250  [vector BusFault]
08003250:  0020        movs     r0, #0
08003252:  0849        ldr      r1, [pc, #0x20]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
08003254:  c866        str      r0, [r1, #0x6c]
08003256:  c867        str      r0, [r1, #0x7c]
08003258:  0649        ldr      r1, [pc, #0x18]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
0800325a:  8c31        adds     r1, #0x8c
0800325c:  0860        str      r0, [r1]
0800325e:  4ff40000    mov.w    r0, #0x800000
08003262:  0549        ldr      r1, [pc, #0x14]  ; =0x40010810 GPIOA+0x10
08003264:  0860        str      r0, [r1]
08003266:  c011        asrs     r0, r0, #7
08003268:  0449        ldr      r1, [pc, #0x10]  ; =0x40010c10 GPIOB+0x10
0800326a:  0860        str      r0, [r1]
0800326c:  4000        lsls     r0, r0, #1
0800326e:  0860        str      r0, [r1]
08003270:  00bf        nop      
08003272:  fee7        b        #0x8003272
08003274:  42218000    .word  0x42218000  bit-band GPIOB+0x0 bit 0
08003278:  40010810    .word  0x40010810  GPIOA+0x10
0800327c:  40010c10    .word  0x40010c10  GPIOB+0x10

; ======== CAN_FilterInit  called from 8003578
08003280:  10b5        push     {r4, lr}
08003282:  0021        movs     r1, #0
08003284:  837a        ldrb     r3, [r0, #0xa]
08003286:  0122        movs     r2, #1
08003288:  02fa03f1    lsl.w    r1, r2, r3
0800328c:  3d4a        ldr      r2, [pc, #0xf4]  ; =0x40006600 CAN+0x200
0800328e:  1268        ldr      r2, [r2]
08003290:  42f00102    orr      r2, r2, #1
08003294:  3b4b        ldr      r3, [pc, #0xec]  ; =0x40006600 CAN+0x200
08003296:  1a60        str      r2, [r3]
08003298:  3a4a        ldr      r2, [pc, #0xe8]  ; =0x40006600 CAN+0x200
0800329a:  1c32        adds     r2, #0x1c
0800329c:  1268        ldr      r2, [r2]
0800329e:  8a43        bics     r2, r1
080032a0:  384b        ldr      r3, [pc, #0xe0]  ; =0x40006600 CAN+0x200
080032a2:  1c33        adds     r3, #0x1c
080032a4:  1a60        str      r2, [r3]
080032a6:  027b        ldrb     r2, [r0, #0xc]
080032a8:  cab9        cbnz     r2, #0x80032de
080032aa:  364a        ldr      r2, [pc, #0xd8]  ; =0x40006600 CAN+0x200
080032ac:  0c32        adds     r2, #0xc
080032ae:  1268        ldr      r2, [r2]
080032b0:  8a43        bics     r2, r1
080032b2:  344b        ldr      r3, [pc, #0xd0]  ; =0x40006600 CAN+0x200
080032b4:  0c33        adds     r3, #0xc
080032b6:  1a60        str      r2, [r3]
080032b8:  4288        ldrh     r2, [r0, #2]
080032ba:  c388        ldrh     r3, [r0, #6]
080032bc:  42ea0343    orr.w    r3, r2, r3, lsl #16
080032c0:  304a        ldr      r2, [pc, #0xc0]  ; =0x40006600 CAN+0x200
080032c2:  4032        adds     r2, #0x40
080032c4:  847a        ldrb     r4, [r0, #0xa]
080032c6:  42f83430    str.w    r3, [r2, r4, lsl #3]
080032ca:  0288        ldrh     r2, [r0]
080032cc:  8388        ldrh     r3, [r0, #4]
080032ce:  42ea0343    orr.w    r3, r2, r3, lsl #16
080032d2:  2c4a        ldr      r2, [pc, #0xb0]  ; =0x40006600 CAN+0x200
080032d4:  4032        adds     r2, #0x40
080032d6:  847a        ldrb     r4, [r0, #0xa]
080032d8:  02ebc402    add.w    r2, r2, r4, lsl #3
080032dc:  5360        str      r3, [r2, #4]
080032de:  027b        ldrb     r2, [r0, #0xc]
080032e0:  012a        cmp      r2, #1
080032e2:  19d1        bne      #0x8003318
080032e4:  274a        ldr      r2, [pc, #0x9c]  ; =0x40006600 CAN+0x200
080032e6:  0c32        adds     r2, #0xc
080032e8:  1268        ldr      r2, [r2]
080032ea:  0a43        orrs     r2, r1
080032ec:  254b        ldr      r3, [pc, #0x94]  ; =0x40006600 CAN+0x200
080032ee:  0c33        adds     r3, #0xc
080032f0:  1a60        str      r2, [r3]
080032f2:  4288        ldrh     r2, [r0, #2]
080032f4:  0388        ldrh     r3, [r0]
080032f6:  42ea0343    orr.w    r3, r2, r3, lsl #16
080032fa:  224a        ldr      r2, [pc, #0x88]  ; =0x40006600 CAN+0x200
080032fc:  4032        adds     r2, #0x40
080032fe:  847a        ldrb     r4, [r0, #0xa]
08003300:  42f83430    str.w    r3, [r2, r4, lsl #3]
08003304:  c288        ldrh     r2, [r0, #6]
08003306:  8388        ldrh     r3, [r0, #4]
08003308:  42ea0343    orr.w    r3, r2, r3, lsl #16
0800330c:  1d4a        ldr      r2, [pc, #0x74]  ; =0x40006600 CAN+0x200
0800330e:  4032        adds     r2, #0x40
08003310:  847a        ldrb     r4, [r0, #0xa]
08003312:  02ebc402    add.w    r2, r2, r4, lsl #3
08003316:  5360        str      r3, [r2, #4]
08003318:  c27a        ldrb     r2, [r0, #0xb]
0800331a:  3ab9        cbnz     r2, #0x800332c
0800331c:  194a        ldr      r2, [pc, #0x64]  ; =0x40006600 CAN+0x200
0800331e:  121d        adds     r2, r2, #4
08003320:  1268        ldr      r2, [r2]
08003322:  8a43        bics     r2, r1
08003324:  174b        ldr      r3, [pc, #0x5c]  ; =0x40006600 CAN+0x200
08003326:  1b1d        adds     r3, r3, #4
08003328:  1a60        str      r2, [r3]
0800332a:  06e0        b        #0x800333a
0800332c:  154a        ldr      r2, [pc, #0x54]  ; =0x40006600 CAN+0x200
0800332e:  121d        adds     r2, r2, #4
08003330:  1268        ldr      r2, [r2]
08003332:  0a43        orrs     r2, r1
08003334:  134b        ldr      r3, [pc, #0x4c]  ; =0x40006600 CAN+0x200
08003336:  1b1d        adds     r3, r3, #4
08003338:  1a60        str      r2, [r3]
0800333a:  0289        ldrh     r2, [r0, #8]
0800333c:  32b9        cbnz     r2, #0x800334c
0800333e:  114a        ldr      r2, [pc, #0x44]  ; =0x40006600 CAN+0x200
08003340:  1432        adds     r2, #0x14
08003342:  1268        ldr      r2, [r2]
08003344:  8a43        bics     r2, r1
08003346:  0f4b        ldr      r3, [pc, #0x3c]  ; =0x40006600 CAN+0x200
08003348:  1433        adds     r3, #0x14
0800334a:  1a60        str      r2, [r3]
0800334c:  0289        ldrh     r2, [r0, #8]
0800334e:  012a        cmp      r2, #1
08003350:  06d1        bne      #0x8003360
08003352:  0c4a        ldr      r2, [pc, #0x30]  ; =0x40006600 CAN+0x200
08003354:  1432        adds     r2, #0x14
08003356:  1268        ldr      r2, [r2]
08003358:  0a43        orrs     r2, r1
0800335a:  0a4b        ldr      r3, [pc, #0x28]  ; =0x40006600 CAN+0x200
0800335c:  1433        adds     r3, #0x14
0800335e:  1a60        str      r2, [r3]
08003360:  427b        ldrb     r2, [r0, #0xd]
08003362:  012a        cmp      r2, #1
08003364:  06d1        bne      #0x8003374
08003366:  074a        ldr      r2, [pc, #0x1c]  ; =0x40006600 CAN+0x200
08003368:  1c32        adds     r2, #0x1c
0800336a:  1268        ldr      r2, [r2]
0800336c:  0a43        orrs     r2, r1
0800336e:  054b        ldr      r3, [pc, #0x14]  ; =0x40006600 CAN+0x200
08003370:  1c33        adds     r3, #0x1c
08003372:  1a60        str      r2, [r3]
08003374:  034a        ldr      r2, [pc, #0xc]  ; =0x40006600 CAN+0x200
08003376:  1268        ldr      r2, [r2]
08003378:  22f00102    bic      r2, r2, #1
0800337c:  014b        ldr      r3, [pc, #4]  ; =0x40006600 CAN+0x200
0800337e:  1a60        str      r2, [r3]
08003380:  10bd        pop      {r4, pc}
08003382:  0000        .short 0x0000
08003384:  40006600    .word  0x40006600  CAN+0x200

; ======== CAN_Init  called from 8003546
08003388:  30b5        push     {r4, r5, lr}
0800338a:  0246        mov      r2, r0
0800338c:  0020        movs     r0, #0
0800338e:  0023        movs     r3, #0
08003390:  1468        ldr      r4, [r2]
08003392:  24f00204    bic      r4, r4, #2
08003396:  1460        str      r4, [r2]
08003398:  1468        ldr      r4, [r2]
0800339a:  44f00104    orr      r4, r4, #1
0800339e:  1460        str      r4, [r2]
080033a0:  00e0        b        #0x80033a4
080033a2:  5b1c        adds     r3, r3, #1
080033a4:  5468        ldr      r4, [r2, #4]
080033a6:  04f00104    and      r4, r4, #1
080033aa:  1cb9        cbnz     r4, #0x80033b4
080033ac:  4ff6ff74    movw     r4, #0xffff
080033b0:  a342        cmp      r3, r4
080033b2:  f6d1        bne      #0x80033a2
080033b4:  5468        ldr      r4, [r2, #4]
080033b6:  04f00104    and      r4, r4, #1
080033ba:  0cb9        cbnz     r4, #0x80033c0
080033bc:  0020        movs     r0, #0
080033be:  6ce0        b        #0x800349a
080033c0:  8c79        ldrb     r4, [r1, #6]
080033c2:  012c        cmp      r4, #1
080033c4:  04d1        bne      #0x80033d0
080033c6:  1468        ldr      r4, [r2]
080033c8:  44f08004    orr      r4, r4, #0x80
080033cc:  1460        str      r4, [r2]
080033ce:  03e0        b        #0x80033d8
080033d0:  1468        ldr      r4, [r2]
080033d2:  24f08004    bic      r4, r4, #0x80
080033d6:  1460        str      r4, [r2]
080033d8:  cc79        ldrb     r4, [r1, #7]
080033da:  012c        cmp      r4, #1
080033dc:  04d1        bne      #0x80033e8
080033de:  1468        ldr      r4, [r2]
080033e0:  44f04004    orr      r4, r4, #0x40
080033e4:  1460        str      r4, [r2]
080033e6:  03e0        b        #0x80033f0
080033e8:  1468        ldr      r4, [r2]
080033ea:  24f04004    bic      r4, r4, #0x40
080033ee:  1460        str      r4, [r2]
080033f0:  0c7a        ldrb     r4, [r1, #8]
080033f2:  012c        cmp      r4, #1
080033f4:  04d1        bne      #0x8003400
080033f6:  1468        ldr      r4, [r2]
080033f8:  44f02004    orr      r4, r4, #0x20
080033fc:  1460        str      r4, [r2]
080033fe:  03e0        b        #0x8003408
08003400:  1468        ldr      r4, [r2]
08003402:  24f02004    bic      r4, r4, #0x20
08003406:  1460        str      r4, [r2]
08003408:  4c7a        ldrb     r4, [r1, #9]
0800340a:  012c        cmp      r4, #1
0800340c:  04d1        bne      #0x8003418
0800340e:  1468        ldr      r4, [r2]
08003410:  44f01004    orr      r4, r4, #0x10
08003414:  1460        str      r4, [r2]
08003416:  03e0        b        #0x8003420
08003418:  1468        ldr      r4, [r2]
0800341a:  24f01004    bic      r4, r4, #0x10
0800341e:  1460        str      r4, [r2]
08003420:  8c7a        ldrb     r4, [r1, #0xa]
08003422:  012c        cmp      r4, #1
08003424:  04d1        bne      #0x8003430
08003426:  1468        ldr      r4, [r2]
08003428:  44f00804    orr      r4, r4, #8
0800342c:  1460        str      r4, [r2]
0800342e:  03e0        b        #0x8003438
08003430:  1468        ldr      r4, [r2]
08003432:  24f00804    bic      r4, r4, #8
08003436:  1460        str      r4, [r2]
08003438:  cc7a        ldrb     r4, [r1, #0xb]
0800343a:  012c        cmp      r4, #1
0800343c:  04d1        bne      #0x8003448
0800343e:  1468        ldr      r4, [r2]
08003440:  44f00404    orr      r4, r4, #4
08003444:  1460        str      r4, [r2]
08003446:  03e0        b        #0x8003450
08003448:  1468        ldr      r4, [r2]
0800344a:  24f00404    bic      r4, r4, #4
0800344e:  1460        str      r4, [r2]
08003450:  8c78        ldrb     r4, [r1, #2]
08003452:  a407        lsls     r4, r4, #0x1e
08003454:  cd78        ldrb     r5, [r1, #3]
08003456:  44ea0564    orr.w    r4, r4, r5, lsl #24
0800345a:  0d79        ldrb     r5, [r1, #4]
0800345c:  44ea0544    orr.w    r4, r4, r5, lsl #16
08003460:  4d79        ldrb     r5, [r1, #5]
08003462:  44ea0554    orr.w    r4, r4, r5, lsl #20
08003466:  0d88        ldrh     r5, [r1]
08003468:  6d1e        subs     r5, r5, #1
0800346a:  2c43        orrs     r4, r5
0800346c:  d461        str      r4, [r2, #0x1c]
0800346e:  1468        ldr      r4, [r2]
08003470:  24f00104    bic      r4, r4, #1
08003474:  1460        str      r4, [r2]
08003476:  0023        movs     r3, #0
08003478:  00e0        b        #0x800347c
0800347a:  5b1c        adds     r3, r3, #1
0800347c:  5468        ldr      r4, [r2, #4]
0800347e:  04f00104    and      r4, r4, #1
08003482:  1cb1        cbz      r4, #0x800348c
08003484:  4ff6ff74    movw     r4, #0xffff
08003488:  a342        cmp      r3, r4
0800348a:  f6d1        bne      #0x800347a
0800348c:  5468        ldr      r4, [r2, #4]
0800348e:  04f00104    and      r4, r4, #1
08003492:  0cb1        cbz      r4, #0x8003498
08003494:  0020        movs     r0, #0
08003496:  00e0        b        #0x800349a
08003498:  0120        movs     r0, #1
0800349a:  30bd        pop      {r4, r5, pc}

; ======== sub_0800349c  called from 800384e
0800349c:  0246        mov      r2, r0
0800349e:  0020        movs     r0, #0
080034a0:  19b9        cbnz     r1, #0x80034aa
080034a2:  d368        ldr      r3, [r2, #0xc]
080034a4:  03f00300    and      r0, r3, #3
080034a8:  06e0        b        #0x80034b8
080034aa:  0129        cmp      r1, #1
080034ac:  03d1        bne      #0x80034b6
080034ae:  1369        ldr      r3, [r2, #0x10]
080034b0:  03f00300    and      r0, r3, #3
080034b4:  00e0        b        #0x80034b8
080034b6:  0020        movs     r0, #0
080034b8:  7047        bx       lr
080034ba:  0000        .short 0x0000

; ======== ivi_can_init_500k  called from 8007af0
080034bc:  2de9f041    push.w   {r4, r5, r6, r7, r8, lr}
080034c0:  88b0        sub      sp, #0x20
080034c2:  0446        mov      r4, r0
080034c4:  0d46        mov      r5, r1
080034c6:  1646        mov      r6, r2
080034c8:  1f46        mov      r7, r3
080034ca:  ddf83880    ldr.w    r8, [sp, #0x38]
080034ce:  0121        movs     r1, #1
080034d0:  0420        movs     r0, #4
080034d2:  00f0cfff    bl       #0x8004474
080034d6:  0121        movs     r1, #1
080034d8:  4806        lsls     r0, r1, #0x19
080034da:  00f0bbff    bl       #0x8004454
080034de:  4ff48050    mov.w    r0, #0x1000
080034e2:  adf81c00    strh.w   r0, [sp, #0x1c]
080034e6:  0320        movs     r0, #3
080034e8:  8df81e00    strb.w   r0, [sp, #0x1e]
080034ec:  1820        movs     r0, #0x18
080034ee:  8df81f00    strb.w   r0, [sp, #0x1f]
080034f2:  07a9        add      r1, sp, #0x1c
080034f4:  2348        ldr      r0, [pc, #0x8c]  ; =0x40010800 GPIOA
080034f6:  00f0d2fd    bl       #0x800409e
080034fa:  4ff40060    mov.w    r0, #0x800
080034fe:  adf81c00    strh.w   r0, [sp, #0x1c]
08003502:  4820        movs     r0, #0x48
08003504:  8df81f00    strb.w   r0, [sp, #0x1f]
08003508:  07a9        add      r1, sp, #0x1c
0800350a:  1e48        ldr      r0, [pc, #0x78]  ; =0x40010800 GPIOA
0800350c:  00f0c7fd    bl       #0x800409e
08003510:  0020        movs     r0, #0
08003512:  8df81600    strb.w   r0, [sp, #0x16]
08003516:  8df81700    strb.w   r0, [sp, #0x17]
0800351a:  8df81800    strb.w   r0, [sp, #0x18]
0800351e:  0120        movs     r0, #1
08003520:  8df81900    strb.w   r0, [sp, #0x19]
08003524:  0020        movs     r0, #0
08003526:  8df81a00    strb.w   r0, [sp, #0x1a]
0800352a:  8df81b00    strb.w   r0, [sp, #0x1b]
0800352e:  8df81280    strb.w   r8, [sp, #0x12]
08003532:  8df81340    strb.w   r4, [sp, #0x13]
08003536:  8df81460    strb.w   r6, [sp, #0x14]
0800353a:  8df81550    strb.w   r5, [sp, #0x15]
0800353e:  adf81070    strh.w   r7, [sp, #0x10]
08003542:  04a9        add      r1, sp, #0x10
08003544:  1048        ldr      r0, [pc, #0x40]  ; =0x40006400 CAN
08003546:  fff71fff    bl       #0x8003388  ; CAN_Init
0800354a:  0020        movs     r0, #0
0800354c:  8df80a00    strb.w   r0, [sp, #0xa]
08003550:  8df80b00    strb.w   r0, [sp, #0xb]
08003554:  0120        movs     r0, #1
08003556:  8df80c00    strb.w   r0, [sp, #0xc]
0800355a:  0020        movs     r0, #0
0800355c:  adf80000    strh.w   r0, [sp]
08003560:  adf80200    strh.w   r0, [sp, #2]
08003564:  adf80400    strh.w   r0, [sp, #4]
08003568:  adf80600    strh.w   r0, [sp, #6]
0800356c:  adf80800    strh.w   r0, [sp, #8]
08003570:  0120        movs     r0, #1
08003572:  8df80d00    strb.w   r0, [sp, #0xd]
08003576:  6846        mov      r0, sp
08003578:  fff782fe    bl       #0x8003280  ; CAN_FilterInit
0800357c:  0020        movs     r0, #0
0800357e:  08b0        add      sp, #0x20
08003580:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
08003584:  40010800    .word  0x40010800  GPIOA
08003588:  40006400    .word  0x40006400  CAN

; ======== sub_0800358c  called from 8003860
0800358c:  10b5        push     {r4, lr}
0800358e:  00f5d873    add.w    r3, r0, #0x1b0
08003592:  03eb0113    add.w    r3, r3, r1, lsl #4
08003596:  1b68        ldr      r3, [r3]
08003598:  03f00403    and      r3, r3, #4
0800359c:  1372        strb     r3, [r2, #8]
0800359e:  137a        ldrb     r3, [r2, #8]
080035a0:  53b9        cbnz     r3, #0x80035b8
080035a2:  00f5d873    add.w    r3, r0, #0x1b0
080035a6:  03eb0113    add.w    r3, r3, r1, lsl #4
080035aa:  1b68        ldr      r3, [r3]
080035ac:  40f2ff74    movw     r4, #0x7ff
080035b0:  04ea5353    and.w    r3, r4, r3, lsr #21
080035b4:  1360        str      r3, [r2]
080035b6:  09e0        b        #0x80035cc
080035b8:  00f5d873    add.w    r3, r0, #0x1b0
080035bc:  03eb0113    add.w    r3, r3, r1, lsl #4
080035c0:  1b68        ldr      r3, [r3]
080035c2:  6ff06044    mvn      r4, #0xe0000000
080035c6:  04ead303    and.w    r3, r4, r3, lsr #3
080035ca:  5360        str      r3, [r2, #4]
080035cc:  00f5d873    add.w    r3, r0, #0x1b0
080035d0:  03eb0113    add.w    r3, r3, r1, lsl #4
080035d4:  1b68        ldr      r3, [r3]
080035d6:  03f00203    and      r3, r3, #2
080035da:  5372        strb     r3, [r2, #9]
080035dc:  00f5d873    add.w    r3, r0, #0x1b0
080035e0:  03eb0113    add.w    r3, r3, r1, lsl #4
080035e4:  5b68        ldr      r3, [r3, #4]
080035e6:  03f00f03    and      r3, r3, #0xf
080035ea:  9372        strb     r3, [r2, #0xa]
080035ec:  00f5d873    add.w    r3, r0, #0x1b0
080035f0:  03eb0113    add.w    r3, r3, r1, lsl #4
080035f4:  5b68        ldr      r3, [r3, #4]
080035f6:  1b0a        lsrs     r3, r3, #8
080035f8:  d374        strb     r3, [r2, #0x13]
080035fa:  00f5d873    add.w    r3, r0, #0x1b0
080035fe:  03eb0113    add.w    r3, r3, r1, lsl #4
08003602:  9b68        ldr      r3, [r3, #8]
08003604:  d372        strb     r3, [r2, #0xb]
08003606:  00f5d873    add.w    r3, r0, #0x1b0
0800360a:  03eb0113    add.w    r3, r3, r1, lsl #4
0800360e:  9b68        ldr      r3, [r3, #8]
08003610:  1c0a        lsrs     r4, r3, #8
08003612:  1473        strb     r4, [r2, #0xc]
08003614:  00f5d873    add.w    r3, r0, #0x1b0
08003618:  03eb0113    add.w    r3, r3, r1, lsl #4
0800361c:  9b68        ldr      r3, [r3, #8]
0800361e:  1c0c        lsrs     r4, r3, #0x10
08003620:  5473        strb     r4, [r2, #0xd]
08003622:  00f5d873    add.w    r3, r0, #0x1b0
08003626:  03eb0113    add.w    r3, r3, r1, lsl #4
0800362a:  9b68        ldr      r3, [r3, #8]
0800362c:  1b0e        lsrs     r3, r3, #0x18
0800362e:  9373        strb     r3, [r2, #0xe]
08003630:  00f5d873    add.w    r3, r0, #0x1b0
08003634:  03eb0113    add.w    r3, r3, r1, lsl #4
08003638:  db68        ldr      r3, [r3, #0xc]
0800363a:  d373        strb     r3, [r2, #0xf]
0800363c:  00f5d873    add.w    r3, r0, #0x1b0
08003640:  03eb0113    add.w    r3, r3, r1, lsl #4
08003644:  db68        ldr      r3, [r3, #0xc]
08003646:  1c0a        lsrs     r4, r3, #8
08003648:  1474        strb     r4, [r2, #0x10]
0800364a:  00f5d873    add.w    r3, r0, #0x1b0
0800364e:  03eb0113    add.w    r3, r3, r1, lsl #4
08003652:  db68        ldr      r3, [r3, #0xc]
08003654:  1c0c        lsrs     r4, r3, #0x10
08003656:  5474        strb     r4, [r2, #0x11]
08003658:  00f5d873    add.w    r3, r0, #0x1b0
0800365c:  03eb0113    add.w    r3, r3, r1, lsl #4
08003660:  db68        ldr      r3, [r3, #0xc]
08003662:  1b0e        lsrs     r3, r3, #0x18
08003664:  9374        strb     r3, [r2, #0x12]
08003666:  21b9        cbnz     r1, #0x8003672
08003668:  c368        ldr      r3, [r0, #0xc]
0800366a:  43f02003    orr      r3, r3, #0x20
0800366e:  c360        str      r3, [r0, #0xc]
08003670:  03e0        b        #0x800367a
08003672:  0369        ldr      r3, [r0, #0x10]
08003674:  43f02003    orr      r3, r3, #0x20
08003678:  0361        str      r3, [r0, #0x10]
0800367a:  10bd        pop      {r4, pc}

; ======== sub_0800367c  called from 80038b6
0800367c:  10b5        push     {r4, lr}
0800367e:  0246        mov      r2, r0
08003680:  0020        movs     r0, #0
08003682:  9368        ldr      r3, [r2, #8]
08003684:  03f08063    and      r3, r3, #0x4000000
08003688:  b3f1806f    cmp.w    r3, #0x4000000
0800368c:  00d1        bne      #0x8003690
0800368e:  10e0        b        #0x80036b2
08003690:  9368        ldr      r3, [r2, #8]
08003692:  03f00063    and      r3, r3, #0x8000000
08003696:  b3f1006f    cmp.w    r3, #0x8000000
0800369a:  01d1        bne      #0x80036a0
0800369c:  0120        movs     r0, #1
0800369e:  08e0        b        #0x80036b2
080036a0:  9368        ldr      r3, [r2, #8]
080036a2:  03f08053    and      r3, r3, #0x10000000
080036a6:  b3f1805f    cmp.w    r3, #0x10000000
080036aa:  01d1        bne      #0x80036b0
080036ac:  0220        movs     r0, #2
080036ae:  00e0        b        #0x80036b2
080036b0:  0420        movs     r0, #4
080036b2:  0428        cmp      r0, #4
080036b4:  74d0        beq      #0x80037a0
080036b6:  02f5c073    add.w    r3, r2, #0x180
080036ba:  03eb0013    add.w    r3, r3, r0, lsl #4
080036be:  1b68        ldr      r3, [r3]
080036c0:  03f00104    and      r4, r3, #1
080036c4:  02f5c073    add.w    r3, r2, #0x180
080036c8:  03eb0013    add.w    r3, r3, r0, lsl #4
080036cc:  1c60        str      r4, [r3]
080036ce:  0b7a        ldrb     r3, [r1, #8]
080036d0:  7bb9        cbnz     r3, #0x80036f2
080036d2:  4b7a        ldrb     r3, [r1, #9]
080036d4:  0c88        ldrh     r4, [r1]
080036d6:  43ea4453    orr.w    r3, r3, r4, lsl #21
080036da:  02f5c074    add.w    r4, r2, #0x180
080036de:  04eb0014    add.w    r4, r4, r0, lsl #4
080036e2:  2468        ldr      r4, [r4]
080036e4:  2343        orrs     r3, r4
080036e6:  02f5c074    add.w    r4, r2, #0x180
080036ea:  04eb0014    add.w    r4, r4, r0, lsl #4
080036ee:  2360        str      r3, [r4]
080036f0:  10e0        b        #0x8003714
080036f2:  0b7a        ldrb     r3, [r1, #8]
080036f4:  4c68        ldr      r4, [r1, #4]
080036f6:  43eac403    orr.w    r3, r3, r4, lsl #3
080036fa:  4c7a        ldrb     r4, [r1, #9]
080036fc:  2343        orrs     r3, r4
080036fe:  02f5c074    add.w    r4, r2, #0x180
08003702:  04eb0014    add.w    r4, r4, r0, lsl #4
08003706:  2468        ldr      r4, [r4]
08003708:  2343        orrs     r3, r4
0800370a:  02f5c074    add.w    r4, r2, #0x180
0800370e:  04eb0014    add.w    r4, r4, r0, lsl #4
08003712:  2360        str      r3, [r4]
08003714:  8b7a        ldrb     r3, [r1, #0xa]
08003716:  03f00f03    and      r3, r3, #0xf
0800371a:  8b72        strb     r3, [r1, #0xa]
0800371c:  02f5c073    add.w    r3, r2, #0x180
08003720:  03eb0013    add.w    r3, r3, r0, lsl #4
08003724:  5b68        ldr      r3, [r3, #4]
08003726:  23f00f04    bic      r4, r3, #0xf
0800372a:  02f5c073    add.w    r3, r2, #0x180
0800372e:  03eb0013    add.w    r3, r3, r0, lsl #4
08003732:  5c60        str      r4, [r3, #4]
08003734:  02f5c073    add.w    r3, r2, #0x180
08003738:  03eb0013    add.w    r3, r3, r0, lsl #4
0800373c:  5b68        ldr      r3, [r3, #4]
0800373e:  8c7a        ldrb     r4, [r1, #0xa]
08003740:  2343        orrs     r3, r4
08003742:  02f5c074    add.w    r4, r2, #0x180
08003746:  04eb0014    add.w    r4, r4, r0, lsl #4
0800374a:  6360        str      r3, [r4, #4]
0800374c:  8b7b        ldrb     r3, [r1, #0xe]
0800374e:  1c06        lsls     r4, r3, #0x18
08003750:  4b7b        ldrb     r3, [r1, #0xd]
08003752:  44ea0344    orr.w    r4, r4, r3, lsl #16
08003756:  0b7b        ldrb     r3, [r1, #0xc]
08003758:  44ea0323    orr.w    r3, r4, r3, lsl #8
0800375c:  cc7a        ldrb     r4, [r1, #0xb]
0800375e:  2343        orrs     r3, r4
08003760:  02f5c074    add.w    r4, r2, #0x180
08003764:  04eb0014    add.w    r4, r4, r0, lsl #4
08003768:  a360        str      r3, [r4, #8]
0800376a:  8b7c        ldrb     r3, [r1, #0x12]
0800376c:  1c06        lsls     r4, r3, #0x18
0800376e:  4b7c        ldrb     r3, [r1, #0x11]
08003770:  44ea0344    orr.w    r4, r4, r3, lsl #16
08003774:  0b7c        ldrb     r3, [r1, #0x10]
08003776:  44ea0323    orr.w    r3, r4, r3, lsl #8
0800377a:  cc7b        ldrb     r4, [r1, #0xf]
0800377c:  2343        orrs     r3, r4
0800377e:  02f5c074    add.w    r4, r2, #0x180
08003782:  04eb0014    add.w    r4, r4, r0, lsl #4
08003786:  e360        str      r3, [r4, #0xc]
08003788:  02f5c073    add.w    r3, r2, #0x180
0800378c:  03eb0013    add.w    r3, r3, r0, lsl #4
08003790:  1b68        ldr      r3, [r3]
08003792:  43f00104    orr      r4, r3, #1
08003796:  02f5c073    add.w    r3, r2, #0x180
0800379a:  03eb0013    add.w    r3, r3, r0, lsl #4
0800379e:  1c60        str      r4, [r3]
080037a0:  10bd        pop      {r4, pc}
080037a2:  0000        .short 0x0000

; ======== sub_080037a4  called from 80038c8
080037a4:  10b5        push     {r4, lr}
080037a6:  0246        mov      r2, r0
080037a8:  0023        movs     r3, #0
080037aa:  21b1        cbz      r1, #0x80037b6
080037ac:  0129        cmp      r1, #1
080037ae:  07d0        beq      #0x80037c0
080037b0:  0229        cmp      r1, #2
080037b2:  0fd1        bne      #0x80037d4
080037b4:  09e0        b        #0x80037ca
080037b6:  9068        ldr      r0, [r2, #8]
080037b8:  1d4c        ldr      r4, [pc, #0x74]  ; =0x4000003 
080037ba:  00ea0403    and.w    r3, r0, r4
080037be:  0be0        b        #0x80037d8
080037c0:  9068        ldr      r0, [r2, #8]
080037c2:  1c4c        ldr      r4, [pc, #0x70]  ; =0x8000300 flash
080037c4:  00ea0403    and.w    r3, r0, r4
080037c8:  06e0        b        #0x80037d8
080037ca:  9068        ldr      r0, [r2, #8]
080037cc:  1a4c        ldr      r4, [pc, #0x68]  ; =0x10030000 
080037ce:  00ea0403    and.w    r3, r0, r4
080037d2:  01e0        b        #0x80037d8
080037d4:  0023        movs     r3, #0
080037d6:  00bf        nop      
080037d8:  00bf        nop      
080037da:  184c        ldr      r4, [pc, #0x60]  ; =0x8000100 flash
080037dc:  181b        subs     r0, r3, r4
080037de:  a342        cmp      r3, r4
080037e0:  16d0        beq      #0x8003810
080037e2:  07dc        bgt      #0x80037f4
080037e4:  83b1        cbz      r3, #0x8003808
080037e6:  6ff08060    mvn      r0, #0x4000000
080037ea:  1844        add      r0, r3
080037ec:  70b1        cbz      r0, #0x800380c
080037ee:  0228        cmp      r0, #2
080037f0:  18d1        bne      #0x8003824
080037f2:  11e0        b        #0x8003818
080037f4:  b0f5007f    cmp.w    r0, #0x200
080037f8:  10d0        beq      #0x800381c
080037fa:  114c        ldr      r4, [pc, #0x44]  ; =0xf7ff0100 
080037fc:  2044        add      r0, r4
080037fe:  48b1        cbz      r0, #0x8003814
08003800:  b0f5003f    cmp.w    r0, #0x20000
08003804:  0ed1        bne      #0x8003824
08003806:  0be0        b        #0x8003820
08003808:  0223        movs     r3, #2
0800380a:  0de0        b        #0x8003828
0800380c:  0023        movs     r3, #0
0800380e:  0be0        b        #0x8003828
08003810:  0023        movs     r3, #0
08003812:  09e0        b        #0x8003828
08003814:  0023        movs     r3, #0
08003816:  07e0        b        #0x8003828
08003818:  0123        movs     r3, #1
0800381a:  05e0        b        #0x8003828
0800381c:  0123        movs     r3, #1
0800381e:  03e0        b        #0x8003828
08003820:  0123        movs     r3, #1
08003822:  01e0        b        #0x8003828
08003824:  0023        movs     r3, #0
08003826:  00bf        nop      
08003828:  00bf        nop      
0800382a:  d8b2        uxtb     r0, r3
0800382c:  10bd        pop      {r4, pc}
0800382e:  0000        .short 0x0000
08003830:  04000003    .word  0x04000003  
08003834:  08000300    .word  0x08000300  flash
08003838:  10030000    .word  0x10030000  
0800383c:  08000100    .word  0x08000100  flash
08003840:  f7ff0100    .word  0xf7ff0100  

; ======== ivi_can_rx_poll  called from 8005ba4
08003844:  30b5        push     {r4, r5, lr}
08003846:  85b0        sub      sp, #0x14
08003848:  0546        mov      r5, r0
0800384a:  0021        movs     r1, #0
0800384c:  0b48        ldr      r0, [pc, #0x2c]  ; =0x40006400 CAN
0800384e:  fff725fe    bl       #0x800349c
08003852:  10b9        cbnz     r0, #0x800385a
08003854:  0020        movs     r0, #0
08003856:  05b0        add      sp, #0x14
08003858:  30bd        pop      {r4, r5, pc}
0800385a:  6a46        mov      r2, sp
0800385c:  0021        movs     r1, #0
0800385e:  0748        ldr      r0, [pc, #0x1c]  ; =0x40006400 CAN
08003860:  fff794fe    bl       #0x800358c
08003864:  0024        movs     r4, #0
08003866:  04e0        b        #0x8003872
08003868:  0df10b00    add.w    r0, sp, #0xb
0800386c:  005d        ldrb     r0, [r0, r4]
0800386e:  2855        strb     r0, [r5, r4]
08003870:  641c        adds     r4, r4, #1
08003872:  082c        cmp      r4, #8
08003874:  f8d3        blo      #0x8003868
08003876:  9df80a00    ldrb.w   r0, [sp, #0xa]
0800387a:  ece7        b        #0x8003856
0800387c:  40006400    .word  0x40006400  CAN

; ======== ivi_can_tx_id_0x12  called from 8005bcc,8005c52
08003880:  f0b5        push     {r4, r5, r6, r7, lr}
08003882:  85b0        sub      sp, #0x14
08003884:  0746        mov      r7, r0
08003886:  0d46        mov      r5, r1
08003888:  0024        movs     r4, #0
0800388a:  1220        movs     r0, #0x12
0800388c:  0090        str      r0, [sp]
0800388e:  0190        str      r0, [sp, #4]
08003890:  0020        movs     r0, #0
08003892:  8df80800    strb.w   r0, [sp, #8]
08003896:  8df80900    strb.w   r0, [sp, #9]
0800389a:  8df80a50    strb.w   r5, [sp, #0xa]
0800389e:  00bf        nop      
080038a0:  05e0        b        #0x80038ae
080038a2:  395d        ldrb     r1, [r7, r4]
080038a4:  0df10b00    add.w    r0, sp, #0xb
080038a8:  0155        strb     r1, [r0, r4]
080038aa:  601c        adds     r0, r4, #1
080038ac:  84b2        uxth     r4, r0
080038ae:  ac42        cmp      r4, r5
080038b0:  f7db        blt      #0x80038a2
080038b2:  6946        mov      r1, sp
080038b4:  0c48        ldr      r0, [pc, #0x30]  ; =0x40006400 CAN
080038b6:  fff7e1fe    bl       #0x800367c
080038ba:  0646        mov      r6, r0
080038bc:  0024        movs     r4, #0
080038be:  01e0        b        #0x80038c4
080038c0:  601c        adds     r0, r4, #1
080038c2:  84b2        uxth     r4, r0
080038c4:  3146        mov      r1, r6
080038c6:  0848        ldr      r0, [pc, #0x20]  ; =0x40006400 CAN
080038c8:  fff76cff    bl       #0x80037a4
080038cc:  18b9        cbnz     r0, #0x80038d6
080038ce:  40f6ff70    movw     r0, #0xfff
080038d2:  8442        cmp      r4, r0
080038d4:  f4db        blt      #0x80038c0
080038d6:  40f6ff70    movw     r0, #0xfff
080038da:  8442        cmp      r4, r0
080038dc:  02db        blt      #0x80038e4
080038de:  0120        movs     r0, #1
080038e0:  05b0        add      sp, #0x14
080038e2:  f0bd        pop      {r4, r5, r6, r7, pc}
080038e4:  0020        movs     r0, #0
080038e6:  fbe7        b        #0x80038e0
080038e8:  40006400    .word  0x40006400  CAN

; ======== sub_080038ec  called from 80071b8,80071c0
080038ec:  29b1        cbz      r1, #0x80038fa
080038ee:  064a        ldr      r2, [pc, #0x18]  ; =0xe0042000 DBGMCU
080038f0:  5268        ldr      r2, [r2, #4]
080038f2:  0243        orrs     r2, r0
080038f4:  044b        ldr      r3, [pc, #0x10]  ; =0xe0042000 DBGMCU
080038f6:  5a60        str      r2, [r3, #4]
080038f8:  04e0        b        #0x8003904
080038fa:  034a        ldr      r2, [pc, #0xc]  ; =0xe0042000 DBGMCU
080038fc:  5268        ldr      r2, [r2, #4]
080038fe:  8243        bics     r2, r0
08003900:  014b        ldr      r3, [pc, #4]  ; =0xe0042000 DBGMCU
08003902:  5a60        str      r2, [r3, #4]
08003904:  7047        bx       lr
08003906:  0000        .short 0x0000
08003908:  e0042000    .word  0xe0042000  DBGMCU

; ======== DMA1_Channel1_IRQHandler_adc  [vector DMA1_CH1]
0800390c:  2de9f05f    push.w   {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
08003910:  d24c        ldr      r4, [pc, #0x348]  ; =0x200003c8 SRAM
08003912:  72b6        cpsid    i
08003914:  05f0e2fb    bl       #0x80090dc
08003918:  0546        mov      r5, r0
0800391a:  62b6        cpsie    i
0800391c:  d048        ldr      r0, [pc, #0x340]  ; =0x40020000 DMA1
0800391e:  0168        ldr      r1, [r0]
08003920:  dff84083    ldr.w    r8, [pc, #0x340]  ; =0x20000028 SRAM
08003924:  8907        lsls     r1, r1, #0x1e
08003926:  0ed5        bpl      #0x8003946
08003928:  1034        adds     r4, #0x10
0800392a:  2188        ldrh     r1, [r4]
0800392c:  a288        ldrh     r2, [r4, #4]
0800392e:  1144        add      r1, r2
08003930:  d8f83020    ldr.w    r2, [r8, #0x30]
08003934:  a2ebc131    sub.w    r1, r2, r1, lsl #15
08003938:  d8f83020    ldr.w    r2, [r8, #0x30]
0800393c:  a2eba111    sub.w    r1, r2, r1, asr #6
08003940:  c8f83010    str.w    r1, [r8, #0x30]
08003944:  0ce0        b        #0x8003960
08003946:  2188        ldrh     r1, [r4]
08003948:  a288        ldrh     r2, [r4, #4]
0800394a:  1144        add      r1, r2
0800394c:  d8f82820    ldr.w    r2, [r8, #0x28]
08003950:  a2ebc131    sub.w    r1, r2, r1, lsl #15
08003954:  d8f82820    ldr.w    r2, [r8, #0x28]
08003958:  a2eba111    sub.w    r1, r2, r1, asr #6
0800395c:  c8f82810    str.w    r1, [r8, #0x28]
08003960:  0721        movs     r1, #7
08003962:  4160        str      r1, [r0, #4]
08003964:  c048        ldr      r0, [pc, #0x300]  ; =0x200003af SRAM
08003966:  0078        ldrb     r0, [r0]
08003968:  0328        cmp      r0, #3
0800396a:  7cd0        beq      #0x8003a66
0800396c:  dff8fc92    ldr.w    sb, [pc, #0x2fc]  ; =0x20000314 SRAM
08003970:  d9f80000    ldr.w    r0, [sb]
08003974:  78b1        cbz      r0, #0x8003996
08003976:  d9f80000    ldr.w    r0, [sb]
0800397a:  8542        cmp      r5, r0
0800397c:  03d3        blo      #0x8003986
0800397e:  d9f80000    ldr.w    r0, [sb]
08003982:  281a        subs     r0, r5, r0
08003984:  03e0        b        #0x800398e
08003986:  d9f80000    ldr.w    r0, [sb]
0800398a:  c043        mvns     r0, r0
0800398c:  2844        add      r0, r5
0800398e:  d8f80810    ldr.w    r1, [r8, #8]
08003992:  8842        cmp      r0, r1
08003994:  67d9        bls      #0x8003a66
08003996:  6088        ldrh     r0, [r4, #2]
08003998:  e188        ldrh     r1, [r4, #6]
0800399a:  dff8c0c2    ldr.w    ip, [pc, #0x2c0]  ; =0x200003c8 SRAM
0800399e:  4218        adds     r2, r0, r1
080039a0:  b8f91400    ldrsh.w  r0, [r8, #0x14]
080039a4:  0cf1200c    add.w    ip, ip, #0x20
080039a8:  2cf81020    strh.w   r2, [ip, r0, lsl #1]
080039ac:  2189        ldrh     r1, [r4, #8]
080039ae:  a389        ldrh     r3, [r4, #0xc]
080039b0:  0cf18006    add.w    r6, ip, #0x80
080039b4:  1944        add      r1, r3
080039b6:  26f81010    strh.w   r1, [r6, r0, lsl #1]
080039ba:  6389        ldrh     r3, [r4, #0xa]
080039bc:  e489        ldrh     r4, [r4, #0xe]
080039be:  06f18007    add.w    r7, r6, #0x80
080039c2:  2344        add      r3, r4
080039c4:  27f81030    strh.w   r3, [r7, r0, lsl #1]
080039c8:  b8f91640    ldrsh.w  r4, [r8, #0x16]
080039cc:  401c        adds     r0, r0, #1
080039ce:  90fbf4fa    sdiv     sl, r0, r4
080039d2:  04fb1a00    mls      r0, r4, sl, r0
080039d6:  0ffa80fa    sxth.w   sl, r0
080039da:  a8f814a0    strh.w   sl, [r8, #0x14]
080039de:  3cf81a00    ldrh.w   r0, [ip, sl, lsl #1]
080039e2:  101a        subs     r0, r2, r0
080039e4:  d8f81820    ldr.w    r2, [r8, #0x18]
080039e8:  1044        add      r0, r2
080039ea:  c8f81800    str.w    r0, [r8, #0x18]
080039ee:  36f81a20    ldrh.w   r2, [r6, sl, lsl #1]
080039f2:  891a        subs     r1, r1, r2
080039f4:  d8f81c20    ldr.w    r2, [r8, #0x1c]
080039f8:  0a44        add      r2, r1
080039fa:  c8f81c20    str.w    r2, [r8, #0x1c]
080039fe:  37f81a10    ldrh.w   r1, [r7, sl, lsl #1]
08003a02:  591a        subs     r1, r3, r1
08003a04:  d8f82030    ldr.w    r3, [r8, #0x20]
08003a08:  1944        add      r1, r3
08003a0a:  c8f82010    str.w    r1, [r8, #0x20]
08003a0e:  8318        adds     r3, r0, r2
08003a10:  5e18        adds     r6, r3, r1
08003a12:  b6fbf4f4    udiv     r4, r6, r4
08003a16:  5a2c        cmp      r4, #0x5a
08003a18:  25d9        bls      #0x8003a66
08003a1a:  954c        ldr      r4, [pc, #0x254]  ; =0x2000034c SRAM
08003a1c:  2678        ldrb     r6, [r4]
08003a1e:  002e        cmp      r6, #0
08003a20:  21d0        beq      #0x8003a66
08003a22:  2478        ldrb     r4, [r4]
08003a24:  022c        cmp      r4, #2
08003a26:  1ed0        beq      #0x8003a66
08003a28:  d8f83840    ldr.w    r4, [r8, #0x38]
08003a2c:  a542        cmp      r5, r4
08003a2e:  03d3        blo      #0x8003a38
08003a30:  d8f83840    ldr.w    r4, [r8, #0x38]
08003a34:  2e1b        subs     r6, r5, r4
08003a36:  03e0        b        #0x8003a40
08003a38:  d8f83840    ldr.w    r4, [r8, #0x38]
08003a3c:  e443        mvns     r4, r4
08003a3e:  6619        adds     r6, r4, r5
08003a40:  d8f84440    ldr.w    r4, [r8, #0x44]
08003a44:  a642        cmp      r6, r4
08003a46:  0ed9        bls      #0x8003a66
08003a48:  0024        movs     r4, #0
08003a4a:  8a4f        ldr      r7, [pc, #0x228]  ; =0x2000034e SRAM
08003a4c:  dff828e2    ldr.w    lr, [pc, #0x228]  ; =0x20000354 SRAM
08003a50:  4ff0010c    mov.w    ip, #1
08003a54:  97f800a0    ldrb.w   sl, [r7]
08003a58:  0027        movs     r7, #0
08003a5a:  baf1000f    cmp.w    sl, #0
08003a5e:  07d0        beq      #0x8003a70
08003a60:  98f834a0    ldrb.w   sl, [r8, #0x34]
08003a64:  00e0        b        #0x8003a68
08003a66:  f6e0        b        #0x8003c56
08003a68:  baf1000f    cmp.w    sl, #0
08003a6c:  58d0        beq      #0x8003b20
08003a6e:  60e0        b        #0x8003b32
08003a70:  98f834a0    ldrb.w   sl, [r8, #0x34]
08003a74:  baf1000f    cmp.w    sl, #0
08003a78:  08d1        bne      #0x8003a8c
08003a7a:  02eb010b    add.w    fp, r2, r1
08003a7e:  b0eb5b0f    cmp.w    r0, fp, lsr #1
08003a82:  03d3        blo      #0x8003a8c
08003a84:  88f834c0    strb.w   ip, [r8, #0x34]
08003a88:  0624        movs     r4, #6
08003a8a:  97e0        b        #0x8003bbc
08003a8c:  baf1000f    cmp.w    sl, #0
08003a90:  08d0        beq      #0x8003aa4
08003a92:  02eb010a    add.w    sl, r2, r1
08003a96:  b0eb5a0f    cmp.w    r0, sl, lsr #1
08003a9a:  03d8        bhi      #0x8003aa4
08003a9c:  88f83470    strb.w   r7, [r8, #0x34]
08003aa0:  0324        movs     r4, #3
08003aa2:  8be0        b        #0x8003bbc
08003aa4:  98f835a0    ldrb.w   sl, [r8, #0x35]
08003aa8:  baf1000f    cmp.w    sl, #0
08003aac:  08d1        bne      #0x8003ac0
08003aae:  00eb010b    add.w    fp, r0, r1
08003ab2:  b2eb5b0f    cmp.w    r2, fp, lsr #1
08003ab6:  03d3        blo      #0x8003ac0
08003ab8:  88f835c0    strb.w   ip, [r8, #0x35]
08003abc:  0424        movs     r4, #4
08003abe:  7de0        b        #0x8003bbc
08003ac0:  baf1000f    cmp.w    sl, #0
08003ac4:  1ad0        beq      #0x8003afc
08003ac6:  0844        add      r0, r1
08003ac8:  b2eb500f    cmp.w    r2, r0, lsr #1
08003acc:  16d8        bhi      #0x8003afc
08003ace:  88f83570    strb.w   r7, [r8, #0x35]
08003ad2:  0124        movs     r4, #1
08003ad4:  def80000    ldr.w    r0, [lr]
08003ad8:  38b1        cbz      r0, #0x8003aea
08003ada:  d8f84800    ldr.w    r0, [r8, #0x48]
08003ade:  6749        ldr      r1, [pc, #0x19c]  ; =0x112a880 
08003ae0:  281a        subs     r0, r5, r0
08003ae2:  b1fbf0f1    udiv     r1, r1, r0
08003ae6:  6648        ldr      r0, [pc, #0x198]  ; =0x20000350 SRAM
08003ae8:  0160        str      r1, [r0]
08003aea:  cef80070    str.w    r7, [lr]
08003aee:  c8f84850    str.w    r5, [r8, #0x48]
08003af2:  6448        ldr      r0, [pc, #0x190]  ; =0x2000033c SRAM
08003af4:  0068        ldr      r0, [r0]
08003af6:  03f01afa    bl       #0x8006f2e  ; digitalTogg
08003afa:  5fe0        b        #0x8003bbc
08003afc:  98f83600    ldrb.w   r0, [r8, #0x36]
08003b00:  30b9        cbnz     r0, #0x8003b10
08003b02:  b1eb530f    cmp.w    r1, r3, lsr #1
08003b06:  03d3        blo      #0x8003b10
08003b08:  88f836c0    strb.w   ip, [r8, #0x36]
08003b0c:  0224        movs     r4, #2
08003b0e:  55e0        b        #0x8003bbc
08003b10:  40b3        cbz      r0, #0x8003b64
08003b12:  b1eb530f    cmp.w    r1, r3, lsr #1
08003b16:  51d8        bhi      #0x8003bbc
08003b18:  88f83670    strb.w   r7, [r8, #0x36]
08003b1c:  0524        movs     r4, #5
08003b1e:  4de0        b        #0x8003bbc
08003b20:  02eb010b    add.w    fp, r2, r1
08003b24:  b0eb5b0f    cmp.w    r0, fp, lsr #1
08003b28:  03d3        blo      #0x8003b32
08003b2a:  88f834c0    strb.w   ip, [r8, #0x34]
08003b2e:  0624        movs     r4, #6
08003b30:  44e0        b        #0x8003bbc
08003b32:  baf1000f    cmp.w    sl, #0
08003b36:  08d0        beq      #0x8003b4a
08003b38:  02eb010a    add.w    sl, r2, r1
08003b3c:  b0eb5a0f    cmp.w    r0, sl, lsr #1
08003b40:  03d8        bhi      #0x8003b4a
08003b42:  88f83470    strb.w   r7, [r8, #0x34]
08003b46:  0324        movs     r4, #3
08003b48:  38e0        b        #0x8003bbc
08003b4a:  98f835a0    ldrb.w   sl, [r8, #0x35]
08003b4e:  baf1000f    cmp.w    sl, #0
08003b52:  08d1        bne      #0x8003b66
08003b54:  00eb010b    add.w    fp, r0, r1
08003b58:  b2eb5b0f    cmp.w    r2, fp, lsr #1
08003b5c:  03d3        blo      #0x8003b66
08003b5e:  88f835c0    strb.w   ip, [r8, #0x35]
08003b62:  0224        movs     r4, #2
08003b64:  2ae0        b        #0x8003bbc
08003b66:  baf1000f    cmp.w    sl, #0
08003b6a:  0bd0        beq      #0x8003b84
08003b6c:  0844        add      r0, r1
08003b6e:  b2eb500f    cmp.w    r2, r0, lsr #1
08003b72:  07d8        bhi      #0x8003b84
08003b74:  88f83570    strb.w   r7, [r8, #0x35]
08003b78:  0524        movs     r4, #5
08003b7a:  4248        ldr      r0, [pc, #0x108]  ; =0x2000033c SRAM
08003b7c:  0068        ldr      r0, [r0]
08003b7e:  03f0d6f9    bl       #0x8006f2e  ; digitalTogg
08003b82:  1be0        b        #0x8003bbc
08003b84:  98f83600    ldrb.w   r0, [r8, #0x36]
08003b88:  30b9        cbnz     r0, #0x8003b98
08003b8a:  b1eb530f    cmp.w    r1, r3, lsr #1
08003b8e:  03d3        blo      #0x8003b98
08003b90:  88f836c0    strb.w   ip, [r8, #0x36]
08003b94:  0424        movs     r4, #4
08003b96:  11e0        b        #0x8003bbc
08003b98:  80b1        cbz      r0, #0x8003bbc
08003b9a:  b1eb530f    cmp.w    r1, r3, lsr #1
08003b9e:  0dd8        bhi      #0x8003bbc
08003ba0:  88f83670    strb.w   r7, [r8, #0x36]
08003ba4:  0124        movs     r4, #1
08003ba6:  def80000    ldr.w    r0, [lr]
08003baa:  28b1        cbz      r0, #0x8003bb8
08003bac:  4ef66021    movw     r1, #0xea60
08003bb0:  b1fbf0f1    udiv     r1, r1, r0
08003bb4:  3248        ldr      r0, [pc, #0xc8]  ; =0x20000350 SRAM
08003bb6:  0160        str      r1, [r0]
08003bb8:  cef80070    str.w    r7, [lr]
08003bbc:  002c        cmp      r4, #0
08003bbe:  4ad0        beq      #0x8003c56
08003bc0:  d8f81000    ldr.w    r0, [r8, #0x10]
08003bc4:  8642        cmp      r6, r0
08003bc6:  46dd        ble      #0x8003c56
08003bc8:  d8f80c00    ldr.w    r0, [r8, #0xc]
08003bcc:  8642        cmp      r6, r0
08003bce:  00dd        ble      #0x8003bd2
08003bd0:  0646        mov      r6, r0
08003bd2:  d8f84000    ldr.w    r0, [r8, #0x40]
08003bd6:  d8f84010    ldr.w    r1, [r8, #0x40]
08003bda:  c0ebc630    rsb      r0, r0, r6, lsl #15
08003bde:  01ebe000    add.w    r0, r1, r0, asr #3
08003be2:  c8f84000    str.w    r0, [r8, #0x40]
08003be6:  d8f84000    ldr.w    r0, [r8, #0x40]
08003bea:  c013        asrs     r0, r0, #0xf
08003bec:  c8f83c00    str.w    r0, [r8, #0x3c]
08003bf0:  2548        ldr      r0, [pc, #0x94]  ; =0x20000304 SRAM
08003bf2:  0470        strb     r4, [r0]
08003bf4:  c9f80070    str.w    r7, [sb]
08003bf8:  d8f83c00    ldr.w    r0, [r8, #0x3c]
08003bfc:  b8f90410    ldrsh.w  r1, [r8, #4]
08003c00:  b0fbf1f1    udiv     r1, r0, r1
08003c04:  b8f91600    ldrsh.w  r0, [r8, #0x16]
08003c08:  801c        adds     r0, r0, #2
08003c0a:  00eb8002    add.w    r2, r0, r0, lsl #2
08003c0e:  02ebc000    add.w    r0, r2, r0, lsl #3
08003c12:  00ebd070    add.w    r0, r0, r0, lsr #31
08003c16:  d8f83c20    ldr.w    r2, [r8, #0x3c]
08003c1a:  4010        asrs     r0, r0, #1
08003c1c:  c0eb5200    rsb      r0, r0, r2, lsr #1
08003c20:  d8f83c20    ldr.w    r2, [r8, #0x3c]
08003c24:  401a        subs     r0, r0, r1
08003c26:  1949        ldr      r1, [pc, #0x64]  ; =0x8006fb9 flash
08003c28:  05f0d2fa    bl       #0x80091d0
08003c2c:  c8f83850    str.w    r5, [r8, #0x38]
08003c30:  01f012fd    bl       #0x8005658
08003c34:  d8f83c00    ldr.w    r0, [r8, #0x3c]
08003c38:  00eb4000    add.w    r0, r0, r0, lsl #1
08003c3c:  8008        lsrs     r0, r0, #2
08003c3e:  c8f84400    str.w    r0, [r8, #0x44]
08003c42:  d8f82800    ldr.w    r0, [r8, #0x28]
08003c46:  d8f82c10    ldr.w    r1, [r8, #0x2c]
08003c4a:  8842        cmp      r0, r1
08003c4c:  03dd        ble      #0x8003c56
08003c4e:  d8f82800    ldr.w    r0, [r8, #0x28]
08003c52:  c8f82c00    str.w    r0, [r8, #0x2c]
08003c56:  bde8f09f    pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
08003c5a:  0000        .short 0x0000
08003c5c:  200003c8    .word  0x200003c8  SRAM
08003c60:  40020000    .word  0x40020000  DMA1
08003c64:  20000028    .word  0x20000028  SRAM
08003c68:  200003af    .word  0x200003af  SRAM
08003c6c:  20000314    .word  0x20000314  SRAM
08003c70:  2000034c    .word  0x2000034c  SRAM
08003c74:  2000034e    .word  0x2000034e  SRAM
08003c78:  20000354    .word  0x20000354  SRAM
08003c7c:  0112a880    .word  0x0112a880  
08003c80:  20000350    .word  0x20000350  SRAM
08003c84:  2000033c    .word  0x2000033c  SRAM
08003c88:  20000304    .word  0x20000304  SRAM
08003c8c:  08006fb9    .word  0x08006fb9  flash

; ======== sub_08003c90  [vector DMA1_CH4]
08003c90:  10b5        push     {r4, lr}
08003c92:  4ff40050    mov.w    r0, #0x2000
08003c96:  00f011f8    bl       #0x8003cbc
08003c9a:  0021        movs     r1, #0
08003c9c:  0548        ldr      r0, [pc, #0x14]  ; =0x40020044 DMA1+0x44
08003c9e:  00f01bf8    bl       #0x8003cd8
08003ca2:  0548        ldr      r0, [pc, #0x14]  ; =0x20001ee8 SRAM
08003ca4:  0168        ldr      r1, [r0]
08003ca6:  4068        ldr      r0, [r0, #4]
08003ca8:  8142        cmp      r1, r0
08003caa:  01d0        beq      #0x8003cb0
08003cac:  05f0aef8    bl       #0x8008e0c
08003cb0:  10bd        pop      {r4, pc}
08003cb2:  0000        .short 0x0000
08003cb4:  40020044    .word  0x40020044  DMA1+0x44
08003cb8:  20001ee8    .word  0x20001ee8  SRAM

; ======== sub_08003cbc  called from 8005798,8003c96
08003cbc:  00f08051    and      r1, r0, #0x10000000
08003cc0:  11b1        cbz      r1, #0x8003cc8
08003cc2:  0349        ldr      r1, [pc, #0xc]  ; =0x40020404 float 2.0315
08003cc4:  0860        str      r0, [r1]
08003cc6:  01e0        b        #0x8003ccc
08003cc8:  0249        ldr      r1, [pc, #8]  ; =0x40020000 DMA1
08003cca:  4860        str      r0, [r1, #4]
08003ccc:  7047        bx       lr
08003cce:  0000        .short 0x0000
08003cd0:  40020404    .word  0x40020404  float 2.0315
08003cd4:  40020000    .word  0x40020000  DMA1

; ======== sub_08003cd8  called from 80057a0,8008e5e,8003c9e
08003cd8:  21b1        cbz      r1, #0x8003ce4
08003cda:  0268        ldr      r2, [r0]
08003cdc:  42f00102    orr      r2, r2, #1
08003ce0:  0260        str      r2, [r0]
08003ce2:  04e0        b        #0x8003cee
08003ce4:  0268        ldr      r2, [r0]
08003ce6:  4ff6fe73    movw     r3, #0xfffe
08003cea:  1a40        ands     r2, r3
08003cec:  0260        str      r2, [r0]
08003cee:  7047        bx       lr

; ======== sub_08003cf0  called from 8005754
08003cf0:  0168        ldr      r1, [r0]
08003cf2:  4ff6fe72    movw     r2, #0xfffe
08003cf6:  1140        ands     r1, r2
08003cf8:  0160        str      r1, [r0]
08003cfa:  0021        movs     r1, #0
08003cfc:  0160        str      r1, [r0]
08003cfe:  4160        str      r1, [r0, #4]
08003d00:  8160        str      r1, [r0, #8]
08003d02:  c160        str      r1, [r0, #0xc]
08003d04:  4b49        ldr      r1, [pc, #0x12c]  ; =0x40020008 DMA1+0x8
08003d06:  8842        cmp      r0, r1
08003d08:  08d1        bne      #0x8003d1c
08003d0a:  4a49        ldr      r1, [pc, #0x128]  ; =0x40020008 DMA1+0x8
08003d0c:  0839        subs     r1, #8
08003d0e:  4968        ldr      r1, [r1, #4]
08003d10:  41f00f01    orr      r1, r1, #0xf
08003d14:  474a        ldr      r2, [pc, #0x11c]  ; =0x40020008 DMA1+0x8
08003d16:  083a        subs     r2, #8
08003d18:  5160        str      r1, [r2, #4]
08003d1a:  8ae0        b        #0x8003e32
08003d1c:  4549        ldr      r1, [pc, #0x114]  ; =0x40020008 DMA1+0x8
08003d1e:  1431        adds     r1, #0x14
08003d20:  8842        cmp      r0, r1
08003d22:  08d1        bne      #0x8003d36
08003d24:  4349        ldr      r1, [pc, #0x10c]  ; =0x40020008 DMA1+0x8
08003d26:  0839        subs     r1, #8
08003d28:  4968        ldr      r1, [r1, #4]
08003d2a:  41f0f001    orr      r1, r1, #0xf0
08003d2e:  414a        ldr      r2, [pc, #0x104]  ; =0x40020008 DMA1+0x8
08003d30:  083a        subs     r2, #8
08003d32:  5160        str      r1, [r2, #4]
08003d34:  7de0        b        #0x8003e32
08003d36:  3f49        ldr      r1, [pc, #0xfc]  ; =0x40020008 DMA1+0x8
08003d38:  2831        adds     r1, #0x28
08003d3a:  8842        cmp      r0, r1
08003d3c:  08d1        bne      #0x8003d50
08003d3e:  3d49        ldr      r1, [pc, #0xf4]  ; =0x40020008 DMA1+0x8
08003d40:  0839        subs     r1, #8
08003d42:  4968        ldr      r1, [r1, #4]
08003d44:  41f47061    orr      r1, r1, #0xf00
08003d48:  3a4a        ldr      r2, [pc, #0xe8]  ; =0x40020008 DMA1+0x8
08003d4a:  083a        subs     r2, #8
08003d4c:  5160        str      r1, [r2, #4]
08003d4e:  70e0        b        #0x8003e32
08003d50:  3849        ldr      r1, [pc, #0xe0]  ; =0x40020008 DMA1+0x8
08003d52:  3c31        adds     r1, #0x3c
08003d54:  8842        cmp      r0, r1
08003d56:  08d1        bne      #0x8003d6a
08003d58:  3649        ldr      r1, [pc, #0xd8]  ; =0x40020008 DMA1+0x8
08003d5a:  0839        subs     r1, #8
08003d5c:  4968        ldr      r1, [r1, #4]
08003d5e:  41f47041    orr      r1, r1, #0xf000
08003d62:  344a        ldr      r2, [pc, #0xd0]  ; =0x40020008 DMA1+0x8
08003d64:  083a        subs     r2, #8
08003d66:  5160        str      r1, [r2, #4]
08003d68:  63e0        b        #0x8003e32
08003d6a:  3249        ldr      r1, [pc, #0xc8]  ; =0x40020008 DMA1+0x8
08003d6c:  5031        adds     r1, #0x50
08003d6e:  8842        cmp      r0, r1
08003d70:  08d1        bne      #0x8003d84
08003d72:  3049        ldr      r1, [pc, #0xc0]  ; =0x40020008 DMA1+0x8
08003d74:  0839        subs     r1, #8
08003d76:  4968        ldr      r1, [r1, #4]
08003d78:  41f47021    orr      r1, r1, #0xf0000
08003d7c:  2d4a        ldr      r2, [pc, #0xb4]  ; =0x40020008 DMA1+0x8
08003d7e:  083a        subs     r2, #8
08003d80:  5160        str      r1, [r2, #4]
08003d82:  56e0        b        #0x8003e32
08003d84:  2b49        ldr      r1, [pc, #0xac]  ; =0x40020008 DMA1+0x8
08003d86:  6431        adds     r1, #0x64
08003d88:  8842        cmp      r0, r1
08003d8a:  08d1        bne      #0x8003d9e
08003d8c:  2949        ldr      r1, [pc, #0xa4]  ; =0x40020008 DMA1+0x8
08003d8e:  0839        subs     r1, #8
08003d90:  4968        ldr      r1, [r1, #4]
08003d92:  41f47001    orr      r1, r1, #0xf00000
08003d96:  274a        ldr      r2, [pc, #0x9c]  ; =0x40020008 DMA1+0x8
08003d98:  083a        subs     r2, #8
08003d9a:  5160        str      r1, [r2, #4]
08003d9c:  49e0        b        #0x8003e32
08003d9e:  2549        ldr      r1, [pc, #0x94]  ; =0x40020008 DMA1+0x8
08003da0:  7831        adds     r1, #0x78
08003da2:  8842        cmp      r0, r1
08003da4:  08d1        bne      #0x8003db8
08003da6:  2349        ldr      r1, [pc, #0x8c]  ; =0x40020008 DMA1+0x8
08003da8:  0839        subs     r1, #8
08003daa:  4968        ldr      r1, [r1, #4]
08003dac:  41f07061    orr      r1, r1, #0xf000000
08003db0:  204a        ldr      r2, [pc, #0x80]  ; =0x40020008 DMA1+0x8
08003db2:  083a        subs     r2, #8
08003db4:  5160        str      r1, [r2, #4]
08003db6:  3ce0        b        #0x8003e32
08003db8:  1f49        ldr      r1, [pc, #0x7c]  ; =0x40020408 float 2.0315
08003dba:  8842        cmp      r0, r1
08003dbc:  06d1        bne      #0x8003dcc
08003dbe:  011f        subs     r1, r0, #4
08003dc0:  0968        ldr      r1, [r1]
08003dc2:  41f00f01    orr      r1, r1, #0xf
08003dc6:  021f        subs     r2, r0, #4
08003dc8:  1160        str      r1, [r2]
08003dca:  32e0        b        #0x8003e32
08003dcc:  1a49        ldr      r1, [pc, #0x68]  ; =0x40020408 float 2.0315
08003dce:  1431        adds     r1, #0x14
08003dd0:  8842        cmp      r0, r1
08003dd2:  08d1        bne      #0x8003de6
08003dd4:  1849        ldr      r1, [pc, #0x60]  ; =0x40020408 float 2.0315
08003dd6:  091f        subs     r1, r1, #4
08003dd8:  0968        ldr      r1, [r1]
08003dda:  41f0f001    orr      r1, r1, #0xf0
08003dde:  164a        ldr      r2, [pc, #0x58]  ; =0x40020408 float 2.0315
08003de0:  121f        subs     r2, r2, #4
08003de2:  1160        str      r1, [r2]
08003de4:  25e0        b        #0x8003e32
08003de6:  1449        ldr      r1, [pc, #0x50]  ; =0x40020408 float 2.0315
08003de8:  2831        adds     r1, #0x28
08003dea:  8842        cmp      r0, r1
08003dec:  08d1        bne      #0x8003e00
08003dee:  1249        ldr      r1, [pc, #0x48]  ; =0x40020408 float 2.0315
08003df0:  091f        subs     r1, r1, #4
08003df2:  0968        ldr      r1, [r1]
08003df4:  41f47061    orr      r1, r1, #0xf00
08003df8:  0f4a        ldr      r2, [pc, #0x3c]  ; =0x40020408 float 2.0315
08003dfa:  121f        subs     r2, r2, #4
08003dfc:  1160        str      r1, [r2]
08003dfe:  18e0        b        #0x8003e32
08003e00:  0d49        ldr      r1, [pc, #0x34]  ; =0x40020408 float 2.0315
08003e02:  3c31        adds     r1, #0x3c
08003e04:  8842        cmp      r0, r1
08003e06:  08d1        bne      #0x8003e1a
08003e08:  0b49        ldr      r1, [pc, #0x2c]  ; =0x40020408 float 2.0315
08003e0a:  091f        subs     r1, r1, #4
08003e0c:  0968        ldr      r1, [r1]
08003e0e:  41f47041    orr      r1, r1, #0xf000
08003e12:  094a        ldr      r2, [pc, #0x24]  ; =0x40020408 float 2.0315
08003e14:  121f        subs     r2, r2, #4
08003e16:  1160        str      r1, [r2]
08003e18:  0be0        b        #0x8003e32
08003e1a:  0749        ldr      r1, [pc, #0x1c]  ; =0x40020408 float 2.0315
08003e1c:  5031        adds     r1, #0x50
08003e1e:  8842        cmp      r0, r1
08003e20:  07d1        bne      #0x8003e32
08003e22:  0549        ldr      r1, [pc, #0x14]  ; =0x40020408 float 2.0315
08003e24:  091f        subs     r1, r1, #4
08003e26:  0968        ldr      r1, [r1]
08003e28:  41f47021    orr      r1, r1, #0xf0000
08003e2c:  024a        ldr      r2, [pc, #8]  ; =0x40020408 float 2.0315
08003e2e:  121f        subs     r2, r2, #4
08003e30:  1160        str      r1, [r2]
08003e32:  7047        bx       lr
08003e34:  40020008    .word  0x40020008  DMA1+0x8
08003e38:  40020408    .word  0x40020408  float 2.0315

; ======== sub_08003e3c  called from 8005792
08003e3c:  1ab1        cbz      r2, #0x8003e46
08003e3e:  0368        ldr      r3, [r0]
08003e40:  0b43        orrs     r3, r1
08003e42:  0360        str      r3, [r0]
08003e44:  02e0        b        #0x8003e4c
08003e46:  0368        ldr      r3, [r0]
08003e48:  8b43        bics     r3, r1
08003e4a:  0360        str      r3, [r0]
08003e4c:  7047        bx       lr

; ======== sub_08003e4e  called from 8005788
08003e4e:  10b5        push     {r4, lr}
08003e50:  0022        movs     r2, #0
08003e52:  0268        ldr      r2, [r0]
08003e54:  47f6f073    movw     r3, #0x7ff0
08003e58:  9a43        bics     r2, r3
08003e5a:  0c6a        ldr      r4, [r1, #0x20]
08003e5c:  8b68        ldr      r3, [r1, #8]
08003e5e:  2343        orrs     r3, r4
08003e60:  0c69        ldr      r4, [r1, #0x10]
08003e62:  2343        orrs     r3, r4
08003e64:  4c69        ldr      r4, [r1, #0x14]
08003e66:  2343        orrs     r3, r4
08003e68:  8c69        ldr      r4, [r1, #0x18]
08003e6a:  2343        orrs     r3, r4
08003e6c:  cc69        ldr      r4, [r1, #0x1c]
08003e6e:  2343        orrs     r3, r4
08003e70:  4c6a        ldr      r4, [r1, #0x24]
08003e72:  2343        orrs     r3, r4
08003e74:  8c6a        ldr      r4, [r1, #0x28]
08003e76:  2343        orrs     r3, r4
08003e78:  1a43        orrs     r2, r3
08003e7a:  0260        str      r2, [r0]
08003e7c:  cb68        ldr      r3, [r1, #0xc]
08003e7e:  4360        str      r3, [r0, #4]
08003e80:  0b68        ldr      r3, [r1]
08003e82:  8360        str      r3, [r0, #8]
08003e84:  4b68        ldr      r3, [r1, #4]
08003e86:  c360        str      r3, [r0, #0xc]
08003e88:  10bd        pop      {r4, pc}
08003e8a:  0000        .short 0x0000

; ======== sub_08003e8c  called from 80043ea,8008b7a
08003e8c:  0149        ldr      r1, [pc, #4]  ; =0x40010414 EXTI+0x14
08003e8e:  0860        str      r0, [r1]
08003e90:  7047        bx       lr
08003e92:  0000        .short 0x0000
08003e94:  40010414    .word  0x40010414  EXTI+0x14

; ======== sub_08003e98  called from 80043be
08003e98:  0146        mov      r1, r0
08003e9a:  0020        movs     r0, #0
08003e9c:  0022        movs     r2, #0
08003e9e:  074b        ldr      r3, [pc, #0x1c]  ; =0x40010400 EXTI
08003ea0:  1b68        ldr      r3, [r3]
08003ea2:  03ea0102    and.w    r2, r3, r1
08003ea6:  054b        ldr      r3, [pc, #0x14]  ; =0x40010400 EXTI
08003ea8:  1433        adds     r3, #0x14
08003eaa:  1b68        ldr      r3, [r3]
08003eac:  0b40        ands     r3, r1
08003eae:  13b1        cbz      r3, #0x8003eb6
08003eb0:  0ab1        cbz      r2, #0x8003eb6
08003eb2:  0120        movs     r0, #1
08003eb4:  00e0        b        #0x8003eb8
08003eb6:  0020        movs     r0, #0
08003eb8:  7047        bx       lr
08003eba:  0000        .short 0x0000
08003ebc:  40010400    .word  0x40010400  EXTI

; ======== sub_08003ec0  called from 8008b98
08003ec0:  0021        movs     r1, #0
08003ec2:  2349        ldr      r1, [pc, #0x8c]  ; =0x40010400 EXTI
08003ec4:  8279        ldrb     r2, [r0, #6]
08003ec6:  002a        cmp      r2, #0
08003ec8:  3ad0        beq      #0x8003f40
08003eca:  0a46        mov      r2, r1
08003ecc:  1268        ldr      r2, [r2]
08003ece:  0368        ldr      r3, [r0]
08003ed0:  9a43        bics     r2, r3
08003ed2:  0b46        mov      r3, r1
08003ed4:  1a60        str      r2, [r3]
08003ed6:  0a1d        adds     r2, r1, #4
08003ed8:  1268        ldr      r2, [r2]
08003eda:  0368        ldr      r3, [r0]
08003edc:  9a43        bics     r2, r3
08003ede:  0b1d        adds     r3, r1, #4
08003ee0:  1a60        str      r2, [r3]
08003ee2:  0279        ldrb     r2, [r0, #4]
08003ee4:  1144        add      r1, r2
08003ee6:  0a68        ldr      r2, [r1]
08003ee8:  0368        ldr      r3, [r0]
08003eea:  1a43        orrs     r2, r3
08003eec:  0a60        str      r2, [r1]
08003eee:  184a        ldr      r2, [pc, #0x60]  ; =0x40010400 EXTI
08003ef0:  0832        adds     r2, #8
08003ef2:  1268        ldr      r2, [r2]
08003ef4:  0368        ldr      r3, [r0]
08003ef6:  9a43        bics     r2, r3
08003ef8:  154b        ldr      r3, [pc, #0x54]  ; =0x40010400 EXTI
08003efa:  0833        adds     r3, #8
08003efc:  1a60        str      r2, [r3]
08003efe:  1a1d        adds     r2, r3, #4
08003f00:  1268        ldr      r2, [r2]
08003f02:  0368        ldr      r3, [r0]
08003f04:  9a43        bics     r2, r3
08003f06:  124b        ldr      r3, [pc, #0x48]  ; =0x40010400 EXTI
08003f08:  0c33        adds     r3, #0xc
08003f0a:  1a60        str      r2, [r3]
08003f0c:  4279        ldrb     r2, [r0, #5]
08003f0e:  102a        cmp      r2, #0x10
08003f10:  0ed1        bne      #0x8003f30
08003f12:  1a1f        subs     r2, r3, #4
08003f14:  1268        ldr      r2, [r2]
08003f16:  0368        ldr      r3, [r0]
08003f18:  1a43        orrs     r2, r3
08003f1a:  0d4b        ldr      r3, [pc, #0x34]  ; =0x40010400 EXTI
08003f1c:  0833        adds     r3, #8
08003f1e:  1a60        str      r2, [r3]
08003f20:  1a1d        adds     r2, r3, #4
08003f22:  1268        ldr      r2, [r2]
08003f24:  0368        ldr      r3, [r0]
08003f26:  1a43        orrs     r2, r3
08003f28:  094b        ldr      r3, [pc, #0x24]  ; =0x40010400 EXTI
08003f2a:  0c33        adds     r3, #0xc
08003f2c:  1a60        str      r2, [r3]
08003f2e:  0de0        b        #0x8003f4c
08003f30:  0749        ldr      r1, [pc, #0x1c]  ; =0x40010400 EXTI
08003f32:  4279        ldrb     r2, [r0, #5]
08003f34:  1144        add      r1, r2
08003f36:  0a68        ldr      r2, [r1]
08003f38:  0368        ldr      r3, [r0]
08003f3a:  1a43        orrs     r2, r3
08003f3c:  0a60        str      r2, [r1]
08003f3e:  05e0        b        #0x8003f4c
08003f40:  0279        ldrb     r2, [r0, #4]
08003f42:  1144        add      r1, r2
08003f44:  0a68        ldr      r2, [r1]
08003f46:  0368        ldr      r3, [r0]
08003f48:  9a43        bics     r2, r3
08003f4a:  0a60        str      r2, [r1]
08003f4c:  7047        bx       lr
08003f4e:  0000        .short 0x0000
08003f50:  40010400    .word  0x40010400  EXTI

; ======== sub_08003f54  called from 8006e94
08003f54:  0149        ldr      r1, [pc, #4]  ; =0x40022000 FLASH
08003f56:  c860        str      r0, [r1, #0xc]
08003f58:  7047        bx       lr
08003f5a:  0000        .short 0x0000
08003f5c:  40022000    .word  0x40022000  FLASH

; ======== sub_08003f60  called from 8006e9a
08003f60:  30b5        push     {r4, r5, lr}
08003f62:  0446        mov      r4, r0
08003f64:  0425        movs     r5, #4
08003f66:  4ff43020    mov.w    r0, #0xb0000
08003f6a:  00f085f8    bl       #0x8004078
08003f6e:  0546        mov      r5, r0
08003f70:  042d        cmp      r5, #4
08003f72:  17d1        bne      #0x8003fa4
08003f74:  0c48        ldr      r0, [pc, #0x30]  ; =0x40022000 FLASH
08003f76:  0069        ldr      r0, [r0, #0x10]
08003f78:  40f00200    orr      r0, r0, #2
08003f7c:  0a49        ldr      r1, [pc, #0x28]  ; =0x40022000 FLASH
08003f7e:  0861        str      r0, [r1, #0x10]
08003f80:  0846        mov      r0, r1
08003f82:  4461        str      r4, [r0, #0x14]
08003f84:  0069        ldr      r0, [r0, #0x10]
08003f86:  40f04000    orr      r0, r0, #0x40
08003f8a:  0861        str      r0, [r1, #0x10]
08003f8c:  4ff43020    mov.w    r0, #0xb0000
08003f90:  00f072f8    bl       #0x8004078
08003f94:  0546        mov      r5, r0
08003f96:  0448        ldr      r0, [pc, #0x10]  ; =0x40022000 FLASH
08003f98:  0069        ldr      r0, [r0, #0x10]
08003f9a:  41f6fd71    movw     r1, #0x1ffd
08003f9e:  0840        ands     r0, r1
08003fa0:  0149        ldr      r1, [pc, #4]  ; =0x40022000 FLASH
08003fa2:  0861        str      r0, [r1, #0x10]
08003fa4:  2846        mov      r0, r5
08003fa6:  30bd        pop      {r4, r5, pc}
08003fa8:  40022000    .word  0x40022000  FLASH

; ======== sub_08003fac  called from 800407e,8004086
08003fac:  0420        movs     r0, #4
08003fae:  0b49        ldr      r1, [pc, #0x2c]  ; =0x40022000 FLASH
08003fb0:  c968        ldr      r1, [r1, #0xc]
08003fb2:  01f00101    and      r1, r1, #1
08003fb6:  09b1        cbz      r1, #0x8003fbc
08003fb8:  0120        movs     r0, #1
08003fba:  0ee0        b        #0x8003fda
08003fbc:  0749        ldr      r1, [pc, #0x1c]  ; =0x40022000 FLASH
08003fbe:  c968        ldr      r1, [r1, #0xc]
08003fc0:  01f00401    and      r1, r1, #4
08003fc4:  09b1        cbz      r1, #0x8003fca
08003fc6:  0220        movs     r0, #2
08003fc8:  07e0        b        #0x8003fda
08003fca:  0449        ldr      r1, [pc, #0x10]  ; =0x40022000 FLASH
08003fcc:  c968        ldr      r1, [r1, #0xc]
08003fce:  01f01001    and      r1, r1, #0x10
08003fd2:  09b1        cbz      r1, #0x8003fd8
08003fd4:  0320        movs     r0, #3
08003fd6:  00e0        b        #0x8003fda
08003fd8:  0420        movs     r0, #4
08003fda:  7047        bx       lr
08003fdc:  40022000    .word  0x40022000  FLASH

; ======== sub_08003fe0  called from 8006eca
08003fe0:  0348        ldr      r0, [pc, #0xc]  ; =0x40022000 FLASH
08003fe2:  0069        ldr      r0, [r0, #0x10]
08003fe4:  40f08000    orr      r0, r0, #0x80
08003fe8:  0149        ldr      r1, [pc, #4]  ; =0x40022000 FLASH
08003fea:  0861        str      r0, [r1, #0x10]
08003fec:  7047        bx       lr
08003fee:  0000        .short 0x0000
08003ff0:  40022000    .word  0x40022000  FLASH

; ======== sub_08003ff4  called from 8006eb0
08003ff4:  78b5        push     {r3, r4, r5, r6, lr}
08003ff6:  0646        mov      r6, r0
08003ff8:  0c46        mov      r4, r1
08003ffa:  0425        movs     r5, #4
08003ffc:  0020        movs     r0, #0
08003ffe:  0090        str      r0, [sp]
08004000:  e802        lsls     r0, r5, #0xb
08004002:  00f039f8    bl       #0x8004078
08004006:  0546        mov      r5, r0
08004008:  042d        cmp      r5, #4
0800400a:  24d1        bne      #0x8004056
0800400c:  1348        ldr      r0, [pc, #0x4c]  ; =0x40022000 FLASH
0800400e:  0069        ldr      r0, [r0, #0x10]
08004010:  40f00100    orr      r0, r0, #1
08004014:  1149        ldr      r1, [pc, #0x44]  ; =0x40022000 FLASH
08004016:  0861        str      r0, [r1, #0x10]
08004018:  3480        strh     r4, [r6]
0800401a:  e802        lsls     r0, r5, #0xb
0800401c:  00f02cf8    bl       #0x8004078
08004020:  0546        mov      r5, r0
08004022:  042d        cmp      r5, #4
08004024:  10d1        bne      #0x8004048
08004026:  b01c        adds     r0, r6, #2
08004028:  0090        str      r0, [sp]
0800402a:  200c        lsrs     r0, r4, #0x10
0800402c:  0099        ldr      r1, [sp]
0800402e:  0880        strh     r0, [r1]
08004030:  e802        lsls     r0, r5, #0xb
08004032:  00f021f8    bl       #0x8004078
08004036:  0546        mov      r5, r0
08004038:  0848        ldr      r0, [pc, #0x20]  ; =0x40022000 FLASH
0800403a:  0069        ldr      r0, [r0, #0x10]
0800403c:  41f6fe71    movw     r1, #0x1ffe
08004040:  0840        ands     r0, r1
08004042:  0649        ldr      r1, [pc, #0x18]  ; =0x40022000 FLASH
08004044:  0861        str      r0, [r1, #0x10]
08004046:  06e0        b        #0x8004056
08004048:  0448        ldr      r0, [pc, #0x10]  ; =0x40022000 FLASH
0800404a:  0069        ldr      r0, [r0, #0x10]
0800404c:  41f6fe71    movw     r1, #0x1ffe
08004050:  0840        ands     r0, r1
08004052:  0249        ldr      r1, [pc, #8]  ; =0x40022000 FLASH
08004054:  0861        str      r0, [r1, #0x10]
08004056:  2846        mov      r0, r5
08004058:  78bd        pop      {r3, r4, r5, r6, pc}
0800405a:  0000        .short 0x0000
0800405c:  40022000    .word  0x40022000  FLASH

; ======== sub_08004060  called from 8006e8e
08004060:  0248        ldr      r0, [pc, #8]  ; =0x45670123 float 3696.07
08004062:  0349        ldr      r1, [pc, #0xc]  ; =0x40022000 FLASH
08004064:  4860        str      r0, [r1, #4]
08004066:  0348        ldr      r0, [pc, #0xc]  ; =0xcdef89ab float -5.02347e+08
08004068:  4860        str      r0, [r1, #4]
0800406a:  7047        bx       lr
0800406c:  45670123    .word  0x45670123  float 3696.07
08004070:  40022000    .word  0x40022000  FLASH
08004074:  cdef89ab    .word  0xcdef89ab  float -5.02347e+08

; ======== sub_08004078  called from 8004002,800401c,8004032,8003f6a,8003f90
08004078:  00b5        push     {lr}
0800407a:  0246        mov      r2, r0
0800407c:  0423        movs     r3, #4
0800407e:  fff795ff    bl       #0x8003fac
08004082:  0346        mov      r3, r0
08004084:  03e0        b        #0x800408e
08004086:  fff791ff    bl       #0x8003fac
0800408a:  0346        mov      r3, r0
0800408c:  521e        subs     r2, r2, #1
0800408e:  012b        cmp      r3, #1
08004090:  01d1        bne      #0x8004096
08004092:  002a        cmp      r2, #0
08004094:  f7d1        bne      #0x8004086
08004096:  02b9        cbnz     r2, #0x800409a
08004098:  0523        movs     r3, #5
0800409a:  1846        mov      r0, r3
0800409c:  00bd        pop      {pc}

; ======== sub_0800409e  called from 8006f26,80034f6,800350c,8005034,800504a,8007138,800714c,8007160
0800409e:  2de9f041    push.w   {r4, r5, r6, r7, r8, lr}
080040a2:  0246        mov      r2, r0
080040a4:  0025        movs     r5, #0
080040a6:  0026        movs     r6, #0
080040a8:  0020        movs     r0, #0
080040aa:  0023        movs     r3, #0
080040ac:  0024        movs     r4, #0
080040ae:  0027        movs     r7, #0
080040b0:  91f803c0    ldrb.w   ip, [r1, #3]
080040b4:  0cf00f05    and      r5, ip, #0xf
080040b8:  91f803c0    ldrb.w   ip, [r1, #3]
080040bc:  0cf0100c    and      ip, ip, #0x10
080040c0:  bcf1000f    cmp.w    ip, #0
080040c4:  03d0        beq      #0x80040ce
080040c6:  91f802c0    ldrb.w   ip, [r1, #2]
080040ca:  4cea0505    orr.w    r5, ip, r5
080040ce:  91f800c0    ldrb.w   ip, [r1]
080040d2:  bcf1000f    cmp.w    ip, #0
080040d6:  31d0        beq      #0x800413c
080040d8:  1468        ldr      r4, [r2]
080040da:  0020        movs     r0, #0
080040dc:  2be0        b        #0x8004136
080040de:  4ff0010c    mov.w    ip, #1
080040e2:  0cfa00f3    lsl.w    r3, ip, r0
080040e6:  b1f800c0    ldrh.w   ip, [r1]
080040ea:  0cea0306    and.w    r6, ip, r3
080040ee:  9e42        cmp      r6, r3
080040f0:  20d1        bne      #0x8004134
080040f2:  8300        lsls     r3, r0, #2
080040f4:  4ff00f0c    mov.w    ip, #0xf
080040f8:  0cfa03f7    lsl.w    r7, ip, r3
080040fc:  bc43        bics     r4, r7
080040fe:  05fa03fc    lsl.w    ip, r5, r3
08004102:  4cea0404    orr.w    r4, ip, r4
08004106:  91f803c0    ldrb.w   ip, [r1, #3]
0800410a:  bcf1280f    cmp.w    ip, #0x28
0800410e:  06d1        bne      #0x800411e
08004110:  4ff0010c    mov.w    ip, #1
08004114:  0cfa00fc    lsl.w    ip, ip, r0
08004118:  c2f814c0    str.w    ip, [r2, #0x14]
0800411c:  0ae0        b        #0x8004134
0800411e:  91f803c0    ldrb.w   ip, [r1, #3]
08004122:  bcf1480f    cmp.w    ip, #0x48
08004126:  05d1        bne      #0x8004134
08004128:  4ff0010c    mov.w    ip, #1
0800412c:  0cfa00fc    lsl.w    ip, ip, r0
08004130:  c2f810c0    str.w    ip, [r2, #0x10]
08004134:  401c        adds     r0, r0, #1
08004136:  0828        cmp      r0, #8
08004138:  d1d3        blo      #0x80040de
0800413a:  1460        str      r4, [r2]
0800413c:  b1f800c0    ldrh.w   ip, [r1]
08004140:  bcf1ff0f    cmp.w    ip, #0xff
08004144:  34dd        ble      #0x80041b0
08004146:  5468        ldr      r4, [r2, #4]
08004148:  0020        movs     r0, #0
0800414a:  2ee0        b        #0x80041aa
0800414c:  00f1080c    add.w    ip, r0, #8
08004150:  4ff00108    mov.w    r8, #1
08004154:  08fa0cf3    lsl.w    r3, r8, ip
08004158:  b1f800c0    ldrh.w   ip, [r1]
0800415c:  0cea0306    and.w    r6, ip, r3
08004160:  9e42        cmp      r6, r3
08004162:  21d1        bne      #0x80041a8
08004164:  8300        lsls     r3, r0, #2
08004166:  4ff00f0c    mov.w    ip, #0xf
0800416a:  0cfa03f7    lsl.w    r7, ip, r3
0800416e:  bc43        bics     r4, r7
08004170:  05fa03fc    lsl.w    ip, r5, r3
08004174:  4cea0404    orr.w    r4, ip, r4
08004178:  91f803c0    ldrb.w   ip, [r1, #3]
0800417c:  bcf1280f    cmp.w    ip, #0x28
08004180:  05d1        bne      #0x800418e
08004182:  00f1080c    add.w    ip, r0, #8
08004186:  08fa0cf8    lsl.w    r8, r8, ip
0800418a:  c2f81480    str.w    r8, [r2, #0x14]
0800418e:  91f803c0    ldrb.w   ip, [r1, #3]
08004192:  bcf1480f    cmp.w    ip, #0x48
08004196:  07d1        bne      #0x80041a8
08004198:  00f1080c    add.w    ip, r0, #8
0800419c:  4ff00108    mov.w    r8, #1
080041a0:  08fa0cf8    lsl.w    r8, r8, ip
080041a4:  c2f81080    str.w    r8, [r2, #0x10]
080041a8:  401c        adds     r0, r0, #1
080041aa:  0828        cmp      r0, #8
080041ac:  ced3        blo      #0x800414c
080041ae:  5460        str      r4, [r2, #4]
080041b0:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}

; ======== sub_080041b4  called from 80084ee,8005018,80085da
080041b4:  f0b5        push     {r4, r5, r6, r7, lr}
080041b6:  0a46        mov      r2, r1
080041b8:  0023        movs     r3, #0
080041ba:  0024        movs     r4, #0
080041bc:  0021        movs     r1, #0
080041be:  0025        movs     r5, #0
080041c0:  00f00046    and      r6, r0, #0x80000000
080041c4:  b6f1004f    cmp.w    r6, #-0x80000000
080041c8:  02d1        bne      #0x80041d0
080041ca:  1d4e        ldr      r6, [pc, #0x74]  ; =0x40010000 AFIO
080041cc:  f169        ldr      r1, [r6, #0x1c]
080041ce:  01e0        b        #0x80041d4
080041d0:  1b4e        ldr      r6, [pc, #0x6c]  ; =0x40010000 AFIO
080041d2:  7168        ldr      r1, [r6, #4]
080041d4:  c0f30345    ubfx     r5, r0, #0x10, #4
080041d8:  83b2        uxth     r3, r0
080041da:  00f44016    and      r6, r0, #0x300000
080041de:  b6f5401f    cmp.w    r6, #0x300000
080041e2:  08d1        bne      #0x80041f6
080041e4:  21f07061    bic      r1, r1, #0xf000000
080041e8:  154e        ldr      r6, [pc, #0x54]  ; =0x40010000 AFIO
080041ea:  7668        ldr      r6, [r6, #4]
080041ec:  26f07066    bic      r6, r6, #0xf000000
080041f0:  134f        ldr      r7, [pc, #0x4c]  ; =0x40010000 AFIO
080041f2:  7e60        str      r6, [r7, #4]
080041f4:  12e0        b        #0x800421c
080041f6:  00f48016    and      r6, r0, #0x100000
080041fa:  b6f5801f    cmp.w    r6, #0x100000
080041fe:  06d1        bne      #0x800420e
08004200:  0326        movs     r6, #3
08004202:  06fa05f4    lsl.w    r4, r6, r5
08004206:  a143        bics     r1, r4
08004208:  41f07061    orr      r1, r1, #0xf000000
0800420c:  06e0        b        #0x800421c
0800420e:  460d        lsrs     r6, r0, #0x15
08004210:  3601        lsls     r6, r6, #4
08004212:  03fa06f6    lsl.w    r6, r3, r6
08004216:  b143        bics     r1, r6
08004218:  41f07061    orr      r1, r1, #0xf000000
0800421c:  22b1        cbz      r2, #0x8004228
0800421e:  460d        lsrs     r6, r0, #0x15
08004220:  3601        lsls     r6, r6, #4
08004222:  03fa06f6    lsl.w    r6, r3, r6
08004226:  3143        orrs     r1, r6
08004228:  00f00046    and      r6, r0, #0x80000000
0800422c:  b6f1004f    cmp.w    r6, #-0x80000000
08004230:  02d1        bne      #0x8004238
08004232:  034e        ldr      r6, [pc, #0xc]  ; =0x40010000 AFIO
08004234:  f161        str      r1, [r6, #0x1c]
08004236:  01e0        b        #0x800423c
08004238:  014e        ldr      r6, [pc, #4]  ; =0x40010000 AFIO
0800423a:  7160        str      r1, [r6, #4]
0800423c:  f0bd        pop      {r4, r5, r6, r7, pc}
0800423e:  0000        .short 0x0000
08004240:  40010000    .word  0x40010000  AFIO

; ======== HardFault_Handler_fet_panic  [vector HardFault]
08004244:  0020        movs     r0, #0
08004246:  0849        ldr      r1, [pc, #0x20]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
08004248:  c866        str      r0, [r1, #0x6c]
0800424a:  c867        str      r0, [r1, #0x7c]
0800424c:  0649        ldr      r1, [pc, #0x18]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
0800424e:  8c31        adds     r1, #0x8c
08004250:  0860        str      r0, [r1]
08004252:  4ff40000    mov.w    r0, #0x800000
08004256:  0549        ldr      r1, [pc, #0x14]  ; =0x40010810 GPIOA+0x10
08004258:  0860        str      r0, [r1]
0800425a:  c011        asrs     r0, r0, #7
0800425c:  0449        ldr      r1, [pc, #0x10]  ; =0x40010c10 GPIOB+0x10
0800425e:  0860        str      r0, [r1]
08004260:  4000        lsls     r0, r0, #1
08004262:  0860        str      r0, [r1]
08004264:  00bf        nop      
08004266:  fee7        b        #0x8004266
08004268:  42218000    .word  0x42218000  bit-band GPIOB+0x0 bit 0
0800426c:  40010810    .word  0x40010810  GPIOA+0x10
08004270:  40010c10    .word  0x40010c10  GPIOB+0x10

; ======== early_clock_reset  called from 80047d8
08004274:  00b5        push     {lr}
08004276:  0020        movs     r0, #0
08004278:  1549        ldr      r1, [pc, #0x54]  ; =0x40021000 RCC
0800427a:  0861        str      r0, [r1, #0x10]
0800427c:  c860        str      r0, [r1, #0xc]
0800427e:  1420        movs     r0, #0x14
08004280:  4861        str      r0, [r1, #0x14]
08004282:  0020        movs     r0, #0
08004284:  8861        str      r0, [r1, #0x18]
08004286:  c861        str      r0, [r1, #0x1c]
08004288:  0846        mov      r0, r1
0800428a:  0068        ldr      r0, [r0]
0800428c:  40f00100    orr      r0, r0, #1
08004290:  0860        str      r0, [r1]
08004292:  0846        mov      r0, r1
08004294:  4068        ldr      r0, [r0, #4]
08004296:  0f49        ldr      r1, [pc, #0x3c]  ; =0xf8ff0000 
08004298:  0840        ands     r0, r1
0800429a:  0d49        ldr      r1, [pc, #0x34]  ; =0x40021000 RCC
0800429c:  4860        str      r0, [r1, #4]
0800429e:  0846        mov      r0, r1
080042a0:  0068        ldr      r0, [r0]
080042a2:  0d49        ldr      r1, [pc, #0x34]  ; =0xfef6ffff 
080042a4:  0840        ands     r0, r1
080042a6:  0a49        ldr      r1, [pc, #0x28]  ; =0x40021000 RCC
080042a8:  0860        str      r0, [r1]
080042aa:  0846        mov      r0, r1
080042ac:  0068        ldr      r0, [r0]
080042ae:  20f48020    bic      r0, r0, #0x40000
080042b2:  0860        str      r0, [r1]
080042b4:  0846        mov      r0, r1
080042b6:  4068        ldr      r0, [r0, #4]
080042b8:  20f4fe00    bic      r0, r0, #0x7f0000
080042bc:  4860        str      r0, [r1, #4]
080042be:  0020        movs     r0, #0
080042c0:  8860        str      r0, [r1, #8]
080042c2:  0021        movs     r1, #0
080042c4:  4ff00060    mov.w    r0, #0x8000000
080042c8:  00f008f8    bl       #0x80042dc
080042cc:  00bd        pop      {pc}
080042ce:  0000        .short 0x0000
080042d0:  40021000    .word  0x40021000  RCC
080042d4:  f8ff0000    .word  0xf8ff0000  
080042d8:  fef6ffff    .word  0xfef6ffff  

; ======== sub_080042dc  called from 80042c8
080042dc:  024a        ldr      r2, [pc, #8]  ; =0x1fffff80 
080042de:  0a40        ands     r2, r1
080042e0:  0243        orrs     r2, r0
080042e2:  024b        ldr      r3, [pc, #8]  ; =0xe000ed08 SCB+0x8
080042e4:  1a60        str      r2, [r3]
080042e6:  7047        bx       lr
080042e8:  1fffff80    .word  0x1fffff80  
080042ec:  e000ed08    .word  0xe000ed08  SCB+0x8

; ======== sub_080042f0  [vector MemManage]
080042f0:  0020        movs     r0, #0
080042f2:  0849        ldr      r1, [pc, #0x20]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
080042f4:  c866        str      r0, [r1, #0x6c]
080042f6:  c867        str      r0, [r1, #0x7c]
080042f8:  0649        ldr      r1, [pc, #0x18]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
080042fa:  8c31        adds     r1, #0x8c
080042fc:  0860        str      r0, [r1]
080042fe:  4ff40000    mov.w    r0, #0x800000
08004302:  0549        ldr      r1, [pc, #0x14]  ; =0x40010810 GPIOA+0x10
08004304:  0860        str      r0, [r1]
08004306:  c011        asrs     r0, r0, #7
08004308:  0449        ldr      r1, [pc, #0x10]  ; =0x40010c10 GPIOB+0x10
0800430a:  0860        str      r0, [r1]
0800430c:  4000        lsls     r0, r0, #1
0800430e:  0860        str      r0, [r1]
08004310:  00bf        nop      
08004312:  fee7        b        #0x8004312
08004314:  42218000    .word  0x42218000  bit-band GPIOB+0x0 bit 0
08004318:  40010810    .word  0x40010810  GPIOA+0x10
0800431c:  40010c10    .word  0x40010c10  GPIOB+0x10

; ======== sub_08004320  called from 80057be,8008bb4,8005116,8009136
08004320:  70b5        push     {r4, r5, r6, lr}
08004322:  0021        movs     r1, #0
08004324:  0023        movs     r3, #0
08004326:  0f22        movs     r2, #0xf
08004328:  c478        ldrb     r4, [r0, #3]
0800432a:  04b3        cbz      r4, #0x800436e
0800432c:  154c        ldr      r4, [pc, #0x54]  ; =0xe000ed0c SCB+0xc
0800432e:  2468        ldr      r4, [r4]
08004330:  04f4e064    and      r4, r4, #0x700
08004334:  c4f5e064    rsb.w    r4, r4, #0x700
08004338:  210a        lsrs     r1, r4, #8
0800433a:  c1f10403    rsb.w    r3, r1, #4
0800433e:  ca40        lsrs     r2, r1
08004340:  4478        ldrb     r4, [r0, #1]
08004342:  04fa03f1    lsl.w    r1, r4, r3
08004346:  8478        ldrb     r4, [r0, #2]
08004348:  1440        ands     r4, r2
0800434a:  2143        orrs     r1, r4
0800434c:  0901        lsls     r1, r1, #4
0800434e:  0e4c        ldr      r4, [pc, #0x38]  ; =0xe000e400 NVIC+0x300
08004350:  0678        ldrb     r6, [r0]
08004352:  a155        strb     r1, [r4, r6]
08004354:  0478        ldrb     r4, [r0]
08004356:  04f01f05    and      r5, r4, #0x1f
0800435a:  0124        movs     r4, #1
0800435c:  ac40        lsls     r4, r5
0800435e:  0578        ldrb     r5, [r0]
08004360:  6d11        asrs     r5, r5, #5
08004362:  ad00        lsls     r5, r5, #2
08004364:  05f1e025    add.w    r5, r5, #-0x1fff2000
08004368:  c5f80041    str.w    r4, [r5, #0x100]
0800436c:  09e0        b        #0x8004382
0800436e:  0478        ldrb     r4, [r0]
08004370:  04f01f05    and      r5, r4, #0x1f
08004374:  0124        movs     r4, #1
08004376:  ac40        lsls     r4, r5
08004378:  044d        ldr      r5, [pc, #0x10]  ; =0xe000e180 NVIC+0x80
0800437a:  0678        ldrb     r6, [r0]
0800437c:  7611        asrs     r6, r6, #5
0800437e:  45f82640    str.w    r4, [r5, r6, lsl #2]
08004382:  70bd        pop      {r4, r5, r6, pc}
08004384:  e000ed0c    .word  0xe000ed0c  SCB+0xc
08004388:  e000e400    .word  0xe000e400  NVIC+0x300
0800438c:  e000e180    .word  0xe000e180  NVIC+0x80

; ======== sub_08004390  called from 80087f6,80087e0
08004390:  10b5        push     {r4, lr}
08004392:  0028        cmp      r0, #0
08004394:  07da        bge      #0x80043a6
08004396:  0a07        lsls     r2, r1, #0x1c
08004398:  140e        lsrs     r4, r2, #0x18
0800439a:  054a        ldr      r2, [pc, #0x14]  ; =0xe000ed18 SCB+0x18
0800439c:  00f00f03    and      r3, r0, #0xf
080043a0:  1b1f        subs     r3, r3, #4
080043a2:  d454        strb     r4, [r2, r3]
080043a4:  03e0        b        #0x80043ae
080043a6:  0a07        lsls     r2, r1, #0x1c
080043a8:  130e        lsrs     r3, r2, #0x18
080043aa:  024a        ldr      r2, [pc, #8]  ; =0xe000e400 NVIC+0x300
080043ac:  1354        strb     r3, [r2, r0]
080043ae:  10bd        pop      {r4, pc}
080043b0:  e000ed18    .word  0xe000ed18  SCB+0x18
080043b4:  e000e400    .word  0xe000e400  NVIC+0x300

; ======== PVD_IRQHandler  [vector PVD]
080043b8:  10b5        push     {r4, lr}
080043ba:  4ff48030    mov.w    r0, #0x10000
080043be:  fff76bfd    bl       #0x8003e98
080043c2:  a0b1        cbz      r0, #0x80043ee
080043c4:  0420        movs     r0, #4
080043c6:  04f091f9    bl       #0x80086ec  ; runDisarm
080043ca:  0948        ldr      r0, [pc, #0x24]  ; =0x20000338 SRAM
080043cc:  0068        ldr      r0, [r0]
080043ce:  8088        ldrh     r0, [r0, #4]
080043d0:  0749        ldr      r1, [pc, #0x1c]  ; =0x20000338 SRAM
080043d2:  0968        ldr      r1, [r1]
080043d4:  0968        ldr      r1, [r1]
080043d6:  4861        str      r0, [r1, #0x14]
080043d8:  0648        ldr      r0, [pc, #0x18]  ; =0x20000334 SRAM
080043da:  0068        ldr      r0, [r0]
080043dc:  8088        ldrh     r0, [r0, #4]
080043de:  0549        ldr      r1, [pc, #0x14]  ; =0x20000334 SRAM
080043e0:  0968        ldr      r1, [r1]
080043e2:  0968        ldr      r1, [r1]
080043e4:  4861        str      r0, [r1, #0x14]
080043e6:  4ff48030    mov.w    r0, #0x10000
080043ea:  fff74ffd    bl       #0x8003e8c
080043ee:  10bd        pop      {r4, pc}
080043f0:  20000338    .word  0x20000338  SRAM
080043f4:  20000334    .word  0x20000334  SRAM

; ======== sub_080043f8  called from 8008bc0
080043f8:  0149        ldr      r1, [pc, #4]  ; =0x420e0000 bit-band PWR+0x0 bit 0
080043fa:  0861        str      r0, [r1, #0x10]
080043fc:  7047        bx       lr
080043fe:  0000        .short 0x0000
08004400:  420e0000    .word  0x420e0000  bit-band PWR+0x0 bit 0

; ======== sub_08004404  called from 8008bba
08004404:  0146        mov      r1, r0
08004406:  0020        movs     r0, #0
08004408:  034a        ldr      r2, [pc, #0xc]  ; =0x40007000 PWR
0800440a:  1068        ldr      r0, [r2]
0800440c:  20f0e000    bic      r0, r0, #0xe0
08004410:  0843        orrs     r0, r1
08004412:  1060        str      r0, [r2]
08004414:  7047        bx       lr
08004416:  0000        .short 0x0000
08004418:  40007000    .word  0x40007000  PWR

; ======== RCC_ADCCLKConfig  called from 80085e2
0800441c:  0146        mov      r1, r0
0800441e:  0020        movs     r0, #0
08004420:  034a        ldr      r2, [pc, #0xc]  ; =0x40021000 RCC
08004422:  5068        ldr      r0, [r2, #4]
08004424:  20f44040    bic      r0, r0, #0xc000
08004428:  0843        orrs     r0, r1
0800442a:  5060        str      r0, [r2, #4]
0800442c:  7047        bx       lr
0800442e:  0000        .short 0x0000
08004430:  40021000    .word  0x40021000  RCC

; ======== sub_08004434  called from 8008592,800859a
08004434:  29b1        cbz      r1, #0x8004442
08004436:  064a        ldr      r2, [pc, #0x18]  ; =0x40021000 RCC
08004438:  5269        ldr      r2, [r2, #0x14]
0800443a:  0243        orrs     r2, r0
0800443c:  044b        ldr      r3, [pc, #0x10]  ; =0x40021000 RCC
0800443e:  5a61        str      r2, [r3, #0x14]
08004440:  04e0        b        #0x800444c
08004442:  034a        ldr      r2, [pc, #0xc]  ; =0x40021000 RCC
08004444:  5269        ldr      r2, [r2, #0x14]
08004446:  8243        bics     r2, r0
08004448:  014b        ldr      r3, [pc, #4]  ; =0x40021000 RCC
0800444a:  5a61        str      r2, [r3, #0x14]
0800444c:  7047        bx       lr
0800444e:  0000        .short 0x0000
08004450:  40021000    .word  0x40021000  RCC

; ======== sub_08004454  called from 800863a,80034da,8008562,800856a,8008572,80085ac
08004454:  29b1        cbz      r1, #0x8004462
08004456:  064a        ldr      r2, [pc, #0x18]  ; =0x40021000 RCC
08004458:  d269        ldr      r2, [r2, #0x1c]
0800445a:  0243        orrs     r2, r0
0800445c:  044b        ldr      r3, [pc, #0x10]  ; =0x40021000 RCC
0800445e:  da61        str      r2, [r3, #0x1c]
08004460:  04e0        b        #0x800446c
08004462:  034a        ldr      r2, [pc, #0xc]  ; =0x40021000 RCC
08004464:  d269        ldr      r2, [r2, #0x1c]
08004466:  8243        bics     r2, r0
08004468:  014b        ldr      r3, [pc, #4]  ; =0x40021000 RCC
0800446a:  da61        str      r2, [r3, #0x1c]
0800446c:  7047        bx       lr
0800446e:  0000        .short 0x0000
08004470:  40021000    .word  0x40021000  RCC

; ======== sub_08004474  called from 80084e6,80034d2,8005010,8008552,800855a,800857a,8008582,800858a
08004474:  29b1        cbz      r1, #0x8004482
08004476:  064a        ldr      r2, [pc, #0x18]  ; =0x40021000 RCC
08004478:  9269        ldr      r2, [r2, #0x18]
0800447a:  0243        orrs     r2, r0
0800447c:  044b        ldr      r3, [pc, #0x10]  ; =0x40021000 RCC
0800447e:  9a61        str      r2, [r3, #0x18]
08004480:  04e0        b        #0x800448c
08004482:  034a        ldr      r2, [pc, #0xc]  ; =0x40021000 RCC
08004484:  9269        ldr      r2, [r2, #0x18]
08004486:  8243        bics     r2, r0
08004488:  014b        ldr      r3, [pc, #4]  ; =0x40021000 RCC
0800448a:  9a61        str      r2, [r3, #0x18]
0800448c:  7047        bx       lr
0800448e:  0000        .short 0x0000
08004490:  40021000    .word  0x40021000  RCC

; ======== RCC_ClearFlag  called from 80085e6
08004494:  0348        ldr      r0, [pc, #0xc]  ; =0x40021000 RCC
08004496:  406a        ldr      r0, [r0, #0x24]
08004498:  40f08070    orr      r0, r0, #0x1000000
0800449c:  0149        ldr      r1, [pc, #4]  ; =0x40021000 RCC
0800449e:  4862        str      r0, [r1, #0x24]
080044a0:  7047        bx       lr
080044a2:  0000        .short 0x0000
080044a4:  40021000    .word  0x40021000  RCC

; ======== sub_080044a8  called from 8005200
080044a8:  30b5        push     {r4, r5, lr}
080044aa:  0021        movs     r1, #0
080044ac:  0022        movs     r2, #0
080044ae:  0024        movs     r4, #0
080044b0:  0023        movs     r3, #0
080044b2:  2d4d        ldr      r5, [pc, #0xb4]  ; =0x40021000 RCC
080044b4:  6d68        ldr      r5, [r5, #4]
080044b6:  05f00c01    and      r1, r5, #0xc
080044ba:  21b1        cbz      r1, #0x80044c6
080044bc:  0429        cmp      r1, #4
080044be:  05d0        beq      #0x80044cc
080044c0:  0829        cmp      r1, #8
080044c2:  23d1        bne      #0x800450c
080044c4:  05e0        b        #0x80044d2
080044c6:  294d        ldr      r5, [pc, #0xa4]  ; =0x7a1200 
080044c8:  0560        str      r5, [r0]
080044ca:  22e0        b        #0x8004512
080044cc:  274d        ldr      r5, [pc, #0x9c]  ; =0x7a1200 
080044ce:  0560        str      r5, [r0]
080044d0:  1fe0        b        #0x8004512
080044d2:  254d        ldr      r5, [pc, #0x94]  ; =0x40021000 RCC
080044d4:  6d68        ldr      r5, [r5, #4]
080044d6:  05f47012    and      r2, r5, #0x3c0000
080044da:  234d        ldr      r5, [pc, #0x8c]  ; =0x40021000 RCC
080044dc:  6d68        ldr      r5, [r5, #4]
080044de:  05f48034    and      r4, r5, #0x10000
080044e2:  0225        movs     r5, #2
080044e4:  05eb9242    add.w    r2, r5, r2, lsr #18
080044e8:  1cb9        cbnz     r4, #0x80044f2
080044ea:  214d        ldr      r5, [pc, #0x84]  ; =0x3d0900 
080044ec:  5543        muls     r5, r2, r5
080044ee:  0560        str      r5, [r0]
080044f0:  0be0        b        #0x800450a
080044f2:  1d4d        ldr      r5, [pc, #0x74]  ; =0x40021000 RCC
080044f4:  6d68        ldr      r5, [r5, #4]
080044f6:  05f40035    and      r5, r5, #0x20000
080044fa:  1db1        cbz      r5, #0x8004504
080044fc:  1c4d        ldr      r5, [pc, #0x70]  ; =0x3d0900 
080044fe:  5543        muls     r5, r2, r5
08004500:  0560        str      r5, [r0]
08004502:  02e0        b        #0x800450a
08004504:  194d        ldr      r5, [pc, #0x64]  ; =0x7a1200 
08004506:  5543        muls     r5, r2, r5
08004508:  0560        str      r5, [r0]
0800450a:  02e0        b        #0x8004512
0800450c:  174d        ldr      r5, [pc, #0x5c]  ; =0x7a1200 
0800450e:  0560        str      r5, [r0]
08004510:  00bf        nop      
08004512:  00bf        nop      
08004514:  144d        ldr      r5, [pc, #0x50]  ; =0x40021000 RCC
08004516:  6d68        ldr      r5, [r5, #4]
08004518:  05f0f001    and      r1, r5, #0xf0
0800451c:  0909        lsrs     r1, r1, #4
0800451e:  154d        ldr      r5, [pc, #0x54]  ; =0x20000000 SRAM
08004520:  6b5c        ldrb     r3, [r5, r1]
08004522:  0568        ldr      r5, [r0]
08004524:  dd40        lsrs     r5, r3
08004526:  4560        str      r5, [r0, #4]
08004528:  0f4d        ldr      r5, [pc, #0x3c]  ; =0x40021000 RCC
0800452a:  6d68        ldr      r5, [r5, #4]
0800452c:  05f4e061    and      r1, r5, #0x700
08004530:  090a        lsrs     r1, r1, #8
08004532:  104d        ldr      r5, [pc, #0x40]  ; =0x20000000 SRAM
08004534:  6b5c        ldrb     r3, [r5, r1]
08004536:  4568        ldr      r5, [r0, #4]
08004538:  dd40        lsrs     r5, r3
0800453a:  8560        str      r5, [r0, #8]
0800453c:  0a4d        ldr      r5, [pc, #0x28]  ; =0x40021000 RCC
0800453e:  6d68        ldr      r5, [r5, #4]
08004540:  05f46051    and      r1, r5, #0x3800
08004544:  c90a        lsrs     r1, r1, #0xb
08004546:  0b4d        ldr      r5, [pc, #0x2c]  ; =0x20000000 SRAM
08004548:  6b5c        ldrb     r3, [r5, r1]
0800454a:  4568        ldr      r5, [r0, #4]
0800454c:  dd40        lsrs     r5, r3
0800454e:  c560        str      r5, [r0, #0xc]
08004550:  054d        ldr      r5, [pc, #0x14]  ; =0x40021000 RCC
08004552:  6d68        ldr      r5, [r5, #4]
08004554:  05f44041    and      r1, r5, #0xc000
08004558:  890b        lsrs     r1, r1, #0xe
0800455a:  074d        ldr      r5, [pc, #0x1c]  ; =0x20000010 SRAM
0800455c:  6b5c        ldrb     r3, [r5, r1]
0800455e:  c568        ldr      r5, [r0, #0xc]
08004560:  b5fbf3f5    udiv     r5, r5, r3
08004564:  0561        str      r5, [r0, #0x10]
08004566:  30bd        pop      {r4, r5, pc}
08004568:  40021000    .word  0x40021000  RCC
0800456c:  007a1200    .word  0x007a1200  
08004570:  003d0900    .word  0x003d0900  
08004574:  20000000    .word  0x20000000  SRAM
08004578:  20000010    .word  0x20000010  SRAM

; ======== sub_0800457c  called from 8006e86,8006edc
0800457c:  10b5        push     {r4, lr}
0800457e:  0146        mov      r1, r0
08004580:  0022        movs     r2, #0
08004582:  0023        movs     r3, #0
08004584:  0020        movs     r0, #0
08004586:  4a11        asrs     r2, r1, #5
08004588:  012a        cmp      r2, #1
0800458a:  02d1        bne      #0x8004592
0800458c:  094c        ldr      r4, [pc, #0x24]  ; =0x40021000 RCC
0800458e:  2368        ldr      r3, [r4]
08004590:  06e0        b        #0x80045a0
08004592:  022a        cmp      r2, #2
08004594:  02d1        bne      #0x800459c
08004596:  074c        ldr      r4, [pc, #0x1c]  ; =0x40021000 RCC
08004598:  236a        ldr      r3, [r4, #0x20]
0800459a:  01e0        b        #0x80045a0
0800459c:  054c        ldr      r4, [pc, #0x14]  ; =0x40021000 RCC
0800459e:  636a        ldr      r3, [r4, #0x24]
080045a0:  01f01f02    and      r2, r1, #0x1f
080045a4:  0124        movs     r4, #1
080045a6:  9440        lsls     r4, r2
080045a8:  1c40        ands     r4, r3
080045aa:  0cb1        cbz      r4, #0x80045b0
080045ac:  0120        movs     r0, #1
080045ae:  00e0        b        #0x80045b2
080045b0:  0020        movs     r0, #0
080045b2:  10bd        pop      {r4, pc}
080045b4:  40021000    .word  0x40021000  RCC

; ======== sub_080045b8  called from 8006e7a,8006ed4
080045b8:  0149        ldr      r1, [pc, #4]  ; =0x42420000 float 48.5
080045ba:  0860        str      r0, [r1]
080045bc:  7047        bx       lr
080045be:  0000        .short 0x0000
080045c0:  42420000    .word  0x42420000  float 48.5

; ======== sub_080045c4  called from 8004894
080045c4:  10b5        push     {r4, lr}
080045c6:  00f001f8    bl       #0x80045cc
080045ca:  10bd        pop      {r4, pc}

; ======== sub_080045cc  called from 80045c6
080045cc:  0cb5        push     {r2, r3, lr}
080045ce:  0020        movs     r0, #0
080045d0:  0190        str      r0, [sp, #4]
080045d2:  0090        str      r0, [sp]
080045d4:  3348        ldr      r0, [pc, #0xcc]  ; =0x40021000 RCC
080045d6:  0068        ldr      r0, [r0]
080045d8:  40f48030    orr      r0, r0, #0x10000
080045dc:  3149        ldr      r1, [pc, #0xc4]  ; =0x40021000 RCC
080045de:  0860        str      r0, [r1]
080045e0:  00bf        nop      
080045e2:  3048        ldr      r0, [pc, #0xc0]  ; =0x40021000 RCC
080045e4:  0068        ldr      r0, [r0]
080045e6:  00f40030    and      r0, r0, #0x20000
080045ea:  0090        str      r0, [sp]
080045ec:  0198        ldr      r0, [sp, #4]
080045ee:  401c        adds     r0, r0, #1
080045f0:  0190        str      r0, [sp, #4]
080045f2:  0098        ldr      r0, [sp]
080045f4:  18b9        cbnz     r0, #0x80045fe
080045f6:  0198        ldr      r0, [sp, #4]
080045f8:  b0f5a06f    cmp.w    r0, #0x500
080045fc:  f1d1        bne      #0x80045e2
080045fe:  2948        ldr      r0, [pc, #0xa4]  ; =0x40021000 RCC
08004600:  0068        ldr      r0, [r0]
08004602:  00f40030    and      r0, r0, #0x20000
08004606:  10b1        cbz      r0, #0x800460e
08004608:  0120        movs     r0, #1
0800460a:  0090        str      r0, [sp]
0800460c:  01e0        b        #0x8004612
0800460e:  0020        movs     r0, #0
08004610:  0090        str      r0, [sp]
08004612:  0098        ldr      r0, [sp]
08004614:  0128        cmp      r0, #1
08004616:  43d1        bne      #0x80046a0
08004618:  2348        ldr      r0, [pc, #0x8c]  ; =0x40022000 FLASH
0800461a:  0068        ldr      r0, [r0]
0800461c:  40f01000    orr      r0, r0, #0x10
08004620:  2149        ldr      r1, [pc, #0x84]  ; =0x40022000 FLASH
08004622:  0860        str      r0, [r1]
08004624:  0846        mov      r0, r1
08004626:  0068        ldr      r0, [r0]
08004628:  20f00300    bic      r0, r0, #3
0800462c:  0860        str      r0, [r1]
0800462e:  0846        mov      r0, r1
08004630:  0068        ldr      r0, [r0]
08004632:  40f00200    orr      r0, r0, #2
08004636:  0860        str      r0, [r1]
08004638:  1a48        ldr      r0, [pc, #0x68]  ; =0x40021000 RCC
0800463a:  4068        ldr      r0, [r0, #4]
0800463c:  1949        ldr      r1, [pc, #0x64]  ; =0x40021000 RCC
0800463e:  4860        str      r0, [r1, #4]
08004640:  0846        mov      r0, r1
08004642:  4068        ldr      r0, [r0, #4]
08004644:  4860        str      r0, [r1, #4]
08004646:  0846        mov      r0, r1
08004648:  4068        ldr      r0, [r0, #4]
0800464a:  40f48060    orr      r0, r0, #0x400
0800464e:  4860        str      r0, [r1, #4]
08004650:  0846        mov      r0, r1
08004652:  4068        ldr      r0, [r0, #4]
08004654:  20f47c10    bic      r0, r0, #0x3f0000
08004658:  4860        str      r0, [r1, #4]
0800465a:  0846        mov      r0, r1
0800465c:  4068        ldr      r0, [r0, #4]
0800465e:  40f4e810    orr      r0, r0, #0x1d0000
08004662:  4860        str      r0, [r1, #4]
08004664:  0846        mov      r0, r1
08004666:  0068        ldr      r0, [r0]
08004668:  40f08070    orr      r0, r0, #0x1000000
0800466c:  0860        str      r0, [r1]
0800466e:  00bf        nop      
08004670:  0c48        ldr      r0, [pc, #0x30]  ; =0x40021000 RCC
08004672:  0068        ldr      r0, [r0]
08004674:  00f00070    and      r0, r0, #0x2000000
08004678:  0028        cmp      r0, #0
0800467a:  f9d0        beq      #0x8004670
0800467c:  0948        ldr      r0, [pc, #0x24]  ; =0x40021000 RCC
0800467e:  4068        ldr      r0, [r0, #4]
08004680:  20f00300    bic      r0, r0, #3
08004684:  0749        ldr      r1, [pc, #0x1c]  ; =0x40021000 RCC
08004686:  4860        str      r0, [r1, #4]
08004688:  0846        mov      r0, r1
0800468a:  4068        ldr      r0, [r0, #4]
0800468c:  40f00200    orr      r0, r0, #2
08004690:  4860        str      r0, [r1, #4]
08004692:  00bf        nop      
08004694:  0348        ldr      r0, [pc, #0xc]  ; =0x40021000 RCC
08004696:  4068        ldr      r0, [r0, #4]
08004698:  00f00c00    and      r0, r0, #0xc
0800469c:  0828        cmp      r0, #8
0800469e:  f9d1        bne      #0x8004694
080046a0:  0cbd        pop      {r2, r3, pc}
080046a2:  0000        .short 0x0000
080046a4:  40021000    .word  0x40021000  RCC
080046a8:  40022000    .word  0x40022000  FLASH

; ======== SysTick_Handler_runWatchDog_can_poll  [vector SysTick]
080046ac:  2de9f041    push.w   {r4, r5, r6, r7, r8, lr}
080046b0:  04f074f8    bl       #0x800879c  ; runFeedIWDG_stub
080046b4:  3448        ldr      r0, [pc, #0xd0]  ; =0x20000354 SRAM
080046b6:  0068        ldr      r0, [r0]
080046b8:  401c        adds     r0, r0, #1
080046ba:  3349        ldr      r1, [pc, #0xcc]  ; =0x20000354 SRAM
080046bc:  0860        str      r0, [r1]
080046be:  3348        ldr      r0, [pc, #0xcc]  ; =0x20000058 SRAM
080046c0:  0068        ldr      r0, [r0]
080046c2:  05f041f9    bl       #0x8009948
080046c6:  0446        mov      r4, r0
080046c8:  3149        ldr      r1, [pc, #0xc4]  ; =0x341132a2 
080046ca:  05f09df9    bl       #0x8009a08
080046ce:  3149        ldr      r1, [pc, #0xc4]  ; =0x20000394 SRAM
080046d0:  0860        str      r0, [r1]
080046d2:  3149        ldr      r1, [pc, #0xc4]  ; =0x20000050 SRAM
080046d4:  0968        ldr      r1, [r1]
080046d6:  314a        ldr      r2, [pc, #0xc4]  ; =0x2000004c SRAM
080046d8:  1268        ldr      r2, [r2]
080046da:  881a        subs     r0, r1, r2
080046dc:  05f034f9    bl       #0x8009948
080046e0:  0446        mov      r4, r0
080046e2:  2f48        ldr      r0, [pc, #0xbc]  ; =0x20000028 SRAM
080046e4:  0168        ldr      r1, [r0]
080046e6:  2046        mov      r0, r4
080046e8:  05f08ef9    bl       #0x8009a08
080046ec:  2d49        ldr      r1, [pc, #0xb4]  ; =0x2000038c SRAM
080046ee:  0860        str      r0, [r1]
080046f0:  2d49        ldr      r1, [pc, #0xb4]  ; =0x20000054 SRAM
080046f2:  0968        ldr      r1, [r1]
080046f4:  294a        ldr      r2, [pc, #0xa4]  ; =0x2000004c SRAM
080046f6:  1268        ldr      r2, [r2]
080046f8:  881a        subs     r0, r1, r2
080046fa:  05f025f9    bl       #0x8009948
080046fe:  0446        mov      r4, r0
08004700:  2748        ldr      r0, [pc, #0x9c]  ; =0x20000028 SRAM
08004702:  0168        ldr      r1, [r0]
08004704:  2046        mov      r0, r4
08004706:  05f07ff9    bl       #0x8009a08
0800470a:  2849        ldr      r1, [pc, #0xa0]  ; =0x20000390 SRAM
0800470c:  0860        str      r0, [r1]
0800470e:  2848        ldr      r0, [pc, #0xa0]  ; =0x200003af SRAM
08004710:  0078        ldrb     r0, [r0]
08004712:  0328        cmp      r0, #3
08004714:  02d1        bne      #0x800471c
08004716:  03f03ff8    bl       #0x8007798
0800471a:  05e0        b        #0x8004728
0800471c:  04f088fa    bl       #0x8008c30  ; runWatchDog
08004720:  2448        ldr      r0, [pc, #0x90]  ; =0x20000300 SRAM
08004722:  0068        ldr      r0, [r0]
08004724:  04f07afa    bl       #0x8008c1c  ; runThrotLim
08004728:  2348        ldr      r0, [pc, #0x8c]  ; =0x20000348 SRAM
0800472a:  0068        ldr      r0, [r0]
0800472c:  05f024f9    bl       #0x8009978
08004730:  0646        mov      r6, r0
08004732:  2248        ldr      r0, [pc, #0x88]  ; =0x20000340 SRAM
08004734:  0068        ldr      r0, [r0]
08004736:  05f01ff9    bl       #0x8009978
0800473a:  0746        mov      r7, r0
0800473c:  2049        ldr      r1, [pc, #0x80]  ; =0x20000344 SRAM
0800473e:  0968        ldr      r1, [r1]
08004740:  204a        ldr      r2, [pc, #0x80]  ; =0x20000384 SRAM
08004742:  1268        ldr      r2, [r2]
08004744:  881a        subs     r0, r1, r2
08004746:  05f017f9    bl       #0x8009978
0800474a:  8046        mov      r8, r0
0800474c:  1e49        ldr      r1, [pc, #0x78]  ; =0x42c80000 float 100
0800474e:  05f05bf9    bl       #0x8009a08
08004752:  0546        mov      r5, r0
08004754:  3946        mov      r1, r7
08004756:  05f057f9    bl       #0x8009a08
0800475a:  0446        mov      r4, r0
0800475c:  3146        mov      r1, r6
0800475e:  04f0c1ff    bl       #0x80096e4
08004762:  1a49        ldr      r1, [pc, #0x68]  ; =0x20000388 SRAM
08004764:  0860        str      r0, [r1]
08004766:  1648        ldr      r0, [pc, #0x58]  ; =0x20000344 SRAM
08004768:  0068        ldr      r0, [r0]
0800476a:  1649        ldr      r1, [pc, #0x58]  ; =0x20000384 SRAM
0800476c:  0860        str      r0, [r1]
0800476e:  0020        movs     r0, #0
08004770:  1149        ldr      r1, [pc, #0x44]  ; =0x20000348 SRAM
08004772:  0860        str      r0, [r1]
08004774:  01f014fa    bl       #0x8005ba0  ; ivi_can_poll_dispatch
08004778:  1548        ldr      r0, [pc, #0x54]  ; =0x20000380 SRAM
0800477a:  0068        ldr      r0, [r0]
0800477c:  401c        adds     r0, r0, #1
0800477e:  1449        ldr      r1, [pc, #0x50]  ; =0x20000380 SRAM
08004780:  0860        str      r0, [r1]
08004782:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
08004786:  0000        .short 0x0000
08004788:  20000354    .word  0x20000354  SRAM
0800478c:  20000058    .word  0x20000058  SRAM
08004790:  341132a2    .word  0x341132a2  
08004794:  20000394    .word  0x20000394  SRAM
08004798:  20000050    .word  0x20000050  SRAM
0800479c:  2000004c    .word  0x2000004c  SRAM
080047a0:  20000028    .word  0x20000028  SRAM
080047a4:  2000038c    .word  0x2000038c  SRAM
080047a8:  20000054    .word  0x20000054  SRAM
080047ac:  20000390    .word  0x20000390  SRAM
080047b0:  200003af    .word  0x200003af  SRAM
080047b4:  20000300    .word  0x20000300  SRAM
080047b8:  20000348    .word  0x20000348  SRAM
080047bc:  20000340    .word  0x20000340  SRAM
080047c0:  20000344    .word  0x20000344  SRAM
080047c4:  20000384    .word  0x20000384  SRAM
080047c8:  42c80000    .word  0x42c80000  float 100
080047cc:  20000388    .word  0x20000388  SRAM
080047d0:  20000380    .word  0x20000380  SRAM

; ======== ivi_rccInit_hsi_pll_60mhz  called from 8007a8a
080047d4:  10b5        push     {r4, lr}
080047d6:  0024        movs     r4, #0
080047d8:  fff74cfd    bl       #0x8004274  ; early_clock_reset
080047dc:  1b48        ldr      r0, [pc, #0x6c]  ; =0x40021000 RCC
080047de:  0068        ldr      r0, [r0]
080047e0:  40f00100    orr      r0, r0, #1
080047e4:  1949        ldr      r1, [pc, #0x64]  ; =0x40021000 RCC
080047e6:  0860        str      r0, [r1]
080047e8:  00bf        nop      
080047ea:  1848        ldr      r0, [pc, #0x60]  ; =0x40021000 RCC
080047ec:  0068        ldr      r0, [r0]
080047ee:  4008        lsrs     r0, r0, #1
080047f0:  0028        cmp      r0, #0
080047f2:  fad0        beq      #0x80047ea
080047f4:  4ff48060    mov.w    r0, #0x400
080047f8:  1449        ldr      r1, [pc, #0x50]  ; =0x40021000 RCC
080047fa:  4860        str      r0, [r1, #4]
080047fc:  0846        mov      r0, r1
080047fe:  4068        ldr      r0, [r0, #4]
08004800:  40f45010    orr      r0, r0, #0x340000
08004804:  4860        str      r0, [r1, #4]
08004806:  1248        ldr      r0, [pc, #0x48]  ; =0x40022000 FLASH
08004808:  0068        ldr      r0, [r0]
0800480a:  40f03200    orr      r0, r0, #0x32
0800480e:  1049        ldr      r1, [pc, #0x40]  ; =0x40022000 FLASH
08004810:  0860        str      r0, [r1]
08004812:  0e48        ldr      r0, [pc, #0x38]  ; =0x40021000 RCC
08004814:  0068        ldr      r0, [r0]
08004816:  40f08070    orr      r0, r0, #0x1000000
0800481a:  0c49        ldr      r1, [pc, #0x30]  ; =0x40021000 RCC
0800481c:  0860        str      r0, [r1]
0800481e:  00bf        nop      
08004820:  0a48        ldr      r0, [pc, #0x28]  ; =0x40021000 RCC
08004822:  0068        ldr      r0, [r0]
08004824:  400e        lsrs     r0, r0, #0x19
08004826:  0028        cmp      r0, #0
08004828:  fad0        beq      #0x8004820
0800482a:  0848        ldr      r0, [pc, #0x20]  ; =0x40021000 RCC
0800482c:  4068        ldr      r0, [r0, #4]
0800482e:  40f00200    orr      r0, r0, #2
08004832:  0649        ldr      r1, [pc, #0x18]  ; =0x40021000 RCC
08004834:  4860        str      r0, [r1, #4]
08004836:  05e0        b        #0x8004844
08004838:  0448        ldr      r0, [pc, #0x10]  ; =0x40021000 RCC
0800483a:  4068        ldr      r0, [r0, #4]
0800483c:  c0f38704    ubfx     r4, r0, #2, #8
08004840:  04f00304    and      r4, r4, #3
08004844:  022c        cmp      r4, #2
08004846:  f7d1        bne      #0x8004838
08004848:  10bd        pop      {r4, pc}
0800484a:  0000        .short 0x0000
0800484c:  40021000    .word  0x40021000  RCC
08004850:  40022000    .word  0x40022000  FLASH

; ======== SystemInit
08004854:  10b5        push     {r4, lr}
08004856:  1348        ldr      r0, [pc, #0x4c]  ; =0x40021000 RCC
08004858:  0068        ldr      r0, [r0]
0800485a:  40f00100    orr      r0, r0, #1
0800485e:  1149        ldr      r1, [pc, #0x44]  ; =0x40021000 RCC
08004860:  0860        str      r0, [r1]
08004862:  0846        mov      r0, r1
08004864:  4068        ldr      r0, [r0, #4]
08004866:  1049        ldr      r1, [pc, #0x40]  ; =0xf8ff0000 
08004868:  0840        ands     r0, r1
0800486a:  0e49        ldr      r1, [pc, #0x38]  ; =0x40021000 RCC
0800486c:  4860        str      r0, [r1, #4]
0800486e:  0846        mov      r0, r1
08004870:  0068        ldr      r0, [r0]
08004872:  0e49        ldr      r1, [pc, #0x38]  ; =0xfef6ffff 
08004874:  0840        ands     r0, r1
08004876:  0b49        ldr      r1, [pc, #0x2c]  ; =0x40021000 RCC
08004878:  0860        str      r0, [r1]
0800487a:  0846        mov      r0, r1
0800487c:  0068        ldr      r0, [r0]
0800487e:  20f48020    bic      r0, r0, #0x40000
08004882:  0860        str      r0, [r1]
08004884:  0846        mov      r0, r1
08004886:  4068        ldr      r0, [r0, #4]
08004888:  20f4fe00    bic      r0, r0, #0x7f0000
0800488c:  4860        str      r0, [r1, #4]
0800488e:  4ff41f00    mov.w    r0, #0x9f0000
08004892:  8860        str      r0, [r1, #8]
08004894:  fff796fe    bl       #0x80045c4
08004898:  4ff00060    mov.w    r0, #0x8000000
0800489c:  0449        ldr      r1, [pc, #0x10]  ; =0xe000ed08 SCB+0x8
0800489e:  0860        str      r0, [r1]
080048a0:  10bd        pop      {r4, pc}
080048a2:  0000        .short 0x0000
080048a4:  40021000    .word  0x40021000  RCC
080048a8:  f8ff0000    .word  0xf8ff0000  
080048ac:  fef6ffff    .word  0xfef6ffff  
080048b0:  e000ed08    .word  0xe000ed08  SCB+0x8

; ======== TIM1_CC_IRQHandler_pwm_input  [vector TIM1_CC]
080048b4:  70b5        push     {r4, r5, r6, lr}
080048b6:  2148        ldr      r0, [pc, #0x84]  ; =0x40012c10 TIM1+0x10
080048b8:  0088        ldrh     r0, [r0]
080048ba:  0121        movs     r1, #1
080048bc:  21ea9006    bic.w    r6, r1, r0, lsr #2
080048c0:  1e48        ldr      r0, [pc, #0x78]  ; =0x40012c10 TIM1+0x10
080048c2:  2430        adds     r0, #0x24
080048c4:  0588        ldrh     r5, [r0]
080048c6:  001d        adds     r0, r0, #4
080048c8:  0488        ldrh     r4, [r0]
080048ca:  1d48        ldr      r0, [pc, #0x74]  ; =0x2000034c SRAM
080048cc:  0078        ldrb     r0, [r0]
080048ce:  60b9        cbnz     r0, #0x80048ea
080048d0:  012e        cmp      r6, #1
080048d2:  0ad1        bne      #0x80048ea
080048d4:  281b        subs     r0, r5, r4
080048d6:  b0f5f07f    cmp.w    r0, #0x1e0
080048da:  06dd        ble      #0x80048ea
080048dc:  281b        subs     r0, r5, r4
080048de:  b0f5117f    cmp.w    r0, #0x244
080048e2:  02da        bge      #0x80048ea
080048e4:  03f07afc    bl       #0x80081dc
080048e8:  26e0        b        #0x8004938
080048ea:  1648        ldr      r0, [pc, #0x58]  ; =0x2000034d SRAM
080048ec:  0078        ldrb     r0, [r0]
080048ee:  e0b9        cbnz     r0, #0x800492a
080048f0:  1548        ldr      r0, [pc, #0x54]  ; =0x2000036c SRAM
080048f2:  b0f90000    ldrsh.w  r0, [r0]
080048f6:  8542        cmp      r5, r0
080048f8:  17db        blt      #0x800492a
080048fa:  1448        ldr      r0, [pc, #0x50]  ; =0x2000036e SRAM
080048fc:  b0f90000    ldrsh.w  r0, [r0]
08004900:  8542        cmp      r5, r0
08004902:  12dc        bgt      #0x800492a
08004904:  1248        ldr      r0, [pc, #0x48]  ; =0x20000370 SRAM
08004906:  b0f90000    ldrsh.w  r0, [r0]
0800490a:  8442        cmp      r4, r0
0800490c:  0ddb        blt      #0x800492a
0800490e:  1148        ldr      r0, [pc, #0x44]  ; =0x20000372 SRAM
08004910:  b0f90000    ldrsh.w  r0, [r0]
08004914:  8442        cmp      r4, r0
08004916:  08dc        bgt      #0x800492a
08004918:  76b9        cbnz     r6, #0x8004938
0800491a:  0f48        ldr      r0, [pc, #0x3c]  ; =0x200003c0 SRAM
0800491c:  0068        ldr      r0, [r0]
0800491e:  0f49        ldr      r1, [pc, #0x3c]  ; =0x2000037c SRAM
08004920:  0860        str      r0, [r1]
08004922:  2046        mov      r0, r4
08004924:  03f074ff    bl       #0x8008810
08004928:  06e0        b        #0x8004938
0800492a:  0648        ldr      r0, [pc, #0x18]  ; =0x2000034d SRAM
0800492c:  0078        ldrb     r0, [r0]
0800492e:  0428        cmp      r0, #4
08004930:  02d1        bne      #0x8004938
08004932:  3046        mov      r0, r6
08004934:  03f0acfa    bl       #0x8007e90
08004938:  70bd        pop      {r4, r5, r6, pc}
0800493a:  0000        .short 0x0000
0800493c:  40012c10    .word  0x40012c10  TIM1+0x10
08004940:  2000034c    .word  0x2000034c  SRAM
08004944:  2000034d    .word  0x2000034d  SRAM
08004948:  2000036c    .word  0x2000036c  SRAM
0800494c:  2000036e    .word  0x2000036e  SRAM
08004950:  20000370    .word  0x20000370  SRAM
08004954:  20000372    .word  0x20000372  SRAM
08004958:  200003c0    .word  0x200003c0  SRAM
0800495c:  2000037c    .word  0x2000037c  SRAM

; ======== TIM2_IRQHandler_timer  [vector TIM2]
08004960:  10b5        push     {r4, lr}
08004962:  0221        movs     r1, #2
08004964:  4807        lsls     r0, r1, #0x1d
08004966:  00f05cf8    bl       #0x8004a22
0800496a:  78b1        cbz      r0, #0x800498c
0800496c:  4ff6fd70    movw     r0, #0xfffd
08004970:  8107        lsls     r1, r0, #0x1e
08004972:  0882        strh     r0, [r1, #0x10]
08004974:  8007        lsls     r0, r0, #0x1e
08004976:  8089        ldrh     r0, [r0, #0xc]
08004978:  4ff6fd71    movw     r1, #0xfffd
0800497c:  0840        ands     r0, r1
0800497e:  8907        lsls     r1, r1, #0x1e
08004980:  8881        strh     r0, [r1, #0xc]
08004982:  194a        ldr      r2, [pc, #0x64]  ; =0x20001ffc SRAM
08004984:  5068        ldr      r0, [r2, #4]
08004986:  1168        ldr      r1, [r2]
08004988:  8847        blx      r1
0800498a:  2ce0        b        #0x80049e6
0800498c:  0421        movs     r1, #4
0800498e:  0807        lsls     r0, r1, #0x1c
08004990:  00f047f8    bl       #0x8004a22
08004994:  88b1        cbz      r0, #0x80049ba
08004996:  4ff6fb70    movw     r0, #0xfffb
0800499a:  4ff08041    mov.w    r1, #0x40000000
0800499e:  0882        strh     r0, [r1, #0x10]
080049a0:  0846        mov      r0, r1
080049a2:  8089        ldrh     r0, [r0, #0xc]
080049a4:  4ff6fb71    movw     r1, #0xfffb
080049a8:  0840        ands     r0, r1
080049aa:  4ff08041    mov.w    r1, #0x40000000
080049ae:  8881        strh     r0, [r1, #0xc]
080049b0:  0d4a        ldr      r2, [pc, #0x34]  ; =0x20001ffc SRAM
080049b2:  d068        ldr      r0, [r2, #0xc]
080049b4:  9168        ldr      r1, [r2, #8]
080049b6:  8847        blx      r1
080049b8:  15e0        b        #0x80049e6
080049ba:  0821        movs     r1, #8
080049bc:  c806        lsls     r0, r1, #0x1b
080049be:  00f030f8    bl       #0x8004a22
080049c2:  80b1        cbz      r0, #0x80049e6
080049c4:  4ff6f770    movw     r0, #0xfff7
080049c8:  4ff08041    mov.w    r1, #0x40000000
080049cc:  0882        strh     r0, [r1, #0x10]
080049ce:  0846        mov      r0, r1
080049d0:  8089        ldrh     r0, [r0, #0xc]
080049d2:  4ff6f771    movw     r1, #0xfff7
080049d6:  0840        ands     r0, r1
080049d8:  4ff08041    mov.w    r1, #0x40000000
080049dc:  8881        strh     r0, [r1, #0xc]
080049de:  024a        ldr      r2, [pc, #8]  ; =0x20001ffc SRAM
080049e0:  5069        ldr      r0, [r2, #0x14]
080049e2:  1169        ldr      r1, [r2, #0x10]
080049e4:  8847        blx      r1
080049e6:  10bd        pop      {r4, pc}
080049e8:  20001ffc    .word  0x20001ffc  SRAM

; ======== sub_080049ec  called from 800721a,8007274,80091c0
080049ec:  21b1        cbz      r1, #0x80049f8
080049ee:  0288        ldrh     r2, [r0]
080049f0:  42f08002    orr      r2, r2, #0x80
080049f4:  0280        strh     r2, [r0]
080049f6:  04e0        b        #0x8004a02
080049f8:  0288        ldrh     r2, [r0]
080049fa:  4ff67f73    movw     r3, #0xff7f
080049fe:  1a40        ands     r2, r3
08004a00:  0280        strh     r2, [r0]
08004a02:  7047        bx       lr

; ======== sub_08004a04  called from 800908c,80090aa,800906e
08004a04:  ca43        mvns     r2, r1
08004a06:  0282        strh     r2, [r0, #0x10]
08004a08:  7047        bx       lr

; ======== sub_08004a0a  called from 800727c,8007284,80091c8
08004a0a:  21b1        cbz      r1, #0x8004a16
08004a0c:  0288        ldrh     r2, [r0]
08004a0e:  42f00102    orr      r2, r2, #1
08004a12:  0280        strh     r2, [r0]
08004a14:  04e0        b        #0x8004a20
08004a16:  0288        ldrh     r2, [r0]
08004a18:  4ff6fe73    movw     r3, #0xfffe
08004a1c:  1a40        ands     r2, r3
08004a1e:  0280        strh     r2, [r0]
08004a20:  7047        bx       lr

; ======== sub_08004a22  called from 8004966,8004990,80049be
08004a22:  30b5        push     {r4, r5, lr}
08004a24:  0246        mov      r2, r0
08004a26:  0020        movs     r0, #0
08004a28:  0023        movs     r3, #0
08004a2a:  0024        movs     r4, #0
08004a2c:  158a        ldrh     r5, [r2, #0x10]
08004a2e:  05ea0103    and.w    r3, r5, r1
08004a32:  9589        ldrh     r5, [r2, #0xc]
08004a34:  05ea0104    and.w    r4, r5, r1
08004a38:  13b1        cbz      r3, #0x8004a40
08004a3a:  0cb1        cbz      r4, #0x8004a40
08004a3c:  0120        movs     r0, #1
08004a3e:  00e0        b        #0x8004a42
08004a40:  0020        movs     r0, #0
08004a42:  30bd        pop      {r4, r5, pc}

; ======== sub_08004a44  called from 8007244,8009186
08004a44:  70b5        push     {r4, r5, r6, lr}
08004a46:  0024        movs     r4, #0
08004a48:  0022        movs     r2, #0
08004a4a:  0023        movs     r3, #0
08004a4c:  058c        ldrh     r5, [r0, #0x20]
08004a4e:  4ff6fe76    movw     r6, #0xfffe
08004a52:  3540        ands     r5, r6
08004a54:  0584        strh     r5, [r0, #0x20]
08004a56:  028c        ldrh     r2, [r0, #0x20]
08004a58:  8388        ldrh     r3, [r0, #4]
08004a5a:  048b        ldrh     r4, [r0, #0x18]
08004a5c:  4ff68f75    movw     r5, #0xff8f
08004a60:  2c40        ands     r4, r5
08004a62:  b51e        subs     r5, r6, #2
08004a64:  2c40        ands     r4, r5
08004a66:  0d88        ldrh     r5, [r1]
08004a68:  2c43        orrs     r4, r5
08004a6a:  751e        subs     r5, r6, #1
08004a6c:  2a40        ands     r2, r5
08004a6e:  0d89        ldrh     r5, [r1, #8]
08004a70:  2a43        orrs     r2, r5
08004a72:  4d88        ldrh     r5, [r1, #2]
08004a74:  2a43        orrs     r2, r5
08004a76:  144d        ldr      r5, [pc, #0x50]  ; =0x40012c00 TIM1
08004a78:  a842        cmp      r0, r5
08004a7a:  0bd0        beq      #0x8004a94
08004a7c:  134d        ldr      r5, [pc, #0x4c]  ; =0x40013400 float 2.0188
08004a7e:  a842        cmp      r0, r5
08004a80:  08d0        beq      #0x8004a94
08004a82:  134d        ldr      r5, [pc, #0x4c]  ; =0x40014000 float 2.01953
08004a84:  a842        cmp      r0, r5
08004a86:  05d0        beq      #0x8004a94
08004a88:  124d        ldr      r5, [pc, #0x48]  ; =0x40014400 float 2.01978
08004a8a:  a842        cmp      r0, r5
08004a8c:  02d0        beq      #0x8004a94
08004a8e:  124d        ldr      r5, [pc, #0x48]  ; =0x40014800 float 2.02002
08004a90:  a842        cmp      r0, r5
08004a92:  13d1        bne      #0x8004abc
08004a94:  4ff6f775    movw     r5, #0xfff7
08004a98:  2a40        ands     r2, r5
08004a9a:  4d89        ldrh     r5, [r1, #0xa]
08004a9c:  2a43        orrs     r2, r5
08004a9e:  4ff6fb75    movw     r5, #0xfffb
08004aa2:  2a40        ands     r2, r5
08004aa4:  8d88        ldrh     r5, [r1, #4]
08004aa6:  2a43        orrs     r2, r5
08004aa8:  4ff6ff65    movw     r5, #0xfeff
08004aac:  2b40        ands     r3, r5
08004aae:  4ff6ff55    movw     r5, #0xfdff
08004ab2:  2b40        ands     r3, r5
08004ab4:  8d89        ldrh     r5, [r1, #0xc]
08004ab6:  2b43        orrs     r3, r5
08004ab8:  cd89        ldrh     r5, [r1, #0xe]
08004aba:  2b43        orrs     r3, r5
08004abc:  8380        strh     r3, [r0, #4]
08004abe:  0483        strh     r4, [r0, #0x18]
08004ac0:  cd88        ldrh     r5, [r1, #6]
08004ac2:  8586        strh     r5, [r0, #0x34]
08004ac4:  0284        strh     r2, [r0, #0x20]
08004ac6:  70bd        pop      {r4, r5, r6, pc}
08004ac8:  40012c00    .word  0x40012c00  TIM1
08004acc:  40013400    .word  0x40013400  float 2.0188
08004ad0:  40014000    .word  0x40014000  float 2.01953
08004ad4:  40014400    .word  0x40014400  float 2.01978
08004ad8:  40014800    .word  0x40014800  float 2.02002

; ======== sub_08004adc  called from 800724c,8009190
08004adc:  0a46        mov      r2, r1
08004ade:  0021        movs     r1, #0
08004ae0:  018b        ldrh     r1, [r0, #0x18]
08004ae2:  4ff6f773    movw     r3, #0xfff7
08004ae6:  1940        ands     r1, r3
08004ae8:  1143        orrs     r1, r2
08004aea:  0183        strh     r1, [r0, #0x18]
08004aec:  7047        bx       lr
08004aee:  0000        .short 0x0000

; ======== sub_08004af0  called from 80071ea,8007254,800919a
08004af0:  70b5        push     {r4, r5, r6, lr}
08004af2:  0024        movs     r4, #0
08004af4:  0022        movs     r2, #0
08004af6:  0023        movs     r3, #0
08004af8:  058c        ldrh     r5, [r0, #0x20]
08004afa:  4ff6ef76    movw     r6, #0xffef
08004afe:  3540        ands     r5, r6
08004b00:  0584        strh     r5, [r0, #0x20]
08004b02:  028c        ldrh     r2, [r0, #0x20]
08004b04:  8388        ldrh     r3, [r0, #4]
08004b06:  048b        ldrh     r4, [r0, #0x18]
08004b08:  48f6ff75    movw     r5, #0x8fff
08004b0c:  2c40        ands     r4, r5
08004b0e:  4ff6ff45    movw     r5, #0xfcff
08004b12:  2c40        ands     r4, r5
08004b14:  0d88        ldrh     r5, [r1]
08004b16:  4ff6ff76    movw     r6, #0xffff
08004b1a:  06ea0525    and.w    r5, r6, r5, lsl #8
08004b1e:  2c43        orrs     r4, r5
08004b20:  4ff6df75    movw     r5, #0xffdf
08004b24:  2a40        ands     r2, r5
08004b26:  0d89        ldrh     r5, [r1, #8]
08004b28:  06ea0515    and.w    r5, r6, r5, lsl #4
08004b2c:  2a43        orrs     r2, r5
08004b2e:  4d88        ldrh     r5, [r1, #2]
08004b30:  06ea0515    and.w    r5, r6, r5, lsl #4
08004b34:  2a43        orrs     r2, r5
08004b36:  154d        ldr      r5, [pc, #0x54]  ; =0x40012c00 TIM1
08004b38:  a842        cmp      r0, r5
08004b3a:  02d0        beq      #0x8004b42
08004b3c:  144d        ldr      r5, [pc, #0x50]  ; =0x40013400 float 2.0188
08004b3e:  a842        cmp      r0, r5
08004b40:  1dd1        bne      #0x8004b7e
08004b42:  4ff67f75    movw     r5, #0xff7f
08004b46:  2a40        ands     r2, r5
08004b48:  4d89        ldrh     r5, [r1, #0xa]
08004b4a:  4ff6ff76    movw     r6, #0xffff
08004b4e:  06ea0515    and.w    r5, r6, r5, lsl #4
08004b52:  2a43        orrs     r2, r5
08004b54:  4ff6bf75    movw     r5, #0xffbf
08004b58:  2a40        ands     r2, r5
08004b5a:  8d88        ldrh     r5, [r1, #4]
08004b5c:  06ea0515    and.w    r5, r6, r5, lsl #4
08004b60:  2a43        orrs     r2, r5
08004b62:  4ff6ff35    movw     r5, #0xfbff
08004b66:  2b40        ands     r3, r5
08004b68:  4ff2ff75    movw     r5, #0xf7ff
08004b6c:  2b40        ands     r3, r5
08004b6e:  8d89        ldrh     r5, [r1, #0xc]
08004b70:  06ea8505    and.w    r5, r6, r5, lsl #2
08004b74:  2b43        orrs     r3, r5
08004b76:  cd89        ldrh     r5, [r1, #0xe]
08004b78:  06ea8505    and.w    r5, r6, r5, lsl #2
08004b7c:  2b43        orrs     r3, r5
08004b7e:  8380        strh     r3, [r0, #4]
08004b80:  0483        strh     r4, [r0, #0x18]
08004b82:  cd88        ldrh     r5, [r1, #6]
08004b84:  0587        strh     r5, [r0, #0x38]
08004b86:  0284        strh     r2, [r0, #0x20]
08004b88:  70bd        pop      {r4, r5, r6, pc}
08004b8a:  0000        .short 0x0000
08004b8c:  40012c00    .word  0x40012c00  TIM1
08004b90:  40013400    .word  0x40013400  float 2.0188

; ======== sub_08004b94  called from 80071f2,800725c,80091a4
08004b94:  0a46        mov      r2, r1
08004b96:  0021        movs     r1, #0
08004b98:  018b        ldrh     r1, [r0, #0x18]
08004b9a:  4ff2ff73    movw     r3, #0xf7ff
08004b9e:  1940        ands     r1, r3
08004ba0:  4ff6ff73    movw     r3, #0xffff
08004ba4:  03ea0223    and.w    r3, r3, r2, lsl #8
08004ba8:  1943        orrs     r1, r3
08004baa:  0183        strh     r1, [r0, #0x18]
08004bac:  7047        bx       lr
08004bae:  0000        .short 0x0000

; ======== sub_08004bb0  called from 80071fa,8007264,80091ae
08004bb0:  70b5        push     {r4, r5, r6, lr}
08004bb2:  0024        movs     r4, #0
08004bb4:  0022        movs     r2, #0
08004bb6:  0023        movs     r3, #0
08004bb8:  058c        ldrh     r5, [r0, #0x20]
08004bba:  4ff6ff66    movw     r6, #0xfeff
08004bbe:  3540        ands     r5, r6
08004bc0:  0584        strh     r5, [r0, #0x20]
08004bc2:  028c        ldrh     r2, [r0, #0x20]
08004bc4:  8388        ldrh     r3, [r0, #4]
08004bc6:  848b        ldrh     r4, [r0, #0x1c]
08004bc8:  4ff68f75    movw     r5, #0xff8f
08004bcc:  2c40        ands     r4, r5
08004bce:  4ff6fc75    movw     r5, #0xfffc
08004bd2:  2c40        ands     r4, r5
08004bd4:  0d88        ldrh     r5, [r1]
08004bd6:  2c43        orrs     r4, r5
08004bd8:  4ff6ff55    movw     r5, #0xfdff
08004bdc:  2a40        ands     r2, r5
08004bde:  0d89        ldrh     r5, [r1, #8]
08004be0:  4ff6ff76    movw     r6, #0xffff
08004be4:  06ea0525    and.w    r5, r6, r5, lsl #8
08004be8:  2a43        orrs     r2, r5
08004bea:  4d88        ldrh     r5, [r1, #2]
08004bec:  06ea0525    and.w    r5, r6, r5, lsl #8
08004bf0:  2a43        orrs     r2, r5
08004bf2:  154d        ldr      r5, [pc, #0x54]  ; =0x40012c00 TIM1
08004bf4:  a842        cmp      r0, r5
08004bf6:  02d0        beq      #0x8004bfe
08004bf8:  144d        ldr      r5, [pc, #0x50]  ; =0x40013400 float 2.0188
08004bfa:  a842        cmp      r0, r5
08004bfc:  1dd1        bne      #0x8004c3a
08004bfe:  4ff2ff75    movw     r5, #0xf7ff
08004c02:  2a40        ands     r2, r5
08004c04:  4d89        ldrh     r5, [r1, #0xa]
08004c06:  4ff6ff76    movw     r6, #0xffff
08004c0a:  06ea0525    and.w    r5, r6, r5, lsl #8
08004c0e:  2a43        orrs     r2, r5
08004c10:  4ff6ff35    movw     r5, #0xfbff
08004c14:  2a40        ands     r2, r5
08004c16:  8d88        ldrh     r5, [r1, #4]
08004c18:  06ea0525    and.w    r5, r6, r5, lsl #8
08004c1c:  2a43        orrs     r2, r5
08004c1e:  4ef6ff75    movw     r5, #0xefff
08004c22:  2b40        ands     r3, r5
08004c24:  4df6ff75    movw     r5, #0xdfff
08004c28:  2b40        ands     r3, r5
08004c2a:  8d89        ldrh     r5, [r1, #0xc]
08004c2c:  06ea0515    and.w    r5, r6, r5, lsl #4
08004c30:  2b43        orrs     r3, r5
08004c32:  cd89        ldrh     r5, [r1, #0xe]
08004c34:  06ea0515    and.w    r5, r6, r5, lsl #4
08004c38:  2b43        orrs     r3, r5
08004c3a:  8380        strh     r3, [r0, #4]
08004c3c:  8483        strh     r4, [r0, #0x1c]
08004c3e:  cd88        ldrh     r5, [r1, #6]
08004c40:  8587        strh     r5, [r0, #0x3c]
08004c42:  0284        strh     r2, [r0, #0x20]
08004c44:  70bd        pop      {r4, r5, r6, pc}
08004c46:  0000        .short 0x0000
08004c48:  40012c00    .word  0x40012c00  TIM1
08004c4c:  40013400    .word  0x40013400  float 2.0188

; ======== sub_08004c50  called from 8007202,800726c,80091b8
08004c50:  0a46        mov      r2, r1
08004c52:  0021        movs     r1, #0
08004c54:  818b        ldrh     r1, [r0, #0x1c]
08004c56:  4ff6f773    movw     r3, #0xfff7
08004c5a:  1940        ands     r1, r3
08004c5c:  1143        orrs     r1, r2
08004c5e:  8183        strh     r1, [r0, #0x1c]
08004c60:  7047        bx       lr
08004c62:  0000        .short 0x0000

; ======== sub_08004c64  called from 800720a
08004c64:  70b5        push     {r4, r5, r6, lr}
08004c66:  0022        movs     r2, #0
08004c68:  0023        movs     r3, #0
08004c6a:  0024        movs     r4, #0
08004c6c:  058c        ldrh     r5, [r0, #0x20]
08004c6e:  4ef6ff76    movw     r6, #0xefff
08004c72:  3540        ands     r5, r6
08004c74:  0584        strh     r5, [r0, #0x20]
08004c76:  038c        ldrh     r3, [r0, #0x20]
08004c78:  8488        ldrh     r4, [r0, #4]
08004c7a:  828b        ldrh     r2, [r0, #0x1c]
08004c7c:  48f6ff75    movw     r5, #0x8fff
08004c80:  2a40        ands     r2, r5
08004c82:  4ff6ff45    movw     r5, #0xfcff
08004c86:  2a40        ands     r2, r5
08004c88:  0d88        ldrh     r5, [r1]
08004c8a:  4ff6ff76    movw     r6, #0xffff
08004c8e:  06ea0525    and.w    r5, r6, r5, lsl #8
08004c92:  2a43        orrs     r2, r5
08004c94:  4df6ff75    movw     r5, #0xdfff
08004c98:  2b40        ands     r3, r5
08004c9a:  0d89        ldrh     r5, [r1, #8]
08004c9c:  06ea0535    and.w    r5, r6, r5, lsl #12
08004ca0:  2b43        orrs     r3, r5
08004ca2:  4d88        ldrh     r5, [r1, #2]
08004ca4:  06ea0535    and.w    r5, r6, r5, lsl #12
08004ca8:  2b43        orrs     r3, r5
08004caa:  0b4d        ldr      r5, [pc, #0x2c]  ; =0x40012c00 TIM1
08004cac:  a842        cmp      r0, r5
08004cae:  02d0        beq      #0x8004cb6
08004cb0:  0a4d        ldr      r5, [pc, #0x28]  ; =0x40013400 float 2.0188
08004cb2:  a842        cmp      r0, r5
08004cb4:  08d1        bne      #0x8004cc8
08004cb6:  4bf6ff75    movw     r5, #0xbfff
08004cba:  2c40        ands     r4, r5
08004cbc:  8d89        ldrh     r5, [r1, #0xc]
08004cbe:  4ff6ff76    movw     r6, #0xffff
08004cc2:  06ea8515    and.w    r5, r6, r5, lsl #6
08004cc6:  2c43        orrs     r4, r5
08004cc8:  8480        strh     r4, [r0, #4]
08004cca:  8283        strh     r2, [r0, #0x1c]
08004ccc:  cd88        ldrh     r5, [r1, #6]
08004cce:  a0f84050    strh.w   r5, [r0, #0x40]
08004cd2:  0384        strh     r3, [r0, #0x20]
08004cd4:  70bd        pop      {r4, r5, r6, pc}
08004cd6:  0000        .short 0x0000
08004cd8:  40012c00    .word  0x40012c00  TIM1
08004cdc:  40013400    .word  0x40013400  float 2.0188

; ======== sub_08004ce0  called from 8007212
08004ce0:  0a46        mov      r2, r1
08004ce2:  0021        movs     r1, #0
08004ce4:  818b        ldrh     r1, [r0, #0x1c]
08004ce6:  4ff2ff73    movw     r3, #0xf7ff
08004cea:  1940        ands     r1, r3
08004cec:  4ff6ff73    movw     r3, #0xffff
08004cf0:  03ea0223    and.w    r3, r3, r2, lsl #8
08004cf4:  1943        orrs     r1, r3
08004cf6:  8183        strh     r1, [r0, #0x1c]
08004cf8:  7047        bx       lr

; ======== sub_08004cfa  called from 80071c6,8007220,800916a
08004cfa:  0021        movs     r1, #0
08004cfc:  0180        strh     r1, [r0]
08004cfe:  4180        strh     r1, [r0, #2]
08004d00:  8180        strh     r1, [r0, #4]
08004d02:  c180        strh     r1, [r0, #6]
08004d04:  0181        strh     r1, [r0, #8]
08004d06:  4181        strh     r1, [r0, #0xa]
08004d08:  8181        strh     r1, [r0, #0xc]
08004d0a:  c181        strh     r1, [r0, #0xe]
08004d0c:  7047        bx       lr
08004d0e:  0000        .short 0x0000

; ======== sub_08004d10  called from 80073da,80073fc,8009158
08004d10:  0022        movs     r2, #0
08004d12:  0288        ldrh     r2, [r0]
08004d14:  1d4b        ldr      r3, [pc, #0x74]  ; =0x40012c00 TIM1
08004d16:  9842        cmp      r0, r3
08004d18:  0ed0        beq      #0x8004d38
08004d1a:  1d4b        ldr      r3, [pc, #0x74]  ; =0x40013400 float 2.0188
08004d1c:  9842        cmp      r0, r3
08004d1e:  0bd0        beq      #0x8004d38
08004d20:  b0f1804f    cmp.w    r0, #0x40000000
08004d24:  08d0        beq      #0x8004d38
08004d26:  1b4b        ldr      r3, [pc, #0x6c]  ; =0x40000400 TIM3
08004d28:  9842        cmp      r0, r3
08004d2a:  05d0        beq      #0x8004d38
08004d2c:  1a4b        ldr      r3, [pc, #0x68]  ; =0x40000800 TIM4
08004d2e:  9842        cmp      r0, r3
08004d30:  02d0        beq      #0x8004d38
08004d32:  1a4b        ldr      r3, [pc, #0x68]  ; =0x40000c00 float 2.00073
08004d34:  9842        cmp      r0, r3
08004d36:  04d1        bne      #0x8004d42
08004d38:  4ff68f73    movw     r3, #0xff8f
08004d3c:  1a40        ands     r2, r3
08004d3e:  4b88        ldrh     r3, [r1, #2]
08004d40:  1a43        orrs     r2, r3
08004d42:  174b        ldr      r3, [pc, #0x5c]  ; =0x40001000 float 2.00098
08004d44:  9842        cmp      r0, r3
08004d46:  07d0        beq      #0x8004d58
08004d48:  164b        ldr      r3, [pc, #0x58]  ; =0x40001400 float 2.00122
08004d4a:  9842        cmp      r0, r3
08004d4c:  04d0        beq      #0x8004d58
08004d4e:  4ff6ff43    movw     r3, #0xfcff
08004d52:  1a40        ands     r2, r3
08004d54:  cb88        ldrh     r3, [r1, #6]
08004d56:  1a43        orrs     r2, r3
08004d58:  0280        strh     r2, [r0]
08004d5a:  8b88        ldrh     r3, [r1, #4]
08004d5c:  8385        strh     r3, [r0, #0x2c]
08004d5e:  0b88        ldrh     r3, [r1]
08004d60:  0385        strh     r3, [r0, #0x28]
08004d62:  0a4b        ldr      r3, [pc, #0x28]  ; =0x40012c00 TIM1
08004d64:  9842        cmp      r0, r3
08004d66:  0bd0        beq      #0x8004d80
08004d68:  094b        ldr      r3, [pc, #0x24]  ; =0x40013400 float 2.0188
08004d6a:  9842        cmp      r0, r3
08004d6c:  08d0        beq      #0x8004d80
08004d6e:  0e4b        ldr      r3, [pc, #0x38]  ; =0x40014000 float 2.01953
08004d70:  9842        cmp      r0, r3
08004d72:  05d0        beq      #0x8004d80
08004d74:  0d4b        ldr      r3, [pc, #0x34]  ; =0x40014400 float 2.01978
08004d76:  9842        cmp      r0, r3
08004d78:  02d0        beq      #0x8004d80
08004d7a:  0d4b        ldr      r3, [pc, #0x34]  ; =0x40014800 float 2.02002
08004d7c:  9842        cmp      r0, r3
08004d7e:  01d1        bne      #0x8004d84
08004d80:  0b7a        ldrb     r3, [r1, #8]
08004d82:  0386        strh     r3, [r0, #0x30]
08004d84:  0123        movs     r3, #1
08004d86:  8382        strh     r3, [r0, #0x14]
08004d88:  7047        bx       lr
08004d8a:  0000        .short 0x0000
08004d8c:  40012c00    .word  0x40012c00  TIM1
08004d90:  40013400    .word  0x40013400  float 2.0188
08004d94:  40000400    .word  0x40000400  TIM3
08004d98:  40000800    .word  0x40000800  TIM4
08004d9c:  40000c00    .word  0x40000c00  float 2.00073
08004da0:  40001000    .word  0x40001000  float 2.00098
08004da4:  40001400    .word  0x40001400  float 2.00122
08004da8:  40014000    .word  0x40014000  float 2.01953
08004dac:  40014400    .word  0x40014400  float 2.01978
08004db0:  40014800    .word  0x40014800  float 2.02002

; ======== sub_08004db4  called from 80073be,80073e0
08004db4:  4ff6ff71    movw     r1, #0xffff
08004db8:  8180        strh     r1, [r0, #4]
08004dba:  0021        movs     r1, #0
08004dbc:  0180        strh     r1, [r0]
08004dbe:  c180        strh     r1, [r0, #6]
08004dc0:  4180        strh     r1, [r0, #2]
08004dc2:  0172        strb     r1, [r0, #8]
08004dc4:  7047        bx       lr
08004dc6:  0000        .short 0x0000

; ======== USART1_IRQHandler_ivi_frames  [vector USART1]
08004dc8:  10b5        push     {r4, lr}
08004dca:  7448        ldr      r0, [pc, #0x1d0]  ; =0x40013800 USART1
08004dcc:  0088        ldrh     r0, [r0]
08004dce:  00f02000    and      r0, r0, #0x20
08004dd2:  0028        cmp      r0, #0
08004dd4:  25d0        beq      #0x8004e22
08004dd6:  7148        ldr      r0, [pc, #0x1c4]  ; =0x40013800 USART1
08004dd8:  001d        adds     r0, r0, #4
08004dda:  0088        ldrh     r0, [r0]
08004ddc:  c1b2        uxtb     r1, r0
08004dde:  7048        ldr      r0, [pc, #0x1c0]  ; =0x20000329 SRAM
08004de0:  0278        ldrb     r2, [r0]
08004de2:  0078        ldrb     r0, [r0]
08004de4:  401c        adds     r0, r0, #1
08004de6:  6e4b        ldr      r3, [pc, #0x1b8]  ; =0x20000329 SRAM
08004de8:  1870        strb     r0, [r3]
08004dea:  6e48        ldr      r0, [pc, #0x1b8]  ; =0x20000e98 SRAM
08004dec:  8154        strb     r1, [r0, r2]
08004dee:  1846        mov      r0, r3
08004df0:  0078        ldrb     r0, [r0]
08004df2:  0228        cmp      r0, #2
08004df4:  04dd        ble      #0x8004e00
08004df6:  0020        movs     r0, #0
08004df8:  6b49        ldr      r1, [pc, #0x1ac]  ; =0x20000328 SRAM
08004dfa:  0870        strb     r0, [r1]
08004dfc:  1946        mov      r1, r3
08004dfe:  0870        strb     r0, [r1]
08004e00:  6848        ldr      r0, [pc, #0x1a0]  ; =0x20000e98 SRAM
08004e02:  0078        ldrb     r0, [r0]
08004e04:  b128        cmp      r0, #0xb1
08004e06:  0dd1        bne      #0x8004e24
08004e08:  6548        ldr      r0, [pc, #0x194]  ; =0x20000329 SRAM
08004e0a:  0078        ldrb     r0, [r0]
08004e0c:  0228        cmp      r0, #2
08004e0e:  09d1        bne      #0x8004e24
08004e10:  6449        ldr      r1, [pc, #0x190]  ; =0x20000e98 SRAM
08004e12:  4878        ldrb     r0, [r1, #1]
08004e14:  02f0e8fb    bl       #0x80075e8  ; fetSetDutyCycle
08004e18:  0020        movs     r0, #0
08004e1a:  6349        ldr      r1, [pc, #0x18c]  ; =0x20000328 SRAM
08004e1c:  0870        strb     r0, [r1]
08004e1e:  6049        ldr      r1, [pc, #0x180]  ; =0x20000329 SRAM
08004e20:  0870        strb     r0, [r1]
08004e22:  b9e0        b        #0x8004f98
08004e24:  5f48        ldr      r0, [pc, #0x17c]  ; =0x20000e98 SRAM
08004e26:  0078        ldrb     r0, [r0]
08004e28:  b828        cmp      r0, #0xb8
08004e2a:  16d1        bne      #0x8004e5a
08004e2c:  5d48        ldr      r0, [pc, #0x174]  ; =0x20000e98 SRAM
08004e2e:  4078        ldrb     r0, [r0, #1]
08004e30:  0128        cmp      r0, #1
08004e32:  12d1        bne      #0x8004e5a
08004e34:  5a48        ldr      r0, [pc, #0x168]  ; =0x20000329 SRAM
08004e36:  0078        ldrb     r0, [r0]
08004e38:  0228        cmp      r0, #2
08004e3a:  0ed1        bne      #0x8004e5a
08004e3c:  1420        movs     r0, #0x14
08004e3e:  02f0d3fb    bl       #0x80075e8  ; fetSetDutyCycle
08004e42:  0420        movs     r0, #4
08004e44:  5949        ldr      r1, [pc, #0x164]  ; =0x2000034c SRAM
08004e46:  0870        strb     r0, [r1]
08004e48:  0020        movs     r0, #0
08004e4a:  02f031fc    bl       #0x80076b0  ; fetStartCommutation
08004e4e:  0020        movs     r0, #0
08004e50:  5549        ldr      r1, [pc, #0x154]  ; =0x20000328 SRAM
08004e52:  0870        strb     r0, [r1]
08004e54:  5249        ldr      r1, [pc, #0x148]  ; =0x20000329 SRAM
08004e56:  0870        strb     r0, [r1]
08004e58:  9ee0        b        #0x8004f98
08004e5a:  5248        ldr      r0, [pc, #0x148]  ; =0x20000e98 SRAM
08004e5c:  0078        ldrb     r0, [r0]
08004e5e:  b828        cmp      r0, #0xb8
08004e60:  12d1        bne      #0x8004e88
08004e62:  5048        ldr      r0, [pc, #0x140]  ; =0x20000e98 SRAM
08004e64:  4078        ldrb     r0, [r0, #1]
08004e66:  0228        cmp      r0, #2
08004e68:  0ed1        bne      #0x8004e88
08004e6a:  4d48        ldr      r0, [pc, #0x134]  ; =0x20000329 SRAM
08004e6c:  0078        ldrb     r0, [r0]
08004e6e:  0228        cmp      r0, #2
08004e70:  0ad1        bne      #0x8004e88
08004e72:  03f0c9fe    bl       #0x8008c08  ; runStop
08004e76:  0120        movs     r0, #1
08004e78:  4c49        ldr      r1, [pc, #0x130]  ; =0x2000034c SRAM
08004e7a:  0870        strb     r0, [r1]
08004e7c:  0020        movs     r0, #0
08004e7e:  4a49        ldr      r1, [pc, #0x128]  ; =0x20000328 SRAM
08004e80:  0870        strb     r0, [r1]
08004e82:  4749        ldr      r1, [pc, #0x11c]  ; =0x20000329 SRAM
08004e84:  0870        strb     r0, [r1]
08004e86:  87e0        b        #0x8004f98
08004e88:  4648        ldr      r0, [pc, #0x118]  ; =0x20000e98 SRAM
08004e8a:  0078        ldrb     r0, [r0]
08004e8c:  b728        cmp      r0, #0xb7
08004e8e:  c8d1        bne      #0x8004e22
08004e90:  4348        ldr      r0, [pc, #0x10c]  ; =0x20000329 SRAM
08004e92:  0078        ldrb     r0, [r0]
08004e94:  0228        cmp      r0, #2
08004e96:  7fd1        bne      #0x8004f98
08004e98:  03f0b6fe    bl       #0x8008c08  ; runStop
08004e9c:  0120        movs     r0, #1
08004e9e:  4349        ldr      r1, [pc, #0x10c]  ; =0x2000034c SRAM
08004ea0:  0870        strb     r0, [r1]
08004ea2:  c005        lsls     r0, r0, #0x17
08004ea4:  4249        ldr      r1, [pc, #0x108]  ; =0x40010810 GPIOA+0x10
08004ea6:  0860        str      r0, [r1]
08004ea8:  c011        asrs     r0, r0, #7
08004eaa:  4249        ldr      r1, [pc, #0x108]  ; =0x40010c10 GPIOB+0x10
08004eac:  0860        str      r0, [r1]
08004eae:  4000        lsls     r0, r0, #1
08004eb0:  0860        str      r0, [r1]
08004eb2:  4001        lsls     r0, r0, #5
08004eb4:  0860        str      r0, [r1]
08004eb6:  4000        lsls     r0, r0, #1
08004eb8:  0860        str      r0, [r1]
08004eba:  4000        lsls     r0, r0, #1
08004ebc:  0860        str      r0, [r1]
08004ebe:  0020        movs     r0, #0
08004ec0:  02f0a4fb    bl       #0x800760c  ; fetSetStep
08004ec4:  3748        ldr      r0, [pc, #0xdc]  ; =0x20000e98 SRAM
08004ec6:  4078        ldrb     r0, [r0, #1]
08004ec8:  0128        cmp      r0, #1
08004eca:  2dd1        bne      #0x8004f28
08004ecc:  0020        movs     r0, #0
08004ece:  3a49        ldr      r1, [pc, #0xe8]  ; =0x2000034e SRAM
08004ed0:  0870        strb     r0, [r1]
08004ed2:  0024        movs     r4, #0
08004ed4:  25e0        b        #0x8004f22
08004ed6:  3948        ldr      r0, [pc, #0xe4]  ; =0x800a0c0 flash
08004ed8:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004edc:  3849        ldr      r1, [pc, #0xe0]  ; =0x2000023c SRAM
08004ede:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004ee2:  3848        ldr      r0, [pc, #0xe0]  ; =0x800a0dc flash
08004ee4:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004ee8:  3749        ldr      r1, [pc, #0xdc]  ; =0x20000258 SRAM
08004eea:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004eee:  3748        ldr      r0, [pc, #0xdc]  ; =0x800a0f8 flash
08004ef0:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004ef4:  3649        ldr      r1, [pc, #0xd8]  ; =0x20000274 SRAM
08004ef6:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004efa:  3648        ldr      r0, [pc, #0xd8]  ; =0x800a114 flash
08004efc:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004f00:  3549        ldr      r1, [pc, #0xd4]  ; =0x20000290 SRAM
08004f02:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004f06:  3548        ldr      r0, [pc, #0xd4]  ; =0x800a130 flash
08004f08:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004f0c:  3449        ldr      r1, [pc, #0xd0]  ; =0x200002ac SRAM
08004f0e:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004f12:  3448        ldr      r0, [pc, #0xd0]  ; =0x800a14c flash
08004f14:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004f18:  3349        ldr      r1, [pc, #0xcc]  ; =0x200002c8 SRAM
08004f1a:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004f1e:  601c        adds     r0, r4, #1
08004f20:  c4b2        uxtb     r4, r0
08004f22:  072c        cmp      r4, #7
08004f24:  d7db        blt      #0x8004ed6
08004f26:  30e0        b        #0x8004f8a
08004f28:  1e48        ldr      r0, [pc, #0x78]  ; =0x20000e98 SRAM
08004f2a:  4078        ldrb     r0, [r0, #1]
08004f2c:  0228        cmp      r0, #2
08004f2e:  2cd1        bne      #0x8004f8a
08004f30:  0120        movs     r0, #1
08004f32:  2149        ldr      r1, [pc, #0x84]  ; =0x2000034e SRAM
08004f34:  0870        strb     r0, [r1]
08004f36:  0024        movs     r4, #0
08004f38:  25e0        b        #0x8004f86
08004f3a:  2c48        ldr      r0, [pc, #0xb0]  ; =0x800a168 flash
08004f3c:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004f40:  1f49        ldr      r1, [pc, #0x7c]  ; =0x2000023c SRAM
08004f42:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004f46:  2a48        ldr      r0, [pc, #0xa8]  ; =0x800a184 flash
08004f48:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004f4c:  1e49        ldr      r1, [pc, #0x78]  ; =0x20000258 SRAM
08004f4e:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004f52:  2848        ldr      r0, [pc, #0xa0]  ; =0x800a1a0 flash
08004f54:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004f58:  1d49        ldr      r1, [pc, #0x74]  ; =0x20000274 SRAM
08004f5a:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004f5e:  2648        ldr      r0, [pc, #0x98]  ; =0x800a1bc flash
08004f60:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004f64:  1c49        ldr      r1, [pc, #0x70]  ; =0x20000290 SRAM
08004f66:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004f6a:  2448        ldr      r0, [pc, #0x90]  ; =0x800a1d8 flash
08004f6c:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004f70:  1b49        ldr      r1, [pc, #0x6c]  ; =0x200002ac SRAM
08004f72:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004f76:  2248        ldr      r0, [pc, #0x88]  ; =0x800a1f4 flash
08004f78:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08004f7c:  1a49        ldr      r1, [pc, #0x68]  ; =0x200002c8 SRAM
08004f7e:  41f82400    str.w    r0, [r1, r4, lsl #2]
08004f82:  601c        adds     r0, r4, #1
08004f84:  c4b2        uxtb     r4, r0
08004f86:  072c        cmp      r4, #7
08004f88:  d7db        blt      #0x8004f3a
08004f8a:  0020        movs     r0, #0
08004f8c:  0649        ldr      r1, [pc, #0x18]  ; =0x20000328 SRAM
08004f8e:  0870        strb     r0, [r1]
08004f90:  0349        ldr      r1, [pc, #0xc]  ; =0x20000329 SRAM
08004f92:  00e0        b        #0x8004f96
08004f94:  e000        .short 0xe000
08004f96:  0870        strb     r0, [r1]
08004f98:  10bd        pop      {r4, pc}
08004f9a:  0000        .short 0x0000
08004f9c:  40013800    .word  0x40013800  USART1
08004fa0:  20000329    .word  0x20000329  SRAM
08004fa4:  20000e98    .word  0x20000e98  SRAM
08004fa8:  20000328    .word  0x20000328  SRAM
08004fac:  2000034c    .word  0x2000034c  SRAM
08004fb0:  40010810    .word  0x40010810  GPIOA+0x10
08004fb4:  40010c10    .word  0x40010c10  GPIOB+0x10
08004fb8:  2000034e    .word  0x2000034e  SRAM
08004fbc:  0800a0c0    .word  0x0800a0c0  flash
08004fc0:  2000023c    .word  0x2000023c  SRAM
08004fc4:  0800a0dc    .word  0x0800a0dc  flash
08004fc8:  20000258    .word  0x20000258  SRAM
08004fcc:  0800a0f8    .word  0x0800a0f8  flash
08004fd0:  20000274    .word  0x20000274  SRAM
08004fd4:  0800a114    .word  0x0800a114  flash
08004fd8:  20000290    .word  0x20000290  SRAM
08004fdc:  0800a130    .word  0x0800a130  flash
08004fe0:  200002ac    .word  0x200002ac  SRAM
08004fe4:  0800a14c    .word  0x0800a14c  flash
08004fe8:  200002c8    .word  0x200002c8  SRAM
08004fec:  0800a168    .word  0x0800a168  flash
08004ff0:  0800a184    .word  0x0800a184  flash
08004ff4:  0800a1a0    .word  0x0800a1a0  flash
08004ff8:  0800a1bc    .word  0x0800a1bc  flash
08004ffc:  0800a1d8    .word  0x0800a1d8  flash
08005000:  0800a1f4    .word  0x0800a1f4  flash

; ======== serialInit  called from 8007ada
08005004:  2de9fc5f    push.w   {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
08005008:  0546        mov      r5, r0
0800500a:  0e46        mov      r6, r1
0800500c:  0121        movs     r1, #1
0800500e:  0d20        movs     r0, #0xd
08005010:  fff730fa    bl       #0x8004474
08005014:  0121        movs     r1, #1
08005016:  4848        ldr      r0, [pc, #0x120]  ; =0x300200 
08005018:  fff7ccf8    bl       #0x80041b4
0800501c:  4ff40070    mov.w    r0, #0x200
08005020:  adf80000    strh.w   r0, [sp]
08005024:  0320        movs     r0, #3
08005026:  8df80200    strb.w   r0, [sp, #2]
0800502a:  1820        movs     r0, #0x18
0800502c:  8df80300    strb.w   r0, [sp, #3]
08005030:  6946        mov      r1, sp
08005032:  4248        ldr      r0, [pc, #0x108]  ; =0x40010800 GPIOA
08005034:  fff733f8    bl       #0x800409e
08005038:  4ff48060    mov.w    r0, #0x400
0800503c:  adf80000    strh.w   r0, [sp]
08005040:  0420        movs     r0, #4
08005042:  8df80300    strb.w   r0, [sp, #3]
08005046:  6946        mov      r1, sp
08005048:  3c48        ldr      r0, [pc, #0xf0]  ; =0x40010800 GPIOA
0800504a:  fff728f8    bl       #0x800409e
0800504e:  3001        lsls     r0, r6, #4
08005050:  04f092fc    bl       #0x8009978
08005054:  8146        mov      sb, r0
08005056:  3a49        ldr      r1, [pc, #0xe8]  ; =0xf4240 
08005058:  05fb01f0    mul      r0, r5, r1
0800505c:  04f08cfc    bl       #0x8009978
08005060:  8246        mov      sl, r0
08005062:  4946        mov      r1, sb
08005064:  04f03efb    bl       #0x80096e4
08005068:  0746        mov      r7, r0
0800506a:  3846        mov      r0, r7
0800506c:  04f04cfc    bl       #0x8009908
08005070:  84b2        uxth     r4, r0
08005072:  2046        mov      r0, r4
08005074:  04f080fc    bl       #0x8009978
08005078:  8346        mov      fp, r0
0800507a:  3946        mov      r1, r7
0800507c:  04f0f2fd    bl       #0x8009c64
08005080:  8246        mov      sl, r0
08005082:  4ff08341    mov.w    r1, #0x41800000
08005086:  04f0bffc    bl       #0x8009a08
0800508a:  8146        mov      sb, r0
0800508c:  04f03cfc    bl       #0x8009908
08005090:  8046        mov      r8, r0
08005092:  4ff6ff70    movw     r0, #0xffff
08005096:  00ea0414    and.w    r4, r0, r4, lsl #4
0800509a:  04eb0800    add.w    r0, r4, r8
0800509e:  84b2        uxth     r4, r0
080050a0:  2848        ldr      r0, [pc, #0xa0]  ; =0x40021000 RCC
080050a2:  8069        ldr      r0, [r0, #0x18]
080050a4:  40f48040    orr      r0, r0, #0x4000
080050a8:  2649        ldr      r1, [pc, #0x98]  ; =0x40021000 RCC
080050aa:  8861        str      r0, [r1, #0x18]
080050ac:  0846        mov      r0, r1
080050ae:  c068        ldr      r0, [r0, #0xc]
080050b0:  40f48040    orr      r0, r0, #0x4000
080050b4:  c860        str      r0, [r1, #0xc]
080050b6:  0846        mov      r0, r1
080050b8:  c068        ldr      r0, [r0, #0xc]
080050ba:  20f48040    bic      r0, r0, #0x4000
080050be:  c860        str      r0, [r1, #0xc]
080050c0:  2148        ldr      r0, [pc, #0x84]  ; =0x40013808 USART1+0x8
080050c2:  0480        strh     r4, [r0]
080050c4:  001d        adds     r0, r0, #4
080050c6:  0088        ldrh     r0, [r0]
080050c8:  42f20c01    movw     r1, #0x200c
080050cc:  0843        orrs     r0, r1
080050ce:  1e49        ldr      r1, [pc, #0x78]  ; =0x40013808 USART1+0x8
080050d0:  091d        adds     r1, r1, #4
080050d2:  0880        strh     r0, [r1]
080050d4:  081f        subs     r0, r1, #4
080050d6:  0480        strh     r4, [r0]
080050d8:  001d        adds     r0, r0, #4
080050da:  0088        ldrh     r0, [r0]
080050dc:  42f20c01    movw     r1, #0x200c
080050e0:  0843        orrs     r0, r1
080050e2:  1949        ldr      r1, [pc, #0x64]  ; =0x40013808 USART1+0x8
080050e4:  091d        adds     r1, r1, #4
080050e6:  0880        strh     r0, [r1]
080050e8:  0846        mov      r0, r1
080050ea:  0088        ldrh     r0, [r0]
080050ec:  40f48070    orr      r0, r0, #0x100
080050f0:  0880        strh     r0, [r1]
080050f2:  0846        mov      r0, r1
080050f4:  0088        ldrh     r0, [r0]
080050f6:  40f02000    orr      r0, r0, #0x20
080050fa:  0880        strh     r0, [r1]
080050fc:  2520        movs     r0, #0x25
080050fe:  8df80400    strb.w   r0, [sp, #4]
08005102:  0020        movs     r0, #0
08005104:  8df80500    strb.w   r0, [sp, #5]
08005108:  0220        movs     r0, #2
0800510a:  8df80600    strb.w   r0, [sp, #6]
0800510e:  0120        movs     r0, #1
08005110:  8df80700    strb.w   r0, [sp, #7]
08005114:  01a8        add      r0, sp, #4
08005116:  fff703f9    bl       #0x8004320
0800511a:  0122        movs     r2, #1
0800511c:  40f22551    movw     r1, #0x525
08005120:  0948        ldr      r0, [pc, #0x24]  ; =0x40013808 USART1+0x8
08005122:  0838        subs     r0, #8
08005124:  00f01ef8    bl       #0x8005164
08005128:  0121        movs     r1, #1
0800512a:  0748        ldr      r0, [pc, #0x1c]  ; =0x40013808 USART1+0x8
0800512c:  0838        subs     r0, #8
0800512e:  00f00df8    bl       #0x800514c
08005132:  bde8fc9f    pop.w    {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
08005136:  0000        .short 0x0000
08005138:  00300200    .word  0x00300200  
0800513c:  40010800    .word  0x40010800  GPIOA
08005140:  000f4240    .word  0x000f4240  
08005144:  40021000    .word  0x40021000  RCC
08005148:  40013808    .word  0x40013808  USART1+0x8

; ======== sub_0800514c  called from 800512e
0800514c:  21b1        cbz      r1, #0x8005158
0800514e:  8289        ldrh     r2, [r0, #0xc]
08005150:  42f40052    orr      r2, r2, #0x2000
08005154:  8281        strh     r2, [r0, #0xc]
08005156:  04e0        b        #0x8005162
08005158:  8289        ldrh     r2, [r0, #0xc]
0800515a:  4df6ff73    movw     r3, #0xdfff
0800515e:  1a40        ands     r2, r3
08005160:  8281        strh     r2, [r0, #0xc]
08005162:  7047        bx       lr

; ======== sub_08005164  called from 8005124
08005164:  f0b5        push     {r4, r5, r6, r7, lr}
08005166:  0346        mov      r3, r0
08005168:  0024        movs     r4, #0
0800516a:  0026        movs     r6, #0
0800516c:  0025        movs     r5, #0
0800516e:  0020        movs     r0, #0
08005170:  40f66a17    movw     r7, #0x96a
08005174:  b942        cmp      r1, r7
08005176:  00d1        bne      #0x800517a
08005178:  00bf        nop      
0800517a:  1846        mov      r0, r3
0800517c:  c1f34214    ubfx     r4, r1, #5, #3
08005180:  01f01f06    and      r6, r1, #0x1f
08005184:  0127        movs     r7, #1
08005186:  07fa06f5    lsl.w    r5, r7, r6
0800518a:  012c        cmp      r4, #1
0800518c:  01d1        bne      #0x8005192
0800518e:  0c30        adds     r0, #0xc
08005190:  04e0        b        #0x800519c
08005192:  022c        cmp      r4, #2
08005194:  01d1        bne      #0x800519a
08005196:  1030        adds     r0, #0x10
08005198:  00e0        b        #0x800519c
0800519a:  1430        adds     r0, #0x14
0800519c:  1ab1        cbz      r2, #0x80051a6
0800519e:  0768        ldr      r7, [r0]
080051a0:  2f43        orrs     r7, r5
080051a2:  0760        str      r7, [r0]
080051a4:  02e0        b        #0x80051ac
080051a6:  0768        ldr      r7, [r0]
080051a8:  af43        bics     r7, r5
080051aa:  0760        str      r7, [r0]
080051ac:  f0bd        pop      {r4, r5, r6, r7, pc}
080051ae:  0000        .short 0x0000

; ======== sub_080051b0  called from 8008d96
080051b0:  2de9f047    push.w   {r4, r5, r6, r7, r8, sb, sl, lr}
080051b4:  86b0        sub      sp, #0x18
080051b6:  0546        mov      r5, r0
080051b8:  0e46        mov      r6, r1
080051ba:  0024        movs     r4, #0
080051bc:  a246        mov      sl, r4
080051be:  00bf        nop      
080051c0:  a146        mov      sb, r4
080051c2:  0027        movs     r7, #0
080051c4:  b089        ldrh     r0, [r6, #0xc]
080051c6:  00b1        cbz      r0, #0x80051ca
080051c8:  00bf        nop      
080051ca:  2f46        mov      r7, r5
080051cc:  2c8a        ldrh     r4, [r5, #0x10]
080051ce:  4cf6ff70    movw     r0, #0xcfff
080051d2:  0440        ands     r4, r0
080051d4:  f088        ldrh     r0, [r6, #6]
080051d6:  0443        orrs     r4, r0
080051d8:  2c82        strh     r4, [r5, #0x10]
080051da:  ac89        ldrh     r4, [r5, #0xc]
080051dc:  4ef6f310    movw     r0, #0xe9f3
080051e0:  0440        ands     r4, r0
080051e2:  b088        ldrh     r0, [r6, #4]
080051e4:  3189        ldrh     r1, [r6, #8]
080051e6:  0843        orrs     r0, r1
080051e8:  7189        ldrh     r1, [r6, #0xa]
080051ea:  0843        orrs     r0, r1
080051ec:  0443        orrs     r4, r0
080051ee:  ac81        strh     r4, [r5, #0xc]
080051f0:  ac8a        ldrh     r4, [r5, #0x14]
080051f2:  4ff6ff40    movw     r0, #0xfcff
080051f6:  0440        ands     r4, r0
080051f8:  b089        ldrh     r0, [r6, #0xc]
080051fa:  0443        orrs     r4, r0
080051fc:  ac82        strh     r4, [r5, #0x14]
080051fe:  01a8        add      r0, sp, #4
08005200:  fff752f9    bl       #0x80044a8
08005204:  1f48        ldr      r0, [pc, #0x7c]  ; =0x40013800 USART1
08005206:  8742        cmp      r7, r0
08005208:  02d1        bne      #0x8005210
0800520a:  ddf810a0    ldr.w    sl, [sp, #0x10]
0800520e:  01e0        b        #0x8005214
08005210:  ddf80ca0    ldr.w    sl, [sp, #0xc]
08005214:  a889        ldrh     r0, [r5, #0xc]
08005216:  00f40040    and      r0, r0, #0x8000
0800521a:  40b1        cbz      r0, #0x800522e
0800521c:  0aebca00    add.w    r0, sl, sl, lsl #3
08005220:  00eb0a10    add.w    r0, r0, sl, lsl #4
08005224:  3168        ldr      r1, [r6]
08005226:  4900        lsls     r1, r1, #1
08005228:  b0fbf1f8    udiv     r8, r0, r1
0800522c:  07e0        b        #0x800523e
0800522e:  0aebca00    add.w    r0, sl, sl, lsl #3
08005232:  00eb0a10    add.w    r0, r0, sl, lsl #4
08005236:  3168        ldr      r1, [r6]
08005238:  8900        lsls     r1, r1, #2
0800523a:  b0fbf1f8    udiv     r8, r0, r1
0800523e:  6420        movs     r0, #0x64
08005240:  b8fbf0f0    udiv     r0, r8, r0
08005244:  0401        lsls     r4, r0, #4
08005246:  2009        lsrs     r0, r4, #4
08005248:  6421        movs     r1, #0x64
0800524a:  01fb1089    mls      sb, r1, r0, r8
0800524e:  a889        ldrh     r0, [r5, #0xc]
08005250:  00f40040    and      r0, r0, #0x8000
08005254:  40b1        cbz      r0, #0x8005268
08005256:  3220        movs     r0, #0x32
08005258:  00ebc900    add.w    r0, r0, sb, lsl #3
0800525c:  b0fbf1f0    udiv     r0, r0, r1
08005260:  00f00700    and      r0, r0, #7
08005264:  0443        orrs     r4, r0
08005266:  08e0        b        #0x800527a
08005268:  3220        movs     r0, #0x32
0800526a:  00eb0910    add.w    r0, r0, sb, lsl #4
0800526e:  6421        movs     r1, #0x64
08005270:  b0fbf1f0    udiv     r0, r0, r1
08005274:  00f00f00    and      r0, r0, #0xf
08005278:  0443        orrs     r4, r0
0800527a:  2c81        strh     r4, [r5, #8]
0800527c:  06b0        add      sp, #0x18
0800527e:  bde8f087    pop.w    {r4, r5, r6, r7, r8, sb, sl, pc}
08005282:  0000        .short 0x0000
08005284:  40013800    .word  0x40013800  USART1

; ======== sub_08005288  [vector UsageFault]
08005288:  0020        movs     r0, #0
0800528a:  0849        ldr      r1, [pc, #0x20]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
0800528c:  c866        str      r0, [r1, #0x6c]
0800528e:  c867        str      r0, [r1, #0x7c]
08005290:  0649        ldr      r1, [pc, #0x18]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
08005292:  8c31        adds     r1, #0x8c
08005294:  0860        str      r0, [r1]
08005296:  4ff40000    mov.w    r0, #0x800000
0800529a:  0549        ldr      r1, [pc, #0x14]  ; =0x40010810 GPIOA+0x10
0800529c:  0860        str      r0, [r1]
0800529e:  c011        asrs     r0, r0, #7
080052a0:  0449        ldr      r1, [pc, #0x10]  ; =0x40010c10 GPIOB+0x10
080052a2:  0860        str      r0, [r1]
080052a4:  4000        lsls     r0, r0, #1
080052a6:  0860        str      r0, [r1]
080052a8:  00bf        nop      
080052aa:  fee7        b        #0x80052aa
080052ac:  42218000    .word  0x42218000  bit-band GPIOB+0x0 bit 0
080052b0:  40010810    .word  0x40010810  GPIOA+0x10
080052b4:  40010c10    .word  0x40010c10  GPIOB+0x10
080052b8:  ea500049    .word  0xea500049  
080052bc:  bf1820c1    .word  0xbf1820c1  float -0.59425
080052c0:  0d4a2004    .word  0x0d4a2004  
080052c4:  f040bf18    .word  0xf040bf18  
080052c8:  f2400001    .word  0xf2400001  
080052cc:  ebb272ff    .word  0xebb272ff  
080052d0:  bf085f51    .word  0xbf085f51  float -0.532704
080052d4:  0002f040    .word  0x0002f040  
080052d8:  bf082801    .word  0xbf082801  float -0.53186
080052dc:  47702005    .word  0x47702005  float 61472

; ======== sub_080052e0  called from 8008fca
080052e0:  4100        lsls     r1, r0, #1
080052e2:  0802        lsls     r0, r1, #8
080052e4:  18bf        it       ne
080052e6:  0420        movs     r0, #4
080052e8:  0a0e        lsrs     r2, r1, #0x18
080052ea:  18bf        it       ne
080052ec:  40f00100    orr      r0, r0, #1
080052f0:  4ff07f42    mov.w    r2, #-0x1000000
080052f4:  32ea0101    bics.w   r1, r2, r1
080052f8:  08bf        it       eq
080052fa:  40f00200    orr      r0, r0, #2
080052fe:  0128        cmp      r0, #1
08005300:  08bf        it       eq
08005302:  0520        movs     r0, #5
08005304:  7047        bx       lr

; ======== sub_08005306  called from 8007a6e
08005306:  40f20132    movw     r2, #0x301
0800530a:  0020        movs     r0, #0
0800530c:  4ff0e041    mov.w    r1, #0x70000000
08005310:  04f0e8bd    b.w      #0x8009ee4

; ======== sub_08005314  called from 8007a58
08005314:  024a        ldr      r2, [pc, #8]  ; =0xfffffd01 
08005316:  0020        movs     r0, #0
08005318:  1107        lsls     r1, r2, #0x1c
0800531a:  04f0e3bd    b.w      #0x8009ee4
0800531e:  0000        movs     r0, r0
08005320:  01fdffff    stc2     p15, c15, [r1, #-0x3fc]
08005324:  0121        movs     r1, #1
08005326:  04f00bbe    b.w      #0x8009f40
0800532a:  0021        movs     r1, #0
0800532c:  0846        mov      r0, r1
0800532e:  04f0d9b9    b.w      #0x80096e4

; ======== sub_08005332  called from 8008fd2
08005332:  6ff05e01    mvn      r1, #0x5e
08005336:  0807        lsls     r0, r1, #0x1c
08005338:  04f002be    b.w      #0x8009f40

; ======== sub_0800533c  called from 80024c0
0800533c:  10b5        push     {r4, lr}
0800533e:  0446        mov      r4, r0
08005340:  d1e90001    ldrd     r0, r1, [r1]
08005344:  00f0b6f8    bl       #0x80054b4
08005348:  2060        str      r0, [r4]
0800534a:  10bd        pop      {r4, pc}

; ======== sub_0800534c  called from 8008fba
0800534c:  2de9f04d    push.w   {r4, r5, r6, r7, r8, sl, fp, lr}
08005350:  0d46        mov      r5, r1
08005352:  1446        mov      r4, r2
08005354:  4ff07f41    mov.w    r1, #-0x1000000
08005358:  b1eb440f    cmp.w    r1, r4, lsl #1
0800535c:  9ebf        ittt     ls
0800535e:  4ff0ff31    mov.w    r1, #-1
08005362:  2960        str      r1, [r5]
08005364:  bde8f08d    pop.w    {r4, r5, r6, r7, r8, sl, fp, pc}
08005368:  4000f04f    .word  0x4000f04f  float 2.01467
0800536c:  2104ea40    .word  0x2104ea40  
08005370:  50c7f3c4    .word  0x50c7f3c4  
08005374:  f0103878    .word  0xf0103878  
08005378:  4b4a021f    .word  0x4b4a021f  float 1.32388e+07
0800537c:  1c60ea4f    .word  0x1c60ea4f  
08005380:  0620f1c2    .word  0x0620f1c2  
08005384:  f3c4447b    .word  0xf3c4447b  
08005388:  f1a050c7    .word  0xf1a050c7  
0800538c:  ea4f0078    .word  0xea4f0078  
08005390:  eb031060    .word  0xeb031060  
08005394:  f8530080    .word  0xf8530080  
08005398:  bf08302c    .word  0xbf08302c  float -0.531985
0800539c:  c601e9d0    .word  0xc601e9d0  float -8314.45
080053a0:  f8d0d012    .word  0xf8d0d012  
080053a4:  4093c004    .word  0x4093c004  float 4.61719
080053a8:  f706fa2c    .word  0xf706fa2c  
080053ac:  6887433b    .word  0x6887433b  
080053b0:  fc02fa0c    .word  0xfc02fa0c  
080053b4:  f806fa27    .word  0xf806fa27  
080053b8:  fa0768c0    .word  0xfa0768c0  
080053bc:  40f0f202    .word  0x40f0f202  float 7.52954
080053c0:  0c08ea4c    .word  0x0c08ea4c  
080053c4:  0600ea42    .word  0x0600ea42  
080053c8:  3201fba3    .word  0x3201fba3  
080053cc:  c001fbac    .word  0xc001fbac  float -2.03099
080053d0:  6101fba6    .word  0x6101fba6  
080053d4:  060ceb01    .word  0x060ceb01  
080053d8:  bf34428e    .word  0xbf34428e  float -0.704141
080053dc:  0c01f04f    .word  0x0c01f04f  
080053e0:  0c00f04f    .word  0x0c00f04f  
080053e4:  446118c1    .word  0x446118c1  float 900.387
080053e8:  0f00f1bc    .word  0x0f00f1bc  
080053ec:  4281d002    .word  0x4281d002  float 64.9063
080053f0:  e003d902    .word  0xe003d902  
080053f4:  d2014281    .word  0xd2014281  
080053f8:  e0002001    .word  0xe0002001  
080053fc:  44102000    .word  0x44102000  float 576.5
08005400:  0220f100    .word  0x0220f100  
08005404:  1892ea4f    .word  0x1892ea4f  
08005408:  0cca0680    .word  0x0cca0680  
0800540c:  3042ea40    .word  0x3042ea40  
08005410:  f8c5034f    .word  0xf8c5034f  
08005414:  f0048000    .word  0xf0048000  
08005418:  4682fa97    .word  0x4682fa97  float 16765.3
0800541c:  f0044638    .word  0xf0044638  
08005420:  f06ffaab    .word  0xf06ffaab  
08005424:  f0040112    .word  0xf0040112  
08005428:  4607fd8b    .word  0x4607fd8b  float 8703.39
0800542c:  f0044630    .word  0xf0044630  
08005430:  f06ffaa3    .word  0xf06ffaa3  
08005434:  f0040125    .word  0xf0040125  
08005438:  4683fd83    .word  0x4683fd83  float 16894.8
0800543c:  46504639    .word  0x46504639  float 13329.6
08005440:  f8dcf004    .word  0xf8dcf004  
08005444:  f0044659    .word  0xf0044659  
08005448:  f500f8d9    .word  0xf500f8d9  
0800544c:  f36f6600    .word  0xf36f6600  
08005450:  4651060b    .word  0x4651060b  float 13377.5
08005454:  f0044630    .word  0xf0044630  
08005458:  4639fc97    .word  0x4639fc97  float 11903.1
0800545c:  fc94f004    .word  0xfc94f004  
08005460:  f0044659    .word  0xf0044659  
08005464:  4910fbff    .word  0x4910fbff  float 593856
08005468:  facef004    .word  0xfacef004  
0800546c:  490f4607    .word  0x490f4607  float 586848
08005470:  f0044630    .word  0xf0044630  
08005474:  4639fac9    .word  0x4639fac9  float 11902.7
08005478:  f8c0f004    .word  0xf8c0f004  
0800547c:  490c4607    .word  0x490c4607  float 574560
08005480:  f0044630    .word  0xf0044630  
08005484:  4639fac1    .word  0x4639fac1  float 11902.7
08005488:  f8b8f004    .word  0xf8b8f004  
0800548c:  4f00f014    .word  0x4f00f014  
08005490:  e8bdbf08    .word  0xe8bdbf08  
08005494:  f1c88df0    .word  0xf1c88df0  
08005498:  f0805180    .word  0xf0805180  
0800549c:  60294000    .word  0x60294000  
080054a0:  8df0e8bd    .word  0x8df0e8bd  
080054a4:  00004ef0    .word  0x00004ef0  
080054a8:  2fc90fdb    .word  0x2fc90fdb  
080054ac:  29fdaa22    .word  0x29fdaa22  
080054b0:  2fc90000    .word  0x2fc90000  

; ======== sub_080054b4  called from 8005344
080054b4:  f8b5        push     {r3, r4, r5, r6, r7, lr}
080054b6:  0446        mov      r4, r0
080054b8:  0d46        mov      r5, r1
080054ba:  6a46        mov      r2, sp
080054bc:  02f07afa    bl       #0x80079b4
080054c0:  0098        ldr      r0, [sp]
080054c2:  7e30        adds     r0, #0x7e
080054c4:  0090        str      r0, [sp]
080054c6:  0028        cmp      r0, #0
080054c8:  1edc        bgt      #0x8005508
080054ca:  0022        movs     r2, #0
080054cc:  1346        mov      r3, r2
080054ce:  2046        mov      r0, r4
080054d0:  2946        mov      r1, r5
080054d2:  03f065ff    bl       #0x80093a0
080054d6:  17d0        beq      #0x8005508
080054d8:  0021        movs     r1, #0
080054da:  40f60800    movw     r0, #0x808
080054de:  4ff00000    mov.w    r0, #0
080054e2:  0646        mov      r6, r0
080054e4:  2046        mov      r0, r4
080054e6:  2946        mov      r1, r5
080054e8:  03f014ff    bl       #0x8009314
080054ec:  0446        mov      r4, r0
080054ee:  40f60800    movw     r0, #0x808
080054f2:  06ea0001    and.w    r1, r6, r0
080054f6:  4ff00000    mov.w    r0, #0
080054fa:  34f00040    bics     r0, r4, #0x80000000
080054fe:  04bf        itt      eq
08005500:  0220        movs     r0, #2
08005502:  fbf78dfb    bl       #0x8000c20
08005506:  29e0        b        #0x800555c
08005508:  0098        ldr      r0, [sp]
0800550a:  ff28        cmp      r0, #0xff
0800550c:  28db        blt      #0x8005560
0800550e:  0021        movs     r1, #0
08005510:  0846        mov      r0, r1
08005512:  4ff00000    mov.w    r0, #0
08005516:  00f44006    and      r6, r0, #0xc00000
0800551a:  0022        movs     r2, #0
0800551c:  1346        mov      r3, r2
0800551e:  2046        mov      r0, r4
08005520:  2946        mov      r1, r5
08005522:  04f009f8    bl       #0x8009538
08005526:  8cbf        ite      hi
08005528:  0025        movs     r5, #0
0800552a:  0125        movs     r5, #1
0800552c:  0220        movs     r0, #2
0800552e:  fbf777fb    bl       #0x8000c20
08005532:  4ff0ff44    mov.w    r4, #0x7f800000
08005536:  46b1        cbz      r6, #0x800554a
08005538:  002d        cmp      r5, #0
0800553a:  0cbf        ite      eq
0800553c:  4ff40000    mov.w    r0, #0x800000
08005540:  4ff48000    mov.w    r0, #0x400000
08005544:  b042        cmp      r0, r6
08005546:  18bf        it       ne
08005548:  084c        ldr      r4, [pc, #0x20]  ; =0x7f7fffff 
0800554a:  0421        movs     r1, #4
0800554c:  0846        mov      r0, r1
0800554e:  4ff00000    mov.w    r0, #0
08005552:  002d        cmp      r5, #0
08005554:  04bf        itt      eq
08005556:  84f00040    eor      r0, r4, #0x80000000
0800555a:  f8bd        pop      {r3, r4, r5, r6, r7, pc}
0800555c:  2046        mov      r0, r4
0800555e:  f8bd        pop      {r3, r4, r5, r6, r7, pc}
08005560:  2046        mov      r0, r4
08005562:  2946        mov      r1, r5
08005564:  bde8f840    pop.w    {r3, r4, r5, r6, r7, lr}
08005568:  03f0d4be    b.w      #0x8009314
0800556c:  7f7fffff    .word  0x7f7fffff  

; ======== sub_08005570  called from 8002498
08005570:  10b5        push     {r4, lr}
08005572:  0446        mov      r4, r0
08005574:  0a46        mov      r2, r1
08005576:  d4e90003    ldrd     r0, r3, [r4]
0800557a:  1946        mov      r1, r3
0800557c:  02f049fa    bl       #0x8007a12
08005580:  c4e90001    strd     r0, r1, [r4]
08005584:  10bd        pop      {r4, pc}
08005586:  0000        .short 0x0000

; ======== _fetSetDutyCycle  called from 800772c,8007c62,8007d1a,8008c26
08005588:  0146        mov      r1, r0
0800558a:  0846        mov      r0, r1
0800558c:  124a        ldr      r2, [pc, #0x48]  ; =0x2000034c SRAM
0800558e:  1278        ldrb     r2, [r2]
08005590:  02b9        cbnz     r2, #0x8005594
08005592:  0020        movs     r0, #0
08005594:  114b        ldr      r3, [pc, #0x44]  ; =0x40000834 TIM4+0x34
08005596:  1880        strh     r0, [r3]
08005598:  1b1d        adds     r3, r3, #4
0800559a:  1880        strh     r0, [r3]
0800559c:  1b1d        adds     r3, r3, #4
0800559e:  1880        strh     r0, [r3]
080055a0:  0f4a        ldr      r2, [pc, #0x3c]  ; =0x20000318 SRAM
080055a2:  1278        ldrb     r2, [r2]
080055a4:  b2b1        cbz      r2, #0x80055d4
080055a6:  0f4b        ldr      r3, [pc, #0x3c]  ; =0x200002f8 SRAM
080055a8:  1a68        ldr      r2, [r3]
080055aa:  d317        asrs     r3, r2, #0x1f
080055ac:  02eb5373    add.w    r3, r2, r3, lsr #29
080055b0:  01ebe300    add.w    r0, r1, r3, asr #3
080055b4:  0028        cmp      r0, #0
080055b6:  01da        bge      #0x80055bc
080055b8:  0020        movs     r0, #0
080055ba:  05e0        b        #0x80055c8
080055bc:  094a        ldr      r2, [pc, #0x24]  ; =0x200002f8 SRAM
080055be:  1268        ldr      r2, [r2]
080055c0:  9042        cmp      r0, r2
080055c2:  01dd        ble      #0x80055c8
080055c4:  074a        ldr      r2, [pc, #0x1c]  ; =0x200002f8 SRAM
080055c6:  1068        ldr      r0, [r2]
080055c8:  074b        ldr      r3, [pc, #0x1c]  ; =0x40000438 TIM3+0x38
080055ca:  1880        strh     r0, [r3]
080055cc:  1b1d        adds     r3, r3, #4
080055ce:  1880        strh     r0, [r3]
080055d0:  1b1d        adds     r3, r3, #4
080055d2:  1880        strh     r0, [r3]
080055d4:  7047        bx       lr
080055d6:  0000        .short 0x0000
080055d8:  2000034c    .word  0x2000034c  SRAM
080055dc:  40000834    .word  0x40000834  TIM4+0x34
080055e0:  20000318    .word  0x20000318  SRAM
080055e4:  200002f8    .word  0x200002f8  SRAM
080055e8:  40000438    .word  0x40000438  TIM3+0x38

; ======== sub_080055ec  called from 8007962
080055ec:  0188        ldrh     r1, [r0]
080055ee:  0a4a        ldr      r2, [pc, #0x28]  ; =0x40000834 TIM4+0x34
080055f0:  1180        strh     r1, [r2]
080055f2:  4188        ldrh     r1, [r0, #2]
080055f4:  121d        adds     r2, r2, #4
080055f6:  1180        strh     r1, [r2]
080055f8:  8188        ldrh     r1, [r0, #4]
080055fa:  121d        adds     r2, r2, #4
080055fc:  1180        strh     r1, [r2]
080055fe:  0188        ldrh     r1, [r0]
08005600:  1231        adds     r1, #0x12
08005602:  064a        ldr      r2, [pc, #0x18]  ; =0x40000438 TIM3+0x38
08005604:  1180        strh     r1, [r2]
08005606:  4188        ldrh     r1, [r0, #2]
08005608:  1231        adds     r1, #0x12
0800560a:  121d        adds     r2, r2, #4
0800560c:  1180        strh     r1, [r2]
0800560e:  8188        ldrh     r1, [r0, #4]
08005610:  1231        adds     r1, #0x12
08005612:  121d        adds     r2, r2, #4
08005614:  1180        strh     r1, [r2]
08005616:  7047        bx       lr
08005618:  40000834    .word  0x40000834  TIM4+0x34
0800561c:  40000438    .word  0x40000438  TIM3+0x38

; ======== sub_08005620  called from 8000692,80006e0
08005620:  3038        subs     r0, #0x30
08005622:  0a28        cmp      r0, #0xa
08005624:  01d2        bhs      #0x800562a
08005626:  0120        movs     r0, #1
08005628:  7047        bx       lr
0800562a:  0020        movs     r0, #0
0800562c:  7047        bx       lr

; ======== sub_0800562e  called from 8005904,8005912
0800562e:  10b5        push     {r4, lr}
08005630:  0446        mov      r4, r0
08005632:  2046        mov      r0, r4
08005634:  fdf7f7fd    bl       #0x8003226
08005638:  00bf        nop      
0800563a:  2046        mov      r0, r4
0800563c:  fdf718fd    bl       #0x8003070
08005640:  0028        cmp      r0, #0
08005642:  fad1        bne      #0x800563a
08005644:  2046        mov      r0, r4
08005646:  fdf7fefd    bl       #0x8003246
0800564a:  00bf        nop      
0800564c:  2046        mov      r0, r4
0800564e:  fdf705fd    bl       #0x800305c
08005652:  0028        cmp      r0, #0
08005654:  fad1        bne      #0x800564c
08005656:  10bd        pop      {r4, pc}

; ======== sub_08005658  called from 8003c30
08005658:  10b5        push     {r4, lr}
0800565a:  0e48        ldr      r0, [pc, #0x38]  ; =0x20000064 SRAM
0800565c:  0068        ldr      r0, [r0]
0800565e:  8009        lsrs     r0, r0, #6
08005660:  04b2        sxth     r4, r0
08005662:  0d48        ldr      r0, [pc, #0x34]  ; =0x2000003e SRAM
08005664:  b0f90000    ldrsh.w  r0, [r0]
08005668:  401c        adds     r0, r0, #1
0800566a:  8442        cmp      r4, r0
0800566c:  07dd        ble      #0x800567e
0800566e:  0a48        ldr      r0, [pc, #0x28]  ; =0x2000003e SRAM
08005670:  b0f90000    ldrsh.w  r0, [r0]
08005674:  4028        cmp      r0, #0x40
08005676:  02da        bge      #0x800567e
08005678:  00f010f8    bl       #0x800569c
0800567c:  09e0        b        #0x8005692
0800567e:  0648        ldr      r0, [pc, #0x18]  ; =0x2000003e SRAM
08005680:  b0f90000    ldrsh.w  r0, [r0]
08005684:  401e        subs     r0, r0, #1
08005686:  a042        cmp      r0, r4
08005688:  03dd        ble      #0x8005692
0800568a:  012c        cmp      r4, #1
0800568c:  01dd        ble      #0x8005692
0800568e:  00f027fa    bl       #0x8005ae0
08005692:  10bd        pop      {r4, pc}
08005694:  20000064    .word  0x20000064  SRAM
08005698:  2000003e    .word  0x2000003e  SRAM

; ======== sub_0800569c  called from 8005678
0800569c:  224a        ldr      r2, [pc, #0x88]  ; =0x2000003c SRAM
0800569e:  2149        ldr      r1, [pc, #0x84]  ; =0x200003e8 SRAM
080056a0:  b2f90020    ldrsh.w  r2, [r2]
080056a4:  31f81210    ldrh.w   r1, [r1, r2, lsl #1]
080056a8:  204a        ldr      r2, [pc, #0x80]  ; =0x20000040 SRAM
080056aa:  1268        ldr      r2, [r2]
080056ac:  1144        add      r1, r2
080056ae:  1f4a        ldr      r2, [pc, #0x7c]  ; =0x20000040 SRAM
080056b0:  1160        str      r1, [r2]
080056b2:  1d4a        ldr      r2, [pc, #0x74]  ; =0x2000003c SRAM
080056b4:  1e49        ldr      r1, [pc, #0x78]  ; =0x20000468 SRAM
080056b6:  b2f90020    ldrsh.w  r2, [r2]
080056ba:  31f81210    ldrh.w   r1, [r1, r2, lsl #1]
080056be:  1d4a        ldr      r2, [pc, #0x74]  ; =0x20000044 SRAM
080056c0:  1268        ldr      r2, [r2]
080056c2:  1144        add      r1, r2
080056c4:  1b4a        ldr      r2, [pc, #0x6c]  ; =0x20000044 SRAM
080056c6:  1160        str      r1, [r2]
080056c8:  174a        ldr      r2, [pc, #0x5c]  ; =0x2000003c SRAM
080056ca:  1b49        ldr      r1, [pc, #0x6c]  ; =0x200004e8 SRAM
080056cc:  b2f90020    ldrsh.w  r2, [r2]
080056d0:  31f81210    ldrh.w   r1, [r1, r2, lsl #1]
080056d4:  194a        ldr      r2, [pc, #0x64]  ; =0x20000048 SRAM
080056d6:  1268        ldr      r2, [r2]
080056d8:  1144        add      r1, r2
080056da:  184a        ldr      r2, [pc, #0x60]  ; =0x20000048 SRAM
080056dc:  1160        str      r1, [r2]
080056de:  1849        ldr      r1, [pc, #0x60]  ; =0x2000003e SRAM
080056e0:  b1f90000    ldrsh.w  r0, [r1]
080056e4:  12e0        b        #0x800570c
080056e6:  0f4a        ldr      r2, [pc, #0x3c]  ; =0x200003e8 SRAM
080056e8:  411e        subs     r1, r0, #1
080056ea:  32f81110    ldrh.w   r1, [r2, r1, lsl #1]
080056ee:  22f81010    strh.w   r1, [r2, r0, lsl #1]
080056f2:  0f4a        ldr      r2, [pc, #0x3c]  ; =0x20000468 SRAM
080056f4:  411e        subs     r1, r0, #1
080056f6:  32f81110    ldrh.w   r1, [r2, r1, lsl #1]
080056fa:  22f81010    strh.w   r1, [r2, r0, lsl #1]
080056fe:  0e4a        ldr      r2, [pc, #0x38]  ; =0x200004e8 SRAM
08005700:  411e        subs     r1, r0, #1
08005702:  32f81110    ldrh.w   r1, [r2, r1, lsl #1]
08005706:  22f81010    strh.w   r1, [r2, r0, lsl #1]
0800570a:  401e        subs     r0, r0, #1
0800570c:  0649        ldr      r1, [pc, #0x18]  ; =0x2000003c SRAM
0800570e:  b1f90010    ldrsh.w  r1, [r1]
08005712:  8842        cmp      r0, r1
08005714:  e7dc        bgt      #0x80056e6
08005716:  0a49        ldr      r1, [pc, #0x28]  ; =0x2000003e SRAM
08005718:  094a        ldr      r2, [pc, #0x24]  ; =0x2000003e SRAM
0800571a:  0988        ldrh     r1, [r1]
0800571c:  491c        adds     r1, r1, #1
0800571e:  09b2        sxth     r1, r1
08005720:  1180        strh     r1, [r2]
08005722:  7047        bx       lr
08005724:  200003e8    .word  0x200003e8  SRAM
08005728:  2000003c    .word  0x2000003c  SRAM
0800572c:  20000040    .word  0x20000040  SRAM
08005730:  20000468    .word  0x20000468  SRAM
08005734:  20000044    .word  0x20000044  SRAM
08005738:  200004e8    .word  0x200004e8  SRAM
0800573c:  20000048    .word  0x20000048  SRAM
08005740:  2000003e    .word  0x2000003e  SRAM

; ======== adcInit  called from 8007acc
08005744:  00b5        push     {lr}
08005746:  91b0        sub      sp, #0x44
08005748:  00f028f9    bl       #0x800599c
0800574c:  8c49        ldr      r1, [pc, #0x230]  ; =0x2000003e SRAM
0800574e:  4020        movs     r0, #0x40
08005750:  0880        strh     r0, [r1]
08005752:  8c48        ldr      r0, [pc, #0x230]  ; =0x40020008 DMA1+0x8
08005754:  fef7ccfa    bl       #0x8003cf0
08005758:  8b48        ldr      r0, [pc, #0x22c]  ; =0x4001244c ADC1+0x4c
0800575a:  0190        str      r0, [sp, #4]
0800575c:  8b48        ldr      r0, [pc, #0x22c]  ; =0x200003c8 SRAM
0800575e:  0290        str      r0, [sp, #8]
08005760:  0820        movs     r0, #8
08005762:  0490        str      r0, [sp, #0x10]
08005764:  0020        movs     r0, #0
08005766:  0390        str      r0, [sp, #0xc]
08005768:  0590        str      r0, [sp, #0x14]
0800576a:  8020        movs     r0, #0x80
0800576c:  0690        str      r0, [sp, #0x18]
0800576e:  8000        lsls     r0, r0, #2
08005770:  0790        str      r0, [sp, #0x1c]
08005772:  8000        lsls     r0, r0, #2
08005774:  0890        str      r0, [sp, #0x20]
08005776:  2020        movs     r0, #0x20
08005778:  0990        str      r0, [sp, #0x24]
0800577a:  4ff44050    mov.w    r0, #0x3000
0800577e:  0a90        str      r0, [sp, #0x28]
08005780:  0020        movs     r0, #0
08005782:  0b90        str      r0, [sp, #0x2c]
08005784:  01a9        add      r1, sp, #4
08005786:  7f48        ldr      r0, [pc, #0x1fc]  ; =0x40020008 DMA1+0x8
08005788:  fef761fb    bl       #0x8003e4e
0800578c:  0122        movs     r2, #1
0800578e:  0621        movs     r1, #6
08005790:  7c48        ldr      r0, [pc, #0x1f0]  ; =0x40020008 DMA1+0x8
08005792:  fef753fb    bl       #0x8003e3c
08005796:  0720        movs     r0, #7
08005798:  fef790fa    bl       #0x8003cbc
0800579c:  0121        movs     r1, #1
0800579e:  7948        ldr      r0, [pc, #0x1e4]  ; =0x40020008 DMA1+0x8
080057a0:  fef79afa    bl       #0x8003cd8
080057a4:  0b20        movs     r0, #0xb
080057a6:  8df80000    strb.w   r0, [sp]
080057aa:  0220        movs     r0, #2
080057ac:  8df80100    strb.w   r0, [sp, #1]
080057b0:  0020        movs     r0, #0
080057b2:  8df80200    strb.w   r0, [sp, #2]
080057b6:  0120        movs     r0, #1
080057b8:  8df80300    strb.w   r0, [sp, #3]
080057bc:  6846        mov      r0, sp
080057be:  fef7affd    bl       #0x8004320
080057c2:  4ff48030    mov.w    r0, #0x10000
080057c6:  0c90        str      r0, [sp, #0x30]
080057c8:  0120        movs     r0, #1
080057ca:  8df83400    strb.w   r0, [sp, #0x34]
080057ce:  8df83500    strb.w   r0, [sp, #0x35]
080057d2:  4ff46020    mov.w    r0, #0xe0000
080057d6:  0e90        str      r0, [sp, #0x38]
080057d8:  0020        movs     r0, #0
080057da:  0f90        str      r0, [sp, #0x3c]
080057dc:  0820        movs     r0, #8
080057de:  8df84000    strb.w   r0, [sp, #0x40]
080057e2:  6948        ldr      r0, [pc, #0x1a4]  ; =0x4001244c ADC1+0x4c
080057e4:  0ca9        add      r1, sp, #0x30
080057e6:  4c38        subs     r0, #0x4c
080057e8:  fdf74cfc    bl       #0x8003084
080057ec:  6648        ldr      r0, [pc, #0x198]  ; =0x4001244c ADC1+0x4c
080057ee:  0123        movs     r3, #1
080057f0:  1a46        mov      r2, r3
080057f2:  0521        movs     r1, #5
080057f4:  4c38        subs     r0, #0x4c
080057f6:  fdf7bafc    bl       #0x800316e
080057fa:  6348        ldr      r0, [pc, #0x18c]  ; =0x4001244c ADC1+0x4c
080057fc:  0123        movs     r3, #1
080057fe:  0222        movs     r2, #2
08005800:  0521        movs     r1, #5
08005802:  4c38        subs     r0, #0x4c
08005804:  fdf7b3fc    bl       #0x800316e
08005808:  5f48        ldr      r0, [pc, #0x17c]  ; =0x4001244c ADC1+0x4c
0800580a:  0123        movs     r3, #1
0800580c:  0322        movs     r2, #3
0800580e:  0221        movs     r1, #2
08005810:  4c38        subs     r0, #0x4c
08005812:  fdf7acfc    bl       #0x800316e
08005816:  5c48        ldr      r0, [pc, #0x170]  ; =0x4001244c ADC1+0x4c
08005818:  0123        movs     r3, #1
0800581a:  0422        movs     r2, #4
0800581c:  0221        movs     r1, #2
0800581e:  4c38        subs     r0, #0x4c
08005820:  fdf7a5fc    bl       #0x800316e
08005824:  5848        ldr      r0, [pc, #0x160]  ; =0x4001244c ADC1+0x4c
08005826:  0123        movs     r3, #1
08005828:  0522        movs     r2, #5
0800582a:  0421        movs     r1, #4
0800582c:  4c38        subs     r0, #0x4c
0800582e:  fdf79efc    bl       #0x800316e
08005832:  5548        ldr      r0, [pc, #0x154]  ; =0x4001244c ADC1+0x4c
08005834:  0123        movs     r3, #1
08005836:  0622        movs     r2, #6
08005838:  0421        movs     r1, #4
0800583a:  4c38        subs     r0, #0x4c
0800583c:  fdf797fc    bl       #0x800316e
08005840:  5148        ldr      r0, [pc, #0x144]  ; =0x4001244c ADC1+0x4c
08005842:  0123        movs     r3, #1
08005844:  0722        movs     r2, #7
08005846:  0221        movs     r1, #2
08005848:  4c38        subs     r0, #0x4c
0800584a:  fdf790fc    bl       #0x800316e
0800584e:  4e48        ldr      r0, [pc, #0x138]  ; =0x4001244c ADC1+0x4c
08005850:  0123        movs     r3, #1
08005852:  0822        movs     r2, #8
08005854:  0221        movs     r1, #2
08005856:  4c38        subs     r0, #0x4c
08005858:  fdf789fc    bl       #0x800316e
0800585c:  4a48        ldr      r0, [pc, #0x128]  ; =0x4001244c ADC1+0x4c
0800585e:  0121        movs     r1, #1
08005860:  4c38        subs     r0, #0x4c
08005862:  fdf7d2fb    bl       #0x800300a
08005866:  4ff48030    mov.w    r0, #0x10000
0800586a:  0c90        str      r0, [sp, #0x30]
0800586c:  0120        movs     r0, #1
0800586e:  8df83400    strb.w   r0, [sp, #0x34]
08005872:  8df83500    strb.w   r0, [sp, #0x35]
08005876:  4ff46020    mov.w    r0, #0xe0000
0800587a:  0e90        str      r0, [sp, #0x38]
0800587c:  0020        movs     r0, #0
0800587e:  0f90        str      r0, [sp, #0x3c]
08005880:  0820        movs     r0, #8
08005882:  8df84000    strb.w   r0, [sp, #0x40]
08005886:  0ca9        add      r1, sp, #0x30
08005888:  4148        ldr      r0, [pc, #0x104]  ; =0x40012800 ADC2
0800588a:  fdf7fbfb    bl       #0x8003084
0800588e:  0123        movs     r3, #1
08005890:  1a46        mov      r2, r3
08005892:  1946        mov      r1, r3
08005894:  3e48        ldr      r0, [pc, #0xf8]  ; =0x40012800 ADC2
08005896:  fdf76afc    bl       #0x800316e
0800589a:  0123        movs     r3, #1
0800589c:  0222        movs     r2, #2
0800589e:  1946        mov      r1, r3
080058a0:  3b48        ldr      r0, [pc, #0xec]  ; =0x40012800 ADC2
080058a2:  fdf764fc    bl       #0x800316e
080058a6:  0322        movs     r2, #3
080058a8:  0123        movs     r3, #1
080058aa:  1146        mov      r1, r2
080058ac:  3848        ldr      r0, [pc, #0xe0]  ; =0x40012800 ADC2
080058ae:  fdf75efc    bl       #0x800316e
080058b2:  0123        movs     r3, #1
080058b4:  0422        movs     r2, #4
080058b6:  0321        movs     r1, #3
080058b8:  3548        ldr      r0, [pc, #0xd4]  ; =0x40012800 ADC2
080058ba:  fdf758fc    bl       #0x800316e
080058be:  0123        movs     r3, #1
080058c0:  0522        movs     r2, #5
080058c2:  1946        mov      r1, r3
080058c4:  3248        ldr      r0, [pc, #0xc8]  ; =0x40012800 ADC2
080058c6:  fdf752fc    bl       #0x800316e
080058ca:  0123        movs     r3, #1
080058cc:  0622        movs     r2, #6
080058ce:  1946        mov      r1, r3
080058d0:  2f48        ldr      r0, [pc, #0xbc]  ; =0x40012800 ADC2
080058d2:  fdf74cfc    bl       #0x800316e
080058d6:  0123        movs     r3, #1
080058d8:  0722        movs     r2, #7
080058da:  0321        movs     r1, #3
080058dc:  2c48        ldr      r0, [pc, #0xb0]  ; =0x40012800 ADC2
080058de:  fdf746fc    bl       #0x800316e
080058e2:  0123        movs     r3, #1
080058e4:  0822        movs     r2, #8
080058e6:  0321        movs     r1, #3
080058e8:  2948        ldr      r0, [pc, #0xa4]  ; =0x40012800 ADC2
080058ea:  fdf740fc    bl       #0x800316e
080058ee:  0121        movs     r1, #1
080058f0:  2748        ldr      r0, [pc, #0x9c]  ; =0x40012800 ADC2
080058f2:  fdf795fb    bl       #0x8003020
080058f6:  2448        ldr      r0, [pc, #0x90]  ; =0x4001244c ADC1+0x4c
080058f8:  0121        movs     r1, #1
080058fa:  4c38        subs     r0, #0x4c
080058fc:  fdf77afb    bl       #0x8002ff4
08005900:  2148        ldr      r0, [pc, #0x84]  ; =0x4001244c ADC1+0x4c
08005902:  4c38        subs     r0, #0x4c
08005904:  fff793fe    bl       #0x800562e
08005908:  0121        movs     r1, #1
0800590a:  2148        ldr      r0, [pc, #0x84]  ; =0x40012800 ADC2
0800590c:  fdf772fb    bl       #0x8002ff4
08005910:  1f48        ldr      r0, [pc, #0x7c]  ; =0x40012800 ADC2
08005912:  fff78cfe    bl       #0x800562e
08005916:  1f48        ldr      r0, [pc, #0x7c]  ; =0x20000034 SRAM
08005918:  1f49        ldr      r1, [pc, #0x7c]  ; =0x2000006c SRAM
0800591a:  0068        ldr      r0, [r0]
0800591c:  0860        str      r0, [r1]
0800591e:  1a48        ldr      r0, [pc, #0x68]  ; =0x4001244c ADC1+0x4c
08005920:  0121        movs     r1, #1
08005922:  4c38        subs     r0, #0x4c
08005924:  fdf717fc    bl       #0x8003156
08005928:  0121        movs     r1, #1
0800592a:  1948        ldr      r0, [pc, #0x64]  ; =0x40012800 ADC2
0800592c:  fdf713fc    bl       #0x8003156
08005930:  1548        ldr      r0, [pc, #0x54]  ; =0x4001244c ADC1+0x4c
08005932:  0123        movs     r3, #1
08005934:  1a46        mov      r2, r3
08005936:  0521        movs     r1, #5
08005938:  4c38        subs     r0, #0x4c
0800593a:  fdf7cbfb    bl       #0x80030d4
0800593e:  0123        movs     r3, #1
08005940:  1a46        mov      r2, r3
08005942:  0421        movs     r1, #4
08005944:  1248        ldr      r0, [pc, #0x48]  ; =0x40012800 ADC2
08005946:  fdf7c5fb    bl       #0x80030d4
0800594a:  0f48        ldr      r0, [pc, #0x3c]  ; =0x4001244c ADC1+0x4c
0800594c:  0121        movs     r1, #1
0800594e:  4c38        subs     r0, #0x4c
08005950:  fdf771fb    bl       #0x8003036
08005954:  0121        movs     r1, #1
08005956:  0e48        ldr      r0, [pc, #0x38]  ; =0x40012800 ADC2
08005958:  fdf76dfb    bl       #0x8003036
0800595c:  0a48        ldr      r0, [pc, #0x28]  ; =0x4001244c ADC1+0x4c
0800595e:  4ff4e041    mov.w    r1, #0x7000
08005962:  4c38        subs     r0, #0x4c
08005964:  fdf772fb    bl       #0x800304c
08005968:  4ff4e041    mov.w    r1, #0x7000
0800596c:  0848        ldr      r0, [pc, #0x20]  ; =0x40012800 ADC2
0800596e:  fdf76dfb    bl       #0x800304c
08005972:  0548        ldr      r0, [pc, #0x14]  ; =0x4001244c ADC1+0x4c
08005974:  0121        movs     r1, #1
08005976:  4c38        subs     r0, #0x4c
08005978:  fdf75afc    bl       #0x8003230
0800597c:  11b0        add      sp, #0x44
0800597e:  00bd        pop      {pc}
08005980:  2000003e    .word  0x2000003e  SRAM
08005984:  40020008    .word  0x40020008  DMA1+0x8
08005988:  4001244c    .word  0x4001244c  ADC1+0x4c
0800598c:  200003c8    .word  0x200003c8  SRAM
08005990:  40012800    .word  0x40012800  ADC2
08005994:  20000034    .word  0x20000034  SRAM
08005998:  2000006c    .word  0x2000006c  SRAM

; ======== sub_0800599c  called from 8006e2e,8005748
0800599c:  2de9f05f    push.w   {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
080059a0:  dff8f490    ldr.w    sb, [pc, #0xf4]  ; =0x200005d8 SRAM
080059a4:  d9f83070    ldr.w    r7, [sb, #0x30]
080059a8:  d9f84050    ldr.w    r5, [sb, #0x40]
080059ac:  d9f83c80    ldr.w    r8, [sb, #0x3c]
080059b0:  d9f83460    ldr.w    r6, [sb, #0x34]
080059b4:  d9f83840    ldr.w    r4, [sb, #0x38]
080059b8:  4ff07e50    mov.w    r0, #0x3f800000
080059bc:  8742        cmp      r7, r0
080059be:  01dd        ble      #0x80059c4
080059c0:  0746        mov      r7, r0
080059c2:  03e0        b        #0x80059cc
080059c4:  3548        ldr      r0, [pc, #0xd4]  ; =0x3d4ccccd 
080059c6:  8742        cmp      r7, r0
080059c8:  00da        bge      #0x80059cc
080059ca:  0746        mov      r7, r0
080059cc:  3448        ldr      r0, [pc, #0xd0]  ; =0x41f00000 float 30
080059ce:  8542        cmp      r5, r0
080059d0:  01dd        ble      #0x80059d6
080059d2:  0546        mov      r5, r0
080059d4:  03e0        b        #0x80059de
080059d6:  3348        ldr      r0, [pc, #0xcc]  ; =0x3dcccccd 
080059d8:  8542        cmp      r5, r0
080059da:  00da        bge      #0x80059de
080059dc:  0546        mov      r5, r0
080059de:  dff8c8b0    ldr.w    fp, [pc, #0xc8]  ; =0x42c80000 float 100
080059e2:  d845        cmp      r8, fp
080059e4:  01dd        ble      #0x80059ea
080059e6:  d846        mov      r8, fp
080059e8:  04e0        b        #0x80059f4
080059ea:  18f1ff4f    cmn.w    r8, #0x7f800000
080059ee:  01d3        blo      #0x80059f4
080059f0:  4ff00008    mov.w    r8, #0
080059f4:  2d48        ldr      r0, [pc, #0xb4]  ; =0x43fa0000 float 500
080059f6:  8642        cmp      r6, r0
080059f8:  01dd        ble      #0x80059fe
080059fa:  0646        mov      r6, r0
080059fc:  03e0        b        #0x8005a06
080059fe:  2c48        ldr      r0, [pc, #0xb0]  ; =0x41a00000 float 20
08005a00:  8642        cmp      r6, r0
08005a02:  00da        bge      #0x8005a06
08005a04:  0646        mov      r6, r0
08005a06:  2b48        ldr      r0, [pc, #0xac]  ; =0x469c4000 float 20000
08005a08:  dff8aca0    ldr.w    sl, [pc, #0xac]  ; =0x447a0000 float 1000
08005a0c:  8442        cmp      r4, r0
08005a0e:  01dd        ble      #0x8005a14
08005a10:  0446        mov      r4, r0
08005a12:  02e0        b        #0x8005a1a
08005a14:  5445        cmp      r4, sl
08005a16:  00da        bge      #0x8005a1a
08005a18:  5446        mov      r4, sl
08005a1a:  2849        ldr      r1, [pc, #0xa0]  ; =0x428a0000 float 69
08005a1c:  3846        mov      r0, r7
08005a1e:  03f0f3ff    bl       #0x8009a08
08005a22:  5146        mov      r1, sl
08005a24:  03f05efe    bl       #0x80096e4
08005a28:  0146        mov      r1, r0
08005a2a:  2548        ldr      r0, [pc, #0x94]  ; =0x32533260 
08005a2c:  03f05afe    bl       #0x80096e4
08005a30:  dff890a0    ldr.w    sl, [pc, #0x90]  ; =0x20000028 SRAM
08005a34:  caf80000    str.w    r0, [sl]
08005a38:  2349        ldr      r1, [pc, #0x8c]  ; =0x3fd55555 float 1.66667
08005a3a:  2846        mov      r0, r5
08005a3c:  03f0e4ff    bl       #0x8009a08
08005a40:  0146        mov      r1, r0
08005a42:  5846        mov      r0, fp
08005a44:  03f04efe    bl       #0x80096e4
08005a48:  03f042ff    bl       #0x80098d0
08005a4c:  aaf80400    strh.w   r0, [sl, #4]
08005a50:  0121        movs     r1, #1
08005a52:  4046        mov      r0, r8
08005a54:  04f074fa    bl       #0x8009f40
08005a58:  03f03aff    bl       #0x80098d0
08005a5c:  caf80800    str.w    r0, [sl, #8]
08005a60:  0121        movs     r1, #1
08005a62:  3046        mov      r0, r6
08005a64:  04f06cfa    bl       #0x8009f40
08005a68:  03f032ff    bl       #0x80098d0
08005a6c:  caf81000    str.w    r0, [sl, #0x10]
08005a70:  0121        movs     r1, #1
08005a72:  2046        mov      r0, r4
08005a74:  04f064fa    bl       #0x8009f40
08005a78:  03f02aff    bl       #0x80098d0
08005a7c:  caf80c00    str.w    r0, [sl, #0xc]
08005a80:  c9f83070    str.w    r7, [sb, #0x30]
08005a84:  c9f84050    str.w    r5, [sb, #0x40]
08005a88:  c9f83c80    str.w    r8, [sb, #0x3c]
08005a8c:  c9f83460    str.w    r6, [sb, #0x34]
08005a90:  c9f83840    str.w    r4, [sb, #0x38]
08005a94:  bde8f09f    pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
08005a98:  200005d8    .word  0x200005d8  SRAM
08005a9c:  3d4ccccd    .word  0x3d4ccccd  
08005aa0:  41f00000    .word  0x41f00000  float 30
08005aa4:  3dcccccd    .word  0x3dcccccd  
08005aa8:  42c80000    .word  0x42c80000  float 100
08005aac:  43fa0000    .word  0x43fa0000  float 500
08005ab0:  41a00000    .word  0x41a00000  float 20
08005ab4:  469c4000    .word  0x469c4000  float 20000
08005ab8:  447a0000    .word  0x447a0000  float 1000
08005abc:  428a0000    .word  0x428a0000  float 69
08005ac0:  32533260    .word  0x32533260  
08005ac4:  20000028    .word  0x20000028  SRAM
08005ac8:  3fd55555    .word  0x3fd55555  float 1.66667

; ======== sub_08005acc  called from 8007714
08005acc:  024a        ldr      r2, [pc, #8]  ; =0x20000068 SRAM
08005ace:  c103        lsls     r1, r0, #0xf
08005ad0:  1160        str      r1, [r2]
08005ad2:  0249        ldr      r1, [pc, #8]  ; =0x20000064 SRAM
08005ad4:  0860        str      r0, [r1]
08005ad6:  7047        bx       lr
08005ad8:  20000068    .word  0x20000068  SRAM
08005adc:  20000064    .word  0x20000064  SRAM

; ======== sub_08005ae0  called from 800568e
08005ae0:  2749        ldr      r1, [pc, #0x9c]  ; =0x2000003c SRAM
08005ae2:  b1f90000    ldrsh.w  r0, [r1]
08005ae6:  12e0        b        #0x8005b0e
08005ae8:  264a        ldr      r2, [pc, #0x98]  ; =0x200003e8 SRAM
08005aea:  411c        adds     r1, r0, #1
08005aec:  32f81110    ldrh.w   r1, [r2, r1, lsl #1]
08005af0:  22f81010    strh.w   r1, [r2, r0, lsl #1]
08005af4:  244a        ldr      r2, [pc, #0x90]  ; =0x20000468 SRAM
08005af6:  411c        adds     r1, r0, #1
08005af8:  32f81110    ldrh.w   r1, [r2, r1, lsl #1]
08005afc:  22f81010    strh.w   r1, [r2, r0, lsl #1]
08005b00:  224a        ldr      r2, [pc, #0x88]  ; =0x200004e8 SRAM
08005b02:  411c        adds     r1, r0, #1
08005b04:  32f81110    ldrh.w   r1, [r2, r1, lsl #1]
08005b08:  22f81010    strh.w   r1, [r2, r0, lsl #1]
08005b0c:  401c        adds     r0, r0, #1
08005b0e:  2049        ldr      r1, [pc, #0x80]  ; =0x2000003e SRAM
08005b10:  b1f90010    ldrsh.w  r1, [r1]
08005b14:  491e        subs     r1, r1, #1
08005b16:  8142        cmp      r1, r0
08005b18:  e6dc        bgt      #0x8005ae8
08005b1a:  1d49        ldr      r1, [pc, #0x74]  ; =0x2000003e SRAM
08005b1c:  1c4a        ldr      r2, [pc, #0x70]  ; =0x2000003e SRAM
08005b1e:  0988        ldrh     r1, [r1]
08005b20:  491e        subs     r1, r1, #1
08005b22:  09b2        sxth     r1, r1
08005b24:  1180        strh     r1, [r2]
08005b26:  1649        ldr      r1, [pc, #0x58]  ; =0x2000003c SRAM
08005b28:  b2f90020    ldrsh.w  r2, [r2]
08005b2c:  b1f90010    ldrsh.w  r1, [r1]
08005b30:  9142        cmp      r1, r2
08005b32:  02d1        bne      #0x8005b3a
08005b34:  124a        ldr      r2, [pc, #0x48]  ; =0x2000003c SRAM
08005b36:  0021        movs     r1, #0
08005b38:  1180        strh     r1, [r2]
08005b3a:  114a        ldr      r2, [pc, #0x44]  ; =0x2000003c SRAM
08005b3c:  1149        ldr      r1, [pc, #0x44]  ; =0x200003e8 SRAM
08005b3e:  b2f90020    ldrsh.w  r2, [r2]
08005b42:  31f81210    ldrh.w   r1, [r1, r2, lsl #1]
08005b46:  134a        ldr      r2, [pc, #0x4c]  ; =0x20000040 SRAM
08005b48:  1268        ldr      r2, [r2]
08005b4a:  511a        subs     r1, r2, r1
08005b4c:  114a        ldr      r2, [pc, #0x44]  ; =0x20000040 SRAM
08005b4e:  1160        str      r1, [r2]
08005b50:  0b4a        ldr      r2, [pc, #0x2c]  ; =0x2000003c SRAM
08005b52:  0d49        ldr      r1, [pc, #0x34]  ; =0x20000468 SRAM
08005b54:  b2f90020    ldrsh.w  r2, [r2]
08005b58:  31f81210    ldrh.w   r1, [r1, r2, lsl #1]
08005b5c:  0e4a        ldr      r2, [pc, #0x38]  ; =0x20000044 SRAM
08005b5e:  1268        ldr      r2, [r2]
08005b60:  511a        subs     r1, r2, r1
08005b62:  0d4a        ldr      r2, [pc, #0x34]  ; =0x20000044 SRAM
08005b64:  1160        str      r1, [r2]
08005b66:  064a        ldr      r2, [pc, #0x18]  ; =0x2000003c SRAM
08005b68:  0849        ldr      r1, [pc, #0x20]  ; =0x200004e8 SRAM
08005b6a:  b2f90020    ldrsh.w  r2, [r2]
08005b6e:  31f81210    ldrh.w   r1, [r1, r2, lsl #1]
08005b72:  0a4a        ldr      r2, [pc, #0x28]  ; =0x20000048 SRAM
08005b74:  1268        ldr      r2, [r2]
08005b76:  511a        subs     r1, r2, r1
08005b78:  084a        ldr      r2, [pc, #0x20]  ; =0x20000048 SRAM
08005b7a:  1160        str      r1, [r2]
08005b7c:  7047        bx       lr
08005b7e:  0000        .short 0x0000
08005b80:  2000003c    .word  0x2000003c  SRAM
08005b84:  200003e8    .word  0x200003e8  SRAM
08005b88:  20000468    .word  0x20000468  SRAM
08005b8c:  200004e8    .word  0x200004e8  SRAM
08005b90:  2000003e    .word  0x2000003e  SRAM
08005b94:  20000040    .word  0x20000040  SRAM
08005b98:  20000044    .word  0x20000044  SRAM
08005b9c:  20000048    .word  0x20000048  SRAM

; ======== ivi_can_poll_dispatch  called from 8004774
08005ba0:  70b5        push     {r4, r5, r6, lr}
08005ba2:  6c48        ldr      r0, [pc, #0x1b0]  ; =0x200002e4 SRAM
08005ba4:  fdf74efe    bl       #0x8003844  ; ivi_can_rx_poll
08005ba8:  0646        mov      r6, r0
08005baa:  002e        cmp      r6, #0
08005bac:  10d0        beq      #0x8005bd0
08005bae:  0026        movs     r6, #0
08005bb0:  6848        ldr      r0, [pc, #0x1a0]  ; =0x200002e4 SRAM
08005bb2:  0078        ldrb     r0, [r0]
08005bb4:  a028        cmp      r0, #0xa0
08005bb6:  0cd1        bne      #0x8005bd2
08005bb8:  6649        ldr      r1, [pc, #0x198]  ; =0x200002e4 SRAM
08005bba:  0870        strb     r0, [r1]
08005bbc:  0220        movs     r0, #2
08005bbe:  4870        strb     r0, [r1, #1]
08005bc0:  0120        movs     r0, #1
08005bc2:  8870        strb     r0, [r1, #2]
08005bc4:  c870        strb     r0, [r1, #3]
08005bc6:  0871        strb     r0, [r1, #4]
08005bc8:  0521        movs     r1, #5
08005bca:  6248        ldr      r0, [pc, #0x188]  ; =0x200002e4 SRAM
08005bcc:  fdf758fe    bl       #0x8003880  ; ivi_can_tx_id_0x12
08005bd0:  bfe0        b        #0x8005d52
08005bd2:  6048        ldr      r0, [pc, #0x180]  ; =0x200002e4 SRAM
08005bd4:  0078        ldrb     r0, [r0]
08005bd6:  b128        cmp      r0, #0xb1
08005bd8:  0cd1        bne      #0x8005bf4
08005bda:  5e48        ldr      r0, [pc, #0x178]  ; =0x200002e4 SRAM
08005bdc:  4078        ldrb     r0, [r0, #1]
08005bde:  5e49        ldr      r1, [pc, #0x178]  ; =0x200002f8 SRAM
08005be0:  0968        ldr      r1, [r1]
08005be2:  4843        muls     r0, r1, r0
08005be4:  6421        movs     r1, #0x64
08005be6:  90fbf1f0    sdiv     r0, r0, r1
08005bea:  85b2        uxth     r5, r0
08005bec:  2846        mov      r0, r5
08005bee:  01f0fbfc    bl       #0x80075e8  ; fetSetDutyCycle
08005bf2:  aee0        b        #0x8005d52
08005bf4:  5748        ldr      r0, [pc, #0x15c]  ; =0x200002e4 SRAM
08005bf6:  0078        ldrb     r0, [r0]
08005bf8:  b828        cmp      r0, #0xb8
08005bfa:  0dd1        bne      #0x8005c18
08005bfc:  5548        ldr      r0, [pc, #0x154]  ; =0x200002e4 SRAM
08005bfe:  4078        ldrb     r0, [r0, #1]
08005c00:  0128        cmp      r0, #1
08005c02:  09d1        bne      #0x8005c18
08005c04:  1420        movs     r0, #0x14
08005c06:  01f0effc    bl       #0x80075e8  ; fetSetDutyCycle
08005c0a:  0420        movs     r0, #4
08005c0c:  5349        ldr      r1, [pc, #0x14c]  ; =0x2000034c SRAM
08005c0e:  0870        strb     r0, [r1]
08005c10:  0020        movs     r0, #0
08005c12:  01f04dfd    bl       #0x80076b0  ; fetStartCommutation
08005c16:  9ce0        b        #0x8005d52
08005c18:  4e48        ldr      r0, [pc, #0x138]  ; =0x200002e4 SRAM
08005c1a:  0078        ldrb     r0, [r0]
08005c1c:  b828        cmp      r0, #0xb8
08005c1e:  09d1        bne      #0x8005c34
08005c20:  4c48        ldr      r0, [pc, #0x130]  ; =0x200002e4 SRAM
08005c22:  4078        ldrb     r0, [r0, #1]
08005c24:  0228        cmp      r0, #2
08005c26:  05d1        bne      #0x8005c34
08005c28:  02f0eeff    bl       #0x8008c08  ; runStop
08005c2c:  0120        movs     r0, #1
08005c2e:  4b49        ldr      r1, [pc, #0x12c]  ; =0x2000034c SRAM
08005c30:  0870        strb     r0, [r1]
08005c32:  8ee0        b        #0x8005d52
08005c34:  4748        ldr      r0, [pc, #0x11c]  ; =0x200002e4 SRAM
08005c36:  0078        ldrb     r0, [r0]
08005c38:  a728        cmp      r0, #0xa7
08005c3a:  0dd1        bne      #0x8005c58
08005c3c:  4549        ldr      r1, [pc, #0x114]  ; =0x200002e4 SRAM
08005c3e:  0870        strb     r0, [r1]
08005c40:  4748        ldr      r0, [pc, #0x11c]  ; =0x20000350 SRAM
08005c42:  0088        ldrh     r0, [r0]
08005c44:  000a        lsrs     r0, r0, #8
08005c46:  4870        strb     r0, [r1, #1]
08005c48:  4548        ldr      r0, [pc, #0x114]  ; =0x20000350 SRAM
08005c4a:  0078        ldrb     r0, [r0]
08005c4c:  8870        strb     r0, [r1, #2]
08005c4e:  0321        movs     r1, #3
08005c50:  4048        ldr      r0, [pc, #0x100]  ; =0x200002e4 SRAM
08005c52:  fdf715fe    bl       #0x8003880  ; ivi_can_tx_id_0x12
08005c56:  7ce0        b        #0x8005d52
08005c58:  3e48        ldr      r0, [pc, #0xf8]  ; =0x200002e4 SRAM
08005c5a:  0078        ldrb     r0, [r0]
08005c5c:  b728        cmp      r0, #0xb7
08005c5e:  78d1        bne      #0x8005d52
08005c60:  02f0d2ff    bl       #0x8008c08  ; runStop
08005c64:  0120        movs     r0, #1
08005c66:  3d49        ldr      r1, [pc, #0xf4]  ; =0x2000034c SRAM
08005c68:  0870        strb     r0, [r1]
08005c6a:  c005        lsls     r0, r0, #0x17
08005c6c:  3d49        ldr      r1, [pc, #0xf4]  ; =0x40010810 GPIOA+0x10
08005c6e:  0860        str      r0, [r1]
08005c70:  c011        asrs     r0, r0, #7
08005c72:  3d49        ldr      r1, [pc, #0xf4]  ; =0x40010c10 GPIOB+0x10
08005c74:  0860        str      r0, [r1]
08005c76:  4000        lsls     r0, r0, #1
08005c78:  0860        str      r0, [r1]
08005c7a:  4001        lsls     r0, r0, #5
08005c7c:  0860        str      r0, [r1]
08005c7e:  4000        lsls     r0, r0, #1
08005c80:  0860        str      r0, [r1]
08005c82:  4000        lsls     r0, r0, #1
08005c84:  0860        str      r0, [r1]
08005c86:  0020        movs     r0, #0
08005c88:  01f0c0fc    bl       #0x800760c  ; fetSetStep
08005c8c:  3148        ldr      r0, [pc, #0xc4]  ; =0x200002e4 SRAM
08005c8e:  4078        ldrb     r0, [r0, #1]
08005c90:  0128        cmp      r0, #1
08005c92:  2dd1        bne      #0x8005cf0
08005c94:  0020        movs     r0, #0
08005c96:  3549        ldr      r1, [pc, #0xd4]  ; =0x2000034e SRAM
08005c98:  0870        strb     r0, [r1]
08005c9a:  0024        movs     r4, #0
08005c9c:  25e0        b        #0x8005cea
08005c9e:  3448        ldr      r0, [pc, #0xd0]  ; =0x800a0c0 flash
08005ca0:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005ca4:  3349        ldr      r1, [pc, #0xcc]  ; =0x2000023c SRAM
08005ca6:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005caa:  3348        ldr      r0, [pc, #0xcc]  ; =0x800a0dc flash
08005cac:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005cb0:  3249        ldr      r1, [pc, #0xc8]  ; =0x20000258 SRAM
08005cb2:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005cb6:  3248        ldr      r0, [pc, #0xc8]  ; =0x800a0f8 flash
08005cb8:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005cbc:  3149        ldr      r1, [pc, #0xc4]  ; =0x20000274 SRAM
08005cbe:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005cc2:  3148        ldr      r0, [pc, #0xc4]  ; =0x800a114 flash
08005cc4:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005cc8:  3049        ldr      r1, [pc, #0xc0]  ; =0x20000290 SRAM
08005cca:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005cce:  3048        ldr      r0, [pc, #0xc0]  ; =0x800a130 flash
08005cd0:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005cd4:  2f49        ldr      r1, [pc, #0xbc]  ; =0x200002ac SRAM
08005cd6:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005cda:  2f48        ldr      r0, [pc, #0xbc]  ; =0x800a14c flash
08005cdc:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005ce0:  2e49        ldr      r1, [pc, #0xb8]  ; =0x200002c8 SRAM
08005ce2:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005ce6:  601c        adds     r0, r4, #1
08005ce8:  c4b2        uxtb     r4, r0
08005cea:  072c        cmp      r4, #7
08005cec:  d7db        blt      #0x8005c9e
08005cee:  30e0        b        #0x8005d52
08005cf0:  1848        ldr      r0, [pc, #0x60]  ; =0x200002e4 SRAM
08005cf2:  4078        ldrb     r0, [r0, #1]
08005cf4:  0228        cmp      r0, #2
08005cf6:  2cd1        bne      #0x8005d52
08005cf8:  0120        movs     r0, #1
08005cfa:  1c49        ldr      r1, [pc, #0x70]  ; =0x2000034e SRAM
08005cfc:  0870        strb     r0, [r1]
08005cfe:  0024        movs     r4, #0
08005d00:  25e0        b        #0x8005d4e
08005d02:  2748        ldr      r0, [pc, #0x9c]  ; =0x800a168 flash
08005d04:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005d08:  1a49        ldr      r1, [pc, #0x68]  ; =0x2000023c SRAM
08005d0a:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005d0e:  2548        ldr      r0, [pc, #0x94]  ; =0x800a184 flash
08005d10:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005d14:  1949        ldr      r1, [pc, #0x64]  ; =0x20000258 SRAM
08005d16:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005d1a:  2348        ldr      r0, [pc, #0x8c]  ; =0x800a1a0 flash
08005d1c:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005d20:  1849        ldr      r1, [pc, #0x60]  ; =0x20000274 SRAM
08005d22:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005d26:  2148        ldr      r0, [pc, #0x84]  ; =0x800a1bc flash
08005d28:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005d2c:  1749        ldr      r1, [pc, #0x5c]  ; =0x20000290 SRAM
08005d2e:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005d32:  1f48        ldr      r0, [pc, #0x7c]  ; =0x800a1d8 flash
08005d34:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005d38:  1649        ldr      r1, [pc, #0x58]  ; =0x200002ac SRAM
08005d3a:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005d3e:  1d48        ldr      r0, [pc, #0x74]  ; =0x800a1f4 flash
08005d40:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08005d44:  1549        ldr      r1, [pc, #0x54]  ; =0x200002c8 SRAM
08005d46:  41f82400    str.w    r0, [r1, r4, lsl #2]
08005d4a:  601c        adds     r0, r4, #1
08005d4c:  c4b2        uxtb     r4, r0
08005d4e:  072c        cmp      r4, #7
08005d50:  d7db        blt      #0x8005d02
08005d52:  70bd        pop      {r4, r5, r6, pc}
08005d54:  200002e4    .word  0x200002e4  SRAM
08005d58:  200002f8    .word  0x200002f8  SRAM
08005d5c:  2000034c    .word  0x2000034c  SRAM
08005d60:  20000350    .word  0x20000350  SRAM
08005d64:  40010810    .word  0x40010810  GPIOA+0x10
08005d68:  40010c10    .word  0x40010c10  GPIOB+0x10
08005d6c:  2000034e    .word  0x2000034e  SRAM
08005d70:  0800a0c0    .word  0x0800a0c0  flash
08005d74:  2000023c    .word  0x2000023c  SRAM
08005d78:  0800a0dc    .word  0x0800a0dc  flash
08005d7c:  20000258    .word  0x20000258  SRAM
08005d80:  0800a0f8    .word  0x0800a0f8  flash
08005d84:  20000274    .word  0x20000274  SRAM
08005d88:  0800a114    .word  0x0800a114  flash
08005d8c:  20000290    .word  0x20000290  SRAM
08005d90:  0800a130    .word  0x0800a130  flash
08005d94:  200002ac    .word  0x200002ac  SRAM
08005d98:  0800a14c    .word  0x0800a14c  flash
08005d9c:  200002c8    .word  0x200002c8  SRAM
08005da0:  0800a168    .word  0x0800a168  flash
08005da4:  0800a184    .word  0x0800a184  flash
08005da8:  0800a1a0    .word  0x0800a1a0  flash
08005dac:  0800a1bc    .word  0x0800a1bc  flash
08005db0:  0800a1d8    .word  0x0800a1d8  flash
08005db4:  0800a1f4    .word  0x0800a1f4  flash
08005db8:  4604b570    .word  0x4604b570  float 8493.36
08005dbc:  480a460d    .word  0x480a460d  float 141592
08005dc0:  28007800    .word  0x28007800  
08005dc4:  a009dd03    .word  0xa009dd03  
08005dc8:  ffeaf002    .word  0xffeaf002  
08005dcc:  480ce00b    .word  0x480ce00b  float 144256
08005dd0:  28037800    .word  0x28037800  
08005dd4:  2001d002    .word  0x2001d002  
08005dd8:  f8e8f000    .word  0xf8e8f000  
08005ddc:  fc40f002    .word  0xfc40f002  
08005de0:  f002a008    .word  0xf002a008  
08005de4:  bd70ffdd    .word  0xbd70ffdd  
08005de8:  2000034c    .word  0x2000034c  SRAM
08005dec:  20435345    .word  0x20435345  
08005df0:  65726c61    .word  0x65726c61  
08005df4:  20796461    .word  0x20796461  
08005df8:  656d7261    .word  0x656d7261  
08005dfc:  000a0d64    .word  0x000a0d64  
08005e00:  200003af    .word  0x200003af  SRAM
08005e04:  20435345    .word  0x20435345  
08005e08:  656d7261    .word  0x656d7261  
08005e0c:  000a0d64    .word  0x000a0d64  
08005e10:  4605b57c    .word  0x4605b57c  float 8557.37
08005e14:  481b460c    .word  0x481b460c  float 159000
08005e18:  28017800    .word  0x28017800  
08005e1c:  481add04    .word  0x481add04  float 158580
08005e20:  f0026800    .word  0xf0026800  
08005e24:  e02cffbd    .word  0xe02cffbd  
08005e28:  aa01466b    .word  0xaa01466b  
08005e2c:  4620a117    .word  0x4620a117  float 10280.3
08005e30:  fcbef7fa    .word  0xfcbef7fa  
08005e34:  d0032802    .word  0xd0032802  
08005e38:  f0004628    .word  0xf0004628  
08005e3c:  e020fee7    .word  0xe020fee7  
08005e40:  0004f8bd    .word  0x0004f8bd  
08005e44:  db05280a    .word  0xdb05280a  
08005e48:  0004f8bd    .word  0x0004f8bd  
08005e4c:  3188f241    .word  0x3188f241  
08005e50:  dd034288    .word  0xdd034288  
08005e54:  f002a00f    .word  0xf002a00f  
08005e58:  e012ffa3    .word  0xe012ffa3  
08005e5c:  0000f8bd    .word  0x0000f8bd  
08005e60:  db042801    .word  0xdb042801  
08005e64:  0000f8bd    .word  0x0000f8bd  
08005e68:  7f7af5b0    .word  0x7f7af5b0  
08005e6c:  a013dd03    .word  0xa013dd03  
08005e70:  ff96f002    .word  0xff96f002  
08005e74:  f8bde005    .word  0xf8bde005  
08005e78:  f8bd1000    .word  0xf8bd1000  
08005e7c:  f0010004    .word  0xf0010004  
08005e80:  bd7cf863    .word  0xbd7cf863  
08005e84:  2000034c    .word  0x2000034c  SRAM
08005e88:  200000b4    .word  0x200000b4  SRAM
08005e8c:  20756825    .word  0x20756825  
08005e90:  00756825    .word  0x00756825  
08005e94:  71657266    .word  0x71657266  
08005e98:  636e6575    .word  0x636e6575  
08005e9c:  756f2079    .word  0x756f2079  
08005ea0:  666f2074    .word  0x666f2074  
08005ea4:  6e617220    .word  0x6e617220  
08005ea8:  203a6567    .word  0x203a6567  
08005eac:  3d203031    .word  0x3d203031  
08005eb0:  3035203e    .word  0x3035203e  
08005eb4:  0a0d3030    .word  0x0a0d3030  
08005eb8:  00000000    .word  0x00000000  
08005ebc:  61727564    .word  0x61727564  
08005ec0:  6e6f6974    .word  0x6e6f6974  
08005ec4:  74756f20    .word  0x74756f20  
08005ec8:  20666f20    .word  0x20666f20  
08005ecc:  676e6172    .word  0x676e6172  
08005ed0:  31203a65    .word  0x31203a65  
08005ed4:  203e3d20    .word  0x203e3d20  
08005ed8:  30303031    .word  0x30303031  
08005edc:  00000a0d    .word  0x00000a0d  
08005ee0:  4604b570    .word  0x4604b570  float 8493.36
08005ee4:  4809460d    .word  0x4809460d  float 140568
08005ee8:  28017800    .word  0x28017800  
08005eec:  4808dd04    .word  0x4808dd04  float 140148
08005ef0:  f0026800    .word  0xf0026800  
08005ef4:  e008ff55    .word  0xe008ff55  
08005ef8:  f002a006    .word  0xf002a006  
08005efc:  2000ff51    .word  0x2000ff51  
08005f00:  6008490d    .word  0x6008490d  
08005f04:  490d2001    .word  0x490d2001  float 578048
08005f08:  bd707008    .word  0xbd707008  
08005f0c:  2000034c    .word  0x2000034c  SRAM
08005f10:  200000b4    .word  0x200000b4  SRAM
08005f14:  65746e45    .word  0x65746e45  
08005f18:  676e6972    .word  0x676e6972  
08005f1c:  6e696220    .word  0x6e696220  
08005f20:  20797261    .word  0x20797261  
08005f24:  6d6d6f63    .word  0x6d6d6f63  
08005f28:  20646e61    .word  0x20646e61  
08005f2c:  65646f6d    .word  0x65646f6d  
08005f30:  0d2e2e2e    .word  0x0d2e2e2e  
08005f34:  0000000a    .word  0x0000000a  
08005f38:  20000078    .word  0x20000078  SRAM
08005f3c:  200003ad    .word  0x200003ad  SRAM
08005f40:  4604b570    .word  0x4604b570  float 8493.36
08005f44:  4808460d    .word  0x4808460d  float 139544
08005f48:  b1187800    .word  0xb1187800  
08005f4c:  f002a007    .word  0xf002a007  
08005f50:  e008ff27    .word  0xe008ff27  
08005f54:  f002a00c    .word  0xf002a00c  
08005f58:  f64fff23    .word  0xf64fff23  
08005f5c:  f00370ff    .word  0xf00370ff  
08005f60:  f002f8a7    .word  0xf002f8a7  
08005f64:  bd70fb57    .word  0xbd70fb57  
08005f68:  2000034c    .word  0x2000034c  SRAM
08005f6c:  20435345    .word  0x20435345  
08005f70:  656d7261    .word  0x656d7261  
08005f74:  64202c64    .word  0x64202c64  
08005f78:  72617369    .word  0x72617369  
08005f7c:  6966206d    .word  0x6966206d  
08005f80:  0d747372    .word  0x0d747372  
08005f84:  0000000a    .word  0x0000000a  
08005f88:  6f626552    .word  0x6f626552  
08005f8c:  6e69746f    .word  0x6e69746f  
08005f90:  6e692067    .word  0x6e692067  
08005f94:  6f6f6220    .word  0x6f6f6220  
08005f98:  6f6c2074    .word  0x6f6c2074  
08005f9c:  72656461    .word  0x72656461  
08005fa0:  646f6d20    .word  0x646f6d20  
08005fa4:  2e2e2e65    .word  0x2e2e2e65  
08005fa8:  00000a0d    .word  0x00000a0d  
08005fac:  4604b510    .word  0x4604b510  float 8493.27
08005fb0:  78004808    .word  0x78004808  
08005fb4:  d00b42a0    .word  0xd00b42a0  
08005fb8:  70044806    .word  0x70044806  
08005fbc:  f8504806    .word  0xf8504806  
08005fc0:  a1062024    .word  0xa1062024  
08005fc4:  f7fa480b    .word  0xf7fa480b  
08005fc8:  480af9a5    .word  0x480af9a5  float 142311
08005fcc:  fee8f002    .word  0xfee8f002  
08005fd0:  0000bd10    .word  0x0000bd10  
08005fd4:  2000034d    .word  0x2000034d  SRAM
08005fd8:  2000007c    .word  0x2000007c  SRAM
08005fdc:  75706e49    .word  0x75706e49  
08005fe0:  6f6d2074    .word  0x6f6d2074  
08005fe4:  73206564    .word  0x73206564  
08005fe8:  74207465    .word  0x74207465  
08005fec:  7325206f    .word  0x7325206f  
08005ff0:  00000a0d    .word  0x00000a0d  
08005ff4:  20000598    .word  0x20000598  SRAM
08005ff8:  4605b57c    .word  0x4605b57c  float 8557.37
08005ffc:  481f460c    .word  0x481f460c  float 163096
08006000:  28017800    .word  0x28017800  
08006004:  481edd04    .word  0x481edd04  float 162676
08006008:  f0026800    .word  0xf0026800  
0800600c:  e033fec9    .word  0xe033fec9  
08006010:  a11c466a    .word  0xa11c466a  
08006014:  f7fa4620    .word  0xf7fa4620  
08006018:  2801fbcb    .word  0x2801fbcb  
0800601c:  4628d003    .word  0x4628d003  float 10804
08006020:  fdf4f000    .word  0xfdf4f000  
08006024:  a118e028    .word  0xa118e028  
08006028:  f7fa4668    .word  0xf7fa4668  
0800602c:  b928fd3a    .word  0xb928fd3a  
08006030:  fe46f000    .word  0xfe46f000  
08006034:  f002a016    .word  0xf002a016  
08006038:  e01dfeb3    .word  0xe01dfeb3  
0800603c:  4668a11b    .word  0x4668a11b  float 14888.3
08006040:  fd2ff7fa    .word  0xfd2ff7fa  
08006044:  f000b928    .word  0xf000b928  
08006048:  a01afee3    .word  0xa01afee3  
0800604c:  fea8f002    .word  0xfea8f002  
08006050:  a11ee012    .word  0xa11ee012  
08006054:  f7fa4668    .word  0xf7fa4668  
08006058:  b950fd24    .word  0xb950fd24  
0800605c:  ff04f000    .word  0xff04f000  
08006060:  a01cb118    .word  0xa01cb118  
08006064:  fe9cf002    .word  0xfe9cf002  
08006068:  a020e006    .word  0xa020e006  
0800606c:  fe98f002    .word  0xfe98f002  
08006070:  4628e002    .word  0x4628e002  float 10808
08006074:  fdcaf000    .word  0xfdcaf000  
08006078:  0000bd7c    .word  0x0000bd7c  
0800607c:  2000034c    .word  0x2000034c  SRAM
08006080:  200000b4    .word  0x200000b4  SRAM
08006084:  00733825    .word  0x00733825  
08006088:  61666564    .word  0x61666564  
0800608c:  00746c75    .word  0x00746c75  
08006090:  464e4f43    .word  0x464e4f43  float 13203.8
08006094:  203a4749    .word  0x203a4749  
08006098:  61666564    .word  0x61666564  
0800609c:  73746c75    .word  0x73746c75  
080060a0:  616f6c20    .word  0x616f6c20  
080060a4:  0d646564    .word  0x0d646564  
080060a8:  0000000a    .word  0x0000000a  
080060ac:  64616572    .word  0x64616572  
080060b0:  00000000    .word  0x00000000  
080060b4:  464e4f43    .word  0x464e4f43  float 13203.8
080060b8:  203a4749    .word  0x203a4749  
080060bc:  64616572    .word  0x64616572  
080060c0:  616c6620    .word  0x616c6620  
080060c4:  0a0d6873    .word  0x0a0d6873  
080060c8:  00000000    .word  0x00000000  
080060cc:  74697277    .word  0x74697277  
080060d0:  00000065    .word  0x00000065  
080060d4:  464e4f43    .word  0x464e4f43  float 13203.8
080060d8:  203a4749    .word  0x203a4749  
080060dc:  746f7277    .word  0x746f7277  
080060e0:  6c662065    .word  0x6c662065  
080060e4:  0d687361    .word  0x0d687361  
080060e8:  0000000a    .word  0x0000000a  
080060ec:  464e4f43    .word  0x464e4f43  float 13203.8
080060f0:  203a4749    .word  0x203a4749  
080060f4:  74697277    .word  0x74697277  
080060f8:  6c662065    .word  0x6c662065  
080060fc:  20687361    .word  0x20687361  
08006100:  6c696166    .word  0x6c696166  
08006104:  0d216465    .word  0x0d216465  
08006108:  0000000a    .word  0x0000000a  
0800610c:  4604b570    .word  0x4604b570  float 8493.36
08006110:  2005460d    .word  0x2005460d  
08006114:  faeaf002    .word  0xfaeaf002  
08006118:  f7ff2001    .word  0xf7ff2001  
0800611c:  a002ff47    .word  0xa002ff47  
08006120:  fe3ef002    .word  0xfe3ef002  
08006124:  0000bd70    .word  0x0000bd70  
08006128:  20435345    .word  0x20435345  
0800612c:  61736964    .word  0x61736964  
08006130:  64656d72    .word  0x64656d72  
08006134:  00000a0d    .word  0x00000a0d  
08006138:  4ff8e92d    .word  0x4ff8e92d  
0800613c:  460c4605    .word  0x460c4605  float 8977.5
08006140:  7800481d    .word  0x7800481d  
08006144:  da042804    .word  0xda042804  
08006148:  6800481c    .word  0x6800481c  
0800614c:  fe28f002    .word  0xfe28f002  
08006150:  466ae030    .word  0x466ae030  float 15032
08006154:  4620a11a    .word  0x4620a11a  float 10280.3
08006158:  fb2af7fa    .word  0xfb2af7fa  
0800615c:  d0032801    .word  0xd0032801  
08006160:  f0004628    .word  0xf0004628  
08006164:  e025fd53    .word  0xe025fd53  
08006168:  f0029800    .word  0xf0029800  
0800616c:  b918fae5    .word  0xb918fae5  
08006170:  f002a014    .word  0xf002a014  
08006174:  e01dfe15    .word  0xe01dfe15  
08006178:  6800481a    .word  0x6800481a  
0800617c:  fbe4f003    .word  0xfbe4f003  
08006180:  48194682    .word  0x48194682  float 156954
08006184:  f0036800    .word  0xf0036800  
08006188:  4683fbdf    .word  0x4683fbdf  float 16893.9
0800618c:  f0034651    .word  0xf0034651  
08006190:  4681faa9    .word  0x4681faa9  float 16637.3
08006194:  f0034915    .word  0xf0034915  
08006198:  4606fc37    .word  0x4606fc37  float 8639.05
0800619c:  fa02f003    .word  0xfa02f003  
080061a0:  463a4607    .word  0x463a4607  float 11921.5
080061a4:  a112460b    .word  0xa112460b  
080061a8:  f7fa4818    .word  0xf7fa4818  
080061ac:  4817f8b3    .word  0x4817f8b3  float 155619
080061b0:  fdf6f002    .word  0xfdf6f002  
080061b4:  8ff8e8bd    .word  0x8ff8e8bd  
080061b8:  2000034c    .word  0x2000034c  SRAM
080061bc:  200000b8    .word  0x200000b8  SRAM
080061c0:  00006625    .word  0x00006625  
080061c4:  79747564    .word  0x79747564  
080061c8:  74756f20    .word  0x74756f20  
080061cc:  20666f20    .word  0x20666f20  
080061d0:  676e6172    .word  0x676e6172  
080061d4:  30203a65    .word  0x30203a65  
080061d8:  203e3d20    .word  0x203e3d20  
080061dc:  0d303031    .word  0x0d303031  
080061e0:  0000000a    .word  0x0000000a  
080061e4:  200002f8    .word  0x200002f8  SRAM
080061e8:  20000300    .word  0x20000300  SRAM
080061ec:  42c80000    .word  0x42c80000  float 100
080061f0:  20746546    .word  0x20746546  
080061f4:  79747564    .word  0x79747564  
080061f8:  74657320    .word  0x74657320  
080061fc:  206f7420    .word  0x206f7420  
08006200:  66322e25    .word  0x66322e25  
08006204:  0a0d2525    .word  0x0a0d2525  
08006208:  00000000    .word  0x00000000  
0800620c:  20000598    .word  0x20000598  SRAM
08006210:  4605b570    .word  0x4605b570  float 8557.36
08006214:  a00f460e    .word  0xa00f460e  
08006218:  fdc2f002    .word  0xfdc2f002  
0800621c:  e0152400    .word  0xe0152400  
08006220:  0144eb04    .word  0x0144eb04  
08006224:  f8524a11    .word  0xf8524a11  
08006228:  f0020021    .word  0xf0020021  
0800622c:  2020fdb9    .word  0x2020fdb9  
08006230:  fe1cf002    .word  0xfe1cf002  
08006234:  0144eb04    .word  0x0144eb04  
08006238:  eb024a0c    .word  0xeb024a0c  
0800623c:  68480181    .word  0x68480181  
08006240:  fdaef002    .word  0xfdaef002  
08006244:  f002a00a    .word  0xf002a00a  
08006248:  1c64fdab    .word  0x1c64fdab  
0800624c:  d3e72c13    .word  0xd3e72c13  
08006250:  0000bd70    .word  0x0000bd70  
08006254:  69617641    .word  0x69617641  
08006258:  6c62616c    .word  0x6c62616c  
0800625c:  6f632065    .word  0x6f632065  
08006260:  6e616d6d    .word  0x6e616d6d  
08006264:  0d3a7364    .word  0x0d3a7364  
08006268:  00000a0a    .word  0x00000a0a  
0800626c:  08009fc8    .word  0x08009fc8  flash
08006270:  00000a0d    .word  0x00000a0d  
08006274:  4606b5f8    .word  0x4606b5f8  float 8621.49
08006278:  466a460d    .word  0x466a460d  float 14993.5
0800627c:  4628a113    .word  0x4628a113  float 10792.3
08006280:  fa96f7fa    .word  0xfa96f7fa  
08006284:  d0032801    .word  0xd0032801  
08006288:  f0004630    .word  0xf0004630  
0800628c:  e01bfcbf    .word  0xe01bfcbf  
08006290:  e0092400    .word  0xe0092400  
08006294:  f851490e    .word  0xf851490e  
08006298:  22030024    .word  0x22030024  
0800629c:  f7fa4669    .word  0xf7fa4669  
080062a0:  b900fbe7    .word  0xb900fbe7  
080062a4:  1c64e002    .word  0x1c64e002  
080062a8:  d3f32c05    .word  0xd3f32c05  
080062ac:  2c05bf00    .word  0x2c05bf00  
080062b0:  4629d207    .word  0x4629d207  float 10868.5
080062b4:  f7ff4630    .word  0xf7ff4630  
080062b8:  b2e0ff29    .word  0xb2e0ff29  
080062bc:  fe76f7ff    .word  0xfe76f7ff  
080062c0:  4630e002    .word  0x4630e002  float 11320
080062c4:  fca2f000    .word  0xfca2f000  
080062c8:  0000bdf8    .word  0x0000bdf8  
080062cc:  00733725    .word  0x00733725  
080062d0:  2000007c    .word  0x2000007c  SRAM
080062d4:  4606b5f8    .word  0x4606b5f8  float 8621.49
080062d8:  466a460d    .word  0x466a460d  float 14993.5
080062dc:  4628a11a    .word  0x4628a11a  float 10792.3
080062e0:  fa66f7fa    .word  0xfa66f7fa  
080062e4:  d0032801    .word  0xd0032801  
080062e8:  f0004630    .word  0xf0004630  
080062ec:  e02afc8f    .word  0xe02afc8f  
080062f0:  e00f2400    .word  0xe00f2400  
080062f4:  f8514916    .word  0xf8514916  
080062f8:  f7fa0024    .word  0xf7fa0024  
080062fc:  4607fbe7    .word  0x4607fbe7  float 8702.98
08006300:  f8514913    .word  0xf8514913  
08006304:  463a0024    .word  0x463a0024  float 11904
08006308:  f7fa4669    .word  0xf7fa4669  
0800630c:  b900fbb1    .word  0xb900fbb1  
08006310:  1c64e002    .word  0x1c64e002  
08006314:  d3ed2c04    .word  0xd3ed2c04  
08006318:  2c04bf00    .word  0x2c04bf00  
0800631c:  4629d210    .word  0x4629d210  float 10868.5
08006320:  f7ff4630    .word  0xf7ff4630  
08006324:  490bfef3    .word  0x490bfef3  float 573423
08006328:  4809700c    .word  0x4809700c  float 140736
0800632c:  2024f850    .word  0x2024f850  
08006330:  480fa109    .word  0x480fa109  float 147076
08006334:  ffeef7f9    .word  0xffeef7f9  
08006338:  f002480d    .word  0xf002480d  
0800633c:  e002fd31    .word  0xe002fd31  
08006340:  f0004630    .word  0xf0004630  
08006344:  bdf8fc63    .word  0xbdf8fc63  
08006348:  73303125    .word  0x73303125  
0800634c:  00000000    .word  0x00000000  
08006350:  200000a4    .word  0x200000a4  SRAM
08006354:  200003af    .word  0x200003af  SRAM
08006358:  206e7552    .word  0x206e7552  
0800635c:  65646f6d    .word  0x65646f6d  
08006360:  74657320    .word  0x74657320  
08006364:  206f7420    .word  0x206f7420  
08006368:  0a0d7325    .word  0x0a0d7325  
0800636c:  00000000    .word  0x00000000  
08006370:  20000598    .word  0x20000598  SRAM
08006374:  4605b5f8    .word  0x4605b5f8  float 8557.49
08006378:  4816460c    .word  0x4816460c  float 153880
0800637c:  28047800    .word  0x28047800  
08006380:  4815da04    .word  0x4815da04  float 153448
08006384:  f0026800    .word  0xf0026800  
08006388:  e022fd0b    .word  0xe022fd0b  
0800638c:  78004813    .word  0x78004813  
08006390:  d0032803    .word  0xd0032803  
08006394:  f002a012    .word  0xf002a012  
08006398:  e01afd03    .word  0xe01afd03  
0800639c:  a119466a    .word  0xa119466a  
080063a0:  f7fa4620    .word  0xf7fa4620  
080063a4:  2801fa05    .word  0x2801fa05  
080063a8:  4628d003    .word  0x4628d003  float 10804
080063ac:  fc2ef000    .word  0xfc2ef000  
080063b0:  9800e00f    .word  0x9800e00f  
080063b4:  ffc0f000    .word  0xffc0f000  
080063b8:  f0039800    .word  0xf0039800  
080063bc:  4606f8f3    .word  0x4606f8f3  float 8638.24
080063c0:  460b4632    .word  0x460b4632  float 8913.55
080063c4:  4816a110    .word  0x4816a110  float 154244
080063c8:  ffa4f7f9    .word  0xffa4f7f9  
080063cc:  f0024814    .word  0xf0024814  
080063d0:  bdf8fce7    .word  0xbdf8fce7  
080063d4:  2000034c    .word  0x2000034c  SRAM
080063d8:  200000b8    .word  0x200000b8  SRAM
080063dc:  200003af    .word  0x200003af  SRAM
080063e0:  6d6d6f43    .word  0x6d6d6f43  
080063e4:  20646e61    .word  0x20646e61  
080063e8:  796c6e6f    .word  0x796c6e6f  
080063ec:  6c617620    .word  0x6c617620  
080063f0:  69206469    .word  0x69206469  
080063f4:  6573206e    .word  0x6573206e  
080063f8:  206f7672    .word  0x206f7672  
080063fc:  65646f6d    .word  0x65646f6d  
08006400:  00000a0d    .word  0x00000a0d  
08006404:  00006625    .word  0x00006625  
08006408:  69736f50    .word  0x69736f50  
0800640c:  6e6f6974    .word  0x6e6f6974  
08006410:  74657320    .word  0x74657320  
08006414:  206f7420    .word  0x206f7420  
08006418:  66312e25    .word  0x66312e25  
0800641c:  00000a0d    .word  0x00000a0d  
08006420:  20000598    .word  0x20000598  SRAM
08006424:  4605b538    .word  0x4605b538  float 8557.3
08006428:  4822460c    .word  0x4822460c  float 166168
0800642c:  28047800    .word  0x28047800  
08006430:  4821da04    .word  0x4821da04  float 165736
08006434:  f0026800    .word  0xf0026800  
08006438:  e03afcb3    .word  0xe03afcb3  
0800643c:  a11f466a    .word  0xa11f466a  
08006440:  f7fa4620    .word  0xf7fa4620  
08006444:  2801f9b5    .word  0x2801f9b5  
08006448:  4628d003    .word  0x4628d003  float 10804
0800644c:  fbdef000    .word  0xfbdef000  
08006450:  f8bde02f    .word  0xf8bde02f  
08006454:  491a0000    .word  0x491a0000  float 630784
08006458:  1000f9b1    .word  0x1000f9b1  
0800645c:  db064288    .word  0xdb064288  
08006460:  0000f8bd    .word  0x0000f8bd  
08006464:  f9b14917    .word  0xf9b14917  
08006468:  42881000    .word  0x42881000  float 68.0312
0800646c:  4815dd0d    .word  0x4815dd0d  float 153460
08006470:  3000f9b0    .word  0x3000f9b0  
08006474:  f9b04812    .word  0xf9b04812  
08006478:  a1132000    .word  0xa1132000  
0800647c:  f7f9481a    .word  0xf7f9481a  
08006480:  4819ff49    .word  0x4819ff49  float 157693
08006484:  fc8cf002    .word  0xfc8cf002  
08006488:  4818e013    .word  0x4818e013  float 156544
0800648c:  28037800    .word  0x28037800  
08006490:  2000d002    .word  0x2000d002  
08006494:  70084915    .word  0x70084915  
08006498:  0000f8bd    .word  0x0000f8bd  
0800649c:  f9b8f002    .word  0xf9b8f002  
080064a0:  2000f8bd    .word  0x2000f8bd  
080064a4:  4810a112    .word  0x4810a112  float 148100
080064a8:  ff34f7f9    .word  0xff34f7f9  
080064ac:  f002480e    .word  0xf002480e  
080064b0:  bd38fc77    .word  0xbd38fc77  
080064b4:  2000034c    .word  0x2000034c  SRAM
080064b8:  200000b8    .word  0x200000b8  SRAM
080064bc:  00756825    .word  0x00756825  
080064c0:  20000374    .word  0x20000374  SRAM
080064c4:  20000376    .word  0x20000376  SRAM
080064c8:  204d5750    .word  0x204d5750  
080064cc:  2074756f    .word  0x2074756f  
080064d0:  7220666f    .word  0x7220666f  
080064d4:  65676e61    .word  0x65676e61  
080064d8:  6425203a    .word  0x6425203a  
080064dc:  203e3d20    .word  0x203e3d20  
080064e0:  0a0d6425    .word  0x0a0d6425  
080064e4:  00000000    .word  0x00000000  
080064e8:  20000598    .word  0x20000598  SRAM
080064ec:  200003af    .word  0x200003af  SRAM
080064f0:  204d5750    .word  0x204d5750  
080064f4:  20746573    .word  0x20746573  
080064f8:  25206f74    .word  0x25206f74  
080064fc:  000a0d64    .word  0x000a0d64  
08006500:  4605b5f8    .word  0x4605b5f8  float 8557.49
08006504:  4823460c    .word  0x4823460c  float 167192
08006508:  28047800    .word  0x28047800  
0800650c:  4822da04    .word  0x4822da04  float 166760
08006510:  f0026800    .word  0xf0026800  
08006514:  e03bfc45    .word  0xe03bfc45  
08006518:  a120466a    .word  0xa120466a  
0800651c:  f7fa4620    .word  0xf7fa4620  
08006520:  2801f947    .word  0x2801f947  
08006524:  4628d003    .word  0x4628d003  float 10804
08006528:  fb70f000    .word  0xfb70f000  
0800652c:  491ce030    .word  0x491ce030  float 642563
08006530:  21006948    .word  0x21006948  
08006534:  f998f003    .word  0xf998f003  
08006538:  a01ad103    .word  0xa01ad103  
0800653c:  fc30f002    .word  0xfc30f002  
08006540:  4921e026    .word  0x4921e026  float 663042
08006544:  f0039800    .word  0xf0039800  
08006548:  d304fa2b    .word  0xd304fa2b  
0800654c:  9800491f    .word  0x9800491f  
08006550:  fb26f003    .word  0xfb26f003  
08006554:  a01ed203    .word  0xa01ed203  
08006558:  fc22f002    .word  0xfc22f002  
0800655c:  4825e018    .word  0x4825e018  float 169856
08006560:  28017800    .word  0x28017800  
08006564:  f002d004    .word  0xf002d004  
08006568:  2001fa8f    .word  0x2001fa8f  
0800656c:  70084921    .word  0x70084921  
08006570:  98004921    .word  0x98004921  
08006574:  98006008    .word  0x98006008  
08006578:  f814f003    .word  0xf814f003  
0800657c:  46324606    .word  0x46324606  float 11409.5
08006580:  a11e460b    .word  0xa11e460b  
08006584:  f7f94822    .word  0xf7f94822  
08006588:  4821fec5    .word  0x4821fec5  float 165883
0800658c:  fc08f002    .word  0xfc08f002  
08006590:  0000bdf8    .word  0x0000bdf8  
08006594:  2000034c    .word  0x2000034c  SRAM
08006598:  200000b8    .word  0x200000b8  SRAM
0800659c:  00006625    .word  0x00006625  
080065a0:  200005d8    .word  0x200005d8  SRAM
080065a4:  696c6143    .word  0x696c6143  
080065a8:  74617262    .word  0x74617262  
080065ac:  206e6f69    .word  0x206e6f69  
080065b0:  61726170    .word  0x61726170  
080065b4:  6574656d    .word  0x6574656d  
080065b8:  72207372    .word  0x72207372  
080065bc:  69757165    .word  0x69757165  
080065c0:  0d646572    .word  0x0d646572  
080065c4:  0000000a    .word  0x0000000a  
080065c8:  42c80000    .word  0x42c80000  float 100
080065cc:  461c4000    .word  0x461c4000  float 10000
080065d0:  204d5052    .word  0x204d5052  
080065d4:  2074756f    .word  0x2074756f  
080065d8:  7220666f    .word  0x7220666f  
080065dc:  65676e61    .word  0x65676e61  
080065e0:  3031203a    .word  0x3031203a  
080065e4:  3e3d2030    .word  0x3e3d2030  
080065e8:  30303120    .word  0x30303120  
080065ec:  0a0d3030    .word  0x0a0d3030  
080065f0:  00000000    .word  0x00000000  
080065f4:  200003af    .word  0x200003af  SRAM
080065f8:  2000039c    .word  0x2000039c  SRAM
080065fc:  204d5052    .word  0x204d5052  
08006600:  20746573    .word  0x20746573  
08006604:  25206f74    .word  0x25206f74  
08006608:  66302e36    .word  0x66302e36  
0800660c:  00000a0d    .word  0x00000a0d  
08006610:  20000598    .word  0x20000598  SRAM
08006614:  b089b5f0    .word  0xb089b5f0  
08006618:  460d4606    .word  0x460d4606  float 9041.51
0800661c:  a126aa01    .word  0xa126aa01  
08006620:  f7fa4628    .word  0xf7fa4628  
08006624:  2801f8c5    .word  0x2801f8c5  
08006628:  4630d003    .word  0x4630d003  float 11316
0800662c:  faeef000    .word  0xfaeef000  
08006630:  a123e040    .word  0xa123e040  
08006634:  f7faa801    .word  0xf7faa801  
08006638:  b940fa34    .word  0xb940fa34  
0800663c:  e0032401    .word  0xe0032401  
08006640:  f0004620    .word  0xf0004620  
08006644:  1c64fa9b    .word  0x1c64fa9b  
08006648:  dbf92c30    .word  0xdbf92c30  
0800664c:  a801e032    .word  0xa801e032  
08006650:  faf4f000    .word  0xfaf4f000  
08006654:  2c004604    .word  0x2c004604  
08006658:  aa01da08    .word  0xaa01da08  
0800665c:  4822a11a    .word  0x4822a11a  float 166532
08006660:  fe58f7f9    .word  0xfe58f7f9  
08006664:  f0024820    .word  0xf0024820  
08006668:  e023fb9b    .word  0xe023fb9b  
0800666c:  f7faa801    .word  0xf7faa801  
08006670:  4428fa2d    .word  0x4428fa2d  float 675.909
08006674:  466a1c47    .word  0x466a1c47  float 14983.1
08006678:  4638a11c    .word  0x4638a11c  float 11816.3
0800667c:  f898f7fa    .word  0xf898f7fa  
08006680:  d1142801    .word  0xd1142801  
08006684:  7800481a    .word  0x7800481a  
08006688:  dd082801    .word  0xdd082801  
0800668c:  68014819    .word  0x68014819  
08006690:  f7f94815    .word  0xf7f94815  
08006694:  4814fe3f    .word  0x4814fe3f  float 152569
08006698:  fb82f002    .word  0xfb82f002  
0800669c:  4620e00a    .word  0x4620e00a  float 10296
080066a0:  f0009900    .word  0xf0009900  
080066a4:  4620fbcf    .word  0x4620fbcf  float 10303
080066a8:  fa68f000    .word  0xfa68f000  
080066ac:  4620e002    .word  0x4620e002  float 10296
080066b0:  fa64f000    .word  0xfa64f000  
080066b4:  bdf0b009    .word  0xbdf0b009  
080066b8:  73323325    .word  0x73323325  
080066bc:  00000000    .word  0x00000000  
080066c0:  7473696c    .word  0x7473696c  
080066c4:  00000000    .word  0x00000000  
080066c8:  3a544553    .word  0x3a544553  
080066cc:  206f6e20    .word  0x206f6e20  
080066d0:  68637573    .word  0x68637573  
080066d4:  72617020    .word  0x72617020  
080066d8:  74656d61    .word  0x74656d61  
080066dc:  27207265    .word  0x27207265  
080066e0:  0d277325    .word  0x0d277325  
080066e4:  0000000a    .word  0x0000000a  
080066e8:  20000598    .word  0x20000598  SRAM
080066ec:  00006625    .word  0x00006625  
080066f0:  2000034c    .word  0x2000034c  SRAM
080066f4:  200000b4    .word  0x200000b4  SRAM
080066f8:  4604b570    .word  0x4604b570  float 8493.36
080066fc:  480a460d    .word  0x480a460d  float 141592
08006700:  b9187800    .word  0xb9187800  
08006704:  f002a009    .word  0xf002a009  
08006708:  e00cfb4b    .word  0xe00cfb4b  
0800670c:  78004806    .word  0x78004806  
08006710:  dd032801    .word  0xdd032801  
08006714:  f002a00c    .word  0xf002a00c  
08006718:  e004fb43    .word  0xe004fb43  
0800671c:  fa54f002    .word  0xfa54f002  
08006720:  f002a00f    .word  0xf002a00f  
08006724:  bd70fb3d    .word  0xbd70fb3d  
08006728:  2000034c    .word  0x2000034c  SRAM
0800672c:  20435345    .word  0x20435345  
08006730:  61736964    .word  0x61736964  
08006734:  64656d72    .word  0x64656d72  
08006738:  7261202c    .word  0x7261202c  
0800673c:  6966206d    .word  0x6966206d  
08006740:  0d747372    .word  0x0d747372  
08006744:  0000000a    .word  0x0000000a  
08006748:  20435345    .word  0x20435345  
0800674c:  65726c61    .word  0x65726c61  
08006750:  20796461    .word  0x20796461  
08006754:  6e6e7572    .word  0x6e6e7572  
08006758:  0d676e69    .word  0x0d676e69  
0800675c:  0000000a    .word  0x0000000a  
08006760:  20435345    .word  0x20435345  
08006764:  72617473    .word  0x72617473  
08006768:  0d646574    .word  0x0d646574  
0800676c:  0000000a    .word  0x0000000a  
08006770:  5ffce92d    .word  0x5ffce92d  
08006774:  a5654682    .word  0xa5654682  
08006778:  f20fa668    .word  0xf20fa668  
0800677c:  486d19ac    .word  0x486d19ac  float 242791
08006780:  f0036800    .word  0xf0036800  
08006784:  4607f8e1    .word  0x4607f8e1  float 8702.22
08006788:  6800486b    .word  0x6800486b  
0800678c:  f8dcf003    .word  0xf8dcf003  
08006790:  46394680    .word  0x46394680  float 11857.6
08006794:  ffa6f002    .word  0xffa6f002  
08006798:  48684604    .word  0x48684604  float 237848
0800679c:  78094968    .word  0x78094968  
080067a0:  3021f850    .word  0x3021f850  
080067a4:  4649a267    .word  0x4649a267  float 12904.6
080067a8:  f7f94869    .word  0xf7f94869  
080067ac:  4868fdb3    .word  0x4868fdb3  float 238583
080067b0:  faf6f002    .word  0xfaf6f002  
080067b4:  49684867    .word  0x49684867  float 951430
080067b8:  f8507809    .word  0xf8507809  
080067bc:  a2673021    .word  0xa2673021  
080067c0:  48634649    .word  0x48634649  float 232729
080067c4:  fda6f7f9    .word  0xfda6f7f9  
080067c8:  f0024861    .word  0xf0024861  
080067cc:  4866fae9    .word  0x4866fae9  float 236524
080067d0:  78094966    .word  0x78094966  
080067d4:  3021f850    .word  0x3021f850  
080067d8:  4649a265    .word  0x4649a265  float 12904.6
080067dc:  f7f9485c    .word  0xf7f9485c  
080067e0:  485bfd99    .word  0x485bfd99  float 225270
080067e4:  fadcf002    .word  0xfadcf002  
080067e8:  68004864    .word  0x68004864  
080067ec:  fedaf002    .word  0xfedaf002  
080067f0:  e9cda263    .word  0xe9cda263  
080067f4:  46290100    .word  0x46290100  float 10816.2
080067f8:  f7f94855    .word  0xf7f94855  
080067fc:  4854fd8b    .word  0x4854fd8b  float 218102
08006800:  facef002    .word  0xfacef002  
08006804:  68094962    .word  0x68094962  
08006808:  f0030848    .word  0xf0030848  
0800680c:  4683f8b5    .word  0x4683f8b5  float 16892.4
08006810:  fec8f002    .word  0xfec8f002  
08006814:  e9cda25f    .word  0xe9cda25f  
08006818:  46290100    .word  0x46290100  float 10816.2
0800681c:  f7f9484c    .word  0xf7f9484c  
08006820:  484bfd79    .word  0x484bfd79  float 208886
08006824:  fabcf002    .word  0xfabcf002  
08006828:  6803485d    .word  0x6803485d  
0800682c:  4631a25d    .word  0x4631a25d  float 11368.6
08006830:  f7f94847    .word  0xf7f94847  
08006834:  4846fd6f    .word  0x4846fd6f  float 203766
08006838:  fab2f002    .word  0xfab2f002  
0800683c:  4620495c    .word  0x4620495c  float 10258.3
08006840:  f8e2f003    .word  0xf8e2f003  
08006844:  f0024683    .word  0xf0024683  
08006848:  a25afead    .word  0xa25afead  
0800684c:  0100e9cd    .word  0x0100e9cd  
08006850:  483f4629    .word  0x483f4629  float 195865
08006854:  fd5ef7f9    .word  0xfd5ef7f9  
08006858:  f002483d    .word  0xf002483d  
0800685c:  4858faa1    .word  0x4858faa1  float 222187
08006860:  f0026800    .word  0xf0026800  
08006864:  a257fe9f    .word  0xa257fe9f  
08006868:  0100e9cd    .word  0x0100e9cd  
0800686c:  48384629    .word  0x48384629  float 188697
08006870:  fd50f7f9    .word  0xfd50f7f9  
08006874:  f0024836    .word  0xf0024836  
08006878:  4853fa93    .word  0x4853fa93  float 217066
0800687c:  f0026800    .word  0xf0026800  
08006880:  a252fe91    .word  0xa252fe91  
08006884:  0100e9cd    .word  0x0100e9cd  
08006888:  48314629    .word  0x48314629  float 181529
0800688c:  fd42f7f9    .word  0xfd42f7f9  
08006890:  f002482f    .word  0xf002482f  
08006894:  4850fa85    .word  0x4850fa85  float 213994
08006898:  f0026800    .word  0xf0026800  
0800689c:  a24ffe83    .word  0xa24ffe83  
080068a0:  0100e9cd    .word  0x0100e9cd  
080068a4:  482a4629    .word  0x482a4629  float 174361
080068a8:  fd34f7f9    .word  0xfd34f7f9  
080068ac:  f0024828    .word  0xf0024828  
080068b0:  484dfa77    .word  0x484dfa77  float 210922
080068b4:  f0026800    .word  0xf0026800  
080068b8:  a24cfe75    .word  0xa24cfe75  
080068bc:  0100e9cd    .word  0x0100e9cd  
080068c0:  48234629    .word  0x48234629  float 167193
080068c4:  fd26f7f9    .word  0xfd26f7f9  
080068c8:  f0024821    .word  0xf0024821  
080068cc:  4621fa69    .word  0x4621fa69  float 10366.6
080068d0:  68004845    .word  0x68004845  
080068d4:  f898f003    .word  0xf898f003  
080068d8:  f0024683    .word  0xf0024683  
080068dc:  a246fe63    .word  0xa246fe63  
080068e0:  0100e9cd    .word  0x0100e9cd  
080068e4:  481a4629    .word  0x481a4629  float 157977
080068e8:  fd14f7f9    .word  0xfd14f7f9  
080068ec:  f0024818    .word  0xf0024818  
080068f0:  4844fa57    .word  0x4844fa57  float 201705
080068f4:  a2447803    .word  0xa2447803  
080068f8:  48154631    .word  0x48154631  float 152857
080068fc:  fd0af7f9    .word  0xfd0af7f9  
08006900:  f0024813    .word  0xf0024813  
08006904:  e8bdfa4d    .word  0xe8bdfa4d  
08006908:  00009ffc    .word  0x00009ffc  
0800690c:  32312d25    .word  0x32312d25  
08006910:  30312573    .word  0x30312573  
08006914:  0d66322e    .word  0x0d66322e  
08006918:  0000000a    .word  0x0000000a  
0800691c:  32312d25    .word  0x32312d25  
08006920:  30312573    .word  0x30312573  
08006924:  000a0d64    .word  0x000a0d64  
08006928:  32312d25    .word  0x32312d25  
0800692c:  30312573    .word  0x30312573  
08006930:  000a0d73    .word  0x000a0d73  
08006934:  200002f8    .word  0x200002f8  SRAM
08006938:  200002fc    .word  0x200002fc  SRAM
0800693c:  2000007c    .word  0x2000007c  SRAM
08006940:  2000034d    .word  0x2000034d  SRAM
08006944:  55504e49    .word  0x55504e49  
08006948:  4f4d2054    .word  0x4f4d2054  
0800694c:  00004544    .word  0x00004544  
08006950:  20000598    .word  0x20000598  SRAM
08006954:  200000a4    .word  0x200000a4  SRAM
08006958:  200003af    .word  0x200003af  SRAM
0800695c:  204e5552    .word  0x204e5552  
08006960:  45444f4d    .word  0x45444f4d  float 3140.96
08006964:  00000000    .word  0x00000000  
08006968:  20000090    .word  0x20000090  SRAM
0800696c:  2000034c    .word  0x2000034c  SRAM
08006970:  20435345    .word  0x20435345  
08006974:  54415453    .word  0x54415453  
08006978:  00000045    .word  0x00000045  
0800697c:  20000388    .word  0x20000388  SRAM
08006980:  43524550    .word  0x43524550  float 210.271
08006984:  20544e45    .word  0x20544e45  
08006988:  454c4449    .word  0x454c4449  float 3268.27
0800698c:  00000000    .word  0x00000000  
08006990:  20000064    .word  0x20000064  SRAM
08006994:  4d4d4f43    .word  0x4d4d4f43  float 2.15283e+08
08006998:  52455020    .word  0x52455020  
0800699c:  00444f49    .word  0x00444f49  
080069a0:  20000310    .word  0x20000310  SRAM
080069a4:  20444142    .word  0x20444142  
080069a8:  45544544    .word  0x45544544  float 3396.33
080069ac:  00535443    .word  0x00535443  
080069b0:  42c80000    .word  0x42c80000  float 100
080069b4:  20544546    .word  0x20544546  
080069b8:  59545544    .word  0x59545544  
080069bc:  00000000    .word  0x00000000  
080069c0:  20000398    .word  0x20000398  SRAM
080069c4:  004d5052    .word  0x004d5052  
080069c8:  2000038c    .word  0x2000038c  SRAM
080069cc:  53504d41    .word  0x53504d41  
080069d0:  47564120    .word  0x47564120  float 54849.1
080069d4:  00000000    .word  0x00000000  
080069d8:  20000390    .word  0x20000390  SRAM
080069dc:  53504d41    .word  0x53504d41  
080069e0:  58414d20    .word  0x58414d20  
080069e4:  00000000    .word  0x00000000  
080069e8:  20000394    .word  0x20000394  SRAM
080069ec:  20544142    .word  0x20544142  
080069f0:  544c4f56    .word  0x544c4f56  
080069f4:  00000053    .word  0x00000053  
080069f8:  4f544f4d    .word  0x4f544f4d  
080069fc:  4f562052    .word  0x4f562052  
08006a00:  0053544c    .word  0x0053544c  
08006a04:  200003ac    .word  0x200003ac  SRAM
08006a08:  41534944    .word  0x41534944  float 13.2054
08006a0c:  43204d52    .word  0x43204d52  float 160.302
08006a10:  0045444f    .word  0x0045444f  
08006a14:  4604b570    .word  0x4604b570  float 8493.36
08006a18:  4809460d    .word  0x4809460d  float 140568
08006a1c:  28027800    .word  0x28027800  
08006a20:  4808da04    .word  0x4808da04  float 140136
08006a24:  f0026800    .word  0xf0026800  
08006a28:  e007f9bb    .word  0xe007f9bb  
08006a2c:  f8ecf002    .word  0xf8ecf002  
08006a30:  f7ff2001    .word  0xf7ff2001  
08006a34:  a004fabb    .word  0xa004fabb  
08006a38:  f9b2f002    .word  0xf9b2f002  
08006a3c:  0000bd70    .word  0x0000bd70  
08006a40:  2000034c    .word  0x2000034c  SRAM
08006a44:  200000b8    .word  0x200000b8  SRAM
08006a48:  20435345    .word  0x20435345  
08006a4c:  706f7473    .word  0x706f7473  
08006a50:  676e6970    .word  0x676e6970  
08006a54:  00000a0d    .word  0x00000a0d  
08006a58:  4605b538    .word  0x4605b538  float 8557.3
08006a5c:  466a460c    .word  0x466a460c  float 14993.5
08006a60:  4620a115    .word  0x4620a115  float 10280.3
08006a64:  fea4f7f9    .word  0xfea4f7f9  
08006a68:  d0032801    .word  0xd0032801  
08006a6c:  f0004628    .word  0xf0004628  
08006a70:  e020f8cd    .word  0xe020f8cd  
08006a74:  0000f8bd    .word  0x0000f8bd  
08006a78:  dd032864    .word  0xdd032864  
08006a7c:  f002a00f    .word  0xf002a00f  
08006a80:  e018f98f    .word  0xe018f98f  
08006a84:  0000f8bd    .word  0x0000f8bd  
08006a88:  dd112800    .word  0xdd112800  
08006a8c:  0000f8bd    .word  0x0000f8bd  
08006a90:  717af44f    .word  0x717af44f  
08006a94:  f0f0fb91    .word  0xf0f0fb91  
08006a98:  60084911    .word  0x60084911  
08006a9c:  f0024811    .word  0xf0024811  
08006aa0:  4811f97f    .word  0x4811f97f  float 149478
08006aa4:  f97cf002    .word  0xf97cf002  
08006aa8:  f002200a    .word  0xf002200a  
08006aac:  e002f9df    .word  0xe002f9df  
08006ab0:  490b2000    .word  0x490b2000  float 569856
08006ab4:  bd386008    .word  0xbd386008  
08006ab8:  00756825    .word  0x00756825  
08006abc:  71657246    .word  0x71657246  
08006ac0:  636e6575    .word  0x636e6575  
08006ac4:  756f2079    .word  0x756f2079  
08006ac8:  666f2074    .word  0x666f2074  
08006acc:  6e617220    .word  0x6e617220  
08006ad0:  203a6567    .word  0x203a6567  
08006ad4:  3e3d2030    .word  0x3e3d2030  
08006ad8:  30303120    .word  0x30303120  
08006adc:  00000a0d    .word  0x00000a0d  
08006ae0:  20000078    .word  0x20000078  SRAM
08006ae4:  0800a0ac    .word  0x0800a0ac  flash
08006ae8:  0800a0b0    .word  0x0800a0b0  flash

; ======== sub_08006aec  called from 8006b40
08006aec:  70b5        push     {r4, r5, r6, lr}
08006aee:  0446        mov      r4, r0
08006af0:  0d46        mov      r5, r1
08006af2:  044a        ldr      r2, [pc, #0x10]  ; =0x20000568 SRAM
08006af4:  04a1        adr      r1, #0x10
08006af6:  0848        ldr      r0, [pc, #0x20]  ; =0x20000598 SRAM
08006af8:  f9f70cfc    bl       #0x8000314
08006afc:  0648        ldr      r0, [pc, #0x18]  ; =0x20000598 SRAM
08006afe:  02f04ff9    bl       #0x8008da0
08006b02:  70bd        pop      {r4, r5, r6, pc}
08006b04:  20000568    .word  0x20000568  SRAM
08006b08:  33435345    .word  0x33435345  
08006b0c:  65762032    .word  0x65762032  
08006b10:  73252072    .word  0x73252072  
08006b14:  00000a0d    .word  0x00000a0d  
08006b18:  20000598    .word  0x20000598  SRAM

; ======== cliInit  called from 8007ae2
08006b1c:  10b5        push     {r4, lr}
08006b1e:  0c48        ldr      r0, [pc, #0x30]  ; =0x800a0ac flash
08006b20:  02f03ef9    bl       #0x8008da0
08006b24:  0b48        ldr      r0, [pc, #0x2c]  ; =0x800a0b0 flash
08006b26:  02f03bf9    bl       #0x8008da0
08006b2a:  00f06fff    bl       #0x8007a0c
08006b2e:  0446        mov      r4, r0
08006b30:  2346        mov      r3, r4
08006b32:  09a2        adr      r2, #0x24
08006b34:  0aa1        adr      r1, #0x28
08006b36:  0c48        ldr      r0, [pc, #0x30]  ; =0x20000568 SRAM
08006b38:  f9f7ecfb    bl       #0x8000314
08006b3c:  0021        movs     r1, #0
08006b3e:  0846        mov      r0, r1
08006b40:  fff7d4ff    bl       #0x8006aec
08006b44:  09a0        adr      r0, #0x24
08006b46:  02f02bf9    bl       #0x8008da0
08006b4a:  00f04bf8    bl       #0x8006be4
08006b4e:  10bd        pop      {r4, pc}
08006b50:  0800a0ac    .word  0x0800a0ac  flash
08006b54:  0800a0b0    .word  0x0800a0b0  flash
08006b58:  2e352e31    .word  0x2e352e31  
08006b5c:  00000030    .word  0x00000030  
08006b60:  252e7325    .word  0x252e7325  
08006b64:  00000064    .word  0x00000064  
08006b68:  20000568    .word  0x20000568  SRAM
08006b6c:  4c430a0d    .word  0x4c430a0d  float 5.11284e+07
08006b70:  65722049    .word  0x65722049  
08006b74:  2e796461    .word  0x2e796461  
08006b78:  00000a0d    .word  0x00000a0d  
08006b7c:  41f0e92d    .word  0x41f0e92d  float 30.1139
08006b80:  a5104604    .word  0xa5104604  
08006b84:  f8504812    .word  0xf8504812  
08006b88:  46292024    .word  0x46292024  float 10824
08006b8c:  f7f94811    .word  0xf7f94811  
08006b90:  4810fbc1    .word  0x4810fbc1  float 148463
08006b94:  f904f002    .word  0xf904f002  
08006b98:  f851490f    .word  0xf851490f  
08006b9c:  f0020024    .word  0xf0020024  
08006ba0:  4606fd01    .word  0x4606fd01  float 8639.25
08006ba4:  480d460b    .word  0x480d460b  float 144664
08006ba8:  1024f850    .word  0x1024f850  
08006bac:  48094632    .word  0x48094632  float 140569
08006bb0:  fbb0f7f9    .word  0xfbb0f7f9  
08006bb4:  f0024807    .word  0xf0024807  
08006bb8:  a009f8f3    .word  0xa009f8f3  
08006bbc:  f8f0f002    .word  0xf8f0f002  
08006bc0:  81f0e8bd    .word  0x81f0e8bd  
08006bc4:  30322d25    .word  0x30322d25  
08006bc8:  203d2073    .word  0x203d2073  
08006bcc:  00000000    .word  0x00000000  
08006bd0:  200000bc    .word  0x200000bc  SRAM
08006bd4:  20000598    .word  0x20000598  SRAM
08006bd8:  200005d8    .word  0x200005d8  SRAM
08006bdc:  2000017c    .word  0x2000017c  SRAM
08006be0:  00000a0d    .word  0x00000a0d  

; ======== sub_08006be4  called from 8006b4a
08006be4:  10b5        push     {r4, lr}
08006be6:  05a0        adr      r0, #0x14
08006be8:  02f0daf8    bl       #0x8008da0
08006bec:  2021        movs     r1, #0x20
08006bee:  0548        ldr      r0, [pc, #0x14]  ; =0x20000578 SRAM
08006bf0:  f9f7bdff    bl       #0x8000b6e
08006bf4:  0020        movs     r0, #0
08006bf6:  0449        ldr      r1, [pc, #0x10]  ; =0x20000074 SRAM
08006bf8:  0860        str      r0, [r1]
08006bfa:  10bd        pop      {r4, pc}
08006bfc:  203e0a0d    .word  0x203e0a0d  
08006c00:  00000000    .word  0x00000000  
08006c04:  20000578    .word  0x20000578  SRAM
08006c08:  20000074    .word  0x20000074  SRAM
08006c0c:  4604b510    .word  0x4604b510  float 8493.27
08006c10:  f002a007    .word  0xf002a007  
08006c14:  6820f8c5    .word  0x6820f8c5  
08006c18:  f8c2f002    .word  0xf8c2f002  
08006c1c:  f0022020    .word  0xf0022020  
08006c20:  6860f925    .word  0x6860f925  
08006c24:  f8bcf002    .word  0xf8bcf002  
08006c28:  f002a003    .word  0xf002a003  
08006c2c:  bd10f8b9    .word  0xbd10f8b9  
08006c30:  67617375    .word  0x67617375  
08006c34:  00203a65    .word  0x00203a65  
08006c38:  00000a0d    .word  0x00000a0d  
08006c3c:  4605b570    .word  0x4605b570  float 8557.36
08006c40:  e0102400    .word  0xe0102400  
08006c44:  f851490a    .word  0xf851490a  
08006c48:  f7f90024    .word  0xf7f90024  
08006c4c:  4606ff3f    .word  0x4606ff3f  float 8639.81
08006c50:  f8514907    .word  0xf8514907  
08006c54:  46320024    .word  0x46320024  float 11392
08006c58:  f7f94629    .word  0xf7f94629  
08006c5c:  b908ff09    .word  0xb908ff09  
08006c60:  bd704620    .word  0xbd704620  
08006c64:  2c301c64    .word  0x2c301c64  
08006c68:  f04fdbec    .word  0xf04fdbec  
08006c6c:  e7f830ff    .word  0xe7f830ff  
08006c70:  200000bc    .word  0x200000bc  SRAM

; ======== configInit  called from 8007ac8
08006c74:  10b5        push     {r4, lr}
08006c76:  00f023f8    bl       #0x8006cc0  ; configLoadDefault
08006c7a:  0f48        ldr      r0, [pc, #0x3c]  ; =0x800fc00 
08006c7c:  0468        ldr      r4, [r0]
08006c7e:  2046        mov      r0, r4
08006c80:  20f00041    bic      r1, r0, #0x80000000
08006c84:  c1f1ff41    rsb.w    r1, r1, #0x7f800000
08006c88:  c90f        lsrs     r1, r1, #0x1f
08006c8a:  11b1        cbz      r1, #0x8006c92
08006c8c:  00f0ecf8    bl       #0x8006e68  ; configWriteFlash
08006c90:  10e0        b        #0x8006cb4
08006c92:  0a48        ldr      r0, [pc, #0x28]  ; =0x200005d8 SRAM
08006c94:  0168        ldr      r1, [r0]
08006c96:  2046        mov      r0, r4
08006c98:  02f082ff    bl       #0x8009ba0
08006c9c:  02d8        bhi      #0x8006ca4
08006c9e:  00f0b7f8    bl       #0x8006e10
08006ca2:  07e0        b        #0x8006cb4
08006ca4:  0549        ldr      r1, [pc, #0x14]  ; =0x200005d8 SRAM
08006ca6:  0868        ldr      r0, [r1]
08006ca8:  2146        mov      r1, r4
08006caa:  02f079ff    bl       #0x8009ba0
08006cae:  01d2        bhs      #0x8006cb4
08006cb0:  00f0daf8    bl       #0x8006e68  ; configWriteFlash
08006cb4:  10bd        pop      {r4, pc}
08006cb6:  0000        .short 0x0000
08006cb8:  0800fc00    .word  0x0800fc00  
08006cbc:  200005d8    .word  0x200005d8  SRAM

; ======== configLoadDefault  called from 8006c76,800810c
08006cc0:  10b5        push     {r4, lr}
08006cc2:  3848        ldr      r0, [pc, #0xe0]  ; =0x3fc0624e float 1.503
08006cc4:  3849        ldr      r1, [pc, #0xe0]  ; =0x200005d8 SRAM
08006cc6:  0860        str      r0, [r1]
08006cc8:  0020        movs     r0, #0
08006cca:  4860        str      r0, [r1, #4]
08006ccc:  3748        ldr      r0, [pc, #0xdc]  ; =0x47e10000 float 115200
08006cce:  8860        str      r0, [r1, #8]
08006cd0:  4ff07a50    mov.w    r0, #0x3e800000
08006cd4:  c860        str      r0, [r1, #0xc]
08006cd6:  3648        ldr      r0, [pc, #0xd8]  ; =0x3a1d4952 
08006cd8:  0861        str      r0, [r1, #0x10]
08006cda:  0020        movs     r0, #0
08006cdc:  4861        str      r0, [r1, #0x14]
08006cde:  8861        str      r0, [r1, #0x18]
08006ce0:  c861        str      r0, [r1, #0x1c]
08006ce2:  0862        str      r0, [r1, #0x20]
08006ce4:  4862        str      r0, [r1, #0x24]
08006ce6:  8862        str      r0, [r1, #0x28]
08006ce8:  c862        str      r0, [r1, #0x2c]
08006cea:  4ff07c50    mov.w    r0, #0x3f000000
08006cee:  0863        str      r0, [r1, #0x30]
08006cf0:  3048        ldr      r0, [pc, #0xc0]  ; =0x42480000 float 50
08006cf2:  4863        str      r0, [r1, #0x34]
08006cf4:  3048        ldr      r0, [pc, #0xc0]  ; =0x463b8000 float 12000
08006cf6:  8863        str      r0, [r1, #0x38]
08006cf8:  3048        ldr      r0, [pc, #0xc0]  ; =0x41f00000 float 30
08006cfa:  c863        str      r0, [r1, #0x3c]
08006cfc:  3048        ldr      r0, [pc, #0xc0]  ; =0x41200000 float 10
08006cfe:  0864        str      r0, [r1, #0x40]
08006d00:  3048        ldr      r0, [pc, #0xc0]  ; =0x3f8ccccd float 1.1
08006d02:  4864        str      r0, [r1, #0x44]
08006d04:  3048        ldr      r0, [pc, #0xc0]  ; =0x42960000 float 75
08006d06:  8864        str      r0, [r1, #0x48]
08006d08:  3048        ldr      r0, [pc, #0xc0]  ; =0x42400000 float 48
08006d0a:  c864        str      r0, [r1, #0x4c]
08006d0c:  3048        ldr      r0, [pc, #0xc0]  ; =0x41a00000 float 20
08006d0e:  0865        str      r0, [r1, #0x50]
08006d10:  4865        str      r0, [r1, #0x54]
08006d12:  3048        ldr      r0, [pc, #0xc0]  ; =0x41600000 float 14
08006d14:  8865        str      r0, [r1, #0x58]
08006d16:  3048        ldr      r0, [pc, #0xc0]  ; =0x45098000 float 2200
08006d18:  c865        str      r0, [r1, #0x5c]
08006d1a:  3048        ldr      r0, [pc, #0xc0]  ; =0x46c35000 float 25000
08006d1c:  0866        str      r0, [r1, #0x60]
08006d1e:  3048        ldr      r0, [pc, #0xc0]  ; =0x443b8000 float 750
08006d20:  4866        str      r0, [r1, #0x64]
08006d22:  3048        ldr      r0, [pc, #0xc0]  ; =0x447a0000 float 1000
08006d24:  8866        str      r0, [r1, #0x68]
08006d26:  3048        ldr      r0, [pc, #0xc0]  ; =0x44f3c000 float 1950
08006d28:  c866        str      r0, [r1, #0x6c]
08006d2a:  3048        ldr      r0, [pc, #0xc0]  ; =0x450ca000 float 2250
08006d2c:  0867        str      r0, [r1, #0x70]
08006d2e:  3048        ldr      r0, [pc, #0xc0]  ; =0x44898000 float 1100
08006d30:  4867        str      r0, [r1, #0x74]
08006d32:  3048        ldr      r0, [pc, #0xc0]  ; =0x45cb2000 float 6500
08006d34:  8867        str      r0, [r1, #0x78]
08006d36:  0020        movs     r0, #0
08006d38:  c867        str      r0, [r1, #0x7c]
08006d3a:  2148        ldr      r0, [pc, #0x84]  ; =0x41200000 float 10
08006d3c:  c1f88000    str.w    r0, [r1, #0x80]
08006d40:  2d48        ldr      r0, [pc, #0xb4]  ; =0x3e19999a 
08006d42:  c1f88400    str.w    r0, [r1, #0x84]
08006d46:  0020        movs     r0, #0
08006d48:  c1f88800    str.w    r0, [r1, #0x88]
08006d4c:  4ff07e50    mov.w    r0, #0x3f800000
08006d50:  c1f88c00    str.w    r0, [r1, #0x8c]
08006d54:  2948        ldr      r0, [pc, #0xa4]  ; =0x44160000 float 600
08006d56:  c1f89000    str.w    r0, [r1, #0x90]
08006d5a:  2948        ldr      r0, [pc, #0xa4]  ; =0x3f666666 float 0.9
08006d5c:  c1f89400    str.w    r0, [r1, #0x94]
08006d60:  0020        movs     r0, #0
08006d62:  c1f89800    str.w    r0, [r1, #0x98]
08006d66:  2748        ldr      r0, [pc, #0x9c]  ; =0x467a0000 float 16000
08006d68:  c1f89c00    str.w    r0, [r1, #0x9c]
08006d6c:  0020        movs     r0, #0
08006d6e:  c1f8a000    str.w    r0, [r1, #0xa0]
08006d72:  c1f8a400    str.w    r0, [r1, #0xa4]
08006d76:  4ff07c50    mov.w    r0, #0x3f000000
08006d7a:  c1f8a800    str.w    r0, [r1, #0xa8]
08006d7e:  4ff08340    mov.w    r0, #0x41800000
08006d82:  c1f8ac00    str.w    r0, [r1, #0xac]
08006d86:  2048        ldr      r0, [pc, #0x80]  ; =0x3d4ccccd 
08006d88:  c1f8b000    str.w    r0, [r1, #0xb0]
08006d8c:  0020        movs     r0, #0
08006d8e:  c1f8b400    str.w    r0, [r1, #0xb4]
08006d92:  1448        ldr      r0, [pc, #0x50]  ; =0x447a0000 float 1000
08006d94:  c1f8b800    str.w    r0, [r1, #0xb8]
08006d98:  1c48        ldr      r0, [pc, #0x70]  ; =0x43b40000 float 360
08006d9a:  c1f8bc00    str.w    r0, [r1, #0xbc]
08006d9e:  00f045f8    bl       #0x8006e2c
08006da2:  10bd        pop      {r4, pc}
08006da4:  3fc0624e    .word  0x3fc0624e  float 1.503
08006da8:  200005d8    .word  0x200005d8  SRAM
08006dac:  47e10000    .word  0x47e10000  float 115200
08006db0:  3a1d4952    .word  0x3a1d4952  
08006db4:  42480000    .word  0x42480000  float 50
08006db8:  463b8000    .word  0x463b8000  float 12000
08006dbc:  41f00000    .word  0x41f00000  float 30
08006dc0:  41200000    .word  0x41200000  float 10
08006dc4:  3f8ccccd    .word  0x3f8ccccd  float 1.1
08006dc8:  42960000    .word  0x42960000  float 75
08006dcc:  42400000    .word  0x42400000  float 48
08006dd0:  41a00000    .word  0x41a00000  float 20
08006dd4:  41600000    .word  0x41600000  float 14
08006dd8:  45098000    .word  0x45098000  float 2200
08006ddc:  46c35000    .word  0x46c35000  float 25000
08006de0:  443b8000    .word  0x443b8000  float 750
08006de4:  447a0000    .word  0x447a0000  float 1000
08006de8:  44f3c000    .word  0x44f3c000  float 1950
08006dec:  450ca000    .word  0x450ca000  float 2250
08006df0:  44898000    .word  0x44898000  float 1100
08006df4:  45cb2000    .word  0x45cb2000  float 6500
08006df8:  3e19999a    .word  0x3e19999a  
08006dfc:  44160000    .word  0x44160000  float 600
08006e00:  3f666666    .word  0x3f666666  float 0.9
08006e04:  467a0000    .word  0x467a0000  float 16000
08006e08:  3d4ccccd    .word  0x3d4ccccd  
08006e0c:  43b40000    .word  0x43b40000  float 360

; ======== sub_08006e10  called from 8006c9e,80080ee
08006e10:  10b5        push     {r4, lr}
08006e12:  c022        movs     r2, #0xc0
08006e14:  0349        ldr      r1, [pc, #0xc]  ; =0x800fc00 
08006e16:  0448        ldr      r0, [pc, #0x10]  ; =0x200005d8 SRAM
08006e18:  f9f777fe    bl       #0x8000b0a
08006e1c:  00f006f8    bl       #0x8006e2c
08006e20:  10bd        pop      {r4, pc}
08006e22:  0000        .short 0x0000
08006e24:  0800fc00    .word  0x0800fc00  
08006e28:  200005d8    .word  0x200005d8  SRAM

; ======== sub_08006e2c  called from 8006e1c,8006d9e,8006e5a
08006e2c:  10b5        push     {r4, lr}
08006e2e:  fef7b5fd    bl       #0x800599c
08006e32:  00f00bfb    bl       #0x800744c
08006e36:  01f02dfe    bl       #0x8008a94
08006e3a:  01f0b9fa    bl       #0x80083b0
08006e3e:  01f0bbff    bl       #0x8008db8
08006e42:  10bd        pop      {r4, pc}

; ======== sub_08006e44  called from 80080ba
08006e44:  70b5        push     {r4, r5, r6, lr}
08006e46:  0446        mov      r4, r0
08006e48:  0d46        mov      r5, r1
08006e4a:  0026        movs     r6, #0
08006e4c:  002c        cmp      r4, #0
08006e4e:  07db        blt      #0x8006e60
08006e50:  302c        cmp      r4, #0x30
08006e52:  05da        bge      #0x8006e60
08006e54:  0348        ldr      r0, [pc, #0xc]  ; =0x200005d8 SRAM
08006e56:  40f82450    str.w    r5, [r0, r4, lsl #2]
08006e5a:  fff7e7ff    bl       #0x8006e2c
08006e5e:  0126        movs     r6, #1
08006e60:  3046        mov      r0, r6
08006e62:  70bd        pop      {r4, r5, r6, pc}
08006e64:  200005d8    .word  0x200005d8  SRAM

; ======== configWriteFlash  called from 8006c8c,8006cb0,8008106
08006e68:  2de9f041    push.w   {r4, r5, r6, r7, r8, lr}
08006e6c:  0026        movs     r6, #0
08006e6e:  40f2e730    movw     r0, #0x3e7
08006e72:  01f094fc    bl       #0x800879e  ; runIWDGInit_stub
08006e76:  0746        mov      r7, r0
08006e78:  0120        movs     r0, #1
08006e7a:  fdf79dfb    bl       #0x80045b8
08006e7e:  01e0        b        #0x8006e84
08006e80:  01f08cfc    bl       #0x800879c  ; runFeedIWDG_stub
08006e84:  2120        movs     r0, #0x21
08006e86:  fdf779fb    bl       #0x800457c
08006e8a:  0128        cmp      r0, #1
08006e8c:  f8d1        bne      #0x8006e80
08006e8e:  fdf7e7f8    bl       #0x8004060
08006e92:  3420        movs     r0, #0x34
08006e94:  fdf75ef8    bl       #0x8003f54
08006e98:  1548        ldr      r0, [pc, #0x54]  ; =0x800fc00 
08006e9a:  fdf761f8    bl       #0x8003f60
08006e9e:  0546        mov      r5, r0
08006ea0:  0428        cmp      r0, #4
08006ea2:  12d1        bne      #0x8006eca
08006ea4:  0024        movs     r4, #0
08006ea6:  0ae0        b        #0x8006ebe
08006ea8:  124a        ldr      r2, [pc, #0x48]  ; =0x200005d8 SRAM
08006eaa:  1159        ldr      r1, [r2, r4]
08006eac:  104a        ldr      r2, [pc, #0x40]  ; =0x800fc00 
08006eae:  a018        adds     r0, r4, r2
08006eb0:  fdf7a0f8    bl       #0x8003ff4
08006eb4:  0546        mov      r5, r0
08006eb6:  0428        cmp      r0, #4
08006eb8:  00d0        beq      #0x8006ebc
08006eba:  04e0        b        #0x8006ec6
08006ebc:  241d        adds     r4, r4, #4
08006ebe:  042d        cmp      r5, #4
08006ec0:  01d1        bne      #0x8006ec6
08006ec2:  c02c        cmp      r4, #0xc0
08006ec4:  f0d3        blo      #0x8006ea8
08006ec6:  00bf        nop      
08006ec8:  0126        movs     r6, #1
08006eca:  fdf789f8    bl       #0x8003fe0
08006ece:  01f065fc    bl       #0x800879c  ; runFeedIWDG_stub
08006ed2:  0020        movs     r0, #0
08006ed4:  fdf770fb    bl       #0x80045b8
08006ed8:  00bf        nop      
08006eda:  2120        movs     r0, #0x21
08006edc:  fdf74efb    bl       #0x800457c
08006ee0:  0128        cmp      r0, #1
08006ee2:  fad0        beq      #0x8006eda
08006ee4:  3846        mov      r0, r7
08006ee6:  01f05afc    bl       #0x800879e  ; runIWDGInit_stub
08006eea:  3046        mov      r0, r6
08006eec:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
08006ef0:  0800fc00    .word  0x0800fc00  
08006ef4:  200005d8    .word  0x200005d8  SRAM

; ======== sub_08006ef8  called from 80084f6,8008506,8007a96,8007aa2,8007ab0
08006ef8:  f8b5        push     {r3, r4, r5, r6, r7, lr}
08006efa:  0646        mov      r6, r0
08006efc:  0d46        mov      r5, r1
08006efe:  0821        movs     r1, #8
08006f00:  0120        movs     r0, #1
08006f02:  f9f7f3f9    bl       #0x80002ec
08006f06:  0446        mov      r4, r0
08006f08:  2660        str      r6, [r4]
08006f0a:  a580        strh     r5, [r4, #4]
08006f0c:  a088        ldrh     r0, [r4, #4]
08006f0e:  2168        ldr      r1, [r4]
08006f10:  4861        str      r0, [r1, #0x14]
08006f12:  adf80050    strh.w   r5, [sp]
08006f16:  0320        movs     r0, #3
08006f18:  8df80200    strb.w   r0, [sp, #2]
08006f1c:  1020        movs     r0, #0x10
08006f1e:  8df80300    strb.w   r0, [sp, #3]
08006f22:  6946        mov      r1, sp
08006f24:  3046        mov      r0, r6
08006f26:  fdf7baf8    bl       #0x800409e
08006f2a:  2046        mov      r0, r4
08006f2c:  f8bd        pop      {r3, r4, r5, r6, r7, pc}

; ======== digitalTogg  called from 8008d2a,8003b7e,8003af6
08006f2e:  0168        ldr      r1, [r0]
08006f30:  c968        ldr      r1, [r1, #0xc]
08006f32:  8288        ldrh     r2, [r0, #4]
08006f34:  1140        ands     r1, r2
08006f36:  19b1        cbz      r1, #0x8006f40
08006f38:  8188        ldrh     r1, [r0, #4]
08006f3a:  0268        ldr      r2, [r0]
08006f3c:  5161        str      r1, [r2, #0x14]
08006f3e:  02e0        b        #0x8006f46
08006f40:  8188        ldrh     r1, [r0, #4]
08006f42:  0268        ldr      r2, [r0]
08006f44:  1161        str      r1, [r2, #0x10]
08006f46:  7047        bx       lr

; ======== fetBeep  called from 80086bc,8007b0c,8007b16,8007b1e,8007b28,8007b30,8007b3a,8007b42
08006f48:  2de9f041    push.w   {r4, r5, r6, r7, r8, lr}
08006f4c:  0646        mov      r6, r0
08006f4e:  0c46        mov      r4, r1
08006f50:  0020        movs     r0, #0
08006f52:  00f05bfb    bl       #0x800760c  ; fetSetStep
08006f56:  40f2e730    movw     r0, #0x3e7
08006f5a:  01f020fc    bl       #0x800879e  ; runIWDGInit_stub
08006f5e:  0746        mov      r7, r0
08006f60:  72b6        cpsid    i
08006f62:  0025        movs     r5, #0
08006f64:  1ee0        b        #0x8006fa4
08006f66:  01f019fc    bl       #0x800879c  ; runFeedIWDG_stub
08006f6a:  4020        movs     r0, #0x40
08006f6c:  1149        ldr      r1, [pc, #0x44]  ; =0x40010c10 GPIOB+0x10
08006f6e:  0860        str      r0, [r1]
08006f70:  0820        movs     r0, #8
08006f72:  02f09df8    bl       #0x80090b0
08006f76:  4ff48000    mov.w    r0, #0x400000
08006f7a:  0e49        ldr      r1, [pc, #0x38]  ; =0x40010c10 GPIOB+0x10
08006f7c:  0860        str      r0, [r1]
08006f7e:  3046        mov      r0, r6
08006f80:  02f096f8    bl       #0x80090b0
08006f84:  01f00afc    bl       #0x800879c  ; runFeedIWDG_stub
08006f88:  0220        movs     r0, #2
08006f8a:  0a49        ldr      r1, [pc, #0x28]  ; =0x40010c10 GPIOB+0x10
08006f8c:  0860        str      r0, [r1]
08006f8e:  0820        movs     r0, #8
08006f90:  02f08ef8    bl       #0x80090b0
08006f94:  4ff08070    mov.w    r0, #0x1000000
08006f98:  0649        ldr      r1, [pc, #0x18]  ; =0x40010c10 GPIOB+0x10
08006f9a:  0860        str      r0, [r1]
08006f9c:  3046        mov      r0, r6
08006f9e:  02f087f8    bl       #0x80090b0
08006fa2:  6d1c        adds     r5, r5, #1
08006fa4:  a542        cmp      r5, r4
08006fa6:  dedb        blt      #0x8006f66
08006fa8:  62b6        cpsie    i
08006faa:  3846        mov      r0, r7
08006fac:  01f0f7fb    bl       #0x800879e  ; runIWDGInit_stub
08006fb0:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
08006fb4:  40010c10    .word  0x40010c10  GPIOB+0x10

; ======== sub_08006fb8
08006fb8:  70b5        push     {r4, r5, r6, lr}
08006fba:  0446        mov      r4, r0
08006fbc:  2048        ldr      r0, [pc, #0x80]  ; =0x20000304 SRAM
08006fbe:  0078        ldrb     r0, [r0]
08006fc0:  2049        ldr      r1, [pc, #0x80]  ; =0x20000305 SRAM
08006fc2:  0978        ldrb     r1, [r1]
08006fc4:  8842        cmp      r0, r1
08006fc6:  2dd1        bne      #0x8007024
08006fc8:  02f054f8    bl       #0x8009074
08006fcc:  1c48        ldr      r0, [pc, #0x70]  ; =0x20000304 SRAM
08006fce:  0078        ldrb     r0, [r0]
08006fd0:  00f01cfb    bl       #0x800760c  ; fetSetStep
08006fd4:  1c48        ldr      r0, [pc, #0x70]  ; =0x20000308 SRAM
08006fd6:  0068        ldr      r0, [r0]
08006fd8:  401c        adds     r0, r0, #1
08006fda:  1b49        ldr      r1, [pc, #0x6c]  ; =0x20000308 SRAM
08006fdc:  0860        str      r0, [r1]
08006fde:  0846        mov      r0, r1
08006fe0:  0068        ldr      r0, [r0]
08006fe2:  0628        cmp      r0, #6
08006fe4:  02d3        blo      #0x8006fec
08006fe6:  0020        movs     r0, #0
08006fe8:  1849        ldr      r1, [pc, #0x60]  ; =0x2000030c SRAM
08006fea:  0860        str      r0, [r1]
08006fec:  1848        ldr      r0, [pc, #0x60]  ; =0x2000034c SRAM
08006fee:  0078        ldrb     r0, [r0]
08006ff0:  0428        cmp      r0, #4
08006ff2:  09d1        bne      #0x8007008
08006ff4:  2546        mov      r5, r4
08006ff6:  04ebd571    add.w    r1, r4, r5, lsr #31
08006ffa:  04eb6100    add.w    r0, r4, r1, asr #1
08006ffe:  2246        mov      r2, r4
08007000:  1449        ldr      r1, [pc, #0x50]  ; =0x8007301 flash
08007002:  02f00bf9    bl       #0x800921c
08007006:  1ae0        b        #0x800703e
08007008:  1148        ldr      r0, [pc, #0x44]  ; =0x2000034c SRAM
0800700a:  0078        ldrb     r0, [r0]
0800700c:  0328        cmp      r0, #3
0800700e:  16d1        bne      #0x800703e
08007010:  2546        mov      r5, r4
08007012:  04ebd571    add.w    r1, r4, r5, lsr #31
08007016:  04eb6100    add.w    r0, r4, r1, asr #1
0800701a:  2246        mov      r2, r4
0800701c:  0d49        ldr      r1, [pc, #0x34]  ; =0x8007301 flash
0800701e:  02f0fdf8    bl       #0x800921c
08007022:  0ce0        b        #0x800703e
08007024:  0948        ldr      r0, [pc, #0x24]  ; =0x2000030c SRAM
08007026:  0068        ldr      r0, [r0]
08007028:  401c        adds     r0, r0, #1
0800702a:  0849        ldr      r1, [pc, #0x20]  ; =0x2000030c SRAM
0800702c:  0860        str      r0, [r1]
0800702e:  0a48        ldr      r0, [pc, #0x28]  ; =0x20000310 SRAM
08007030:  0068        ldr      r0, [r0]
08007032:  401c        adds     r0, r0, #1
08007034:  0849        ldr      r1, [pc, #0x20]  ; =0x20000310 SRAM
08007036:  0860        str      r0, [r1]
08007038:  0020        movs     r0, #0
0800703a:  0349        ldr      r1, [pc, #0xc]  ; =0x20000308 SRAM
0800703c:  0860        str      r0, [r1]
0800703e:  70bd        pop      {r4, r5, r6, pc}
08007040:  20000304    .word  0x20000304  SRAM
08007044:  20000305    .word  0x20000305  SRAM
08007048:  20000308    .word  0x20000308  SRAM
0800704c:  2000030c    .word  0x2000030c  SRAM
08007050:  2000034c    .word  0x2000034c  SRAM
08007054:  08007301    .word  0x08007301  flash
08007058:  20000310    .word  0x20000310  SRAM

; ======== sub_0800705c  called from 80075a4
0800705c:  2de9ff5f    push.w   {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
08007060:  0024        movs     r4, #0
08007062:  43e0        b        #0x80070ec
08007064:  2046        mov      r0, r4
08007066:  02f06ffc    bl       #0x8009948
0800706a:  0746        mov      r7, r0
0800706c:  2249        ldr      r1, [pc, #0x88]  ; =0x40c90fdb float 6.28319
0800706e:  02f0cbfc    bl       #0x8009a08
08007072:  0646        mov      r6, r0
08007074:  4ff08941    mov.w    r1, #0x44800000
08007078:  02f034fb    bl       #0x80096e4
0800707c:  0546        mov      r5, r0
0800707e:  1f48        ldr      r0, [pc, #0x7c]  ; =0x200002f8 SRAM
08007080:  0068        ldr      r0, [r0]
08007082:  02f061fc    bl       #0x8009948
08007086:  0390        str      r0, [sp, #0xc]
08007088:  1d48        ldr      r0, [pc, #0x74]  ; =0x40400000 float 3
0800708a:  01f0cfff    bl       #0x800902c
0800708e:  8246        mov      sl, r0
08007090:  5146        mov      r1, sl
08007092:  4ff08040    mov.w    r0, #0x40000000
08007096:  02f025fb    bl       #0x80096e4
0800709a:  1949        ldr      r1, [pc, #0x64]  ; =0x40400000 float 3
0800709c:  0290        str      r0, [sp, #8]
0800709e:  2846        mov      r0, r5
080070a0:  02f0b2fc    bl       #0x8009a08
080070a4:  0090        str      r0, [sp]
080070a6:  01f0fdfe    bl       #0x8008ea4
080070aa:  8346        mov      fp, r0
080070ac:  1549        ldr      r1, [pc, #0x54]  ; =0x40c00000 float 6
080070ae:  02f019fb    bl       #0x80096e4
080070b2:  8246        mov      sl, r0
080070b4:  2846        mov      r0, r5
080070b6:  01f0f5fe    bl       #0x8008ea4
080070ba:  5146        mov      r1, sl
080070bc:  0190        str      r0, [sp, #4]
080070be:  02f09dfa    bl       #0x80095fc
080070c2:  8146        mov      sb, r0
080070c4:  0299        ldr      r1, [sp, #8]
080070c6:  02f09ffc    bl       #0x8009a08
080070ca:  8046        mov      r8, r0
080070cc:  0399        ldr      r1, [sp, #0xc]
080070ce:  02f09bfc    bl       #0x8009a08
080070d2:  0746        mov      r7, r0
080070d4:  4ff08041    mov.w    r1, #0x40000000
080070d8:  02f004fb    bl       #0x80096e4
080070dc:  0646        mov      r6, r0
080070de:  02f0f7fb    bl       #0x80098d0
080070e2:  00b2        sxth     r0, r0
080070e4:  0849        ldr      r1, [pc, #0x20]  ; =0x20000698 SRAM
080070e6:  21f81400    strh.w   r0, [r1, r4, lsl #1]
080070ea:  641c        adds     r4, r4, #1
080070ec:  b4f5806f    cmp.w    r4, #0x400
080070f0:  b8db        blt      #0x8007064
080070f2:  bde8ff9f    pop.w    {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
080070f6:  0000        .short 0x0000
080070f8:  40c90fdb    .word  0x40c90fdb  float 6.28319
080070fc:  200002f8    .word  0x200002f8  SRAM
08007100:  40400000    .word  0x40400000  float 3
08007104:  40c00000    .word  0x40c00000  float 6
08007108:  20000698    .word  0x20000698  SRAM

; ======== fetInit  called from 8007ad0
0800710c:  00b5        push     {lr}
0800710e:  85b0        sub      sp, #0x14
08007110:  00f09cf9    bl       #0x800744c
08007114:  7348        ldr      r0, [pc, #0x1cc]  ; =0x200002f8 SRAM
08007116:  0068        ldr      r0, [r0]
08007118:  7349        ldr      r1, [pc, #0x1cc]  ; =0x20000300 SRAM
0800711a:  0860        str      r0, [r1]
0800711c:  0020        movs     r0, #0
0800711e:  7349        ldr      r1, [pc, #0x1cc]  ; =0x20000304 SRAM
08007120:  0870        strb     r0, [r1]
08007122:  0320        movs     r0, #3
08007124:  8df81200    strb.w   r0, [sp, #0x12]
08007128:  8020        movs     r0, #0x80
0800712a:  adf81000    strh.w   r0, [sp, #0x10]
0800712e:  1020        movs     r0, #0x10
08007130:  8df81300    strb.w   r0, [sp, #0x13]
08007134:  04a9        add      r1, sp, #0x10
08007136:  6e48        ldr      r0, [pc, #0x1b8]  ; =0x40010800 GPIOA
08007138:  fcf7b1ff    bl       #0x800409e
0800713c:  0120        movs     r0, #1
0800713e:  adf81000    strh.w   r0, [sp, #0x10]
08007142:  1020        movs     r0, #0x10
08007144:  8df81300    strb.w   r0, [sp, #0x13]
08007148:  04a9        add      r1, sp, #0x10
0800714a:  6a48        ldr      r0, [pc, #0x1a8]  ; =0x40010c00 GPIOB
0800714c:  fcf7a7ff    bl       #0x800409e
08007150:  0220        movs     r0, #2
08007152:  adf81000    strh.w   r0, [sp, #0x10]
08007156:  1020        movs     r0, #0x10
08007158:  8df81300    strb.w   r0, [sp, #0x13]
0800715c:  04a9        add      r1, sp, #0x10
0800715e:  6548        ldr      r0, [pc, #0x194]  ; =0x40010c00 GPIOB
08007160:  fcf79dff    bl       #0x800409e
08007164:  4020        movs     r0, #0x40
08007166:  adf81000    strh.w   r0, [sp, #0x10]
0800716a:  1020        movs     r0, #0x10
0800716c:  8df81300    strb.w   r0, [sp, #0x13]
08007170:  04a9        add      r1, sp, #0x10
08007172:  6048        ldr      r0, [pc, #0x180]  ; =0x40010c00 GPIOB
08007174:  fcf793ff    bl       #0x800409e
08007178:  8020        movs     r0, #0x80
0800717a:  adf81000    strh.w   r0, [sp, #0x10]
0800717e:  1020        movs     r0, #0x10
08007180:  8df81300    strb.w   r0, [sp, #0x13]
08007184:  04a9        add      r1, sp, #0x10
08007186:  5b48        ldr      r0, [pc, #0x16c]  ; =0x40010c00 GPIOB
08007188:  fcf789ff    bl       #0x800409e
0800718c:  4ff48070    mov.w    r0, #0x100
08007190:  adf81000    strh.w   r0, [sp, #0x10]
08007194:  1020        movs     r0, #0x10
08007196:  8df81300    strb.w   r0, [sp, #0x13]
0800719a:  04a9        add      r1, sp, #0x10
0800719c:  5548        ldr      r0, [pc, #0x154]  ; =0x40010c00 GPIOB
0800719e:  fcf77eff    bl       #0x800409e
080071a2:  4ff48000    mov.w    r0, #0x400000
080071a6:  5349        ldr      r1, [pc, #0x14c]  ; =0x40010c00 GPIOB
080071a8:  1031        adds     r1, #0x10
080071aa:  0860        str      r0, [r1]
080071ac:  4000        lsls     r0, r0, #1
080071ae:  0860        str      r0, [r1]
080071b0:  4000        lsls     r0, r0, #1
080071b2:  0860        str      r0, [r1]
080071b4:  0121        movs     r1, #1
080071b6:  c012        asrs     r0, r0, #0xb
080071b8:  fcf798fb    bl       #0x80038ec
080071bc:  0121        movs     r1, #1
080071be:  0803        lsls     r0, r1, #0xc
080071c0:  fcf794fb    bl       #0x80038ec
080071c4:  6846        mov      r0, sp
080071c6:  fdf798fd    bl       #0x8004cfa
080071ca:  6020        movs     r0, #0x60
080071cc:  adf80000    strh.w   r0, [sp]
080071d0:  0120        movs     r0, #1
080071d2:  adf80200    strh.w   r0, [sp, #2]
080071d6:  4448        ldr      r0, [pc, #0x110]  ; =0x20000300 SRAM
080071d8:  0068        ldr      r0, [r0]
080071da:  80b2        uxth     r0, r0
080071dc:  adf80600    strh.w   r0, [sp, #6]
080071e0:  0220        movs     r0, #2
080071e2:  adf80800    strh.w   r0, [sp, #8]
080071e6:  6946        mov      r1, sp
080071e8:  4348        ldr      r0, [pc, #0x10c]  ; =0x40000400 TIM3
080071ea:  fdf781fc    bl       #0x8004af0
080071ee:  0821        movs     r1, #8
080071f0:  4148        ldr      r0, [pc, #0x104]  ; =0x40000400 TIM3
080071f2:  fdf7cffc    bl       #0x8004b94
080071f6:  6946        mov      r1, sp
080071f8:  3f48        ldr      r0, [pc, #0xfc]  ; =0x40000400 TIM3
080071fa:  fdf7d9fc    bl       #0x8004bb0
080071fe:  0821        movs     r1, #8
08007200:  3d48        ldr      r0, [pc, #0xf4]  ; =0x40000400 TIM3
08007202:  fdf725fd    bl       #0x8004c50
08007206:  6946        mov      r1, sp
08007208:  3b48        ldr      r0, [pc, #0xec]  ; =0x40000400 TIM3
0800720a:  fdf72bfd    bl       #0x8004c64
0800720e:  0821        movs     r1, #8
08007210:  3948        ldr      r0, [pc, #0xe4]  ; =0x40000400 TIM3
08007212:  fdf765fd    bl       #0x8004ce0
08007216:  0121        movs     r1, #1
08007218:  3748        ldr      r0, [pc, #0xdc]  ; =0x40000400 TIM3
0800721a:  fdf7e7fb    bl       #0x80049ec
0800721e:  6846        mov      r0, sp
08007220:  fdf76bfd    bl       #0x8004cfa
08007224:  6020        movs     r0, #0x60
08007226:  adf80000    strh.w   r0, [sp]
0800722a:  0120        movs     r0, #1
0800722c:  adf80200    strh.w   r0, [sp, #2]
08007230:  2d48        ldr      r0, [pc, #0xb4]  ; =0x20000300 SRAM
08007232:  0068        ldr      r0, [r0]
08007234:  80b2        uxth     r0, r0
08007236:  adf80600    strh.w   r0, [sp, #6]
0800723a:  0020        movs     r0, #0
0800723c:  adf80800    strh.w   r0, [sp, #8]
08007240:  6946        mov      r1, sp
08007242:  2e48        ldr      r0, [pc, #0xb8]  ; =0x40000800 TIM4
08007244:  fdf7fefb    bl       #0x8004a44
08007248:  0821        movs     r1, #8
0800724a:  2c48        ldr      r0, [pc, #0xb0]  ; =0x40000800 TIM4
0800724c:  fdf746fc    bl       #0x8004adc
08007250:  6946        mov      r1, sp
08007252:  2a48        ldr      r0, [pc, #0xa8]  ; =0x40000800 TIM4
08007254:  fdf74cfc    bl       #0x8004af0
08007258:  0821        movs     r1, #8
0800725a:  2848        ldr      r0, [pc, #0xa0]  ; =0x40000800 TIM4
0800725c:  fdf79afc    bl       #0x8004b94
08007260:  6946        mov      r1, sp
08007262:  2648        ldr      r0, [pc, #0x98]  ; =0x40000800 TIM4
08007264:  fdf7a4fc    bl       #0x8004bb0
08007268:  0821        movs     r1, #8
0800726a:  2448        ldr      r0, [pc, #0x90]  ; =0x40000800 TIM4
0800726c:  fdf7f0fc    bl       #0x8004c50
08007270:  0121        movs     r1, #1
08007272:  2248        ldr      r0, [pc, #0x88]  ; =0x40000800 TIM4
08007274:  fdf7bafb    bl       #0x80049ec
08007278:  0121        movs     r1, #1
0800727a:  2048        ldr      r0, [pc, #0x80]  ; =0x40000800 TIM4
0800727c:  fdf7c5fb    bl       #0x8004a0a
08007280:  0121        movs     r1, #1
08007282:  1d48        ldr      r0, [pc, #0x74]  ; =0x40000400 TIM3
08007284:  fdf7c1fb    bl       #0x8004a0a
08007288:  0020        movs     r0, #0
0800728a:  1c49        ldr      r1, [pc, #0x70]  ; =0x40000800 TIM4
0800728c:  2431        adds     r1, #0x24
0800728e:  0880        strh     r0, [r1]
08007290:  1949        ldr      r1, [pc, #0x64]  ; =0x40000400 TIM3
08007292:  2431        adds     r1, #0x24
08007294:  0880        strh     r0, [r1]
08007296:  0320        movs     r0, #3
08007298:  8df81200    strb.w   r0, [sp, #0x12]
0800729c:  4020        movs     r0, #0x40
0800729e:  adf81000    strh.w   r0, [sp, #0x10]
080072a2:  1820        movs     r0, #0x18
080072a4:  8df81300    strb.w   r0, [sp, #0x13]
080072a8:  04a9        add      r1, sp, #0x10
080072aa:  1248        ldr      r0, [pc, #0x48]  ; =0x40010c00 GPIOB
080072ac:  fcf7f7fe    bl       #0x800409e
080072b0:  8020        movs     r0, #0x80
080072b2:  adf81000    strh.w   r0, [sp, #0x10]
080072b6:  1820        movs     r0, #0x18
080072b8:  8df81300    strb.w   r0, [sp, #0x13]
080072bc:  04a9        add      r1, sp, #0x10
080072be:  0d48        ldr      r0, [pc, #0x34]  ; =0x40010c00 GPIOB
080072c0:  fcf7edfe    bl       #0x800409e
080072c4:  4ff48070    mov.w    r0, #0x100
080072c8:  adf81000    strh.w   r0, [sp, #0x10]
080072cc:  1820        movs     r0, #0x18
080072ce:  8df81300    strb.w   r0, [sp, #0x13]
080072d2:  04a9        add      r1, sp, #0x10
080072d4:  0748        ldr      r0, [pc, #0x1c]  ; =0x40010c00 GPIOB
080072d6:  fcf7e2fe    bl       #0x800409e
080072da:  0020        movs     r0, #0
080072dc:  00f096f9    bl       #0x800760c  ; fetSetStep
080072e0:  05b0        add      sp, #0x14
080072e2:  00bd        pop      {pc}
080072e4:  200002f8    .word  0x200002f8  SRAM
080072e8:  20000300    .word  0x20000300  SRAM
080072ec:  20000304    .word  0x20000304  SRAM
080072f0:  40010800    .word  0x40010800  GPIOA
080072f4:  40010c00    .word  0x40010c00  GPIOB
080072f8:  40000400    .word  0x40000400  TIM3
080072fc:  40000800    .word  0x40000800  TIM4

; ======== sub_08007300
08007300:  70b5        push     {r4, r5, r6, lr}
08007302:  0446        mov      r4, r0
08007304:  0a48        ldr      r0, [pc, #0x28]  ; =0x20000305 SRAM
08007306:  0078        ldrb     r0, [r0]
08007308:  00f080f9    bl       #0x800760c  ; fetSetStep
0800730c:  2046        mov      r0, r4
0800730e:  e117        asrs     r1, r4, #0x1f
08007310:  04eb9171    add.w    r1, r4, r1, lsr #30
08007314:  04eba105    add.w    r5, r4, r1, asr #2
08007318:  b5f5004f    cmp.w    r5, #0x8000
0800731c:  01db        blt      #0x8007322
0800731e:  47f6ff75    movw     r5, #0x7fff
08007322:  2246        mov      r2, r4
08007324:  0349        ldr      r1, [pc, #0xc]  ; =0x8007301 flash
08007326:  2846        mov      r0, r5
08007328:  01f078ff    bl       #0x800921c
0800732c:  70bd        pop      {r4, r5, r6, pc}
0800732e:  0000        .short 0x0000
08007330:  20000305    .word  0x20000305  SRAM
08007334:  08007301    .word  0x08007301  flash
08007338:  4604b570    .word  0x4604b570  float 8493.36
0800733c:  6d814806    .word  0x6d814806  
08007340:  f0024620    .word  0xf0024620  
08007344:  4605fb61    .word  0x4605fb61  float 8574.84
08007348:  517cf04f    .word  0x517cf04f  
0800734c:  fb5cf002    .word  0xfb5cf002  
08007350:  60084902    .word  0x60084902  
08007354:  0000bd70    .word  0x0000bd70  
08007358:  200005d8    .word  0x200005d8  SRAM
0800735c:  20000320    .word  0x20000320  SRAM

; ======== sub_08007360  called from 80089ce
08007360:  2de9f047    push.w   {r4, r5, r6, r7, r8, sb, sl, lr}
08007364:  0446        mov      r4, r0
08007366:  1148        ldr      r0, [pc, #0x44]  ; =0x200002f8 SRAM
08007368:  0068        ldr      r0, [r0]
0800736a:  02f0edfa    bl       #0x8009948
0800736e:  8046        mov      r8, r0
08007370:  2046        mov      r0, r4
08007372:  02f0e9fa    bl       #0x8009948
08007376:  8146        mov      sb, r0
08007378:  0d48        ldr      r0, [pc, #0x34]  ; =0x200005d8 SRAM
0800737a:  d0f8bc10    ldr.w    r1, [r0, #0xbc]
0800737e:  4846        mov      r0, sb
08007380:  02f042fb    bl       #0x8009a08
08007384:  0746        mov      r7, r0
08007386:  0a48        ldr      r0, [pc, #0x28]  ; =0x200005d8 SRAM
08007388:  816d        ldr      r1, [r0, #0x58]
0800738a:  3846        mov      r0, r7
0800738c:  02f03cfb    bl       #0x8009a08
08007390:  0646        mov      r6, r0
08007392:  4ff07c51    mov.w    r1, #0x3f000000
08007396:  02f037fb    bl       #0x8009a08
0800739a:  0546        mov      r5, r0
0800739c:  4146        mov      r1, r8
0800739e:  02f0a1f9    bl       #0x80096e4
080073a2:  0449        ldr      r1, [pc, #0x10]  ; =0x20000320 SRAM
080073a4:  0860        str      r0, [r1]
080073a6:  bde8f087    pop.w    {r4, r5, r6, r7, r8, sb, sl, pc}
080073aa:  0000        .short 0x0000
080073ac:  200002f8    .word  0x200002f8  SRAM
080073b0:  200005d8    .word  0x200005d8  SRAM
080073b4:  20000320    .word  0x20000320  SRAM

; ======== sub_080073b8  called from 8007546
080073b8:  3eb5        push     {r1, r2, r3, r4, r5, lr}
080073ba:  0446        mov      r4, r0
080073bc:  6846        mov      r0, sp
080073be:  fdf7f9fc    bl       #0x8004db4
080073c2:  0120        movs     r0, #1
080073c4:  adf80000    strh.w   r0, [sp]
080073c8:  601e        subs     r0, r4, #1
080073ca:  80b2        uxth     r0, r0
080073cc:  adf80400    strh.w   r0, [sp, #4]
080073d0:  2020        movs     r0, #0x20
080073d2:  adf80200    strh.w   r0, [sp, #2]
080073d6:  6946        mov      r1, sp
080073d8:  0d48        ldr      r0, [pc, #0x34]  ; =0x40000400 TIM3
080073da:  fdf799fc    bl       #0x8004d10
080073de:  6846        mov      r0, sp
080073e0:  fdf7e8fc    bl       #0x8004db4
080073e4:  0120        movs     r0, #1
080073e6:  adf80000    strh.w   r0, [sp]
080073ea:  601e        subs     r0, r4, #1
080073ec:  80b2        uxth     r0, r0
080073ee:  adf80400    strh.w   r0, [sp, #4]
080073f2:  2020        movs     r0, #0x20
080073f4:  adf80200    strh.w   r0, [sp, #2]
080073f8:  6946        mov      r1, sp
080073fa:  0648        ldr      r0, [pc, #0x18]  ; =0x40000800 TIM4
080073fc:  fdf788fc    bl       #0x8004d10
08007400:  0020        movs     r0, #0
08007402:  0449        ldr      r1, [pc, #0x10]  ; =0x40000800 TIM4
08007404:  2431        adds     r1, #0x24
08007406:  0880        strh     r0, [r1]
08007408:  0149        ldr      r1, [pc, #4]  ; =0x40000400 TIM3
0800740a:  2431        adds     r1, #0x24
0800740c:  0880        strh     r0, [r1]
0800740e:  3ebd        pop      {r1, r2, r3, r4, r5, pc}
08007410:  40000400    .word  0x40000400  TIM3
08007414:  40000800    .word  0x40000800  TIM4

; ======== sub_08007418  called from 8007658,80086ae,80076b8,8007dd4
08007418:  40b1        cbz      r0, #0x800742c
0800741a:  0121        movs     r1, #1
0800741c:  084a        ldr      r2, [pc, #0x20]  ; =0x42210000 bit-band GPIOA+0x0 bit 0
0800741e:  d167        str      r1, [r2, #0x7c]
08007420:  084a        ldr      r2, [pc, #0x20]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
08007422:  d160        str      r1, [r2, #0xc]
08007424:  d161        str      r1, [r2, #0x1c]
08007426:  084a        ldr      r2, [pc, #0x20]  ; =0x20000319 SRAM
08007428:  1170        strb     r1, [r2]
0800742a:  07e0        b        #0x800743c
0800742c:  0021        movs     r1, #0
0800742e:  044a        ldr      r2, [pc, #0x10]  ; =0x42210000 bit-band GPIOA+0x0 bit 0
08007430:  d167        str      r1, [r2, #0x7c]
08007432:  044a        ldr      r2, [pc, #0x10]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
08007434:  d160        str      r1, [r2, #0xc]
08007436:  d161        str      r1, [r2, #0x1c]
08007438:  034a        ldr      r2, [pc, #0xc]  ; =0x20000319 SRAM
0800743a:  1170        strb     r1, [r2]
0800743c:  7047        bx       lr
0800743e:  0000        .short 0x0000
08007440:  42210000    .word  0x42210000  bit-band GPIOA+0x0 bit 0
08007444:  42218000    .word  0x42218000  bit-band GPIOB+0x0 bit 0
08007448:  20000319    .word  0x20000319  SRAM

; ======== sub_0800744c  called from 8006e32,8007110
0800744c:  2de9f05f    push.w   {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
08007450:  5648        ldr      r0, [pc, #0x158]  ; =0x200005d8 SRAM
08007452:  446d        ldr      r4, [r0, #0x54]
08007454:  456c        ldr      r5, [r0, #0x44]
08007456:  866c        ldr      r6, [r0, #0x48]
08007458:  d0f84c90    ldr.w    sb, [r0, #0x4c]
0800745c:  d0f87ca0    ldr.w    sl, [r0, #0x7c]
08007460:  d0f8b8b0    ldr.w    fp, [r0, #0xb8]
08007464:  4ff08541    mov.w    r1, #0x42800000
08007468:  2046        mov      r0, r4
0800746a:  02f099fb    bl       #0x8009ba0
0800746e:  02d2        bhs      #0x8007476
08007470:  4ff08544    mov.w    r4, #0x42800000
08007474:  07e0        b        #0x8007486
08007476:  4ff08141    mov.w    r1, #0x40800000
0800747a:  2046        mov      r0, r4
0800747c:  02f090fa    bl       #0x80099a0
08007480:  01d2        bhs      #0x8007486
08007482:  4ff08144    mov.w    r4, #0x40800000
08007486:  2846        mov      r0, r5
08007488:  02f08cf8    bl       #0x80095a4
0800748c:  0746        mov      r7, r0
0800748e:  0022        movs     r2, #0
08007490:  474b        ldr      r3, [pc, #0x11c]  ; =0x40080000 float 2.125
08007492:  02f051f8    bl       #0x8009538
08007496:  01d2        bhs      #0x800749c
08007498:  464d        ldr      r5, [pc, #0x118]  ; =0x40400000 float 3
0800749a:  09e0        b        #0x80074b0
0800749c:  2846        mov      r0, r5
0800749e:  02f081f8    bl       #0x80095a4
080074a2:  0746        mov      r7, r0
080074a4:  444a        ldr      r2, [pc, #0x110]  ; =0x9999999a 
080074a6:  454b        ldr      r3, [pc, #0x114]  ; =0x3fb99999 float 1.45
080074a8:  01f0b6ff    bl       #0x8009418
080074ac:  00d2        bhs      #0x80074b0
080074ae:  444d        ldr      r5, [pc, #0x110]  ; =0x3dcccccd 
080074b0:  4ff08841    mov.w    r1, #0x44000000
080074b4:  3046        mov      r0, r6
080074b6:  02f073fb    bl       #0x8009ba0
080074ba:  02d2        bhs      #0x80074c2
080074bc:  4ff08846    mov.w    r6, #0x44000000
080074c0:  07e0        b        #0x80074d2
080074c2:  4ff07e51    mov.w    r1, #0x3f800000
080074c6:  3046        mov      r0, r6
080074c8:  02f06afa    bl       #0x80099a0
080074cc:  01d2        bhs      #0x80074d2
080074ce:  4ff07e56    mov.w    r6, #0x3f800000
080074d2:  4ff08841    mov.w    r1, #0x44000000
080074d6:  4846        mov      r0, sb
080074d8:  02f062fb    bl       #0x8009ba0
080074dc:  02d2        bhs      #0x80074e4
080074de:  4ff08849    mov.w    sb, #0x44000000
080074e2:  07e0        b        #0x80074f4
080074e4:  4ff07e51    mov.w    r1, #0x3f800000
080074e8:  4846        mov      r0, sb
080074ea:  02f059fa    bl       #0x80099a0
080074ee:  01d2        bhs      #0x80074f4
080074f0:  4ff07e59    mov.w    sb, #0x3f800000
080074f4:  0021        movs     r1, #0
080074f6:  5046        mov      r0, sl
080074f8:  02f052fb    bl       #0x8009ba0
080074fc:  02d2        bhs      #0x8007504
080074fe:  4ff07e5a    mov.w    sl, #0x3f800000
08007502:  01e0        b        #0x8007508
08007504:  4ff0000a    mov.w    sl, #0
08007508:  0021        movs     r1, #0
0800750a:  5846        mov      r0, fp
0800750c:  02f048fa    bl       #0x80099a0
08007510:  01d8        bhi      #0x8007516
08007512:  dff8b0b0    ldr.w    fp, [pc, #0xb0]  ; =0x43b40000 float 360
08007516:  2c49        ldr      r1, [pc, #0xb0]  ; =0x447a0000 float 1000
08007518:  2046        mov      r0, r4
0800751a:  02f075fa    bl       #0x8009a08
0800751e:  8046        mov      r8, r0
08007520:  4ff08041    mov.w    r1, #0x40000000
08007524:  02f070fa    bl       #0x8009a08
08007528:  0746        mov      r7, r0
0800752a:  02f0d1f9    bl       #0x80098d0
0800752e:  2749        ldr      r1, [pc, #0x9c]  ; =0x200002ec SRAM
08007530:  0860        str      r0, [r1]
08007532:  2748        ldr      r0, [pc, #0x9c]  ; =0x20000014 SRAM
08007534:  0068        ldr      r0, [r0]
08007536:  4008        lsrs     r0, r0, #1
08007538:  0968        ldr      r1, [r1]
0800753a:  b0fbf1f0    udiv     r0, r0, r1
0800753e:  2549        ldr      r1, [pc, #0x94]  ; =0x200002f8 SRAM
08007540:  0860        str      r0, [r1]
08007542:  0846        mov      r0, r1
08007544:  0068        ldr      r0, [r0]
08007546:  fff737ff    bl       #0x80073b8
0800754a:  3046        mov      r0, r6
0800754c:  02f0c0f9    bl       #0x80098d0
08007550:  00b2        sxth     r0, r0
08007552:  2149        ldr      r1, [pc, #0x84]  ; =0x200002f4 SRAM
08007554:  0880        strh     r0, [r1]
08007556:  4846        mov      r0, sb
08007558:  02f0baf9    bl       #0x80098d0
0800755c:  00b2        sxth     r0, r0
0800755e:  1f49        ldr      r1, [pc, #0x7c]  ; =0x200002f6 SRAM
08007560:  0880        strh     r0, [r1]
08007562:  5046        mov      r0, sl
08007564:  02f0b4f9    bl       #0x80098d0
08007568:  40b2        sxtb     r0, r0
0800756a:  1d49        ldr      r1, [pc, #0x74]  ; =0x20000318 SRAM
0800756c:  0870        strb     r0, [r1]
0800756e:  1649        ldr      r1, [pc, #0x58]  ; =0x447a0000 float 1000
08007570:  5846        mov      r0, fp
08007572:  02f0b7f8    bl       #0x80096e4
08007576:  8046        mov      r8, r0
08007578:  0c48        ldr      r0, [pc, #0x30]  ; =0x200005d8 SRAM
0800757a:  816d        ldr      r1, [r0, #0x58]
0800757c:  4046        mov      r0, r8
0800757e:  02f043fa    bl       #0x8009a08
08007582:  0746        mov      r7, r0
08007584:  4ff07c51    mov.w    r1, #0x3f000000
08007588:  02f03efa    bl       #0x8009a08
0800758c:  1549        ldr      r1, [pc, #0x54]  ; =0x20000324 SRAM
0800758e:  0860        str      r0, [r1]
08007590:  0648        ldr      r0, [pc, #0x18]  ; =0x200005d8 SRAM
08007592:  4465        str      r4, [r0, #0x54]
08007594:  4564        str      r5, [r0, #0x44]
08007596:  8664        str      r6, [r0, #0x48]
08007598:  c0f84c90    str.w    sb, [r0, #0x4c]
0800759c:  c0f87ca0    str.w    sl, [r0, #0x7c]
080075a0:  c0f8b8b0    str.w    fp, [r0, #0xb8]
080075a4:  fff75afd    bl       #0x800705c
080075a8:  bde8f09f    pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
080075ac:  200005d8    .word  0x200005d8  SRAM
080075b0:  40080000    .word  0x40080000  float 2.125
080075b4:  40400000    .word  0x40400000  float 3
080075b8:  9999999a    .word  0x9999999a  
080075bc:  3fb99999    .word  0x3fb99999  float 1.45
080075c0:  3dcccccd    .word  0x3dcccccd  
080075c4:  43b40000    .word  0x43b40000  float 360
080075c8:  447a0000    .word  0x447a0000  float 1000
080075cc:  200002ec    .word  0x200002ec  SRAM
080075d0:  20000014    .word  0x20000014  SRAM
080075d4:  200002f8    .word  0x200002f8  SRAM
080075d8:  200002f4    .word  0x200002f4  SRAM
080075dc:  200002f6    .word  0x200002f6  SRAM
080075e0:  20000318    .word  0x20000318  SRAM
080075e4:  20000324    .word  0x20000324  SRAM

; ======== fetSetDutyCycle  called from 80086f2,8008664,8004e14,8004e3e,8008c10,80088a0,80089f4,8005bee
080075e8:  0649        ldr      r1, [pc, #0x18]  ; =0x200002f8 SRAM
080075ea:  0968        ldr      r1, [r1]
080075ec:  8842        cmp      r0, r1
080075ee:  02dd        ble      #0x80075f6
080075f0:  0449        ldr      r1, [pc, #0x10]  ; =0x200002f8 SRAM
080075f2:  0868        ldr      r0, [r1]
080075f4:  02e0        b        #0x80075fc
080075f6:  0028        cmp      r0, #0
080075f8:  00da        bge      #0x80075fc
080075fa:  0020        movs     r0, #0
080075fc:  0249        ldr      r1, [pc, #8]  ; =0x20000300 SRAM
080075fe:  0860        str      r0, [r1]
08007600:  7047        bx       lr
08007602:  0000        .short 0x0000
08007604:  200002f8    .word  0x200002f8  SRAM
08007608:  20000300    .word  0x20000300  SRAM

; ======== fetSetStep  called from 8006f52,8007308,8004ec0,8007dde,8007ce2,8005c88,80072dc,8006fd0
0800760c:  10b5        push     {r4, lr}
0800760e:  0446        mov      r4, r0
08007610:  72b6        cpsid    i
08007612:  01f063fd    bl       #0x80090dc
08007616:  1949        ldr      r1, [pc, #0x64]  ; =0x20000314 SRAM
08007618:  0860        str      r0, [r1]
0800761a:  62b6        cpsie    i
0800761c:  601c        adds     r0, r4, #1
0800761e:  1849        ldr      r1, [pc, #0x60]  ; =0x20000305 SRAM
08007620:  0870        strb     r0, [r1]
08007622:  0846        mov      r0, r1
08007624:  0078        ldrb     r0, [r0]
08007626:  0628        cmp      r0, #6
08007628:  01dd        ble      #0x800762e
0800762a:  0120        movs     r0, #1
0800762c:  0870        strb     r0, [r1]
0800762e:  1548        ldr      r0, [pc, #0x54]  ; =0x2000023c SRAM
08007630:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08007634:  1449        ldr      r1, [pc, #0x50]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
08007636:  c866        str      r0, [r1, #0x6c]
08007638:  1448        ldr      r0, [pc, #0x50]  ; =0x20000274 SRAM
0800763a:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
0800763e:  c867        str      r0, [r1, #0x7c]
08007640:  1348        ldr      r0, [pc, #0x4c]  ; =0x200002ac SRAM
08007642:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08007646:  1049        ldr      r1, [pc, #0x40]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
08007648:  8c31        adds     r1, #0x8c
0800764a:  0860        str      r0, [r1]
0800764c:  1148        ldr      r0, [pc, #0x44]  ; =0x20000318 SRAM
0800764e:  0078        ldrb     r0, [r0]
08007650:  20b1        cbz      r0, #0x800765c
08007652:  1148        ldr      r0, [pc, #0x44]  ; =0x20000319 SRAM
08007654:  90f90000    ldrsb.w  r0, [r0]
08007658:  fff7defe    bl       #0x8007418
0800765c:  0f48        ldr      r0, [pc, #0x3c]  ; =0x20000258 SRAM
0800765e:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08007662:  0f49        ldr      r1, [pc, #0x3c]  ; =0x40010810 GPIOA+0x10
08007664:  0860        str      r0, [r1]
08007666:  0f48        ldr      r0, [pc, #0x3c]  ; =0x20000290 SRAM
08007668:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
0800766c:  0e49        ldr      r1, [pc, #0x38]  ; =0x40010c10 GPIOB+0x10
0800766e:  0860        str      r0, [r1]
08007670:  0e48        ldr      r0, [pc, #0x38]  ; =0x200002c8 SRAM
08007672:  50f82400    ldr.w    r0, [r0, r4, lsl #2]
08007676:  0860        str      r0, [r1]
08007678:  10bd        pop      {r4, pc}
0800767a:  0000        .short 0x0000
0800767c:  20000314    .word  0x20000314  SRAM
08007680:  20000305    .word  0x20000305  SRAM
08007684:  2000023c    .word  0x2000023c  SRAM
08007688:  42218000    .word  0x42218000  bit-band GPIOB+0x0 bit 0
0800768c:  20000274    .word  0x20000274  SRAM
08007690:  200002ac    .word  0x200002ac  SRAM
08007694:  20000318    .word  0x20000318  SRAM
08007698:  20000319    .word  0x20000319  SRAM
0800769c:  20000258    .word  0x20000258  SRAM
080076a0:  40010810    .word  0x40010810  GPIOA+0x10
080076a4:  20000290    .word  0x20000290  SRAM
080076a8:  40010c10    .word  0x40010c10  GPIOB+0x10
080076ac:  200002c8    .word  0x200002c8  SRAM

; ======== fetStartCommutation  called from 8004e4a,8008bf2,8007d88,8005c12
080076b0:  2de9f041    push.w   {r4, r5, r6, r7, r8, lr}
080076b4:  0446        mov      r4, r0
080076b6:  0020        movs     r0, #0
080076b8:  fff7aefe    bl       #0x8007418
080076bc:  2648        ldr      r0, [pc, #0x98]  ; =0x200002f8 SRAM
080076be:  0068        ldr      r0, [r0]
080076c0:  02f042f9    bl       #0x8009948
080076c4:  0646        mov      r6, r0
080076c6:  2549        ldr      r1, [pc, #0x94]  ; =0x200005d8 SRAM
080076c8:  486c        ldr      r0, [r1, #0x44]
080076ca:  2549        ldr      r1, [pc, #0x94]  ; =0x20000394 SRAM
080076cc:  0968        ldr      r1, [r1]
080076ce:  02f009f8    bl       #0x80096e4
080076d2:  0746        mov      r7, r0
080076d4:  3146        mov      r1, r6
080076d6:  02f097f9    bl       #0x8009a08
080076da:  0546        mov      r5, r0
080076dc:  02f0f8f8    bl       #0x80098d0
080076e0:  2049        ldr      r1, [pc, #0x80]  ; =0x200002f0 SRAM
080076e2:  0860        str      r0, [r1]
080076e4:  1c48        ldr      r0, [pc, #0x70]  ; =0x200002f8 SRAM
080076e6:  0068        ldr      r0, [r0]
080076e8:  02f02ef9    bl       #0x8009948
080076ec:  0646        mov      r6, r0
080076ee:  1c48        ldr      r0, [pc, #0x70]  ; =0x20000394 SRAM
080076f0:  0168        ldr      r1, [r0]
080076f2:  1d48        ldr      r0, [pc, #0x74]  ; =0x3c23d70a 
080076f4:  01f0f6ff    bl       #0x80096e4
080076f8:  0746        mov      r7, r0
080076fa:  3146        mov      r1, r6
080076fc:  02f084f9    bl       #0x8009a08
08007700:  0546        mov      r5, r0
08007702:  02f0e5f8    bl       #0x80098d0
08007706:  1749        ldr      r1, [pc, #0x5c]  ; =0x200002f0 SRAM
08007708:  0860        str      r0, [r1]
0800770a:  1848        ldr      r0, [pc, #0x60]  ; =0x20000034 SRAM
0800770c:  0568        ldr      r5, [r0]
0800770e:  05ebd571    add.w    r1, r5, r5, lsr #31
08007712:  4810        asrs     r0, r1, #1
08007714:  fef7daf9    bl       #0x8005acc
08007718:  1548        ldr      r0, [pc, #0x54]  ; =0x200003c0 SRAM
0800771a:  0068        ldr      r0, [r0]
0800771c:  1549        ldr      r1, [pc, #0x54]  ; =0x20000060 SRAM
0800771e:  0860        str      r0, [r1]
08007720:  1048        ldr      r0, [pc, #0x40]  ; =0x200002f0 SRAM
08007722:  0068        ldr      r0, [r0]
08007724:  1449        ldr      r1, [pc, #0x50]  ; =0x20000300 SRAM
08007726:  0860        str      r0, [r1]
08007728:  0846        mov      r0, r1
0800772a:  0068        ldr      r0, [r0]
0800772c:  fdf72cff    bl       #0x8005588  ; _fetSetDutyCycle
08007730:  0020        movs     r0, #0
08007732:  1249        ldr      r1, [pc, #0x48]  ; =0x20000054 SRAM
08007734:  0860        str      r0, [r1]
08007736:  1249        ldr      r1, [pc, #0x48]  ; =0x20000308 SRAM
08007738:  0860        str      r0, [r1]
0800773a:  1249        ldr      r1, [pc, #0x48]  ; =0x2000030c SRAM
0800773c:  0860        str      r0, [r1]
0800773e:  1249        ldr      r1, [pc, #0x48]  ; =0x20000310 SRAM
08007740:  0860        str      r0, [r1]
08007742:  1248        ldr      r0, [pc, #0x48]  ; =0x20000305 SRAM
08007744:  0470        strb     r4, [r0]
08007746:  1248        ldr      r0, [pc, #0x48]  ; =0x20000064 SRAM
08007748:  0268        ldr      r2, [r0]
0800774a:  1249        ldr      r1, [pc, #0x48]  ; =0x8007301 flash
0800774c:  0020        movs     r0, #0
0800774e:  01f065fd    bl       #0x800921c
08007752:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
08007756:  0000        .short 0x0000
08007758:  200002f8    .word  0x200002f8  SRAM
0800775c:  200005d8    .word  0x200005d8  SRAM
08007760:  20000394    .word  0x20000394  SRAM
08007764:  200002f0    .word  0x200002f0  SRAM
08007768:  3c23d70a    .word  0x3c23d70a  
0800776c:  20000034    .word  0x20000034  SRAM
08007770:  200003c0    .word  0x200003c0  SRAM
08007774:  20000060    .word  0x20000060  SRAM
08007778:  20000300    .word  0x20000300  SRAM
0800777c:  20000054    .word  0x20000054  SRAM
08007780:  20000308    .word  0x20000308  SRAM
08007784:  2000030c    .word  0x2000030c  SRAM
08007788:  20000310    .word  0x20000310  SRAM
0800778c:  20000305    .word  0x20000305  SRAM
08007790:  20000064    .word  0x20000064  SRAM
08007794:  08007301    .word  0x08007301  flash

; ======== sub_08007798  called from 8004716
08007798:  2de9fe4f    push.w   {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0800779c:  7948        ldr      r0, [pc, #0x1e4]  ; =0x2000034c SRAM
0800779e:  0078        ldrb     r0, [r0]
080077a0:  0428        cmp      r0, #4
080077a2:  7cd1        bne      #0x800789e
080077a4:  0120        movs     r0, #1
080077a6:  7849        ldr      r1, [pc, #0x1e0]  ; =0x42210000 bit-band GPIOA+0x0 bit 0
080077a8:  c867        str      r0, [r1, #0x7c]
080077aa:  7849        ldr      r1, [pc, #0x1e0]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
080077ac:  c860        str      r0, [r1, #0xc]
080077ae:  c861        str      r0, [r1, #0x1c]
080077b0:  c866        str      r0, [r1, #0x6c]
080077b2:  c867        str      r0, [r1, #0x7c]
080077b4:  7549        ldr      r1, [pc, #0x1d4]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
080077b6:  8c31        adds     r1, #0x8c
080077b8:  0860        str      r0, [r1]
080077ba:  7548        ldr      r0, [pc, #0x1d4]  ; =0x2000032c SRAM
080077bc:  0168        ldr      r1, [r0]
080077be:  7548        ldr      r0, [pc, #0x1d4]  ; =0x20000320 SRAM
080077c0:  0068        ldr      r0, [r0]
080077c2:  02f0e1fa    bl       #0x8009d88
080077c6:  8046        mov      r8, r0
080077c8:  7348        ldr      r0, [pc, #0x1cc]  ; =0x200005d8 SRAM
080077ca:  d0f8b010    ldr.w    r1, [r0, #0xb0]
080077ce:  4046        mov      r0, r8
080077d0:  02f01af9    bl       #0x8009a08
080077d4:  0546        mov      r5, r0
080077d6:  7148        ldr      r0, [pc, #0x1c4]  ; =0x20000324 SRAM
080077d8:  0168        ldr      r1, [r0]
080077da:  2846        mov      r0, r5
080077dc:  02f0e0f9    bl       #0x8009ba0
080077e0:  02d2        bhs      #0x80077e8
080077e2:  6e48        ldr      r0, [pc, #0x1b8]  ; =0x20000324 SRAM
080077e4:  0568        ldr      r5, [r0]
080077e6:  0ce0        b        #0x8007802
080077e8:  6c48        ldr      r0, [pc, #0x1b0]  ; =0x20000324 SRAM
080077ea:  0068        ldr      r0, [r0]
080077ec:  80f00046    eor      r6, r0, #0x80000000
080077f0:  2946        mov      r1, r5
080077f2:  3046        mov      r0, r6
080077f4:  02f0d4f9    bl       #0x8009ba0
080077f8:  03d2        bhs      #0x8007802
080077fa:  6848        ldr      r0, [pc, #0x1a0]  ; =0x20000324 SRAM
080077fc:  0068        ldr      r0, [r0]
080077fe:  80f00045    eor      r5, r0, #0x80000000
08007802:  2946        mov      r1, r5
08007804:  6248        ldr      r0, [pc, #0x188]  ; =0x2000032c SRAM
08007806:  0068        ldr      r0, [r0]
08007808:  01f0f8fe    bl       #0x80095fc
0800780c:  6049        ldr      r1, [pc, #0x180]  ; =0x2000032c SRAM
0800780e:  0860        str      r0, [r1]
08007810:  6348        ldr      r0, [pc, #0x18c]  ; =0x20000330 SRAM
08007812:  0168        ldr      r1, [r0]
08007814:  2846        mov      r0, r5
08007816:  02f0b7fa    bl       #0x8009d88
0800781a:  0746        mov      r7, r0
0800781c:  5e48        ldr      r0, [pc, #0x178]  ; =0x200005d8 SRAM
0800781e:  d0f8b410    ldr.w    r1, [r0, #0xb4]
08007822:  3846        mov      r0, r7
08007824:  02f0f0f8    bl       #0x8009a08
08007828:  0646        mov      r6, r0
0800782a:  5948        ldr      r0, [pc, #0x164]  ; =0x2000032c SRAM
0800782c:  0168        ldr      r1, [r0]
0800782e:  3046        mov      r0, r6
08007830:  01f0e4fe    bl       #0x80095fc
08007834:  5649        ldr      r1, [pc, #0x158]  ; =0x2000032c SRAM
08007836:  0860        str      r0, [r1]
08007838:  5948        ldr      r0, [pc, #0x164]  ; =0x20000330 SRAM
0800783a:  0560        str      r5, [r0]
0800783c:  0846        mov      r0, r1
0800783e:  0168        ldr      r1, [r0]
08007840:  4ff08940    mov.w    r0, #0x44800000
08007844:  02f0e0f8    bl       #0x8009a08
08007848:  0746        mov      r7, r0
0800784a:  5649        ldr      r1, [pc, #0x158]  ; =0x43b40000 float 360
0800784c:  01f04aff    bl       #0x80096e4
08007850:  0646        mov      r6, r0
08007852:  02f03df8    bl       #0x80098d0
08007856:  0446        mov      r4, r0
08007858:  01e0        b        #0x800785e
0800785a:  04f58064    add.w    r4, r4, #0x400
0800785e:  002c        cmp      r4, #0
08007860:  fbdb        blt      #0x800785a
08007862:  2046        mov      r0, r4
08007864:  e117        asrs     r1, r4, #0x1f
08007866:  04eb9151    add.w    r1, r4, r1, lsr #22
0800786a:  8912        asrs     r1, r1, #0xa
0800786c:  a4eb8124    sub.w    r4, r4, r1, lsl #10
08007870:  4d49        ldr      r1, [pc, #0x134]  ; =0x20000698 SRAM
08007872:  31f91400    ldrsh.w  r0, [r1, r4, lsl #1]
08007876:  02f067f8    bl       #0x8009948
0800787a:  0090        str      r0, [sp]
0800787c:  4648        ldr      r0, [pc, #0x118]  ; =0x200005d8 SRAM
0800787e:  d0f8ac10    ldr.w    r1, [r0, #0xac]
08007882:  0098        ldr      r0, [sp]
08007884:  02f0c0f8    bl       #0x8009a08
08007888:  8246        mov      sl, r0
0800788a:  4849        ldr      r1, [pc, #0x120]  ; =0x42c80000 float 100
0800788c:  01f02aff    bl       #0x80096e4
08007890:  8146        mov      sb, r0
08007892:  4748        ldr      r0, [pc, #0x11c]  ; =0x200002f8 SRAM
08007894:  0668        ldr      r6, [r0]
08007896:  06ebd671    add.w    r1, r6, r6, lsr #31
0800789a:  4810        asrs     r0, r1, #1
0800789c:  00e0        b        #0x80078a0
0800789e:  63e0        b        #0x8007968
080078a0:  02f052f8    bl       #0x8009948
080078a4:  8346        mov      fp, r0
080078a6:  4946        mov      r1, sb
080078a8:  01f0a8fe    bl       #0x80095fc
080078ac:  0746        mov      r7, r0
080078ae:  02f02bf8    bl       #0x8009908
080078b2:  80b2        uxth     r0, r0
080078b4:  adf80400    strh.w   r0, [sp, #4]
080078b8:  04f25510    addw     r0, r4, #0x155
080078bc:  c117        asrs     r1, r0, #0x1f
080078be:  00eb9151    add.w    r1, r0, r1, lsr #22
080078c2:  8912        asrs     r1, r1, #0xa
080078c4:  a0eb8124    sub.w    r4, r0, r1, lsl #10
080078c8:  3749        ldr      r1, [pc, #0xdc]  ; =0x20000698 SRAM
080078ca:  31f91400    ldrsh.w  r0, [r1, r4, lsl #1]
080078ce:  02f03bf8    bl       #0x8009948
080078d2:  8346        mov      fp, r0
080078d4:  3048        ldr      r0, [pc, #0xc0]  ; =0x200005d8 SRAM
080078d6:  d0f8ac10    ldr.w    r1, [r0, #0xac]
080078da:  5846        mov      r0, fp
080078dc:  02f094f8    bl       #0x8009a08
080078e0:  8246        mov      sl, r0
080078e2:  3249        ldr      r1, [pc, #0xc8]  ; =0x42c80000 float 100
080078e4:  01f0fefe    bl       #0x80096e4
080078e8:  8146        mov      sb, r0
080078ea:  3148        ldr      r0, [pc, #0xc4]  ; =0x200002f8 SRAM
080078ec:  0668        ldr      r6, [r0]
080078ee:  06ebd671    add.w    r1, r6, r6, lsr #31
080078f2:  4810        asrs     r0, r1, #1
080078f4:  02f028f8    bl       #0x8009948
080078f8:  4946        mov      r1, sb
080078fa:  0090        str      r0, [sp]
080078fc:  01f07efe    bl       #0x80095fc
08007900:  0746        mov      r7, r0
08007902:  02f001f8    bl       #0x8009908
08007906:  80b2        uxth     r0, r0
08007908:  adf80600    strh.w   r0, [sp, #6]
0800790c:  04f25510    addw     r0, r4, #0x155
08007910:  c117        asrs     r1, r0, #0x1f
08007912:  00eb9151    add.w    r1, r0, r1, lsr #22
08007916:  8912        asrs     r1, r1, #0xa
08007918:  a0eb8124    sub.w    r4, r0, r1, lsl #10
0800791c:  2249        ldr      r1, [pc, #0x88]  ; =0x20000698 SRAM
0800791e:  31f91400    ldrsh.w  r0, [r1, r4, lsl #1]
08007922:  02f011f8    bl       #0x8009948
08007926:  8346        mov      fp, r0
08007928:  1b48        ldr      r0, [pc, #0x6c]  ; =0x200005d8 SRAM
0800792a:  d0f8ac10    ldr.w    r1, [r0, #0xac]
0800792e:  5846        mov      r0, fp
08007930:  02f06af8    bl       #0x8009a08
08007934:  8246        mov      sl, r0
08007936:  1d49        ldr      r1, [pc, #0x74]  ; =0x42c80000 float 100
08007938:  01f0d4fe    bl       #0x80096e4
0800793c:  8146        mov      sb, r0
0800793e:  1c48        ldr      r0, [pc, #0x70]  ; =0x200002f8 SRAM
08007940:  0668        ldr      r6, [r0]
08007942:  06ebd671    add.w    r1, r6, r6, lsr #31
08007946:  4810        asrs     r0, r1, #1
08007948:  01f0feff    bl       #0x8009948
0800794c:  4946        mov      r1, sb
0800794e:  0090        str      r0, [sp]
08007950:  01f054fe    bl       #0x80095fc
08007954:  0746        mov      r7, r0
08007956:  01f0d7ff    bl       #0x8009908
0800795a:  80b2        uxth     r0, r0
0800795c:  adf80800    strh.w   r0, [sp, #8]
08007960:  01a8        add      r0, sp, #4
08007962:  fdf743fe    bl       #0x80055ec
08007966:  0ae0        b        #0x800797e
08007968:  0020        movs     r0, #0
0800796a:  0749        ldr      r1, [pc, #0x1c]  ; =0x42210000 bit-band GPIOA+0x0 bit 0
0800796c:  c867        str      r0, [r1, #0x7c]
0800796e:  0749        ldr      r1, [pc, #0x1c]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
08007970:  c860        str      r0, [r1, #0xc]
08007972:  c861        str      r0, [r1, #0x1c]
08007974:  c866        str      r0, [r1, #0x6c]
08007976:  c867        str      r0, [r1, #0x7c]
08007978:  0449        ldr      r1, [pc, #0x10]  ; =0x42218000 bit-band GPIOB+0x0 bit 0
0800797a:  8c31        adds     r1, #0x8c
0800797c:  0860        str      r0, [r1]
0800797e:  bde8fe8f    pop.w    {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
08007982:  0000        .short 0x0000
08007984:  2000034c    .word  0x2000034c  SRAM
08007988:  42210000    .word  0x42210000  bit-band GPIOA+0x0 bit 0
0800798c:  42218000    .word  0x42218000  bit-band GPIOB+0x0 bit 0
08007990:  2000032c    .word  0x2000032c  SRAM
08007994:  20000320    .word  0x20000320  SRAM
08007998:  200005d8    .word  0x200005d8  SRAM
0800799c:  20000324    .word  0x20000324  SRAM
080079a0:  20000330    .word  0x20000330  SRAM
080079a4:  43b40000    .word  0x43b40000  float 360
080079a8:  20000698    .word  0x20000698  SRAM
080079ac:  42c80000    .word  0x42c80000  float 100
080079b0:  200002f8    .word  0x200002f8  SRAM

; ======== sub_080079b4  called from 80054bc
080079b4:  10b5        push     {r4, lr}
080079b6:  1446        mov      r4, r2
080079b8:  0022        movs     r2, #0
080079ba:  2260        str      r2, [r4]
080079bc:  114a        ldr      r2, [pc, #0x44]  ; =0x7ff00000 
080079be:  21f00043    bic      r3, r1, #0x80000000
080079c2:  9342        cmp      r3, r2
080079c4:  a8bf        it       ge
080079c6:  10bd        pop      {r4, pc}
080079c8:  53ea0002    orrs.w   r2, r3, r0
080079cc:  08bf        it       eq
080079ce:  10bd        pop      {r4, pc}
080079d0:  b3f5801f    cmp.w    r3, #0x100000
080079d4:  a8bf        it       ge
080079d6:  2268        ldr      r2, [r4]
080079d8:  07da        bge      #0x80079ea
080079da:  3622        movs     r2, #0x36
080079dc:  02f082fa    bl       #0x8009ee4
080079e0:  6ff03502    mvn      r2, #0x35
080079e4:  21f00043    bic      r3, r1, #0x80000000
080079e8:  2260        str      r2, [r4]
080079ea:  dff81cc0    ldr.w    ip, [pc, #0x1c]  ; =0xfffffc02 
080079ee:  6ff31e51    bfc      r1, #0x14, #0xb
080079f2:  0ceb2353    add.w    r3, ip, r3, asr #20
080079f6:  1a44        add      r2, r3
080079f8:  41f0ff51    orr      r1, r1, #0x1fe00000
080079fc:  41f00051    orr      r1, r1, #0x20000000
08007a00:  2260        str      r2, [r4]
08007a02:  10bd        pop      {r4, pc}
08007a04:  7ff00000    .word  0x7ff00000  
08007a08:  fffffc02    .word  0xfffffc02  

; ======== sub_08007a0c  called from 8006b2a
08007a0c:  41f29850    movw     r0, #0x1598
08007a10:  7047        bx       lr

; ======== sub_08007a12  called from 800557c
08007a12:  2de9f041    push.w   {r4, r5, r6, r7, r8, lr}
08007a16:  0646        mov      r6, r0
08007a18:  0c46        mov      r4, r1
08007a1a:  40f2ff75    movw     r5, #0x7ff
08007a1e:  1746        mov      r7, r2
08007a20:  35ea1450    bics.w   r0, r5, r4, lsr #20
08007a24:  2bd0        beq      #0x8007a7e
08007a26:  0022        movs     r2, #0
08007a28:  1346        mov      r3, r2
08007a2a:  3046        mov      r0, r6
08007a2c:  01f0b8fc    bl       #0x80093a0
08007a30:  25d0        beq      #0x8007a7e
08007a32:  3a46        mov      r2, r7
08007a34:  3046        mov      r0, r6
08007a36:  2146        mov      r1, r4
08007a38:  02f054fa    bl       #0x8009ee4
08007a3c:  0646        mov      r6, r0
08007a3e:  0c46        mov      r4, r1
08007a40:  35ea1450    bics.w   r0, r5, r4, lsr #20
08007a44:  10d0        beq      #0x8007a68
08007a46:  0022        movs     r2, #0
08007a48:  1346        mov      r3, r2
08007a4a:  3046        mov      r0, r6
08007a4c:  01f0a8fc    bl       #0x80093a0
08007a50:  15d1        bne      #0x8007a7e
08007a52:  0220        movs     r0, #2
08007a54:  f9f7e4f8    bl       #0x8000c20
08007a58:  fdf75cfc    bl       #0x8005314
08007a5c:  0a46        mov      r2, r1
08007a5e:  2146        mov      r1, r4
08007a60:  62f31e01    bfi      r1, r2, #0, #0x1f
08007a64:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
08007a68:  0220        movs     r0, #2
08007a6a:  f9f7d9f8    bl       #0x8000c20
08007a6e:  fdf74afc    bl       #0x8005306
08007a72:  0a46        mov      r2, r1
08007a74:  2146        mov      r1, r4
08007a76:  62f31e01    bfi      r1, r2, #0, #0x1f
08007a7a:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
08007a7e:  3046        mov      r0, r6
08007a80:  2146        mov      r1, r4
08007a82:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
08007a86:  0000        .short 0x0000

; ======== main  called from 800027c
08007a88:  08b5        push     {r3, lr}
08007a8a:  fcf7a3fe    bl       #0x80047d4  ; ivi_rccInit_hsi_pll_60mhz
08007a8e:  00f04bfd    bl       #0x8008528  ; rccInit_upstream
08007a92:  0821        movs     r1, #8
08007a94:  4848        ldr      r0, [pc, #0x120]  ; =0x40010c00 GPIOB
08007a96:  fff72ffa    bl       #0x8006ef8
08007a9a:  4849        ldr      r1, [pc, #0x120]  ; =0x20000338 SRAM
08007a9c:  0860        str      r0, [r1]
08007a9e:  1021        movs     r1, #0x10
08007aa0:  4548        ldr      r0, [pc, #0x114]  ; =0x40010c00 GPIOB
08007aa2:  fff729fa    bl       #0x8006ef8
08007aa6:  4649        ldr      r1, [pc, #0x118]  ; =0x20000334 SRAM
08007aa8:  0860        str      r0, [r1]
08007aaa:  4ff40041    mov.w    r1, #0x8000
08007aae:  4248        ldr      r0, [pc, #0x108]  ; =0x40010c00 GPIOB
08007ab0:  fff722fa    bl       #0x8006ef8
08007ab4:  4349        ldr      r1, [pc, #0x10c]  ; =0x2000033c SRAM
08007ab6:  0860        str      r0, [r1]
08007ab8:  0846        mov      r0, r1
08007aba:  0068        ldr      r0, [r0]
08007abc:  8088        ldrh     r0, [r0, #4]
08007abe:  0968        ldr      r1, [r1]
08007ac0:  0968        ldr      r1, [r1]
08007ac2:  4861        str      r0, [r1, #0x14]
08007ac4:  01f028fb    bl       #0x8009118  ; timerInit
08007ac8:  fff7d4f8    bl       #0x8006c74  ; configInit
08007acc:  fdf73afe    bl       #0x8005744  ; adcInit
08007ad0:  fff71cfb    bl       #0x800710c  ; fetInit
08007ad4:  4ff4e131    mov.w    r1, #0x1c200
08007ad8:  3c20        movs     r0, #0x3c
08007ada:  fdf793fa    bl       #0x8005004  ; serialInit
08007ade:  00f061fe    bl       #0x80087a4  ; runInit
08007ae2:  fff71bf8    bl       #0x8006b1c  ; cliInit
08007ae6:  0020        movs     r0, #0
08007ae8:  0423        movs     r3, #4
08007aea:  0522        movs     r2, #5
08007aec:  0721        movs     r1, #7
08007aee:  0090        str      r0, [sp]
08007af0:  fbf7e4fc    bl       #0x80034bc  ; ivi_can_init_500k
08007af4:  0320        movs     r0, #3
08007af6:  3449        ldr      r1, [pc, #0xd0]  ; =0x2000034d SRAM
08007af8:  0870        strb     r0, [r1]
08007afa:  0020        movs     r0, #0
08007afc:  3349        ldr      r1, [pc, #0xcc]  ; =0x200003af SRAM
08007afe:  0870        strb     r0, [r1]
08007b00:  3349        ldr      r1, [pc, #0xcc]  ; =0x2000034e SRAM
08007b02:  0870        strb     r0, [r1]
08007b04:  fff770fd    bl       #0x80075e8  ; fetSetDutyCycle
08007b08:  6421        movs     r1, #0x64
08007b0a:  c820        movs     r0, #0xc8
08007b0c:  fff71cfa    bl       #0x8006f48  ; fetBeep
08007b10:  6421        movs     r1, #0x64
08007b12:  4ff49670    mov.w    r0, #0x12c
08007b16:  fff717fa    bl       #0x8006f48  ; fetBeep
08007b1a:  6421        movs     r1, #0x64
08007b1c:  8800        lsls     r0, r1, #2
08007b1e:  fff713fa    bl       #0x8006f48  ; fetBeep
08007b22:  6421        movs     r1, #0x64
08007b24:  4ff4fa70    mov.w    r0, #0x1f4
08007b28:  fff70efa    bl       #0x8006f48  ; fetBeep
08007b2c:  6421        movs     r1, #0x64
08007b2e:  8800        lsls     r0, r1, #2
08007b30:  fff70afa    bl       #0x8006f48  ; fetBeep
08007b34:  6421        movs     r1, #0x64
08007b36:  4ff49670    mov.w    r0, #0x12c
08007b3a:  fff705fa    bl       #0x8006f48  ; fetBeep
08007b3e:  6421        movs     r1, #0x64
08007b40:  c820        movs     r0, #0xc8
08007b42:  fff701fa    bl       #0x8006f48  ; fetBeep
08007b46:  1d48        ldr      r0, [pc, #0x74]  ; =0x20000338 SRAM
08007b48:  0068        ldr      r0, [r0]
08007b4a:  8088        ldrh     r0, [r0, #4]
08007b4c:  1b49        ldr      r1, [pc, #0x6c]  ; =0x20000338 SRAM
08007b4e:  0968        ldr      r1, [r1]
08007b50:  0968        ldr      r1, [r1]
08007b52:  0861        str      r0, [r1, #0x10]
08007b54:  1a48        ldr      r0, [pc, #0x68]  ; =0x20000334 SRAM
08007b56:  0068        ldr      r0, [r0]
08007b58:  8088        ldrh     r0, [r0, #4]
08007b5a:  1949        ldr      r1, [pc, #0x64]  ; =0x20000334 SRAM
08007b5c:  0968        ldr      r1, [r1]
08007b5e:  0968        ldr      r1, [r1]
08007b60:  0861        str      r0, [r1, #0x10]
08007b62:  1c4c        ldr      r4, [pc, #0x70]  ; =0xe0001004 DWT+0x4
08007b64:  251f        subs     r5, r4, #4
08007b66:  1c4e        ldr      r6, [pc, #0x70]  ; =0xe000edfc SCB+0xfc
08007b68:  3068        ldr      r0, [r6]
08007b6a:  40f08070    orr      r0, r0, #0x1000000
08007b6e:  3060        str      r0, [r6]
08007b70:  2868        ldr      r0, [r5]
08007b72:  40f00100    orr      r0, r0, #1
08007b76:  2860        str      r0, [r5]
08007b78:  4ff6ff70    movw     r0, #0xffff
08007b7c:  1749        ldr      r1, [pc, #0x5c]  ; =0x20000340 SRAM
08007b7e:  0860        str      r0, [r1]
08007b80:  18e0        b        #0x8007bb4
08007b82:  1748        ldr      r0, [pc, #0x5c]  ; =0x20000344 SRAM
08007b84:  0068        ldr      r0, [r0]
08007b86:  401c        adds     r0, r0, #1
08007b88:  1549        ldr      r1, [pc, #0x54]  ; =0x20000344 SRAM
08007b8a:  0860        str      r0, [r1]
08007b8c:  f8f780fb    bl       #0x8000290
08007b90:  2068        ldr      r0, [r4]
08007b92:  0090        str      r0, [sp]
08007b94:  0020        movs     r0, #0
08007b96:  2060        str      r0, [r4]
08007b98:  1248        ldr      r0, [pc, #0x48]  ; =0x20000348 SRAM
08007b9a:  0068        ldr      r0, [r0]
08007b9c:  0099        ldr      r1, [sp]
08007b9e:  0844        add      r0, r1
08007ba0:  1049        ldr      r1, [pc, #0x40]  ; =0x20000348 SRAM
08007ba2:  0860        str      r0, [r1]
08007ba4:  0d49        ldr      r1, [pc, #0x34]  ; =0x20000340 SRAM
08007ba6:  0098        ldr      r0, [sp]
08007ba8:  0968        ldr      r1, [r1]
08007baa:  8842        cmp      r0, r1
08007bac:  02d2        bhs      #0x8007bb4
08007bae:  0b49        ldr      r1, [pc, #0x2c]  ; =0x20000340 SRAM
08007bb0:  0098        ldr      r0, [sp]
08007bb2:  0860        str      r0, [r1]
08007bb4:  e5e7        b        #0x8007b82
08007bb6:  0000        .short 0x0000
08007bb8:  40010c00    .word  0x40010c00  GPIOB
08007bbc:  20000338    .word  0x20000338  SRAM
08007bc0:  20000334    .word  0x20000334  SRAM
08007bc4:  2000033c    .word  0x2000033c  SRAM
08007bc8:  2000034d    .word  0x2000034d  SRAM
08007bcc:  200003af    .word  0x200003af  SRAM
08007bd0:  2000034e    .word  0x2000034e  SRAM
08007bd4:  e0001004    .word  0xe0001004  DWT+0x4
08007bd8:  e000edfc    .word  0xe000edfc  SCB+0xfc
08007bdc:  20000340    .word  0x20000340  SRAM
08007be0:  20000344    .word  0x20000344  SRAM
08007be4:  20000348    .word  0x20000348  SRAM

; ======== sub_08007be8
08007be8:  2de9f05f    push.w   {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
08007bec:  0546        mov      r5, r0
08007bee:  6b48        ldr      r0, [pc, #0x1ac]  ; =0x2000031a SRAM
08007bf0:  b0f90000    ldrsh.w  r0, [r0]
08007bf4:  01f0a8fe    bl       #0x8009948
08007bf8:  0646        mov      r6, r0
08007bfa:  6948        ldr      r0, [pc, #0x1a4]  ; =0x200005d8 SRAM
08007bfc:  d0f89010    ldr.w    r1, [r0, #0x90]
08007c00:  3046        mov      r0, r6
08007c02:  01f0cdfe    bl       #0x80099a0
08007c06:  37d2        bhs      #0x8007c78
08007c08:  6648        ldr      r0, [pc, #0x198]  ; =0x200002f8 SRAM
08007c0a:  0068        ldr      r0, [r0]
08007c0c:  01f09cfe    bl       #0x8009948
08007c10:  8246        mov      sl, r0
08007c12:  6248        ldr      r0, [pc, #0x188]  ; =0x2000031a SRAM
08007c14:  b0f90000    ldrsh.w  r0, [r0]
08007c18:  01f096fe    bl       #0x8009948
08007c1c:  8346        mov      fp, r0
08007c1e:  6048        ldr      r0, [pc, #0x180]  ; =0x200005d8 SRAM
08007c20:  d0f89010    ldr.w    r1, [r0, #0x90]
08007c24:  5846        mov      r0, fp
08007c26:  01f05dfd    bl       #0x80096e4
08007c2a:  8146        mov      sb, r0
08007c2c:  5c48        ldr      r0, [pc, #0x170]  ; =0x200005d8 SRAM
08007c2e:  d0f89410    ldr.w    r1, [r0, #0x94]
08007c32:  4846        mov      r0, sb
08007c34:  01f0e8fe    bl       #0x8009a08
08007c38:  8046        mov      r8, r0
08007c3a:  5b48        ldr      r0, [pc, #0x16c]  ; =0x20000394 SRAM
08007c3c:  0168        ldr      r1, [r0]
08007c3e:  4046        mov      r0, r8
08007c40:  01f050fd    bl       #0x80096e4
08007c44:  0746        mov      r7, r0
08007c46:  5146        mov      r1, sl
08007c48:  01f0defe    bl       #0x8009a08
08007c4c:  0646        mov      r6, r0
08007c4e:  01f03ffe    bl       #0x80098d0
08007c52:  5649        ldr      r1, [pc, #0x158]  ; =0x200002f0 SRAM
08007c54:  0860        str      r0, [r1]
08007c56:  0846        mov      r0, r1
08007c58:  0068        ldr      r0, [r0]
08007c5a:  5549        ldr      r1, [pc, #0x154]  ; =0x20000300 SRAM
08007c5c:  0860        str      r0, [r1]
08007c5e:  0846        mov      r0, r1
08007c60:  0068        ldr      r0, [r0]
08007c62:  fdf791fc    bl       #0x8005588  ; _fetSetDutyCycle
08007c66:  4ff47a75    mov.w    r5, #0x3e8
08007c6a:  2c46        mov      r4, r5
08007c6c:  2246        mov      r2, r4
08007c6e:  5149        ldr      r1, [pc, #0x144]  ; =0x8007be9 flash
08007c70:  2846        mov      r0, r5
08007c72:  01f0d3fa    bl       #0x800921c
08007c76:  89e0        b        #0x8007d8c
08007c78:  494a        ldr      r2, [pc, #0x124]  ; =0x200005d8 SRAM
08007c7a:  d2f89810    ldr.w    r1, [r2, #0x98]
08007c7e:  d2f89000    ldr.w    r0, [r2, #0x90]
08007c82:  01f0bbfc    bl       #0x80095fc
08007c86:  0646        mov      r6, r0
08007c88:  4448        ldr      r0, [pc, #0x110]  ; =0x2000031a SRAM
08007c8a:  b0f90000    ldrsh.w  r0, [r0]
08007c8e:  01f05bfe    bl       #0x8009948
08007c92:  0746        mov      r7, r0
08007c94:  3146        mov      r1, r6
08007c96:  01f083fe    bl       #0x80099a0
08007c9a:  63d2        bhs      #0x8007d64
08007c9c:  3f48        ldr      r0, [pc, #0xfc]  ; =0x2000031a SRAM
08007c9e:  b0f90000    ldrsh.w  r0, [r0]
08007ca2:  01f051fe    bl       #0x8009948
08007ca6:  0646        mov      r6, r0
08007ca8:  3d48        ldr      r0, [pc, #0xf4]  ; =0x200005d8 SRAM
08007caa:  d0f89010    ldr.w    r1, [r0, #0x90]
08007cae:  3046        mov      r0, r6
08007cb0:  01f0dafd    bl       #0x8009868
08007cb4:  05d1        bne      #0x8007cc2
08007cb6:  3a49        ldr      r1, [pc, #0xe8]  ; =0x200005d8 SRAM
08007cb8:  d1f89c00    ldr.w    r0, [r1, #0x9c]
08007cbc:  01f008fe    bl       #0x80098d0
08007cc0:  0546        mov      r5, r0
08007cc2:  3d48        ldr      r0, [pc, #0xf4]  ; =0x2000031c SRAM
08007cc4:  0078        ldrb     r0, [r0]
08007cc6:  401c        adds     r0, r0, #1
08007cc8:  40b2        sxtb     r0, r0
08007cca:  3b49        ldr      r1, [pc, #0xec]  ; =0x2000031c SRAM
08007ccc:  0870        strb     r0, [r1]
08007cce:  0846        mov      r0, r1
08007cd0:  90f90000    ldrsb.w  r0, [r0]
08007cd4:  0628        cmp      r0, #6
08007cd6:  01dd        ble      #0x8007cdc
08007cd8:  0120        movs     r0, #1
08007cda:  0870        strb     r0, [r1]
08007cdc:  3648        ldr      r0, [pc, #0xd8]  ; =0x2000031c SRAM
08007cde:  90f90000    ldrsb.w  r0, [r0]
08007ce2:  fff793fc    bl       #0x800760c  ; fetSetStep
08007ce6:  2f48        ldr      r0, [pc, #0xbc]  ; =0x200002f8 SRAM
08007ce8:  0068        ldr      r0, [r0]
08007cea:  01f02dfe    bl       #0x8009948
08007cee:  0746        mov      r7, r0
08007cf0:  2b49        ldr      r1, [pc, #0xac]  ; =0x200005d8 SRAM
08007cf2:  486c        ldr      r0, [r1, #0x44]
08007cf4:  2c49        ldr      r1, [pc, #0xb0]  ; =0x20000394 SRAM
08007cf6:  0968        ldr      r1, [r1]
08007cf8:  01f0f4fc    bl       #0x80096e4
08007cfc:  8046        mov      r8, r0
08007cfe:  3946        mov      r1, r7
08007d00:  01f082fe    bl       #0x8009a08
08007d04:  0646        mov      r6, r0
08007d06:  01f0e3fd    bl       #0x80098d0
08007d0a:  2849        ldr      r1, [pc, #0xa0]  ; =0x200002f0 SRAM
08007d0c:  0860        str      r0, [r1]
08007d0e:  0846        mov      r0, r1
08007d10:  0068        ldr      r0, [r0]
08007d12:  2749        ldr      r1, [pc, #0x9c]  ; =0x20000300 SRAM
08007d14:  0860        str      r0, [r1]
08007d16:  0846        mov      r0, r1
08007d18:  0068        ldr      r0, [r0]
08007d1a:  fdf735fc    bl       #0x8005588  ; _fetSetDutyCycle
08007d1e:  2846        mov      r0, r5
08007d20:  01f012fe    bl       #0x8009948
08007d24:  0746        mov      r7, r0
08007d26:  1e48        ldr      r0, [pc, #0x78]  ; =0x200005d8 SRAM
08007d28:  d0f8a010    ldr.w    r1, [r0, #0xa0]
08007d2c:  3846        mov      r0, r7
08007d2e:  02f02bf8    bl       #0x8009d88
08007d32:  0646        mov      r6, r0
08007d34:  01f0ccfd    bl       #0x80098d0
08007d38:  0446        mov      r4, r0
08007d3a:  2046        mov      r0, r4
08007d3c:  01f004fe    bl       #0x8009948
08007d40:  0646        mov      r6, r0
08007d42:  1748        ldr      r0, [pc, #0x5c]  ; =0x200005d8 SRAM
08007d44:  416b        ldr      r1, [r0, #0x34]
08007d46:  3046        mov      r0, r6
08007d48:  01f02afe    bl       #0x80099a0
08007d4c:  04d2        bhs      #0x8007d58
08007d4e:  1449        ldr      r1, [pc, #0x50]  ; =0x200005d8 SRAM
08007d50:  486b        ldr      r0, [r1, #0x34]
08007d52:  01f0bdfd    bl       #0x80098d0
08007d56:  0446        mov      r4, r0
08007d58:  2246        mov      r2, r4
08007d5a:  1649        ldr      r1, [pc, #0x58]  ; =0x8007be9 flash
08007d5c:  2846        mov      r0, r5
08007d5e:  01f05dfa    bl       #0x800921c
08007d62:  13e0        b        #0x8007d8c
08007d64:  0320        movs     r0, #3
08007d66:  1549        ldr      r1, [pc, #0x54]  ; =0x2000034c SRAM
08007d68:  0870        strb     r0, [r1]
08007d6a:  1348        ldr      r0, [pc, #0x4c]  ; =0x2000031c SRAM
08007d6c:  0078        ldrb     r0, [r0]
08007d6e:  401c        adds     r0, r0, #1
08007d70:  40b2        sxtb     r0, r0
08007d72:  1149        ldr      r1, [pc, #0x44]  ; =0x2000031c SRAM
08007d74:  0870        strb     r0, [r1]
08007d76:  0846        mov      r0, r1
08007d78:  90f90000    ldrsb.w  r0, [r0]
08007d7c:  0628        cmp      r0, #6
08007d7e:  01dd        ble      #0x8007d84
08007d80:  0120        movs     r0, #1
08007d82:  0870        strb     r0, [r1]
08007d84:  0c49        ldr      r1, [pc, #0x30]  ; =0x2000031c SRAM
08007d86:  0878        ldrb     r0, [r1]
08007d88:  fff792fc    bl       #0x80076b0  ; fetStartCommutation
08007d8c:  0348        ldr      r0, [pc, #0xc]  ; =0x2000031a SRAM
08007d8e:  0088        ldrh     r0, [r0]
08007d90:  401c        adds     r0, r0, #1
08007d92:  00b2        sxth     r0, r0
08007d94:  0149        ldr      r1, [pc, #4]  ; =0x2000031a SRAM
08007d96:  0880        strh     r0, [r1]
08007d98:  bde8f09f    pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
08007d9c:  2000031a    .word  0x2000031a  SRAM
08007da0:  200005d8    .word  0x200005d8  SRAM
08007da4:  200002f8    .word  0x200002f8  SRAM
08007da8:  20000394    .word  0x20000394  SRAM
08007dac:  200002f0    .word  0x200002f0  SRAM
08007db0:  20000300    .word  0x20000300  SRAM
08007db4:  08007be9    .word  0x08007be9  flash
08007db8:  2000031c    .word  0x2000031c  SRAM
08007dbc:  2000034c    .word  0x2000034c  SRAM

; ======== sub_08007dc0  called from 8008bf8
08007dc0:  10b5        push     {r4, lr}
08007dc2:  0020        movs     r0, #0
08007dc4:  0b49        ldr      r1, [pc, #0x2c]  ; =0x2000031a SRAM
08007dc6:  0880        strh     r0, [r1]
08007dc8:  0b48        ldr      r0, [pc, #0x2c]  ; =0x20000305 SRAM
08007dca:  0078        ldrb     r0, [r0]
08007dcc:  40b2        sxtb     r0, r0
08007dce:  0b49        ldr      r1, [pc, #0x2c]  ; =0x2000031c SRAM
08007dd0:  0870        strb     r0, [r1]
08007dd2:  0020        movs     r0, #0
08007dd4:  fff720fb    bl       #0x8007418
08007dd8:  0848        ldr      r0, [pc, #0x20]  ; =0x2000031c SRAM
08007dda:  90f90000    ldrsb.w  r0, [r0]
08007dde:  fff715fc    bl       #0x800760c  ; fetSetStep
08007de2:  0220        movs     r0, #2
08007de4:  0649        ldr      r1, [pc, #0x18]  ; =0x2000034c SRAM
08007de6:  0870        strb     r0, [r1]
08007de8:  0022        movs     r2, #0
08007dea:  0649        ldr      r1, [pc, #0x18]  ; =0x8007be9 flash
08007dec:  1046        mov      r0, r2
08007dee:  01f015fa    bl       #0x800921c
08007df2:  10bd        pop      {r4, pc}
08007df4:  2000031a    .word  0x2000031a  SRAM
08007df8:  20000305    .word  0x20000305  SRAM
08007dfc:  2000031c    .word  0x2000031c  SRAM
08007e00:  2000034c    .word  0x2000034c  SRAM
08007e04:  08007be9    .word  0x08007be9  flash

; ======== sub_08007e08  called from 8007f22
08007e08:  10b5        push     {r4, lr}
08007e0a:  0f48        ldr      r0, [pc, #0x3c]  ; =0x20000366 SRAM
08007e0c:  0078        ldrb     r0, [r0]
08007e0e:  0f49        ldr      r1, [pc, #0x3c]  ; =0x20000360 SRAM
08007e10:  0968        ldr      r1, [r1]
08007e12:  0870        strb     r0, [r1]
08007e14:  0d48        ldr      r0, [pc, #0x34]  ; =0x20000360 SRAM
08007e16:  0068        ldr      r0, [r0]
08007e18:  401c        adds     r0, r0, #1
08007e1a:  0c49        ldr      r1, [pc, #0x30]  ; =0x20000360 SRAM
08007e1c:  0860        str      r0, [r1]
08007e1e:  4ff49670    mov.w    r0, #0x12c
08007e22:  00f023fa    bl       #0x800826c
08007e26:  0a48        ldr      r0, [pc, #0x28]  ; =0x20000367 SRAM
08007e28:  0078        ldrb     r0, [r0]
08007e2a:  401e        subs     r0, r0, #1
08007e2c:  c0b2        uxtb     r0, r0
08007e2e:  0849        ldr      r1, [pc, #0x20]  ; =0x20000367 SRAM
08007e30:  0870        strb     r0, [r1]
08007e32:  0028        cmp      r0, #0
08007e34:  04dd        ble      #0x8007e40
08007e36:  0846        mov      r0, r1
08007e38:  0078        ldrb     r0, [r0]
08007e3a:  00f07bf8    bl       #0x8007f34
08007e3e:  01e0        b        #0x8007e44
08007e40:  00f08cf8    bl       #0x8007f5c
08007e44:  10bd        pop      {r4, pc}
08007e46:  0000        .short 0x0000
08007e48:  20000366    .word  0x20000366  SRAM
08007e4c:  20000360    .word  0x20000360  SRAM
08007e50:  20000367    .word  0x20000367  SRAM

; ======== sub_08007e54  called from 80082ec,8008304
08007e54:  10b5        push     {r4, lr}
08007e56:  0c48        ldr      r0, [pc, #0x30]  ; =0x20000360 SRAM
08007e58:  0068        ldr      r0, [r0]
08007e5a:  401c        adds     r0, r0, #1
08007e5c:  0a49        ldr      r1, [pc, #0x28]  ; =0x20000360 SRAM
08007e5e:  0860        str      r0, [r1]
08007e60:  4ff49670    mov.w    r0, #0x12c
08007e64:  00f002fa    bl       #0x800826c
08007e68:  0848        ldr      r0, [pc, #0x20]  ; =0x20000368 SRAM
08007e6a:  0078        ldrb     r0, [r0]
08007e6c:  401e        subs     r0, r0, #1
08007e6e:  c0b2        uxtb     r0, r0
08007e70:  0649        ldr      r1, [pc, #0x18]  ; =0x20000368 SRAM
08007e72:  0870        strb     r0, [r1]
08007e74:  0028        cmp      r0, #0
08007e76:  04dd        ble      #0x8007e82
08007e78:  0846        mov      r0, r1
08007e7a:  0078        ldrb     r0, [r0]
08007e7c:  00f04cfa    bl       #0x8008318
08007e80:  01e0        b        #0x8007e86
08007e82:  00f063fa    bl       #0x800834c
08007e86:  10bd        pop      {r4, pc}
08007e88:  20000360    .word  0x20000360  SRAM
08007e8c:  20000368    .word  0x20000368  SRAM

; ======== sub_08007e90  called from 8004934
08007e90:  10b5        push     {r4, lr}
08007e92:  0446        mov      r4, r0
08007e94:  bcb9        cbnz     r4, #0x8007ec6
08007e96:  0c48        ldr      r0, [pc, #0x30]  ; =0x20000364 SRAM
08007e98:  0078        ldrb     r0, [r0]
08007e9a:  0328        cmp      r0, #3
08007e9c:  02d0        beq      #0x8007ea4
08007e9e:  0428        cmp      r0, #4
08007ea0:  10d1        bne      #0x8007ec4
08007ea2:  09e0        b        #0x8007eb8
08007ea4:  00f058fa    bl       #0x8008358
08007ea8:  00f08af9    bl       #0x80081c0
08007eac:  0022        movs     r2, #0
08007eae:  0749        ldr      r1, [pc, #0x1c]  ; =0x8007eed flash
08007eb0:  1e20        movs     r0, #0x1e
08007eb2:  01f0dbf9    bl       #0x800926c
08007eb6:  05e0        b        #0x8007ec4
08007eb8:  00f082f9    bl       #0x80081c0
08007ebc:  0020        movs     r0, #0
08007ebe:  00f0f7f9    bl       #0x80082b0
08007ec2:  00bf        nop      
08007ec4:  00bf        nop      
08007ec6:  10bd        pop      {r4, pc}
08007ec8:  20000364    .word  0x20000364  SRAM
08007ecc:  08007eed    .word  0x08007eed  flash

; ======== sub_08007ed0  called from 800820c,80082ce
08007ed0:  10b5        push     {r4, lr}
08007ed2:  00f041fa    bl       #0x8008358
08007ed6:  0448        ldr      r0, [pc, #0x10]  ; =0x40010804 GPIOA+0x4
08007ed8:  0068        ldr      r0, [r0]
08007eda:  20f00f00    bic      r0, r0, #0xf
08007ede:  c01c        adds     r0, r0, #3
08007ee0:  0149        ldr      r1, [pc, #4]  ; =0x40010804 GPIOA+0x4
08007ee2:  0860        str      r0, [r1]
08007ee4:  10bd        pop      {r4, pc}
08007ee6:  0000        .short 0x0000
08007ee8:  40010804    .word  0x40010804  GPIOA+0x4

; ======== sub_08007eec
08007eec:  10b5        push     {r4, lr}
08007eee:  0446        mov      r4, r0
08007ef0:  0d48        ldr      r0, [pc, #0x34]  ; =0x40010808 GPIOA+0x8
08007ef2:  0068        ldr      r0, [r0]
08007ef4:  c0f30020    ubfx     r0, r0, #8, #1
08007ef8:  0c49        ldr      r1, [pc, #0x30]  ; =0x20000369 SRAM
08007efa:  0978        ldrb     r1, [r1]
08007efc:  8840        lsls     r0, r1
08007efe:  0c49        ldr      r1, [pc, #0x30]  ; =0x20000366 SRAM
08007f00:  0978        ldrb     r1, [r1]
08007f02:  0843        orrs     r0, r1
08007f04:  0a49        ldr      r1, [pc, #0x28]  ; =0x20000366 SRAM
08007f06:  0870        strb     r0, [r1]
08007f08:  00f040fa    bl       #0x800838c
08007f0c:  9620        movs     r0, #0x96
08007f0e:  00f0adf9    bl       #0x800826c
08007f12:  0648        ldr      r0, [pc, #0x18]  ; =0x20000369 SRAM
08007f14:  0078        ldrb     r0, [r0]
08007f16:  401c        adds     r0, r0, #1
08007f18:  c0b2        uxtb     r0, r0
08007f1a:  0449        ldr      r1, [pc, #0x10]  ; =0x20000369 SRAM
08007f1c:  0870        strb     r0, [r1]
08007f1e:  0728        cmp      r0, #7
08007f20:  01dd        ble      #0x8007f26
08007f22:  fff771ff    bl       #0x8007e08
08007f26:  10bd        pop      {r4, pc}
08007f28:  40010808    .word  0x40010808  GPIOA+0x8
08007f2c:  20000369    .word  0x20000369  SRAM
08007f30:  20000366    .word  0x20000366  SRAM

; ======== sub_08007f34  called from 8008242,8007e3a,800809e,8008036,8008162,8007fea,8007fb2,8007fd4
08007f34:  10b5        push     {r4, lr}
08007f36:  0446        mov      r4, r0
08007f38:  4ff49670    mov.w    r0, #0x12c
08007f3c:  00f096f9    bl       #0x800826c
08007f40:  0348        ldr      r0, [pc, #0xc]  ; =0x20000367 SRAM
08007f42:  0470        strb     r4, [r0]
08007f44:  0020        movs     r0, #0
08007f46:  0349        ldr      r1, [pc, #0xc]  ; =0x20000366 SRAM
08007f48:  0870        strb     r0, [r1]
08007f4a:  0349        ldr      r1, [pc, #0xc]  ; =0x20000369 SRAM
08007f4c:  0870        strb     r0, [r1]
08007f4e:  10bd        pop      {r4, pc}
08007f50:  20000367    .word  0x20000367  SRAM
08007f54:  20000366    .word  0x20000366  SRAM
08007f58:  20000369    .word  0x20000369  SRAM

; ======== sub_08007f5c  called from 8007e40
08007f5c:  10b5        push     {r4, lr}
08007f5e:  9048        ldr      r0, [pc, #0x240]  ; =0x20000ed8 SRAM
08007f60:  0078        ldrb     r0, [r0]
08007f62:  0828        cmp      r0, #8
08007f64:  7ed0        beq      #0x8008064
08007f66:  08dc        bgt      #0x8007f7a
08007f68:  a0f10300    sub.w    r0, r0, #3
08007f6c:  0528        cmp      r0, #5
08007f6e:  37d2        bhs      #0x8007fe0
08007f70:  dfe800f0    tbb      [pc, r0]  ; cases 8008004 8008018 8008080 80080ee 8008106
08007f74:  48          .byte  (table)
08007f75:  52          .byte  (table)
08007f76:  86          .byte  (table)
08007f77:  bd          .byte  (table)
08007f78:  c9          .byte  (table)
08007f79:  00          .byte  (table)
08007f7a:  3328        cmp      r0, #0x33
08007f7c:  38d0        beq      #0x8007ff0
08007f7e:  04dc        bgt      #0x8007f8a
08007f80:  0928        cmp      r0, #9
08007f82:  70d0        beq      #0x8008066
08007f84:  0a28        cmp      r0, #0xa
08007f86:  2bd1        bne      #0x8007fe0
08007f88:  cce0        b        #0x8008124
08007f8a:  5528        cmp      r0, #0x55
08007f8c:  02d0        beq      #0x8007f94
08007f8e:  cc28        cmp      r0, #0xcc
08007f90:  f9d1        bne      #0x8007f86
08007f92:  26e0        b        #0x8007fe2
08007f94:  8248        ldr      r0, [pc, #0x208]  ; =0x20000ed8 SRAM
08007f96:  0078        ldrb     r0, [r0]
08007f98:  8249        ldr      r1, [pc, #0x208]  ; =0x20000365 SRAM
08007f9a:  0978        ldrb     r1, [r1]
08007f9c:  8842        cmp      r0, r1
08007f9e:  0bd0        beq      #0x8007fb8
08007fa0:  7f48        ldr      r0, [pc, #0x1fc]  ; =0x20000ed8 SRAM
08007fa2:  0078        ldrb     r0, [r0]
08007fa4:  7f49        ldr      r1, [pc, #0x1fc]  ; =0x20000365 SRAM
08007fa6:  0870        strb     r0, [r1]
08007fa8:  7d48        ldr      r0, [pc, #0x1f4]  ; =0x20000ed8 SRAM
08007faa:  401c        adds     r0, r0, #1
08007fac:  7e49        ldr      r1, [pc, #0x1f8]  ; =0x20000360 SRAM
08007fae:  0860        str      r0, [r1]
08007fb0:  0820        movs     r0, #8
08007fb2:  fff7bfff    bl       #0x8007f34
08007fb6:  13e0        b        #0x8007fe0
08007fb8:  0020        movs     r0, #0
08007fba:  7a49        ldr      r1, [pc, #0x1e8]  ; =0x20000365 SRAM
08007fbc:  0870        strb     r0, [r1]
08007fbe:  0822        movs     r2, #8
08007fc0:  7a49        ldr      r1, [pc, #0x1e8]  ; =0x20000358 SRAM
08007fc2:  7748        ldr      r0, [pc, #0x1dc]  ; =0x20000ed8 SRAM
08007fc4:  401c        adds     r0, r0, #1
08007fc6:  f8f727fd    bl       #0x8000a18
08007fca:  30b9        cbnz     r0, #0x8007fda
08007fcc:  7448        ldr      r0, [pc, #0x1d0]  ; =0x20000ed8 SRAM
08007fce:  7649        ldr      r1, [pc, #0x1d8]  ; =0x20000360 SRAM
08007fd0:  0860        str      r0, [r1]
08007fd2:  0120        movs     r0, #1
08007fd4:  fff7aeff    bl       #0x8007f34
08007fd8:  02e0        b        #0x8007fe0
08007fda:  0020        movs     r0, #0
08007fdc:  00f050f9    bl       #0x8008280
08007fe0:  dbe0        b        #0x800819a
08007fe2:  6f48        ldr      r0, [pc, #0x1bc]  ; =0x20000ed8 SRAM
08007fe4:  7049        ldr      r1, [pc, #0x1c0]  ; =0x20000360 SRAM
08007fe6:  0860        str      r0, [r1]
08007fe8:  0120        movs     r0, #1
08007fea:  fff7a3ff    bl       #0x8007f34
08007fee:  d4e0        b        #0x800819a
08007ff0:  0420        movs     r0, #4
08007ff2:  6f49        ldr      r1, [pc, #0x1bc]  ; =0x20000364 SRAM
08007ff4:  0870        strb     r0, [r1]
08007ff6:  6d48        ldr      r0, [pc, #0x1b4]  ; =0x20000358 SRAM
08007ff8:  6b49        ldr      r1, [pc, #0x1ac]  ; =0x20000360 SRAM
08007ffa:  0860        str      r0, [r1]
08007ffc:  0820        movs     r0, #8
08007ffe:  00f08bf9    bl       #0x8008318
08008002:  cae0        b        #0x800819a
08008004:  0420        movs     r0, #4
08008006:  6a49        ldr      r1, [pc, #0x1a8]  ; =0x20000364 SRAM
08008008:  0870        strb     r0, [r1]
0800800a:  6a48        ldr      r0, [pc, #0x1a8]  ; =0x20000568 SRAM
0800800c:  6649        ldr      r1, [pc, #0x198]  ; =0x20000360 SRAM
0800800e:  0860        str      r0, [r1]
08008010:  1020        movs     r0, #0x10
08008012:  00f081f9    bl       #0x8008318
08008016:  c0e0        b        #0x800819a
08008018:  6148        ldr      r0, [pc, #0x184]  ; =0x20000ed8 SRAM
0800801a:  0078        ldrb     r0, [r0]
0800801c:  6149        ldr      r1, [pc, #0x184]  ; =0x20000365 SRAM
0800801e:  0978        ldrb     r1, [r1]
08008020:  8842        cmp      r0, r1
08008022:  0bd0        beq      #0x800803c
08008024:  5e48        ldr      r0, [pc, #0x178]  ; =0x20000ed8 SRAM
08008026:  0078        ldrb     r0, [r0]
08008028:  5e49        ldr      r1, [pc, #0x178]  ; =0x20000365 SRAM
0800802a:  0870        strb     r0, [r1]
0800802c:  5c48        ldr      r0, [pc, #0x170]  ; =0x20000ed8 SRAM
0800802e:  401c        adds     r0, r0, #1
08008030:  5d49        ldr      r1, [pc, #0x174]  ; =0x20000360 SRAM
08008032:  0860        str      r0, [r1]
08008034:  0120        movs     r0, #1
08008036:  fff77dff    bl       #0x8007f34
0800803a:  20e0        b        #0x800807e
0800803c:  0020        movs     r0, #0
0800803e:  5949        ldr      r1, [pc, #0x164]  ; =0x20000365 SRAM
08008040:  0870        strb     r0, [r1]
08008042:  5748        ldr      r0, [pc, #0x15c]  ; =0x20000ed8 SRAM
08008044:  4078        ldrb     r0, [r0, #1]
08008046:  3028        cmp      r0, #0x30
08008048:  19da        bge      #0x800807e
0800804a:  5548        ldr      r0, [pc, #0x154]  ; =0x20000ed8 SRAM
0800804c:  4078        ldrb     r0, [r0, #1]
0800804e:  5a49        ldr      r1, [pc, #0x168]  ; =0x200005d8 SRAM
08008050:  01eb8004    add.w    r4, r1, r0, lsl #2
08008054:  2078        ldrb     r0, [r4]
08008056:  5249        ldr      r1, [pc, #0x148]  ; =0x20000ed8 SRAM
08008058:  8870        strb     r0, [r1, #2]
0800805a:  6078        ldrb     r0, [r4, #1]
0800805c:  c870        strb     r0, [r1, #3]
0800805e:  a078        ldrb     r0, [r4, #2]
08008060:  0871        strb     r0, [r1, #4]
08008062:  01e0        b        #0x8008068
08008064:  52e0        b        #0x800810c
08008066:  6de0        b        #0x8008144
08008068:  e078        ldrb     r0, [r4, #3]
0800806a:  4871        strb     r0, [r1, #5]
0800806c:  0420        movs     r0, #4
0800806e:  5049        ldr      r1, [pc, #0x140]  ; =0x20000364 SRAM
08008070:  0870        strb     r0, [r1]
08008072:  4b48        ldr      r0, [pc, #0x12c]  ; =0x20000ed8 SRAM
08008074:  4c49        ldr      r1, [pc, #0x130]  ; =0x20000360 SRAM
08008076:  0860        str      r0, [r1]
08008078:  0620        movs     r0, #6
0800807a:  00f04df9    bl       #0x8008318
0800807e:  8ce0        b        #0x800819a
08008080:  4748        ldr      r0, [pc, #0x11c]  ; =0x20000ed8 SRAM
08008082:  0078        ldrb     r0, [r0]
08008084:  4749        ldr      r1, [pc, #0x11c]  ; =0x20000365 SRAM
08008086:  0978        ldrb     r1, [r1]
08008088:  8842        cmp      r0, r1
0800808a:  0bd0        beq      #0x80080a4
0800808c:  4448        ldr      r0, [pc, #0x110]  ; =0x20000ed8 SRAM
0800808e:  0078        ldrb     r0, [r0]
08008090:  4449        ldr      r1, [pc, #0x110]  ; =0x20000365 SRAM
08008092:  0870        strb     r0, [r1]
08008094:  4248        ldr      r0, [pc, #0x108]  ; =0x20000ed8 SRAM
08008096:  401c        adds     r0, r0, #1
08008098:  4349        ldr      r1, [pc, #0x10c]  ; =0x20000360 SRAM
0800809a:  0860        str      r0, [r1]
0800809c:  0520        movs     r0, #5
0800809e:  fff749ff    bl       #0x8007f34
080080a2:  23e0        b        #0x80080ec
080080a4:  0020        movs     r0, #0
080080a6:  3f49        ldr      r1, [pc, #0xfc]  ; =0x20000365 SRAM
080080a8:  0870        strb     r0, [r1]
080080aa:  3d48        ldr      r0, [pc, #0xf4]  ; =0x20000ed8 SRAM
080080ac:  4078        ldrb     r0, [r0, #1]
080080ae:  3028        cmp      r0, #0x30
080080b0:  1cda        bge      #0x80080ec
080080b2:  3b4a        ldr      r2, [pc, #0xec]  ; =0x20000ed8 SRAM
080080b4:  d2f80210    ldr.w    r1, [r2, #2]
080080b8:  5078        ldrb     r0, [r2, #1]
080080ba:  fef7c3fe    bl       #0x8006e44
080080be:  3848        ldr      r0, [pc, #0xe0]  ; =0x20000ed8 SRAM
080080c0:  4078        ldrb     r0, [r0, #1]
080080c2:  3d49        ldr      r1, [pc, #0xf4]  ; =0x200005d8 SRAM
080080c4:  01eb8004    add.w    r4, r1, r0, lsl #2
080080c8:  2078        ldrb     r0, [r4]
080080ca:  3549        ldr      r1, [pc, #0xd4]  ; =0x20000ed8 SRAM
080080cc:  8870        strb     r0, [r1, #2]
080080ce:  6078        ldrb     r0, [r4, #1]
080080d0:  c870        strb     r0, [r1, #3]
080080d2:  a078        ldrb     r0, [r4, #2]
080080d4:  0871        strb     r0, [r1, #4]
080080d6:  e078        ldrb     r0, [r4, #3]
080080d8:  4871        strb     r0, [r1, #5]
080080da:  0420        movs     r0, #4
080080dc:  3449        ldr      r1, [pc, #0xd0]  ; =0x20000364 SRAM
080080de:  0870        strb     r0, [r1]
080080e0:  2f48        ldr      r0, [pc, #0xbc]  ; =0x20000ed8 SRAM
080080e2:  3149        ldr      r1, [pc, #0xc4]  ; =0x20000360 SRAM
080080e4:  0860        str      r0, [r1]
080080e6:  0620        movs     r0, #6
080080e8:  00f016f9    bl       #0x8008318
080080ec:  55e0        b        #0x800819a
080080ee:  fef78ffe    bl       #0x8006e10
080080f2:  0420        movs     r0, #4
080080f4:  2e49        ldr      r1, [pc, #0xb8]  ; =0x20000364 SRAM
080080f6:  0870        strb     r0, [r1]
080080f8:  2948        ldr      r0, [pc, #0xa4]  ; =0x20000ed8 SRAM
080080fa:  2b49        ldr      r1, [pc, #0xac]  ; =0x20000360 SRAM
080080fc:  0860        str      r0, [r1]
080080fe:  0120        movs     r0, #1
08008100:  00f00af9    bl       #0x8008318
08008104:  49e0        b        #0x800819a
08008106:  fef7affe    bl       #0x8006e68  ; configWriteFlash
0800810a:  46e0        b        #0x800819a
0800810c:  fef7d8fd    bl       #0x8006cc0  ; configLoadDefault
08008110:  0420        movs     r0, #4
08008112:  2749        ldr      r1, [pc, #0x9c]  ; =0x20000364 SRAM
08008114:  0870        strb     r0, [r1]
08008116:  2248        ldr      r0, [pc, #0x88]  ; =0x20000ed8 SRAM
08008118:  2349        ldr      r1, [pc, #0x8c]  ; =0x20000360 SRAM
0800811a:  0860        str      r0, [r1]
0800811c:  0120        movs     r0, #1
0800811e:  00f0fbf8    bl       #0x8008318
08008122:  3ae0        b        #0x800819a
08008124:  0a20        movs     r0, #0xa
08008126:  1e49        ldr      r1, [pc, #0x78]  ; =0x20000ed8 SRAM
08008128:  0870        strb     r0, [r1]
0800812a:  2448        ldr      r0, [pc, #0x90]  ; =0x200003af SRAM
0800812c:  0078        ldrb     r0, [r0]
0800812e:  4870        strb     r0, [r1, #1]
08008130:  0420        movs     r0, #4
08008132:  1f49        ldr      r1, [pc, #0x7c]  ; =0x20000364 SRAM
08008134:  0870        strb     r0, [r1]
08008136:  1a48        ldr      r0, [pc, #0x68]  ; =0x20000ed8 SRAM
08008138:  1b49        ldr      r1, [pc, #0x6c]  ; =0x20000360 SRAM
0800813a:  0860        str      r0, [r1]
0800813c:  0220        movs     r0, #2
0800813e:  00f0ebf8    bl       #0x8008318
08008142:  2ae0        b        #0x800819a
08008144:  1648        ldr      r0, [pc, #0x58]  ; =0x20000ed8 SRAM
08008146:  0078        ldrb     r0, [r0]
08008148:  1649        ldr      r1, [pc, #0x58]  ; =0x20000365 SRAM
0800814a:  0978        ldrb     r1, [r1]
0800814c:  8842        cmp      r0, r1
0800814e:  0bd0        beq      #0x8008168
08008150:  1348        ldr      r0, [pc, #0x4c]  ; =0x20000ed8 SRAM
08008152:  0078        ldrb     r0, [r0]
08008154:  1349        ldr      r1, [pc, #0x4c]  ; =0x20000365 SRAM
08008156:  0870        strb     r0, [r1]
08008158:  1148        ldr      r0, [pc, #0x44]  ; =0x20000ed8 SRAM
0800815a:  401c        adds     r0, r0, #1
0800815c:  1249        ldr      r1, [pc, #0x48]  ; =0x20000360 SRAM
0800815e:  0860        str      r0, [r1]
08008160:  0120        movs     r0, #1
08008162:  fff7e7fe    bl       #0x8007f34
08008166:  17e0        b        #0x8008198
08008168:  0020        movs     r0, #0
0800816a:  0e49        ldr      r1, [pc, #0x38]  ; =0x20000365 SRAM
0800816c:  0870        strb     r0, [r1]
0800816e:  0c48        ldr      r0, [pc, #0x30]  ; =0x20000ed8 SRAM
08008170:  4078        ldrb     r0, [r0, #1]
08008172:  0028        cmp      r0, #0
08008174:  10db        blt      #0x8008198
08008176:  0a48        ldr      r0, [pc, #0x28]  ; =0x20000ed8 SRAM
08008178:  4078        ldrb     r0, [r0, #1]
0800817a:  0428        cmp      r0, #4
0800817c:  0cda        bge      #0x8008198
0800817e:  0848        ldr      r0, [pc, #0x20]  ; =0x20000ed8 SRAM
08008180:  4078        ldrb     r0, [r0, #1]
08008182:  0e49        ldr      r1, [pc, #0x38]  ; =0x200003af SRAM
08008184:  0870        strb     r0, [r1]
08008186:  0420        movs     r0, #4
08008188:  0949        ldr      r1, [pc, #0x24]  ; =0x20000364 SRAM
0800818a:  0870        strb     r0, [r1]
0800818c:  0448        ldr      r0, [pc, #0x10]  ; =0x20000ed8 SRAM
0800818e:  0649        ldr      r1, [pc, #0x18]  ; =0x20000360 SRAM
08008190:  0860        str      r0, [r1]
08008192:  0220        movs     r0, #2
08008194:  00f0c0f8    bl       #0x8008318
08008198:  00bf        nop      
0800819a:  00bf        nop      
0800819c:  10bd        pop      {r4, pc}
0800819e:  0000        .short 0x0000
080081a0:  20000ed8    .word  0x20000ed8  SRAM
080081a4:  20000365    .word  0x20000365  SRAM
080081a8:  20000360    .word  0x20000360  SRAM
080081ac:  20000358    .word  0x20000358  SRAM
080081b0:  20000364    .word  0x20000364  SRAM
080081b4:  20000568    .word  0x20000568  SRAM
080081b8:  200005d8    .word  0x200005d8  SRAM
080081bc:  200003af    .word  0x200003af  SRAM

; ======== sub_080081c0  called from 800821c,8008288,8007eb8,80082f2,8007ea8
080081c0:  10b5        push     {r4, lr}
080081c2:  0548        ldr      r0, [pc, #0x14]  ; =0x40010804 GPIOA+0x4
080081c4:  0068        ldr      r0, [r0]
080081c6:  20f00f00    bic      r0, r0, #0xf
080081ca:  001d        adds     r0, r0, #4
080081cc:  0249        ldr      r1, [pc, #8]  ; =0x40010804 GPIOA+0x4
080081ce:  0860        str      r0, [r1]
080081d0:  00f0dcf8    bl       #0x800838c
080081d4:  10bd        pop      {r4, pc}
080081d6:  0000        .short 0x0000
080081d8:  40010804    .word  0x40010804  GPIOA+0x4

; ======== sub_080081dc  called from 80048e4
080081dc:  10b5        push     {r4, lr}
080081de:  0420        movs     r0, #4
080081e0:  0249        ldr      r1, [pc, #8]  ; =0x2000034d SRAM
080081e2:  0870        strb     r0, [r1]
080081e4:  0020        movs     r0, #0
080081e6:  00f003f8    bl       #0x80081f0
080081ea:  10bd        pop      {r4, pc}
080081ec:  2000034d    .word  0x2000034d  SRAM

; ======== sub_080081f0  called from 80081e6
080081f0:  10b5        push     {r4, lr}
080081f2:  0446        mov      r4, r0
080081f4:  24b1        cbz      r4, #0x8008200
080081f6:  012c        cmp      r4, #1
080081f8:  08d0        beq      #0x800820c
080081fa:  022c        cmp      r4, #2
080081fc:  28d1        bne      #0x8008250
080081fe:  0de0        b        #0x800821c
08008200:  0122        movs     r2, #1
08008202:  1449        ldr      r1, [pc, #0x50]  ; =0x80081f1 flash
08008204:  1e20        movs     r0, #0x1e
08008206:  01f031f8    bl       #0x800926c
0800820a:  21e0        b        #0x8008250
0800820c:  fff760fe    bl       #0x8007ed0
08008210:  0222        movs     r2, #2
08008212:  1049        ldr      r1, [pc, #0x40]  ; =0x80081f1 flash
08008214:  8c20        movs     r0, #0x8c
08008216:  01f029f8    bl       #0x800926c
0800821a:  19e0        b        #0x8008250
0800821c:  fff7d0ff    bl       #0x80081c0
08008220:  0d48        ldr      r0, [pc, #0x34]  ; =0x20000338 SRAM
08008222:  0068        ldr      r0, [r0]
08008224:  8088        ldrh     r0, [r0, #4]
08008226:  0c49        ldr      r1, [pc, #0x30]  ; =0x20000338 SRAM
08008228:  0968        ldr      r1, [r1]
0800822a:  0968        ldr      r1, [r1]
0800822c:  4861        str      r0, [r1, #0x14]
0800822e:  0320        movs     r0, #3
08008230:  0a49        ldr      r1, [pc, #0x28]  ; =0x20000364 SRAM
08008232:  0870        strb     r0, [r1]
08008234:  0a48        ldr      r0, [pc, #0x28]  ; =0x20000ed8 SRAM
08008236:  0b49        ldr      r1, [pc, #0x2c]  ; =0x20000360 SRAM
08008238:  0860        str      r0, [r1]
0800823a:  0020        movs     r0, #0
0800823c:  0a49        ldr      r1, [pc, #0x28]  ; =0x20000365 SRAM
0800823e:  0870        strb     r0, [r1]
08008240:  0120        movs     r0, #1
08008242:  fff777fe    bl       #0x8007f34
08008246:  43f69820    movw     r0, #0x3a98
0800824a:  00f00ff8    bl       #0x800826c
0800824e:  00bf        nop      
08008250:  00bf        nop      
08008252:  10bd        pop      {r4, pc}
08008254:  080081f1    .word  0x080081f1  flash
08008258:  20000338    .word  0x20000338  SRAM
0800825c:  20000364    .word  0x20000364  SRAM
08008260:  20000ed8    .word  0x20000ed8  SRAM
08008264:  20000360    .word  0x20000360  SRAM
08008268:  20000365    .word  0x20000365  SRAM

; ======== sub_0800826c  called from 800824a,8007f3c,80082e0,8007e64,8008320,80082f8,8007f0e,8007e22
0800826c:  10b5        push     {r4, lr}
0800826e:  0446        mov      r4, r0
08008270:  6000        lsls     r0, r4, #1
08008272:  0022        movs     r2, #0
08008274:  0149        ldr      r1, [pc, #4]  ; =0x8008281 flash
08008276:  00f0f9ff    bl       #0x800926c
0800827a:  10bd        pop      {r4, pc}
0800827c:  08008281    .word  0x08008281  flash

; ======== sub_08008280  called from 8008350,8007fdc
08008280:  10b5        push     {r4, lr}
08008282:  0446        mov      r4, r0
08008284:  00f005ff    bl       #0x8009092
08008288:  fff79aff    bl       #0x80081c0
0800828c:  00f06ef8    bl       #0x800836c
08008290:  0548        ldr      r0, [pc, #0x14]  ; =0x20000338 SRAM
08008292:  0068        ldr      r0, [r0]
08008294:  8088        ldrh     r0, [r0, #4]
08008296:  0449        ldr      r1, [pc, #0x10]  ; =0x20000338 SRAM
08008298:  0968        ldr      r1, [r1]
0800829a:  0968        ldr      r1, [r1]
0800829c:  0861        str      r0, [r1, #0x10]
0800829e:  0020        movs     r0, #0
080082a0:  0249        ldr      r1, [pc, #8]  ; =0x2000034d SRAM
080082a2:  0870        strb     r0, [r1]
080082a4:  10bd        pop      {r4, pc}
080082a6:  0000        .short 0x0000
080082a8:  20000338    .word  0x20000338  SRAM
080082ac:  2000034d    .word  0x2000034d  SRAM

; ======== sub_080082b0  called from 8007ebe
080082b0:  10b5        push     {r4, lr}
080082b2:  0446        mov      r4, r0
080082b4:  ecb9        cbnz     r4, #0x80082f2
080082b6:  1548        ldr      r0, [pc, #0x54]  ; =0x20000369 SRAM
080082b8:  0178        ldrb     r1, [r0]
080082ba:  0078        ldrb     r0, [r0]
080082bc:  401c        adds     r0, r0, #1
080082be:  134a        ldr      r2, [pc, #0x4c]  ; =0x20000369 SRAM
080082c0:  1070        strb     r0, [r2]
080082c2:  0120        movs     r0, #1
080082c4:  8840        lsls     r0, r1
080082c6:  1249        ldr      r1, [pc, #0x48]  ; =0x20000366 SRAM
080082c8:  0978        ldrb     r1, [r1]
080082ca:  0840        ands     r0, r1
080082cc:  38b9        cbnz     r0, #0x80082de
080082ce:  fff7fffd    bl       #0x8007ed0
080082d2:  0122        movs     r2, #1
080082d4:  0f49        ldr      r1, [pc, #0x3c]  ; =0x80082b1 flash
080082d6:  3c20        movs     r0, #0x3c
080082d8:  00f0c8ff    bl       #0x800926c
080082dc:  14e0        b        #0x8008308
080082de:  9620        movs     r0, #0x96
080082e0:  fff7c4ff    bl       #0x800826c
080082e4:  0948        ldr      r0, [pc, #0x24]  ; =0x20000369 SRAM
080082e6:  0078        ldrb     r0, [r0]
080082e8:  0728        cmp      r0, #7
080082ea:  0ddd        ble      #0x8008308
080082ec:  fff7b2fd    bl       #0x8007e54
080082f0:  0ae0        b        #0x8008308
080082f2:  fff765ff    bl       #0x80081c0
080082f6:  9620        movs     r0, #0x96
080082f8:  fff7b8ff    bl       #0x800826c
080082fc:  0348        ldr      r0, [pc, #0xc]  ; =0x20000369 SRAM
080082fe:  0078        ldrb     r0, [r0]
08008300:  0728        cmp      r0, #7
08008302:  01dd        ble      #0x8008308
08008304:  fff7a6fd    bl       #0x8007e54
08008308:  10bd        pop      {r4, pc}
0800830a:  0000        .short 0x0000
0800830c:  20000369    .word  0x20000369  SRAM
08008310:  20000366    .word  0x20000366  SRAM
08008314:  080082b1    .word  0x080082b1  flash

; ======== sub_08008318  called from 8007e7c,8008100,80080e8,800807a,8008012,800813e,8008194,8007ffe
08008318:  10b5        push     {r4, lr}
0800831a:  0446        mov      r4, r0
0800831c:  4ff49670    mov.w    r0, #0x12c
08008320:  fff7a4ff    bl       #0x800826c
08008324:  0548        ldr      r0, [pc, #0x14]  ; =0x20000360 SRAM
08008326:  0068        ldr      r0, [r0]
08008328:  0078        ldrb     r0, [r0]
0800832a:  0549        ldr      r1, [pc, #0x14]  ; =0x20000366 SRAM
0800832c:  0870        strb     r0, [r1]
0800832e:  0548        ldr      r0, [pc, #0x14]  ; =0x20000368 SRAM
08008330:  0470        strb     r4, [r0]
08008332:  0020        movs     r0, #0
08008334:  0449        ldr      r1, [pc, #0x10]  ; =0x20000369 SRAM
08008336:  0870        strb     r0, [r1]
08008338:  10bd        pop      {r4, pc}
0800833a:  0000        .short 0x0000
0800833c:  20000360    .word  0x20000360  SRAM
08008340:  20000366    .word  0x20000366  SRAM
08008344:  20000368    .word  0x20000368  SRAM
08008348:  20000369    .word  0x20000369  SRAM

; ======== sub_0800834c  called from 8007e82
0800834c:  10b5        push     {r4, lr}
0800834e:  0020        movs     r0, #0
08008350:  fff796ff    bl       #0x8008280
08008354:  10bd        pop      {r4, pc}
08008356:  0000        .short 0x0000

; ======== sub_08008358  called from 8007ed2,8007ea4
08008358:  0348        ldr      r0, [pc, #0xc]  ; =0x40012c0c TIM1+0xc
0800835a:  0088        ldrh     r0, [r0]
0800835c:  4ff6f971    movw     r1, #0xfff9
08008360:  0840        ands     r0, r1
08008362:  0149        ldr      r1, [pc, #4]  ; =0x40012c0c TIM1+0xc
08008364:  0880        strh     r0, [r1]
08008366:  7047        bx       lr
08008368:  40012c0c    .word  0x40012c0c  TIM1+0xc

; ======== sub_0800836c  called from 8008700,800828c
0800836c:  0648        ldr      r0, [pc, #0x18]  ; =0x40012c34 TIM1+0x34
0800836e:  0088        ldrh     r0, [r0]
08008370:  0548        ldr      r0, [pc, #0x14]  ; =0x40012c34 TIM1+0x34
08008372:  001d        adds     r0, r0, #4
08008374:  0088        ldrh     r0, [r0]
08008376:  0448        ldr      r0, [pc, #0x10]  ; =0x40012c34 TIM1+0x34
08008378:  2838        subs     r0, #0x28
0800837a:  0088        ldrh     r0, [r0]
0800837c:  40f00600    orr      r0, r0, #6
08008380:  0149        ldr      r1, [pc, #4]  ; =0x40012c34 TIM1+0x34
08008382:  2839        subs     r1, #0x28
08008384:  0880        strh     r0, [r1]
08008386:  7047        bx       lr
08008388:  40012c34    .word  0x40012c34  TIM1+0x34

; ======== sub_0800838c  called from 80081d0,8007f08,8008cca
0800838c:  0749        ldr      r1, [pc, #0x1c]  ; =0x40012c0c TIM1+0xc
0800838e:  0888        ldrh     r0, [r1]
08008390:  4ff6f971    movw     r1, #0xfff9
08008394:  0840        ands     r0, r1
08008396:  40f00400    orr      r0, r0, #4
0800839a:  0449        ldr      r1, [pc, #0x10]  ; =0x40012c0c TIM1+0xc
0800839c:  2831        adds     r1, #0x28
0800839e:  0988        ldrh     r1, [r1]
080083a0:  0249        ldr      r1, [pc, #8]  ; =0x40012c0c TIM1+0xc
080083a2:  2c31        adds     r1, #0x2c
080083a4:  0988        ldrh     r1, [r1]
080083a6:  0149        ldr      r1, [pc, #4]  ; =0x40012c0c TIM1+0xc
080083a8:  0880        strh     r0, [r1]
080083aa:  7047        bx       lr
080083ac:  40012c0c    .word  0x40012c0c  TIM1+0xc

; ======== sub_080083b0  called from 8006e3a
080083b0:  70b5        push     {r4, r5, r6, lr}
080083b2:  3d48        ldr      r0, [pc, #0xf4]  ; =0x200005d8 SRAM
080083b4:  846f        ldr      r4, [r0, #0x78]
080083b6:  0146        mov      r1, r0
080083b8:  c86d        ldr      r0, [r1, #0x5c]
080083ba:  01f089fa    bl       #0x80098d0
080083be:  0646        mov      r6, r0
080083c0:  01f0c2fa    bl       #0x8009948
080083c4:  3849        ldr      r1, [pc, #0xe0]  ; =0x200005d8 SRAM
080083c6:  0546        mov      r5, r0
080083c8:  c865        str      r0, [r1, #0x5c]
080083ca:  01f081fa    bl       #0x80098d0
080083ce:  00b2        sxth     r0, r0
080083d0:  3649        ldr      r1, [pc, #0xd8]  ; =0x2000036c SRAM
080083d2:  0880        strh     r0, [r1]
080083d4:  3449        ldr      r1, [pc, #0xd0]  ; =0x200005d8 SRAM
080083d6:  086e        ldr      r0, [r1, #0x60]
080083d8:  01f07afa    bl       #0x80098d0
080083dc:  0646        mov      r6, r0
080083de:  01f0b3fa    bl       #0x8009948
080083e2:  3149        ldr      r1, [pc, #0xc4]  ; =0x200005d8 SRAM
080083e4:  0546        mov      r5, r0
080083e6:  0866        str      r0, [r1, #0x60]
080083e8:  01f072fa    bl       #0x80098d0
080083ec:  00b2        sxth     r0, r0
080083ee:  3049        ldr      r1, [pc, #0xc0]  ; =0x2000036e SRAM
080083f0:  0880        strh     r0, [r1]
080083f2:  2d49        ldr      r1, [pc, #0xb4]  ; =0x200005d8 SRAM
080083f4:  486e        ldr      r0, [r1, #0x64]
080083f6:  01f06bfa    bl       #0x80098d0
080083fa:  0646        mov      r6, r0
080083fc:  01f0a4fa    bl       #0x8009948
08008400:  2949        ldr      r1, [pc, #0xa4]  ; =0x200005d8 SRAM
08008402:  0546        mov      r5, r0
08008404:  4866        str      r0, [r1, #0x64]
08008406:  01f063fa    bl       #0x80098d0
0800840a:  00b2        sxth     r0, r0
0800840c:  2949        ldr      r1, [pc, #0xa4]  ; =0x20000370 SRAM
0800840e:  0880        strh     r0, [r1]
08008410:  2549        ldr      r1, [pc, #0x94]  ; =0x200005d8 SRAM
08008412:  086f        ldr      r0, [r1, #0x70]
08008414:  01f05cfa    bl       #0x80098d0
08008418:  0646        mov      r6, r0
0800841a:  01f095fa    bl       #0x8009948
0800841e:  2249        ldr      r1, [pc, #0x88]  ; =0x200005d8 SRAM
08008420:  0546        mov      r5, r0
08008422:  0867        str      r0, [r1, #0x70]
08008424:  01f054fa    bl       #0x80098d0
08008428:  00b2        sxth     r0, r0
0800842a:  2349        ldr      r1, [pc, #0x8c]  ; =0x20000372 SRAM
0800842c:  0880        strh     r0, [r1]
0800842e:  1e49        ldr      r1, [pc, #0x78]  ; =0x200005d8 SRAM
08008430:  886e        ldr      r0, [r1, #0x68]
08008432:  01f04dfa    bl       #0x80098d0
08008436:  0646        mov      r6, r0
08008438:  01f086fa    bl       #0x8009948
0800843c:  1a49        ldr      r1, [pc, #0x68]  ; =0x200005d8 SRAM
0800843e:  0546        mov      r5, r0
08008440:  8866        str      r0, [r1, #0x68]
08008442:  01f045fa    bl       #0x80098d0
08008446:  00b2        sxth     r0, r0
08008448:  1c49        ldr      r1, [pc, #0x70]  ; =0x20000374 SRAM
0800844a:  0880        strh     r0, [r1]
0800844c:  1649        ldr      r1, [pc, #0x58]  ; =0x200005d8 SRAM
0800844e:  c86e        ldr      r0, [r1, #0x6c]
08008450:  01f03efa    bl       #0x80098d0
08008454:  0646        mov      r6, r0
08008456:  01f077fa    bl       #0x8009948
0800845a:  1349        ldr      r1, [pc, #0x4c]  ; =0x200005d8 SRAM
0800845c:  0546        mov      r5, r0
0800845e:  c866        str      r0, [r1, #0x6c]
08008460:  01f036fa    bl       #0x80098d0
08008464:  00b2        sxth     r0, r0
08008466:  1649        ldr      r1, [pc, #0x58]  ; =0x20000376 SRAM
08008468:  0880        strh     r0, [r1]
0800846a:  0f49        ldr      r1, [pc, #0x3c]  ; =0x200005d8 SRAM
0800846c:  486f        ldr      r0, [r1, #0x74]
0800846e:  01f02ffa    bl       #0x80098d0
08008472:  0646        mov      r6, r0
08008474:  01f068fa    bl       #0x8009948
08008478:  0b49        ldr      r1, [pc, #0x2c]  ; =0x200005d8 SRAM
0800847a:  0546        mov      r5, r0
0800847c:  4867        str      r0, [r1, #0x74]
0800847e:  01f027fa    bl       #0x80098d0
08008482:  00b2        sxth     r0, r0
08008484:  0f49        ldr      r1, [pc, #0x3c]  ; =0x20000378 SRAM
08008486:  0880        strh     r0, [r1]
08008488:  0f49        ldr      r1, [pc, #0x3c]  ; =0x447a0000 float 1000
0800848a:  2046        mov      r0, r4
0800848c:  01f088fa    bl       #0x80099a0
08008490:  01d2        bhs      #0x8008496
08008492:  0d4c        ldr      r4, [pc, #0x34]  ; =0x447a0000 float 1000
08008494:  05e0        b        #0x80084a2
08008496:  0d49        ldr      r1, [pc, #0x34]  ; =0x469c4000 float 20000
08008498:  2046        mov      r0, r4
0800849a:  01f081fb    bl       #0x8009ba0
0800849e:  00d2        bhs      #0x80084a2
080084a0:  0a4c        ldr      r4, [pc, #0x28]  ; =0x469c4000 float 20000
080084a2:  0148        ldr      r0, [pc, #4]  ; =0x200005d8 SRAM
080084a4:  8467        str      r4, [r0, #0x78]
080084a6:  70bd        pop      {r4, r5, r6, pc}
080084a8:  200005d8    .word  0x200005d8  SRAM
080084ac:  2000036c    .word  0x2000036c  SRAM
080084b0:  2000036e    .word  0x2000036e  SRAM
080084b4:  20000370    .word  0x20000370  SRAM
080084b8:  20000372    .word  0x20000372  SRAM
080084bc:  20000374    .word  0x20000374  SRAM
080084c0:  20000376    .word  0x20000376  SRAM
080084c4:  20000378    .word  0x20000378  SRAM
080084c8:  447a0000    .word  0x447a0000  float 1000
080084cc:  469c4000    .word  0x469c4000  float 20000

; ======== bootloader_check_bkp_magic  called from 800852a
080084d0:  70b5        push     {r4, r5, r6, lr}
080084d2:  00f095f8    bl       #0x8008600
080084d6:  1149        ldr      r1, [pc, #0x44]  ; =0xdecea5ed 
080084d8:  8842        cmp      r0, r1
080084da:  1dd1        bne      #0x8008518
080084dc:  0020        movs     r0, #0
080084de:  00f0a7f8    bl       #0x8008630
080084e2:  0121        movs     r1, #1
080084e4:  1d20        movs     r0, #0x1d
080084e6:  fbf7c5ff    bl       #0x8004474
080084ea:  0121        movs     r1, #1
080084ec:  0c48        ldr      r0, [pc, #0x30]  ; =0x300200 
080084ee:  fbf761fe    bl       #0x80041b4
080084f2:  0821        movs     r1, #8
080084f4:  0b48        ldr      r0, [pc, #0x2c]  ; =0x40010c00 GPIOB
080084f6:  fef7fffc    bl       #0x8006ef8
080084fa:  0446        mov      r4, r0
080084fc:  a088        ldrh     r0, [r4, #4]
080084fe:  2168        ldr      r1, [r4]
08008500:  4861        str      r0, [r1, #0x14]
08008502:  1021        movs     r1, #0x10
08008504:  0748        ldr      r0, [pc, #0x1c]  ; =0x40010c00 GPIOB
08008506:  fef7f7fc    bl       #0x8006ef8
0800850a:  0546        mov      r5, r0
0800850c:  a888        ldrh     r0, [r5, #4]
0800850e:  2968        ldr      r1, [r5]
08008510:  4861        str      r0, [r1, #0x14]
08008512:  f7f7c3fe    bl       #0x800029c
08008516:  00bf        nop      
08008518:  70bd        pop      {r4, r5, r6, pc}
0800851a:  0000        .short 0x0000
0800851c:  decea5ed    .word  0xdecea5ed  
08008520:  00300200    .word  0x00300200  
08008524:  40010c00    .word  0x40010c00  GPIOB

; ======== rccInit_upstream  called from 8007a8e
08008528:  08b5        push     {r3, lr}
0800852a:  fff7d1ff    bl       #0x80084d0  ; bootloader_check_bkp_magic
0800852e:  2f48        ldr      r0, [pc, #0xbc]  ; =0xe000ed24 SCB+0x24
08008530:  0068        ldr      r0, [r0]
08008532:  40f48020    orr      r0, r0, #0x40000
08008536:  2d49        ldr      r1, [pc, #0xb4]  ; =0xe000ed24 SCB+0x24
08008538:  0860        str      r0, [r1]
0800853a:  0846        mov      r0, r1
0800853c:  0068        ldr      r0, [r0]
0800853e:  40f40030    orr      r0, r0, #0x20000
08008542:  0860        str      r0, [r1]
08008544:  0846        mov      r0, r1
08008546:  0068        ldr      r0, [r0]
08008548:  40f48030    orr      r0, r0, #0x10000
0800854c:  0860        str      r0, [r1]
0800854e:  0121        movs     r1, #1
08008550:  1c20        movs     r0, #0x1c
08008552:  fbf78fff    bl       #0x8004474
08008556:  0121        movs     r1, #1
08008558:  c802        lsls     r0, r1, #0xb
0800855a:  fbf78bff    bl       #0x8004474
0800855e:  0121        movs     r1, #1
08008560:  0846        mov      r0, r1
08008562:  fbf777ff    bl       #0x8004454
08008566:  0121        movs     r1, #1
08008568:  0220        movs     r0, #2
0800856a:  fbf773ff    bl       #0x8004454
0800856e:  0121        movs     r1, #1
08008570:  0420        movs     r0, #4
08008572:  fbf76fff    bl       #0x8004454
08008576:  0121        movs     r1, #1
08008578:  4802        lsls     r0, r1, #9
0800857a:  fbf77bff    bl       #0x8004474
0800857e:  0121        movs     r1, #1
08008580:  8802        lsls     r0, r1, #0xa
08008582:  fbf777ff    bl       #0x8004474
08008586:  0121        movs     r1, #1
08008588:  0846        mov      r0, r1
0800858a:  fbf773ff    bl       #0x8004474
0800858e:  0121        movs     r1, #1
08008590:  0846        mov      r0, r1
08008592:  fbf74fff    bl       #0x8004434
08008596:  0121        movs     r1, #1
08008598:  0220        movs     r0, #2
0800859a:  fbf74bff    bl       #0x8004434
0800859e:  0121        movs     r1, #1
080085a0:  8803        lsls     r0, r1, #0xe
080085a2:  fbf767ff    bl       #0x8004474
080085a6:  0121        movs     r1, #1
080085a8:  4ff0c050    mov.w    r0, #0x18000000
080085ac:  fbf752ff    bl       #0x8004454
080085b0:  4ff6ff70    movw     r0, #0xffff
080085b4:  adf80000    strh.w   r0, [sp]
080085b8:  0020        movs     r0, #0
080085ba:  8df80300    strb.w   r0, [sp, #3]
080085be:  6946        mov      r1, sp
080085c0:  0b48        ldr      r0, [pc, #0x2c]  ; =0x40010800 GPIOA
080085c2:  fbf76cfd    bl       #0x800409e
080085c6:  6946        mov      r1, sp
080085c8:  0a48        ldr      r0, [pc, #0x28]  ; =0x40010c00 GPIOB
080085ca:  fbf768fd    bl       #0x800409e
080085ce:  6946        mov      r1, sp
080085d0:  0948        ldr      r0, [pc, #0x24]  ; =0x40011000 GPIOC
080085d2:  fbf764fd    bl       #0x800409e
080085d6:  0121        movs     r1, #1
080085d8:  0848        ldr      r0, [pc, #0x20]  ; =0x300200 
080085da:  fbf7ebfd    bl       #0x80041b4
080085de:  4ff40040    mov.w    r0, #0x8000
080085e2:  fbf71bff    bl       #0x800441c  ; RCC_ADCCLKConfig
080085e6:  fbf755ff    bl       #0x8004494  ; RCC_ClearFlag
080085ea:  08bd        pop      {r3, pc}
080085ec:  e000ed24    .word  0xe000ed24  SCB+0x24
080085f0:  40010800    .word  0x40010800  GPIOA
080085f4:  40010c00    .word  0x40010c00  GPIOB
080085f8:  40011000    .word  0x40011000  GPIOC
080085fc:  00300200    .word  0x00300200  

; ======== sub_08008600  called from 80084d2
08008600:  0348        ldr      r0, [pc, #0xc]  ; =0x40006c08 BKP+0x8
08008602:  0088        ldrh     r0, [r0]
08008604:  0249        ldr      r1, [pc, #8]  ; =0x40006c08 BKP+0x8
08008606:  0831        adds     r1, #8
08008608:  0988        ldrh     r1, [r1]
0800860a:  40ea0140    orr.w    r0, r0, r1, lsl #16
0800860e:  7047        bx       lr
08008610:  40006c08    .word  0x40006c08  BKP+0x8
08008614:  4803b510    .word  0x4803b510  float 134868
08008618:  f80af000    .word  0xf80af000  
0800861c:  49034802    .word  0x49034802  float 537728
08008620:  bd106008    .word  0xbd106008  
08008624:  decea5ed    .word  0xdecea5ed  
08008628:  05fa0004    .word  0x05fa0004  
0800862c:  e000ed0c    .word  0xe000ed0c  SCB+0xc

; ======== sub_08008630  called from 80084de
08008630:  10b5        push     {r4, lr}
08008632:  0446        mov      r4, r0
08008634:  0121        movs     r1, #1
08008636:  4ff0c050    mov.w    r0, #0x18000000
0800863a:  fbf70bff    bl       #0x8004454
0800863e:  0648        ldr      r0, [pc, #0x18]  ; =0x40007000 PWR
08008640:  0068        ldr      r0, [r0]
08008642:  40f48070    orr      r0, r0, #0x100
08008646:  0449        ldr      r1, [pc, #0x10]  ; =0x40007000 PWR
08008648:  0860        str      r0, [r1]
0800864a:  0449        ldr      r1, [pc, #0x10]  ; =0x40006c08 BKP+0x8
0800864c:  0c80        strh     r4, [r1]
0800864e:  200c        lsrs     r0, r4, #0x10
08008650:  0249        ldr      r1, [pc, #8]  ; =0x40006c08 BKP+0x8
08008652:  0831        adds     r1, #8
08008654:  0880        strh     r0, [r1]
08008656:  10bd        pop      {r4, pc}
08008658:  40007000    .word  0x40007000  PWR
0800865c:  40006c08    .word  0x40006c08  BKP+0x8

; ======== runArm  called from 8008a2c,8008cc6
08008660:  10b5        push     {r4, lr}
08008662:  0020        movs     r0, #0
08008664:  fef7c0ff    bl       #0x80075e8  ; fetSetDutyCycle
08008668:  00f004fd    bl       #0x8009074
0800866c:  1a48        ldr      r0, [pc, #0x68]  ; =0x20000334 SRAM
0800866e:  0068        ldr      r0, [r0]
08008670:  8088        ldrh     r0, [r0, #4]
08008672:  1949        ldr      r1, [pc, #0x64]  ; =0x20000334 SRAM
08008674:  0968        ldr      r1, [r1]
08008676:  0968        ldr      r1, [r1]
08008678:  0861        str      r0, [r1, #0x10]
0800867a:  1848        ldr      r0, [pc, #0x60]  ; =0x20000338 SRAM
0800867c:  0068        ldr      r0, [r0]
0800867e:  8088        ldrh     r0, [r0, #4]
08008680:  1649        ldr      r1, [pc, #0x58]  ; =0x20000338 SRAM
08008682:  0968        ldr      r1, [r1]
08008684:  0968        ldr      r1, [r1]
08008686:  4861        str      r0, [r1, #0x14]
08008688:  1548        ldr      r0, [pc, #0x54]  ; =0x200003af SRAM
0800868a:  0078        ldrb     r0, [r0]
0800868c:  0328        cmp      r0, #3
0800868e:  03d1        bne      #0x8008698
08008690:  0420        movs     r0, #4
08008692:  1449        ldr      r1, [pc, #0x50]  ; =0x2000034c SRAM
08008694:  0870        strb     r0, [r1]
08008696:  0ce0        b        #0x80086b2
08008698:  0120        movs     r0, #1
0800869a:  1249        ldr      r1, [pc, #0x48]  ; =0x2000034c SRAM
0800869c:  0870        strb     r0, [r1]
0800869e:  1248        ldr      r0, [pc, #0x48]  ; =0x2000034d SRAM
080086a0:  0078        ldrb     r0, [r0]
080086a2:  0128        cmp      r0, #1
080086a4:  02d1        bne      #0x80086ac
080086a6:  0020        movs     r0, #0
080086a8:  0d49        ldr      r1, [pc, #0x34]  ; =0x200003af SRAM
080086aa:  0870        strb     r0, [r1]
080086ac:  0020        movs     r0, #0
080086ae:  fef7b3fe    bl       #0x8007418
080086b2:  0024        movs     r4, #0
080086b4:  09e0        b        #0x80086ca
080086b6:  4ff41671    mov.w    r1, #0x258
080086ba:  fa20        movs     r0, #0xfa
080086bc:  fef744fc    bl       #0x8006f48  ; fetBeep
080086c0:  42f21070    movw     r0, #0x2710
080086c4:  00f0f4fc    bl       #0x80090b0
080086c8:  641c        adds     r4, r4, #1
080086ca:  0548        ldr      r0, [pc, #0x14]  ; =0x200003af SRAM
080086cc:  0078        ldrb     r0, [r0]
080086ce:  401c        adds     r0, r0, #1
080086d0:  8442        cmp      r4, r0
080086d2:  f0db        blt      #0x80086b6
080086d4:  10bd        pop      {r4, pc}
080086d6:  0000        .short 0x0000
080086d8:  20000334    .word  0x20000334  SRAM
080086dc:  20000338    .word  0x20000338  SRAM
080086e0:  200003af    .word  0x200003af  SRAM
080086e4:  2000034c    .word  0x2000034c  SRAM
080086e8:  2000034d    .word  0x2000034d  SRAM

; ======== runDisarm  called from 80043c6,8008ca4,8008cc0,8008cf0
080086ec:  10b5        push     {r4, lr}
080086ee:  0446        mov      r4, r0
080086f0:  0020        movs     r0, #0
080086f2:  fef779ff    bl       #0x80075e8  ; fetSetDutyCycle
080086f6:  00f0bdfc    bl       #0x8009074
080086fa:  0020        movs     r0, #0
080086fc:  0a49        ldr      r1, [pc, #0x28]  ; =0x2000034c SRAM
080086fe:  0870        strb     r0, [r1]
08008700:  fff734fe    bl       #0x800836c
08008704:  0948        ldr      r0, [pc, #0x24]  ; =0x20000338 SRAM
08008706:  0068        ldr      r0, [r0]
08008708:  8088        ldrh     r0, [r0, #4]
0800870a:  0849        ldr      r1, [pc, #0x20]  ; =0x20000338 SRAM
0800870c:  0968        ldr      r1, [r1]
0800870e:  0968        ldr      r1, [r1]
08008710:  0861        str      r0, [r1, #0x10]
08008712:  0748        ldr      r0, [pc, #0x1c]  ; =0x20000334 SRAM
08008714:  0068        ldr      r0, [r0]
08008716:  8088        ldrh     r0, [r0, #4]
08008718:  0549        ldr      r1, [pc, #0x14]  ; =0x20000334 SRAM
0800871a:  0968        ldr      r1, [r1]
0800871c:  0968        ldr      r1, [r1]
0800871e:  4861        str      r0, [r1, #0x14]
08008720:  0449        ldr      r1, [pc, #0x10]  ; =0x200003ac SRAM
08008722:  0c70        strb     r4, [r1]
08008724:  10bd        pop      {r4, pc}
08008726:  0000        .short 0x0000
08008728:  2000034c    .word  0x2000034c  SRAM
0800872c:  20000338    .word  0x20000338  SRAM
08008730:  20000334    .word  0x20000334  SRAM
08008734:  200003ac    .word  0x200003ac  SRAM
08008738:  47f0e92d    .word  0x47f0e92d  float 123346
0800873c:  25004604    .word  0x25004604  
08008740:  46202100    .word  0x46202100  float 10248.2
08008744:  fa2cf001    .word  0xfa2cf001  
08008748:  4910d904    .word  0x4910d904  float 593296
0800874c:  f0014620    .word  0xf0014620  
08008750:  d818f927    .word  0xd818f927  
08008754:  490e2000    .word  0x490e2000  float 582144
08008758:  f7fe7008    .word  0xf7fe7008  
0800875c:  480dfe5d    .word  0x480dfe5d  float 145401
08008760:  f0016800    .word  0xf0016800  
08008764:  4681f8f1    .word  0x4681f8f1  float 16636.5
08008768:  f0014621    .word  0xf0014621  
0800876c:  4680f94d    .word  0x4680f94d  float 16508.7
08008770:  f0014909    .word  0xf0014909  
08008774:  4607f949    .word  0x4607f949  float 8702.32
08008778:  f8c6f001    .word  0xf8c6f001  
0800877c:  4630b286    .word  0x4630b286  float 11308.6
08008780:  ff32f7fe    .word  0xff32f7fe  
08008784:  46282501    .word  0x46282501  float 10761.3
08008788:  87f0e8bd    .word  0x87f0e8bd  
0800878c:  42c80000    .word  0x42c80000  float 100
08008790:  200003af    .word  0x200003af  SRAM
08008794:  200002f8    .word  0x200002f8  SRAM
08008798:  3c23d70a    .word  0x3c23d70a  

; ======== runFeedIWDG_stub  called from 8006ece,8006e80,8006f66,8006f84,80046b0
0800879c:  7047        bx       lr

; ======== runIWDGInit_stub  called from 8006e72,8006ee6,8006f5a,8006fac,80087fc
0800879e:  0146        mov      r1, r0
080087a0:  0020        movs     r0, #0
080087a2:  7047        bx       lr

; ======== runInit  called from 8007ade
080087a4:  10b5        push     {r4, lr}
080087a6:  00f0e5f9    bl       #0x8008b74
080087aa:  00f073f9    bl       #0x8008a94
080087ae:  1549        ldr      r1, [pc, #0x54]  ; =0x200005d8 SRAM
080087b0:  4868        ldr      r0, [r1, #4]
080087b2:  01f0a9f8    bl       #0x8009908
080087b6:  1449        ldr      r1, [pc, #0x50]  ; =0x200003af SRAM
080087b8:  0870        strb     r0, [r1]
080087ba:  1448        ldr      r0, [pc, #0x50]  ; =0x20000014 SRAM
080087bc:  0068        ldr      r0, [r0]
080087be:  4ff47a71    mov.w    r1, #0x3e8
080087c2:  b0fbf1f4    udiv     r4, r0, r1
080087c6:  b4f1807f    cmp.w    r4, #0x1000000
080087ca:  00d3        blo      #0x80087ce
080087cc:  11e0        b        #0x80087f2
080087ce:  24f07f40    bic      r0, r4, #0xff000000
080087d2:  401e        subs     r0, r0, #1
080087d4:  4ff0e021    mov.w    r1, #-0x1fff2000
080087d8:  4861        str      r0, [r1, #0x14]
080087da:  0f21        movs     r1, #0xf
080087dc:  4ff0ff30    mov.w    r0, #-1
080087e0:  fbf7d6fd    bl       #0x8004390
080087e4:  0020        movs     r0, #0
080087e6:  4ff0e021    mov.w    r1, #-0x1fff2000
080087ea:  8861        str      r0, [r1, #0x18]
080087ec:  0720        movs     r0, #7
080087ee:  0861        str      r0, [r1, #0x10]
080087f0:  00bf        nop      
080087f2:  0221        movs     r1, #2
080087f4:  c81e        subs     r0, r1, #3
080087f6:  fbf7cbfd    bl       #0x8004390
080087fa:  1420        movs     r0, #0x14
080087fc:  fff7cfff    bl       #0x800879e  ; runIWDGInit_stub
08008800:  10bd        pop      {r4, pc}
08008802:  0000        .short 0x0000
08008804:  200005d8    .word  0x200005d8  SRAM
08008808:  200003af    .word  0x200003af  SRAM
0800880c:  20000014    .word  0x20000014  SRAM

; ======== sub_08008810  called from 8004924
08008810:  2de9fc5f    push.w   {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
08008814:  0446        mov      r4, r0
08008816:  8f49        ldr      r1, [pc, #0x23c]  ; =0x200005d8 SRAM
08008818:  d1f8a400    ldr.w    r0, [r1, #0xa4]
0800881c:  0021        movs     r1, #0
0800881e:  01f023f8    bl       #0x8009868
08008822:  21d0        beq      #0x8008868
08008824:  8b48        ldr      r0, [pc, #0x22c]  ; =0x200005d8 SRAM
08008826:  d0f8a410    ldr.w    r1, [r0, #0xa4]
0800882a:  4ff07e50    mov.w    r0, #0x3f800000
0800882e:  00f0e5fe    bl       #0x80095fc
08008832:  0746        mov      r7, r0
08008834:  2046        mov      r0, r4
08008836:  01f09ff8    bl       #0x8009978
0800883a:  0646        mov      r6, r0
0800883c:  8549        ldr      r1, [pc, #0x214]  ; =0x200005d8 SRAM
0800883e:  d1f8a400    ldr.w    r0, [r1, #0xa4]
08008842:  8549        ldr      r1, [pc, #0x214]  ; =0x200003bc SRAM
08008844:  0968        ldr      r1, [r1]
08008846:  01f0dff8    bl       #0x8009a08
0800884a:  8046        mov      r8, r0
0800884c:  3146        mov      r1, r6
0800884e:  00f0d5fe    bl       #0x80095fc
08008852:  0546        mov      r5, r0
08008854:  3946        mov      r1, r7
08008856:  00f045ff    bl       #0x80096e4
0800885a:  7f49        ldr      r1, [pc, #0x1fc]  ; =0x200003bc SRAM
0800885c:  0860        str      r0, [r1]
0800885e:  0846        mov      r0, r1
08008860:  0068        ldr      r0, [r0]
08008862:  01f051f8    bl       #0x8009908
08008866:  84b2        uxth     r4, r0
08008868:  7c48        ldr      r0, [pc, #0x1f0]  ; =0x2000034c SRAM
0800886a:  0078        ldrb     r0, [r0]
0800886c:  0428        cmp      r0, #4
0800886e:  7cd1        bne      #0x800896a
08008870:  7b48        ldr      r0, [pc, #0x1ec]  ; =0x200003b8 SRAM
08008872:  0088        ldrh     r0, [r0]
08008874:  8442        cmp      r4, r0
08008876:  78d0        beq      #0x800896a
08008878:  7a48        ldr      r0, [pc, #0x1e8]  ; =0x200003af SRAM
0800887a:  0078        ldrb     r0, [r0]
0800887c:  98b9        cbnz     r0, #0x80088a6
0800887e:  7a48        ldr      r0, [pc, #0x1e8]  ; =0x20000374 SRAM
08008880:  b0f90000    ldrsh.w  r0, [r0]
08008884:  201a        subs     r0, r4, r0
08008886:  7949        ldr      r1, [pc, #0x1e4]  ; =0x200002f8 SRAM
08008888:  0968        ldr      r1, [r1]
0800888a:  4843        muls     r0, r1, r0
0800888c:  7849        ldr      r1, [pc, #0x1e0]  ; =0x20000376 SRAM
0800888e:  b1f90010    ldrsh.w  r1, [r1]
08008892:  754a        ldr      r2, [pc, #0x1d4]  ; =0x20000374 SRAM
08008894:  b2f90020    ldrsh.w  r2, [r2]
08008898:  891a        subs     r1, r1, r2
0800889a:  90fbf1f5    sdiv     r5, r0, r1
0800889e:  2846        mov      r0, r5
080088a0:  fef7a2fe    bl       #0x80075e8  ; fetSetDutyCycle
080088a4:  95e0        b        #0x80089d2
080088a6:  6f48        ldr      r0, [pc, #0x1bc]  ; =0x200003af SRAM
080088a8:  0078        ldrb     r0, [r0]
080088aa:  0128        cmp      r0, #1
080088ac:  27d1        bne      #0x80088fe
080088ae:  7049        ldr      r1, [pc, #0x1c0]  ; =0x20000376 SRAM
080088b0:  b1f90010    ldrsh.w  r1, [r1]
080088b4:  6c4a        ldr      r2, [pc, #0x1b0]  ; =0x20000374 SRAM
080088b6:  b2f90020    ldrsh.w  r2, [r2]
080088ba:  881a        subs     r0, r1, r2
080088bc:  01f044f8    bl       #0x8009948
080088c0:  0746        mov      r7, r0
080088c2:  6949        ldr      r1, [pc, #0x1a4]  ; =0x20000374 SRAM
080088c4:  b1f90010    ldrsh.w  r1, [r1]
080088c8:  601a        subs     r0, r4, r1
080088ca:  01f03df8    bl       #0x8009948
080088ce:  8046        mov      r8, r0
080088d0:  6048        ldr      r0, [pc, #0x180]  ; =0x200005d8 SRAM
080088d2:  816f        ldr      r1, [r0, #0x78]
080088d4:  4046        mov      r0, r8
080088d6:  01f097f8    bl       #0x8009a08
080088da:  0646        mov      r6, r0
080088dc:  3946        mov      r1, r7
080088de:  00f001ff    bl       #0x80096e4
080088e2:  0546        mov      r5, r0
080088e4:  5b48        ldr      r0, [pc, #0x16c]  ; =0x200005d8 SRAM
080088e6:  816f        ldr      r1, [r0, #0x78]
080088e8:  2846        mov      r0, r5
080088ea:  01f059f9    bl       #0x8009ba0
080088ee:  02d2        bhs      #0x80088f6
080088f0:  5848        ldr      r0, [pc, #0x160]  ; =0x200005d8 SRAM
080088f2:  806f        ldr      r0, [r0, #0x78]
080088f4:  00e0        b        #0x80088f8
080088f6:  2846        mov      r0, r5
080088f8:  5e49        ldr      r1, [pc, #0x178]  ; =0x2000039c SRAM
080088fa:  0860        str      r0, [r1]
080088fc:  69e0        b        #0x80089d2
080088fe:  5948        ldr      r0, [pc, #0x164]  ; =0x200003af SRAM
08008900:  0078        ldrb     r0, [r0]
08008902:  0228        cmp      r0, #2
08008904:  5ed1        bne      #0x80089c4
08008906:  5a49        ldr      r1, [pc, #0x168]  ; =0x20000376 SRAM
08008908:  b1f90010    ldrsh.w  r1, [r1]
0800890c:  564a        ldr      r2, [pc, #0x158]  ; =0x20000374 SRAM
0800890e:  b2f90020    ldrsh.w  r2, [r2]
08008912:  881a        subs     r0, r1, r2
08008914:  01f018f8    bl       #0x8009948
08008918:  8046        mov      r8, r0
0800891a:  5349        ldr      r1, [pc, #0x14c]  ; =0x20000374 SRAM
0800891c:  b1f90010    ldrsh.w  r1, [r1]
08008920:  601a        subs     r0, r4, r1
08008922:  01f011f8    bl       #0x8009948
08008926:  8146        mov      sb, r0
08008928:  5348        ldr      r0, [pc, #0x14c]  ; =0x200003b0 SRAM
0800892a:  0168        ldr      r1, [r0]
0800892c:  4846        mov      r0, sb
0800892e:  01f06bf8    bl       #0x8009a08
08008932:  0746        mov      r7, r0
08008934:  4146        mov      r1, r8
08008936:  00f0d5fe    bl       #0x80096e4
0800893a:  0646        mov      r6, r0
0800893c:  0021        movs     r1, #0
0800893e:  3046        mov      r0, r6
08008940:  01f02ef9    bl       #0x8009ba0
08008944:  30d2        bhs      #0x80089a8
08008946:  4348        ldr      r0, [pc, #0x10c]  ; =0x200005d8 SRAM
08008948:  d0f88c10    ldr.w    r1, [r0, #0x8c]
0800894c:  4ff08040    mov.w    r0, #0x40000000
08008950:  01f05af8    bl       #0x8009a08
08008954:  0190        str      r0, [sp, #4]
08008956:  3f48        ldr      r0, [pc, #0xfc]  ; =0x200005d8 SRAM
08008958:  d0f88c10    ldr.w    r1, [r0, #0x8c]
0800895c:  4ff08140    mov.w    r0, #0x40800000
08008960:  01f052f8    bl       #0x8009a08
08008964:  8346        mov      fp, r0
08008966:  3146        mov      r1, r6
08008968:  00e0        b        #0x800896c
0800896a:  35e0        b        #0x80089d8
0800896c:  01f04cf8    bl       #0x8009a08
08008970:  8246        mov      sl, r0
08008972:  384a        ldr      r2, [pc, #0xe0]  ; =0x200005d8 SRAM
08008974:  d2f88810    ldr.w    r1, [r2, #0x88]
08008978:  d2f88800    ldr.w    r0, [r2, #0x88]
0800897c:  01f044f8    bl       #0x8009a08
08008980:  5146        mov      r1, sl
08008982:  0090        str      r0, [sp]
08008984:  00f03afe    bl       #0x80095fc
08008988:  8146        mov      sb, r0
0800898a:  00f04ffb    bl       #0x800902c
0800898e:  8046        mov      r8, r0
08008990:  3048        ldr      r0, [pc, #0xc0]  ; =0x200005d8 SRAM
08008992:  d0f88810    ldr.w    r1, [r0, #0x88]
08008996:  4046        mov      r0, r8
08008998:  01f0f6f9    bl       #0x8009d88
0800899c:  0746        mov      r7, r0
0800899e:  0199        ldr      r1, [sp, #4]
080089a0:  00f0a0fe    bl       #0x80096e4
080089a4:  0546        mov      r5, r0
080089a6:  00e0        b        #0x80089aa
080089a8:  0025        movs     r5, #0
080089aa:  2a48        ldr      r0, [pc, #0xa8]  ; =0x200005d8 SRAM
080089ac:  816f        ldr      r1, [r0, #0x78]
080089ae:  2846        mov      r0, r5
080089b0:  01f0f6f8    bl       #0x8009ba0
080089b4:  02d2        bhs      #0x80089bc
080089b6:  2748        ldr      r0, [pc, #0x9c]  ; =0x200005d8 SRAM
080089b8:  806f        ldr      r0, [r0, #0x78]
080089ba:  00e0        b        #0x80089be
080089bc:  2846        mov      r0, r5
080089be:  2d49        ldr      r1, [pc, #0xb4]  ; =0x2000039c SRAM
080089c0:  0860        str      r0, [r1]
080089c2:  06e0        b        #0x80089d2
080089c4:  2748        ldr      r0, [pc, #0x9c]  ; =0x200003af SRAM
080089c6:  0078        ldrb     r0, [r0]
080089c8:  0328        cmp      r0, #3
080089ca:  02d1        bne      #0x80089d2
080089cc:  2046        mov      r0, r4
080089ce:  fef7c7fc    bl       #0x8007360
080089d2:  2348        ldr      r0, [pc, #0x8c]  ; =0x200003b8 SRAM
080089d4:  0480        strh     r4, [r0]
080089d6:  2fe0        b        #0x8008a38
080089d8:  2048        ldr      r0, [pc, #0x80]  ; =0x2000034c SRAM
080089da:  0078        ldrb     r0, [r0]
080089dc:  0228        cmp      r0, #2
080089de:  03d0        beq      #0x80089e8
080089e0:  1e48        ldr      r0, [pc, #0x78]  ; =0x2000034c SRAM
080089e2:  0078        ldrb     r0, [r0]
080089e4:  0328        cmp      r0, #3
080089e6:  0bd1        bne      #0x8008a00
080089e8:  1f48        ldr      r0, [pc, #0x7c]  ; =0x20000374 SRAM
080089ea:  b0f90000    ldrsh.w  r0, [r0]
080089ee:  8442        cmp      r4, r0
080089f0:  06dc        bgt      #0x8008a00
080089f2:  0020        movs     r0, #0
080089f4:  fef7f8fd    bl       #0x80075e8  ; fetSetDutyCycle
080089f8:  0420        movs     r0, #4
080089fa:  1849        ldr      r1, [pc, #0x60]  ; =0x2000034c SRAM
080089fc:  0870        strb     r0, [r1]
080089fe:  1be0        b        #0x8008a38
08008a00:  1648        ldr      r0, [pc, #0x58]  ; =0x2000034c SRAM
08008a02:  0078        ldrb     r0, [r0]
08008a04:  a8b9        cbnz     r0, #0x8008a32
08008a06:  1d48        ldr      r0, [pc, #0x74]  ; =0x20000370 SRAM
08008a08:  b0f90000    ldrsh.w  r0, [r0]
08008a0c:  8442        cmp      r4, r0
08008a0e:  10dd        ble      #0x8008a32
08008a10:  1548        ldr      r0, [pc, #0x54]  ; =0x20000374 SRAM
08008a12:  b0f90000    ldrsh.w  r0, [r0]
08008a16:  8442        cmp      r4, r0
08008a18:  0bdc        bgt      #0x8008a32
08008a1a:  1948        ldr      r0, [pc, #0x64]  ; =0x200003ae SRAM
08008a1c:  0078        ldrb     r0, [r0]
08008a1e:  401c        adds     r0, r0, #1
08008a20:  1749        ldr      r1, [pc, #0x5c]  ; =0x200003ae SRAM
08008a22:  0870        strb     r0, [r1]
08008a24:  0846        mov      r0, r1
08008a26:  0078        ldrb     r0, [r0]
08008a28:  1428        cmp      r0, #0x14
08008a2a:  05dd        ble      #0x8008a38
08008a2c:  fff718fe    bl       #0x8008660  ; runArm
08008a30:  02e0        b        #0x8008a38
08008a32:  0020        movs     r0, #0
08008a34:  1249        ldr      r1, [pc, #0x48]  ; =0x200003ae SRAM
08008a36:  0870        strb     r0, [r1]
08008a38:  0848        ldr      r0, [pc, #0x20]  ; =0x2000034c SRAM
08008a3a:  0078        ldrb     r0, [r0]
08008a3c:  0128        cmp      r0, #1
08008a3e:  06d1        bne      #0x8008a4e
08008a40:  1048        ldr      r0, [pc, #0x40]  ; =0x20000378 SRAM
08008a42:  b0f90000    ldrsh.w  r0, [r0]
08008a46:  8442        cmp      r4, r0
08008a48:  01db        blt      #0x8008a4e
08008a4a:  00f0bdf8    bl       #0x8008bc8
08008a4e:  bde8fc9f    pop.w    {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
08008a52:  0000        .short 0x0000
08008a54:  200005d8    .word  0x200005d8  SRAM
08008a58:  200003bc    .word  0x200003bc  SRAM
08008a5c:  2000034c    .word  0x2000034c  SRAM
08008a60:  200003b8    .word  0x200003b8  SRAM
08008a64:  200003af    .word  0x200003af  SRAM
08008a68:  20000374    .word  0x20000374  SRAM
08008a6c:  200002f8    .word  0x200002f8  SRAM
08008a70:  20000376    .word  0x20000376  SRAM
08008a74:  2000039c    .word  0x2000039c  SRAM
08008a78:  200003b0    .word  0x200003b0  SRAM
08008a7c:  20000370    .word  0x20000370  SRAM
08008a80:  200003ae    .word  0x200003ae  SRAM
08008a84:  20000378    .word  0x20000378  SRAM

; ======== sub_08008a88  called from 8008bca
08008a88:  0020        movs     r0, #0
08008a8a:  0149        ldr      r1, [pc, #4]  ; =0x200003a0 SRAM
08008a8c:  0860        str      r0, [r1]
08008a8e:  7047        bx       lr
08008a90:  200003a0    .word  0x200003a0  SRAM

; ======== sub_08008a94  called from 8006e36,80087aa
08008a94:  2de9f041    push.w   {r4, r5, r6, r7, r8, lr}
08008a98:  2e49        ldr      r1, [pc, #0xb8]  ; =0x200005d8 SRAM
08008a9a:  4868        ldr      r0, [r1, #4]
08008a9c:  00f018ff    bl       #0x80098d0
08008aa0:  0446        mov      r4, r0
08008aa2:  2c48        ldr      r0, [pc, #0xb0]  ; =0x200005d8 SRAM
08008aa4:  056d        ldr      r5, [r0, #0x50]
08008aa6:  002c        cmp      r4, #0
08008aa8:  01db        blt      #0x8008aae
08008aaa:  042c        cmp      r4, #4
08008aac:  00db        blt      #0x8008ab0
08008aae:  0024        movs     r4, #0
08008ab0:  2846        mov      r0, r5
08008ab2:  00f077fd    bl       #0x80095a4
08008ab6:  0646        mov      r6, r0
08008ab8:  0022        movs     r2, #0
08008aba:  274b        ldr      r3, [pc, #0x9c]  ; =0x4052c000 float 3.29297
08008abc:  00f03cfd    bl       #0x8009538
08008ac0:  01d2        bhs      #0x8008ac6
08008ac2:  264d        ldr      r5, [pc, #0x98]  ; =0x42960000 float 75
08008ac4:  09e0        b        #0x8008ada
08008ac6:  2846        mov      r0, r5
08008ac8:  00f06cfd    bl       #0x80095a4
08008acc:  0646        mov      r6, r0
08008ace:  0022        movs     r2, #0
08008ad0:  1346        mov      r3, r2
08008ad2:  00f0a1fc    bl       #0x8009418
08008ad6:  00d2        bhs      #0x8008ada
08008ad8:  0025        movs     r5, #0
08008ada:  1e49        ldr      r1, [pc, #0x78]  ; =0x200005d8 SRAM
08008adc:  886d        ldr      r0, [r1, #0x58]
08008ade:  2049        ldr      r1, [pc, #0x80]  ; =0x40c00000 float 6
08008ae0:  00f092ff    bl       #0x8009a08
08008ae4:  0646        mov      r6, r0
08008ae6:  3146        mov      r1, r6
08008ae8:  1e48        ldr      r0, [pc, #0x78]  ; =0x4d64e1c0 float 2.4e+08
08008aea:  00f0fbfd    bl       #0x80096e4
08008aee:  1e49        ldr      r1, [pc, #0x78]  ; =0x200003a4 SRAM
08008af0:  0860        str      r0, [r1]
08008af2:  2846        mov      r0, r5
08008af4:  00f09afa    bl       #0x800902c
08008af8:  1c49        ldr      r1, [pc, #0x70]  ; =0x200003a8 SRAM
08008afa:  0860        str      r0, [r1]
08008afc:  1549        ldr      r1, [pc, #0x54]  ; =0x200005d8 SRAM
08008afe:  886d        ldr      r0, [r1, #0x58]
08008b00:  00f0e6fe    bl       #0x80098d0
08008b04:  0646        mov      r6, r0
08008b06:  00f01fff    bl       #0x8009948
08008b0a:  1249        ldr      r1, [pc, #0x48]  ; =0x200005d8 SRAM
08008b0c:  8865        str      r0, [r1, #0x58]
08008b0e:  2046        mov      r0, r4
08008b10:  00f01aff    bl       #0x8009948
08008b14:  0f49        ldr      r1, [pc, #0x3c]  ; =0x200005d8 SRAM
08008b16:  4860        str      r0, [r1, #4]
08008b18:  0846        mov      r0, r1
08008b1a:  0565        str      r5, [r0, #0x50]
08008b1c:  0246        mov      r2, r0
08008b1e:  916f        ldr      r1, [r2, #0x78]
08008b20:  906f        ldr      r0, [r2, #0x78]
08008b22:  00f071ff    bl       #0x8009a08
08008b26:  8046        mov      r8, r0
08008b28:  0a48        ldr      r0, [pc, #0x28]  ; =0x200005d8 SRAM
08008b2a:  d0f88c10    ldr.w    r1, [r0, #0x8c]
08008b2e:  4046        mov      r0, r8
08008b30:  00f06aff    bl       #0x8009a08
08008b34:  0646        mov      r6, r0
08008b36:  074a        ldr      r2, [pc, #0x1c]  ; =0x200005d8 SRAM
08008b38:  d2f88810    ldr.w    r1, [r2, #0x88]
08008b3c:  906f        ldr      r0, [r2, #0x78]
08008b3e:  00f063ff    bl       #0x8009a08
08008b42:  0746        mov      r7, r0
08008b44:  3146        mov      r1, r6
08008b46:  00f059fd    bl       #0x80095fc
08008b4a:  0949        ldr      r1, [pc, #0x24]  ; =0x200003b0 SRAM
08008b4c:  0860        str      r0, [r1]
08008b4e:  bde8f081    pop.w    {r4, r5, r6, r7, r8, pc}
08008b52:  0000        .short 0x0000
08008b54:  200005d8    .word  0x200005d8  SRAM
08008b58:  4052c000    .word  0x4052c000  float 3.29297
08008b5c:  42960000    .word  0x42960000  float 75
08008b60:  40c00000    .word  0x40c00000  float 6
08008b64:  4d64e1c0    .word  0x4d64e1c0  float 2.4e+08
08008b68:  200003a4    .word  0x200003a4  SRAM
08008b6c:  200003a8    .word  0x200003a8  SRAM
08008b70:  200003b0    .word  0x200003b0  SRAM

; ======== sub_08008b74  called from 80087a6
08008b74:  0eb5        push     {r1, r2, r3, lr}
08008b76:  4ff48030    mov.w    r0, #0x10000
08008b7a:  fbf787f9    bl       #0x8003e8c
08008b7e:  4ff48030    mov.w    r0, #0x10000
08008b82:  0190        str      r0, [sp, #4]
08008b84:  0020        movs     r0, #0
08008b86:  8df80800    strb.w   r0, [sp, #8]
08008b8a:  0820        movs     r0, #8
08008b8c:  8df80900    strb.w   r0, [sp, #9]
08008b90:  0120        movs     r0, #1
08008b92:  8df80a00    strb.w   r0, [sp, #0xa]
08008b96:  01a8        add      r0, sp, #4
08008b98:  fbf792f9    bl       #0x8003ec0
08008b9c:  0120        movs     r0, #1
08008b9e:  8df80000    strb.w   r0, [sp]
08008ba2:  0020        movs     r0, #0
08008ba4:  8df80100    strb.w   r0, [sp, #1]
08008ba8:  8df80200    strb.w   r0, [sp, #2]
08008bac:  0120        movs     r0, #1
08008bae:  8df80300    strb.w   r0, [sp, #3]
08008bb2:  6846        mov      r0, sp
08008bb4:  fbf7b4fb    bl       #0x8004320
08008bb8:  0020        movs     r0, #0
08008bba:  fbf723fc    bl       #0x8004404
08008bbe:  0120        movs     r0, #1
08008bc0:  fbf71afc    bl       #0x80043f8
08008bc4:  0ebd        pop      {r1, r2, r3, pc}
08008bc6:  0000        .short 0x0000

; ======== sub_08008bc8  called from 8008a4a
08008bc8:  10b5        push     {r4, lr}
08008bca:  fff75dff    bl       #0x8008a88
08008bce:  0c49        ldr      r1, [pc, #0x30]  ; =0x200005d8 SRAM
08008bd0:  d1f89000    ldr.w    r0, [r1, #0x90]
08008bd4:  0021        movs     r1, #0
08008bd6:  00f047fe    bl       #0x8009868
08008bda:  0dd1        bne      #0x8008bf8
08008bdc:  0849        ldr      r1, [pc, #0x20]  ; =0x200005d8 SRAM
08008bde:  d1f89800    ldr.w    r0, [r1, #0x98]
08008be2:  0021        movs     r1, #0
08008be4:  00f040fe    bl       #0x8009868
08008be8:  06d1        bne      #0x8008bf8
08008bea:  0320        movs     r0, #3
08008bec:  0549        ldr      r1, [pc, #0x14]  ; =0x2000034c SRAM
08008bee:  0870        strb     r0, [r1]
08008bf0:  0020        movs     r0, #0
08008bf2:  fef75dfd    bl       #0x80076b0  ; fetStartCommutation
08008bf6:  01e0        b        #0x8008bfc
08008bf8:  fff7e2f8    bl       #0x8007dc0
08008bfc:  10bd        pop      {r4, pc}
08008bfe:  0000        .short 0x0000
08008c00:  200005d8    .word  0x200005d8  SRAM
08008c04:  2000034c    .word  0x2000034c  SRAM

; ======== runStop  called from 8004e72,8004e98,8005c28,8005c60
08008c08:  10b5        push     {r4, lr}
08008c0a:  0020        movs     r0, #0
08008c0c:  0249        ldr      r1, [pc, #8]  ; =0x200003af SRAM
08008c0e:  0870        strb     r0, [r1]
08008c10:  fef7eafc    bl       #0x80075e8  ; fetSetDutyCycle
08008c14:  10bd        pop      {r4, pc}
08008c16:  0000        .short 0x0000
08008c18:  200003af    .word  0x200003af  SRAM

; ======== runThrotLim  called from 8004724
08008c1c:  10b5        push     {r4, lr}
08008c1e:  0446        mov      r4, r0
08008c20:  0248        ldr      r0, [pc, #8]  ; =0x200002fc SRAM
08008c22:  0460        str      r4, [r0]
08008c24:  0068        ldr      r0, [r0]
08008c26:  fcf7affc    bl       #0x8005588  ; _fetSetDutyCycle
08008c2a:  10bd        pop      {r4, pc}
08008c2c:  200002fc    .word  0x200002fc  SRAM

; ======== runWatchDog  called from 800471c
08008c30:  70b5        push     {r4, r5, r6, lr}
08008c32:  72b6        cpsid    i
08008c34:  3e48        ldr      r0, [pc, #0xf8]  ; =0x200003c0 SRAM
08008c36:  0468        ldr      r4, [r0]
08008c38:  3e48        ldr      r0, [pc, #0xf8]  ; =0x20000060 SRAM
08008c3a:  0568        ldr      r5, [r0]
08008c3c:  3e48        ldr      r0, [pc, #0xf8]  ; =0x2000037c SRAM
08008c3e:  0668        ldr      r6, [r0]
08008c40:  62b6        cpsie    i
08008c42:  3e48        ldr      r0, [pc, #0xf8]  ; =0x2000034c SRAM
08008c44:  0078        ldrb     r0, [r0]
08008c46:  0328        cmp      r0, #3
08008c48:  11d1        bne      #0x8008c6e
08008c4a:  3d48        ldr      r0, [pc, #0xf4]  ; =0x20000308 SRAM
08008c4c:  0068        ldr      r0, [r0]
08008c4e:  3d49        ldr      r1, [pc, #0xf4]  ; =0x200002f4 SRAM
08008c50:  b1f90010    ldrsh.w  r1, [r1]
08008c54:  8842        cmp      r0, r1
08008c56:  0ad9        bls      #0x8008c6e
08008c58:  0420        movs     r0, #4
08008c5a:  3849        ldr      r1, [pc, #0xe0]  ; =0x2000034c SRAM
08008c5c:  0870        strb     r0, [r1]
08008c5e:  3a48        ldr      r0, [pc, #0xe8]  ; =0x20000338 SRAM
08008c60:  0068        ldr      r0, [r0]
08008c62:  8088        ldrh     r0, [r0, #4]
08008c64:  3849        ldr      r1, [pc, #0xe0]  ; =0x20000338 SRAM
08008c66:  0968        ldr      r1, [r1]
08008c68:  0968        ldr      r1, [r1]
08008c6a:  0861        str      r0, [r1, #0x10]
08008c6c:  5fe0        b        #0x8008d2e
08008c6e:  3348        ldr      r0, [pc, #0xcc]  ; =0x2000034c SRAM
08008c70:  0078        ldrb     r0, [r0]
08008c72:  0128        cmp      r0, #1
08008c74:  48db        blt      #0x8008d08
08008c76:  ac42        cmp      r4, r5
08008c78:  01d3        blo      #0x8008c7e
08008c7a:  601b        subs     r0, r4, r5
08008c7c:  02e0        b        #0x8008c84
08008c7e:  c5f1ff30    rsb.w    r0, r5, #-1
08008c82:  2044        add      r0, r4
08008c84:  0546        mov      r5, r0
08008c86:  3148        ldr      r0, [pc, #0xc4]  ; =0x2000034d SRAM
08008c88:  0078        ldrb     r0, [r0]
08008c8a:  68b9        cbnz     r0, #0x8008ca8
08008c8c:  b442        cmp      r4, r6
08008c8e:  01d3        blo      #0x8008c94
08008c90:  a01b        subs     r0, r4, r6
08008c92:  02e0        b        #0x8008c9a
08008c94:  c6f1ff30    rsb.w    r0, r6, #-1
08008c98:  2044        add      r0, r4
08008c9a:  0646        mov      r6, r0
08008c9c:  2c48        ldr      r0, [pc, #0xb0]  ; =0x61a80 
08008c9e:  8642        cmp      r6, r0
08008ca0:  02d9        bls      #0x8008ca8
08008ca2:  0320        movs     r0, #3
08008ca4:  fff722fd    bl       #0x80086ec  ; runDisarm
08008ca8:  2448        ldr      r0, [pc, #0x90]  ; =0x2000034c SRAM
08008caa:  0078        ldrb     r0, [r0]
08008cac:  0328        cmp      r0, #3
08008cae:  0fdb        blt      #0x8008cd0
08008cb0:  2848        ldr      r0, [pc, #0xa0]  ; =0x7a120 
08008cb2:  8542        cmp      r5, r0
08008cb4:  0cd9        bls      #0x8008cd0
08008cb6:  2848        ldr      r0, [pc, #0xa0]  ; =0x20000300 SRAM
08008cb8:  0068        ldr      r0, [r0]
08008cba:  0028        cmp      r0, #0
08008cbc:  03dd        ble      #0x8008cc6
08008cbe:  0220        movs     r0, #2
08008cc0:  fff714fd    bl       #0x80086ec  ; runDisarm
08008cc4:  33e0        b        #0x8008d2e
08008cc6:  fff7cbfc    bl       #0x8008660  ; runArm
08008cca:  fff75ffb    bl       #0x800838c
08008cce:  2ee0        b        #0x8008d2e
08008cd0:  1a48        ldr      r0, [pc, #0x68]  ; =0x2000034c SRAM
08008cd2:  0078        ldrb     r0, [r0]
08008cd4:  0328        cmp      r0, #3
08008cd6:  0edb        blt      #0x8008cf6
08008cd8:  2048        ldr      r0, [pc, #0x80]  ; =0x2000030c SRAM
08008cda:  0068        ldr      r0, [r0]
08008cdc:  2049        ldr      r1, [pc, #0x80]  ; =0x200002f6 SRAM
08008cde:  b1f90010    ldrsh.w  r1, [r1]
08008ce2:  8842        cmp      r0, r1
08008ce4:  07d9        bls      #0x8008cf6
08008ce6:  1c48        ldr      r0, [pc, #0x70]  ; =0x20000300 SRAM
08008ce8:  0068        ldr      r0, [r0]
08008cea:  0028        cmp      r0, #0
08008cec:  1fdd        ble      #0x8008d2e
08008cee:  0120        movs     r0, #1
08008cf0:  fff7fcfc    bl       #0x80086ec  ; runDisarm
08008cf4:  1be0        b        #0x8008d2e
08008cf6:  1148        ldr      r0, [pc, #0x44]  ; =0x2000034c SRAM
08008cf8:  0078        ldrb     r0, [r0]
08008cfa:  0128        cmp      r0, #1
08008cfc:  17d1        bne      #0x8008d2e
08008cfe:  1948        ldr      r0, [pc, #0x64]  ; =0x20000050 SRAM
08008d00:  0068        ldr      r0, [r0]
08008d02:  1949        ldr      r1, [pc, #0x64]  ; =0x2000004c SRAM
08008d04:  0860        str      r0, [r1]
08008d06:  12e0        b        #0x8008d2e
08008d08:  0c48        ldr      r0, [pc, #0x30]  ; =0x2000034c SRAM
08008d0a:  0078        ldrb     r0, [r0]
08008d0c:  78b9        cbnz     r0, #0x8008d2e
08008d0e:  1748        ldr      r0, [pc, #0x5c]  ; =0x20000380 SRAM
08008d10:  0068        ldr      r0, [r0]
08008d12:  6421        movs     r1, #0x64
08008d14:  b0fbf1f2    udiv     r2, r0, r1
08008d18:  01fb1200    mls      r0, r1, r2, r0
08008d1c:  38b9        cbnz     r0, #0x8008d2e
08008d1e:  1148        ldr      r0, [pc, #0x44]  ; =0x20000050 SRAM
08008d20:  0068        ldr      r0, [r0]
08008d22:  1149        ldr      r1, [pc, #0x44]  ; =0x2000004c SRAM
08008d24:  0860        str      r0, [r1]
08008d26:  1248        ldr      r0, [pc, #0x48]  ; =0x20000334 SRAM
08008d28:  0068        ldr      r0, [r0]
08008d2a:  fef700f9    bl       #0x8006f2e  ; digitalTogg
08008d2e:  70bd        pop      {r4, r5, r6, pc}
08008d30:  200003c0    .word  0x200003c0  SRAM
08008d34:  20000060    .word  0x20000060  SRAM
08008d38:  2000037c    .word  0x2000037c  SRAM
08008d3c:  2000034c    .word  0x2000034c  SRAM
08008d40:  20000308    .word  0x20000308  SRAM
08008d44:  200002f4    .word  0x200002f4  SRAM
08008d48:  20000338    .word  0x20000338  SRAM
08008d4c:  2000034d    .word  0x2000034d  SRAM
08008d50:  00061a80    .word  0x00061a80  
08008d54:  0007a120    .word  0x0007a120  
08008d58:  20000300    .word  0x20000300  SRAM
08008d5c:  2000030c    .word  0x2000030c  SRAM
08008d60:  200002f6    .word  0x200002f6  SRAM
08008d64:  20000050    .word  0x20000050  SRAM
08008d68:  2000004c    .word  0x2000004c  SRAM
08008d6c:  20000380    .word  0x20000380  SRAM
08008d70:  20000334    .word  0x20000334  SRAM

; ======== sub_08008d74  called from 8008dfa
08008d74:  1fb5        push     {r0, r1, r2, r3, r4, lr}
08008d76:  0446        mov      r4, r0
08008d78:  0094        str      r4, [sp]
08008d7a:  0020        movs     r0, #0
08008d7c:  adf80400    strh.w   r0, [sp, #4]
08008d80:  adf80600    strh.w   r0, [sp, #6]
08008d84:  adf80800    strh.w   r0, [sp, #8]
08008d88:  adf80c00    strh.w   r0, [sp, #0xc]
08008d8c:  0c20        movs     r0, #0xc
08008d8e:  adf80a00    strh.w   r0, [sp, #0xa]
08008d92:  6946        mov      r1, sp
08008d94:  0148        ldr      r0, [pc, #4]  ; =0x40013800 USART1
08008d96:  fcf70bfa    bl       #0x80051b0
08008d9a:  1fbd        pop      {r0, r1, r2, r3, r4, pc}
08008d9c:  40013800    .word  0x40013800  USART1

; ======== sub_08008da0  called from 8006b20,8006b26,8006b46,8006be8,8006afe
08008da0:  10b5        push     {r4, lr}
08008da2:  0446        mov      r4, r0
08008da4:  03e0        b        #0x8008dae
08008da6:  14f8010b    ldrb     r0, [r4], #1
08008daa:  00f05ff8    bl       #0x8008e6c
08008dae:  2078        ldrb     r0, [r4]
08008db0:  0028        cmp      r0, #0
08008db2:  f8d1        bne      #0x8008da6
08008db4:  10bd        pop      {r4, pc}
08008db6:  0000        .short 0x0000

; ======== sub_08008db8  called from 8006e3e
08008db8:  10b5        push     {r4, lr}
08008dba:  1149        ldr      r1, [pc, #0x44]  ; =0x200005d8 SRAM
08008dbc:  8868        ldr      r0, [r1, #8]
08008dbe:  00f087fd    bl       #0x80098d0
08008dc2:  0446        mov      r4, r0
08008dc4:  00f0c0fd    bl       #0x8009948
08008dc8:  0d49        ldr      r1, [pc, #0x34]  ; =0x200005d8 SRAM
08008dca:  8860        str      r0, [r1, #8]
08008dcc:  8868        ldr      r0, [r1, #8]
08008dce:  0d49        ldr      r1, [pc, #0x34]  ; =0x46160000 float 9600
08008dd0:  00f0e6fd    bl       #0x80099a0
08008dd4:  03d2        bhs      #0x8008dde
08008dd6:  0b48        ldr      r0, [pc, #0x2c]  ; =0x46160000 float 9600
08008dd8:  0949        ldr      r1, [pc, #0x24]  ; =0x200005d8 SRAM
08008dda:  8860        str      r0, [r1, #8]
08008ddc:  08e0        b        #0x8008df0
08008dde:  0849        ldr      r1, [pc, #0x20]  ; =0x200005d8 SRAM
08008de0:  8868        ldr      r0, [r1, #8]
08008de2:  0949        ldr      r1, [pc, #0x24]  ; =0x49610000 float 921600
08008de4:  00f0dcfe    bl       #0x8009ba0
08008de8:  02d2        bhs      #0x8008df0
08008dea:  0748        ldr      r0, [pc, #0x1c]  ; =0x49610000 float 921600
08008dec:  0449        ldr      r1, [pc, #0x10]  ; =0x200005d8 SRAM
08008dee:  8860        str      r0, [r1, #8]
08008df0:  0349        ldr      r1, [pc, #0xc]  ; =0x200005d8 SRAM
08008df2:  8868        ldr      r0, [r1, #8]
08008df4:  00f06cfd    bl       #0x80098d0
08008df8:  0446        mov      r4, r0
08008dfa:  fff7bbff    bl       #0x8008d74
08008dfe:  10bd        pop      {r4, pc}
08008e00:  200005d8    .word  0x200005d8  SRAM
08008e04:  46160000    .word  0x46160000  float 9600
08008e08:  49610000    .word  0x49610000  float 921600

; ======== sub_08008e0c  called from 8008e96,8003cac
08008e0c:  10b5        push     {r4, lr}
08008e0e:  154c        ldr      r4, [pc, #0x54]  ; =0x20000ee8 SRAM
08008e10:  41f20400    movw     r0, #0x1004
08008e14:  0059        ldr      r0, [r0, r4]
08008e16:  2044        add      r0, r4
08008e18:  1349        ldr      r1, [pc, #0x4c]  ; =0x40020000 DMA1
08008e1a:  0865        str      r0, [r1, #0x50]
08008e1c:  8814        asrs     r0, r1, #0x12
08008e1e:  0159        ldr      r1, [r0, r4]
08008e20:  001d        adds     r0, r0, #4
08008e22:  0059        ldr      r0, [r0, r4]
08008e24:  8142        cmp      r1, r0
08008e26:  0cd9        bls      #0x8008e42
08008e28:  4ff48050    mov.w    r0, #0x1000
08008e2c:  0159        ldr      r1, [r0, r4]
08008e2e:  001d        adds     r0, r0, #4
08008e30:  0059        ldr      r0, [r0, r4]
08008e32:  081a        subs     r0, r1, r0
08008e34:  0c49        ldr      r1, [pc, #0x30]  ; =0x40020000 DMA1
08008e36:  8864        str      r0, [r1, #0x48]
08008e38:  8814        asrs     r0, r1, #0x12
08008e3a:  0159        ldr      r1, [r0, r4]
08008e3c:  001d        adds     r0, r0, #4
08008e3e:  0151        str      r1, [r0, r4]
08008e40:  0ae0        b        #0x8008e58
08008e42:  41f20400    movw     r0, #0x1004
08008e46:  0059        ldr      r0, [r0, r4]
08008e48:  c0f58050    rsb.w    r0, r0, #0x1000
08008e4c:  0649        ldr      r1, [pc, #0x18]  ; =0x40020000 DMA1
08008e4e:  8864        str      r0, [r1, #0x48]
08008e50:  0021        movs     r1, #0
08008e52:  41f20400    movw     r0, #0x1004
08008e56:  0151        str      r1, [r0, r4]
08008e58:  0121        movs     r1, #1
08008e5a:  0348        ldr      r0, [pc, #0xc]  ; =0x40020000 DMA1
08008e5c:  4430        adds     r0, #0x44
08008e5e:  faf73bff    bl       #0x8003cd8
08008e62:  10bd        pop      {r4, pc}
08008e64:  20000ee8    .word  0x20000ee8  SRAM
08008e68:  40020000    .word  0x40020000  DMA1

; ======== sub_08008e6c  called from 8008daa
08008e6c:  70b5        push     {r4, r5, r6, lr}
08008e6e:  0546        mov      r5, r0
08008e70:  0a4c        ldr      r4, [pc, #0x28]  ; =0x20000ee8 SRAM
08008e72:  4ff48050    mov.w    r0, #0x1000
08008e76:  0059        ldr      r0, [r0, r4]
08008e78:  2554        strb     r5, [r4, r0]
08008e7a:  4ff48050    mov.w    r0, #0x1000
08008e7e:  005b        ldrh     r0, [r0, r4]
08008e80:  401c        adds     r0, r0, #1
08008e82:  c0f30b01    ubfx     r1, r0, #0, #0xc
08008e86:  4ff48050    mov.w    r0, #0x1000
08008e8a:  0151        str      r1, [r0, r4]
08008e8c:  0448        ldr      r0, [pc, #0x10]  ; =0x40020000 DMA1
08008e8e:  406c        ldr      r0, [r0, #0x44]
08008e90:  00f00100    and      r0, r0, #1
08008e94:  08b9        cbnz     r0, #0x8008e9a
08008e96:  fff7b9ff    bl       #0x8008e0c
08008e9a:  70bd        pop      {r4, r5, r6, pc}
08008e9c:  20000ee8    .word  0x20000ee8  SRAM
08008ea0:  40020000    .word  0x40020000  DMA1

; ======== sub_08008ea4  called from 80070a6,80070b6
08008ea4:  2de9f843    push.w   {r3, r4, r5, r6, r7, r8, sb, lr}
08008ea8:  0446        mov      r4, r0
08008eaa:  0246        mov      r2, r0
08008eac:  5248        ldr      r0, [pc, #0x148]  ; =0x7e921fb6 
08008eae:  6946        mov      r1, sp
08008eb0:  b0eb420f    cmp.w    r0, r2, lsl #1
08008eb4:  09d9        bls      #0x8008eca
08008eb6:  4ff0e640    mov.w    r0, #0x73000000
08008eba:  b0eb420f    cmp.w    r0, r2, lsl #1
08008ebe:  94bf        ite      ls
08008ec0:  0020        movs     r0, #0
08008ec2:  4ff0ff30    mov.w    r0, #-1
08008ec6:  0090        str      r0, [sp]
08008ec8:  30e0        b        #0x8008f2c
08008eca:  4c4b        ldr      r3, [pc, #0x130]  ; =0x46490e49 float 12867.6
08008ecc:  22f00040    bic      r0, r2, #0x80000000
08008ed0:  8342        cmp      r3, r0
08008ed2:  71d9        bls      #0x8008fb8
08008ed4:  4a49        ldr      r1, [pc, #0x128]  ; =0x3f22f983 float 0.63662
08008ed6:  2046        mov      r0, r4
08008ed8:  00f096fd    bl       #0x8009a08
08008edc:  00f092fe    bl       #0x8009c04
08008ee0:  8046        mov      r8, r0
08008ee2:  00f0f5fc    bl       #0x80098d0
08008ee6:  00f00300    and      r0, r0, #3
08008eea:  0090        str      r0, [sp]
08008eec:  4549        ldr      r1, [pc, #0x114]  ; =0x2c34611a 
08008eee:  4046        mov      r0, r8
08008ef0:  00f08afd    bl       #0x8009a08
08008ef4:  0546        mov      r5, r0
08008ef6:  4449        ldr      r1, [pc, #0x110]  ; =0x33a22000 
08008ef8:  4046        mov      r0, r8
08008efa:  00f085fd    bl       #0x8009a08
08008efe:  0646        mov      r6, r0
08008f00:  4249        ldr      r1, [pc, #0x108]  ; =0x39fda000 
08008f02:  4046        mov      r0, r8
08008f04:  00f080fd    bl       #0x8009a08
08008f08:  0746        mov      r7, r0
08008f0a:  4149        ldr      r1, [pc, #0x104]  ; =0x3fc90000 float 1.57031
08008f0c:  4046        mov      r0, r8
08008f0e:  00f07bfd    bl       #0x8009a08
08008f12:  2146        mov      r1, r4
08008f14:  00f0a6fe    bl       #0x8009c64
08008f18:  3946        mov      r1, r7
08008f1a:  00f035ff    bl       #0x8009d88
08008f1e:  3146        mov      r1, r6
08008f20:  00f032ff    bl       #0x8009d88
08008f24:  2946        mov      r1, r5
08008f26:  00f02fff    bl       #0x8009d88
08008f2a:  0446        mov      r4, r0
08008f2c:  2546        mov      r5, r4
08008f2e:  009c        ldr      r4, [sp]
08008f30:  002c        cmp      r4, #0
08008f32:  45db        blt      #0x8008fc0
08008f34:  2946        mov      r1, r5
08008f36:  14f0010f    tst.w    r4, #1
08008f3a:  0846        mov      r0, r1
08008f3c:  1ed0        beq      #0x8008f7c
08008f3e:  00f063fd    bl       #0x8009a08
08008f42:  0546        mov      r5, r0
08008f44:  3349        ldr      r1, [pc, #0xcc]  ; =0xbab23ab9 
08008f46:  00f05ffd    bl       #0x8009a08
08008f4a:  3349        ldr      r1, [pc, #0xcc]  ; =0x3d2a9fca 
08008f4c:  00f056fb    bl       #0x80095fc
08008f50:  2946        mov      r1, r5
08008f52:  00f059fd    bl       #0x8009a08
08008f56:  3149        ldr      r1, [pc, #0xc4]  ; =0xbeffffdd 
08008f58:  00f050fb    bl       #0x80095fc
08008f5c:  2946        mov      r1, r5
08008f5e:  00f053fd    bl       #0x8009a08
08008f62:  4ff07e51    mov.w    r1, #0x3f800000
08008f66:  00f049fb    bl       #0x80095fc
08008f6a:  14f0020f    tst.w    r4, #2
08008f6e:  08bf        it       eq
08008f70:  bde8f883    pop.w    {r3, r4, r5, r6, r7, r8, sb, pc}
08008f74:  80f00040    eor      r0, r0, #0x80000000
08008f78:  bde8f883    pop.w    {r3, r4, r5, r6, r7, r8, sb, pc}
08008f7c:  00f044fd    bl       #0x8009a08
08008f80:  0646        mov      r6, r0
08008f82:  2749        ldr      r1, [pc, #0x9c]  ; =0x394c6d33 
08008f84:  00f040fd    bl       #0x8009a08
08008f88:  2649        ldr      r1, [pc, #0x98]  ; =0x3c0882da 
08008f8a:  00f06bfe    bl       #0x8009c64
08008f8e:  3146        mov      r1, r6
08008f90:  00f03afd    bl       #0x8009a08
08008f94:  2449        ldr      r1, [pc, #0x90]  ; =0xbe2aaaa0 
08008f96:  00f031fb    bl       #0x80095fc
08008f9a:  3146        mov      r1, r6
08008f9c:  00f034fd    bl       #0x8009a08
08008fa0:  2946        mov      r1, r5
08008fa2:  00f031fd    bl       #0x8009a08
08008fa6:  2946        mov      r1, r5
08008fa8:  00f028fb    bl       #0x80095fc
08008fac:  14f0020f    tst.w    r4, #2
08008fb0:  e0d1        bne      #0x8008f74
08008fb2:  bde8f883    pop.w    {r3, r4, r5, r6, r7, r8, sb, pc}
08008fb6:  e7ff        .short 0xe7ff
08008fb8:  1046        mov      r0, r2
08008fba:  fcf7c7f9    bl       #0x800534c
08008fbe:  b4e7        b        #0x8008f2a
08008fc0:  6800        lsls     r0, r5, #1
08008fc2:  b0f17f4f    cmp.w    r0, #-0x1000000
08008fc6:  09d2        bhs      #0x8008fdc
08008fc8:  2846        mov      r0, r5
08008fca:  fcf789f9    bl       #0x80052e0
08008fce:  0428        cmp      r0, #4
08008fd0:  08bf        it       eq
08008fd2:  fcf7aef9    bl       #0x8005332
08008fd6:  2846        mov      r0, r5
08008fd8:  bde8f883    pop.w    {r3, r4, r5, r6, r7, r8, sb, pc}
08008fdc:  06d1        bne      #0x8008fec
08008fde:  0120        movs     r0, #1
08008fe0:  f7f71efe    bl       #0x8000c20
08008fe4:  bde8f843    pop.w    {r3, r4, r5, r6, r7, r8, sb, lr}
08008fe8:  fcf79fb9    b.w      #0x800532a
08008fec:  2846        mov      r0, r5
08008fee:  bde8f843    pop.w    {r3, r4, r5, r6, r7, r8, sb, lr}
08008ff2:  fcf797b9    b.w      #0x8005324
08008ff6:  0000        movs     r0, r0
08008ff8:  b61f        subs     r6, r6, #6
08008ffa:  927e        ldrb     r2, [r2, #0x1a]
08008ffc:  490e        lsrs     r1, r1, #0x19
08008ffe:  4946        mov      r1, sb
08009000:  3f22f983    .word  0x3f22f983  float 0.63662
08009004:  2c34611a    .word  0x2c34611a  
08009008:  33a22000    .word  0x33a22000  
0800900c:  39fda000    .word  0x39fda000  
08009010:  3fc90000    .word  0x3fc90000  float 1.57031
08009014:  bab23ab9    .word  0xbab23ab9  
08009018:  3d2a9fca    .word  0x3d2a9fca  
0800901c:  beffffdd    .word  0xbeffffdd  
08009020:  394c6d33    .word  0x394c6d33  
08009024:  3c0882da    .word  0x3c0882da  
08009028:  be2aaaa0    .word  0xbe2aaaa0  

; ======== sub_0800902c  called from 8008af4,800708a,800898a
0800902c:  70b5        push     {r4, r5, r6, lr}
0800902e:  0546        mov      r5, r0
08009030:  00f022fe    bl       #0x8009c78
08009034:  0446        mov      r4, r0
08009036:  20f00040    bic      r0, r0, #0x80000000
0800903a:  c0f1ff40    rsb.w    r0, r0, #0x7f800000
0800903e:  c00f        lsrs     r0, r0, #0x1f
08009040:  08d0        beq      #0x8009054
08009042:  25f00040    bic      r0, r5, #0x80000000
08009046:  c0f1ff40    rsb.w    r0, r0, #0x7f800000
0800904a:  c00f        lsrs     r0, r0, #0x1f
0800904c:  04bf        itt      eq
0800904e:  0120        movs     r0, #1
08009050:  f7f7e6fd    bl       #0x8000c20
08009054:  2046        mov      r0, r4
08009056:  70bd        pop      {r4, r5, r6, pc}

; ======== sub_08009058  called from 800915c
08009058:  10b5        push     {r4, lr}
0800905a:  4ff08040    mov.w    r0, #0x40000000
0800905e:  8089        ldrh     r0, [r0, #0xc]
08009060:  4ff6fd71    movw     r1, #0xfffd
08009064:  0840        ands     r0, r1
08009066:  8907        lsls     r1, r1, #0x1e
08009068:  8881        strh     r0, [r1, #0xc]
0800906a:  0221        movs     r1, #2
0800906c:  4807        lsls     r0, r1, #0x1d
0800906e:  fbf7c9fc    bl       #0x8004a04
08009072:  10bd        pop      {r4, pc}

; ======== sub_08009074  called from 80086f6,8008668,8009160,8006fc8
08009074:  10b5        push     {r4, lr}
08009076:  4ff08040    mov.w    r0, #0x40000000
0800907a:  8089        ldrh     r0, [r0, #0xc]
0800907c:  4ff6fb71    movw     r1, #0xfffb
08009080:  0840        ands     r0, r1
08009082:  4ff08041    mov.w    r1, #0x40000000
08009086:  8881        strh     r0, [r1, #0xc]
08009088:  0421        movs     r1, #4
0800908a:  0807        lsls     r0, r1, #0x1c
0800908c:  fbf7bafc    bl       #0x8004a04
08009090:  10bd        pop      {r4, pc}

; ======== sub_08009092  called from 8008284,8009164
08009092:  10b5        push     {r4, lr}
08009094:  4ff08040    mov.w    r0, #0x40000000
08009098:  8089        ldrh     r0, [r0, #0xc]
0800909a:  4ff6f771    movw     r1, #0xfff7
0800909e:  0840        ands     r0, r1
080090a0:  4ff08041    mov.w    r1, #0x40000000
080090a4:  8881        strh     r0, [r1, #0xc]
080090a6:  0821        movs     r1, #8
080090a8:  c806        lsls     r0, r1, #0x1b
080090aa:  fbf7abfc    bl       #0x8004a04
080090ae:  10bd        pop      {r4, pc}

; ======== sub_080090b0  called from 80086c4,8006f72,8006f80,8006f90,8006f9e
080090b0:  4ff08043    mov.w    r3, #0x40000000
080090b4:  9a8c        ldrh     r2, [r3, #0x24]
080090b6:  02eb4003    add.w    r3, r2, r0, lsl #1
080090ba:  99b2        uxth     r1, r3
080090bc:  9142        cmp      r1, r2
080090be:  05da        bge      #0x80090cc
080090c0:  00bf        nop      
080090c2:  4ff08043    mov.w    r3, #0x40000000
080090c6:  9b8c        ldrh     r3, [r3, #0x24]
080090c8:  8b42        cmp      r3, r1
080090ca:  fadc        bgt      #0x80090c2
080090cc:  00bf        nop      
080090ce:  4ff08043    mov.w    r3, #0x40000000
080090d2:  9b8c        ldrh     r3, [r3, #0x24]
080090d4:  8b42        cmp      r3, r1
080090d6:  fadb        blt      #0x80090ce
080090d8:  7047        bx       lr
080090da:  0000        .short 0x0000

; ======== sub_080090dc  called from 8007612,8003914
080090dc:  4ff08040    mov.w    r0, #0x40000000
080090e0:  818c        ldrh     r1, [r0, #0x24]
080090e2:  0a48        ldr      r0, [pc, #0x28]  ; =0x200003c4 SRAM
080090e4:  0088        ldrh     r0, [r0]
080090e6:  8142        cmp      r1, r0
080090e8:  04da        bge      #0x80090f4
080090ea:  0948        ldr      r0, [pc, #0x24]  ; =0x200003c6 SRAM
080090ec:  0088        ldrh     r0, [r0]
080090ee:  401c        adds     r0, r0, #1
080090f0:  074a        ldr      r2, [pc, #0x1c]  ; =0x200003c6 SRAM
080090f2:  1080        strh     r0, [r2]
080090f4:  0548        ldr      r0, [pc, #0x14]  ; =0x200003c4 SRAM
080090f6:  0180        strh     r1, [r0]
080090f8:  0548        ldr      r0, [pc, #0x14]  ; =0x200003c6 SRAM
080090fa:  0088        ldrh     r0, [r0]
080090fc:  41ea0040    orr.w    r0, r1, r0, lsl #16
08009100:  044a        ldr      r2, [pc, #0x10]  ; =0x200003c0 SRAM
08009102:  1060        str      r0, [r2]
08009104:  1046        mov      r0, r2
08009106:  0068        ldr      r0, [r0]
08009108:  7047        bx       lr
0800910a:  0000        .short 0x0000
0800910c:  200003c4    .word  0x200003c4  SRAM
08009110:  200003c6    .word  0x200003c6  SRAM
08009114:  200003c0    .word  0x200003c0  SRAM

; ======== timerInit  called from 8007ac4
08009118:  00b5        push     {lr}
0800911a:  89b0        sub      sp, #0x24
0800911c:  1c20        movs     r0, #0x1c
0800911e:  8df82000    strb.w   r0, [sp, #0x20]
08009122:  0120        movs     r0, #1
08009124:  8df82100    strb.w   r0, [sp, #0x21]
08009128:  0020        movs     r0, #0
0800912a:  8df82200    strb.w   r0, [sp, #0x22]
0800912e:  0120        movs     r0, #1
08009130:  8df82300    strb.w   r0, [sp, #0x23]
08009134:  08a8        add      r0, sp, #0x20
08009136:  fbf7f3f8    bl       #0x8004320
0800913a:  1d20        movs     r0, #0x1d
0800913c:  adf81400    strh.w   r0, [sp, #0x14]
08009140:  4ff6ff70    movw     r0, #0xffff
08009144:  adf81800    strh.w   r0, [sp, #0x18]
08009148:  0020        movs     r0, #0
0800914a:  adf81a00    strh.w   r0, [sp, #0x1a]
0800914e:  adf81600    strh.w   r0, [sp, #0x16]
08009152:  05a9        add      r1, sp, #0x14
08009154:  4ff08040    mov.w    r0, #0x40000000
08009158:  fbf7dafd    bl       #0x8004d10
0800915c:  fff77cff    bl       #0x8009058
08009160:  fff788ff    bl       #0x8009074
08009164:  fff795ff    bl       #0x8009092
08009168:  01a8        add      r0, sp, #4
0800916a:  fbf7c6fd    bl       #0x8004cfa
0800916e:  2020        movs     r0, #0x20
08009170:  adf80400    strh.w   r0, [sp, #4]
08009174:  0120        movs     r0, #1
08009176:  adf80600    strh.w   r0, [sp, #6]
0800917a:  0020        movs     r0, #0
0800917c:  adf80c00    strh.w   r0, [sp, #0xc]
08009180:  01a9        add      r1, sp, #4
08009182:  4ff08040    mov.w    r0, #0x40000000
08009186:  fbf75dfc    bl       #0x8004a44
0800918a:  0021        movs     r1, #0
0800918c:  4ff08040    mov.w    r0, #0x40000000
08009190:  fbf7a4fc    bl       #0x8004adc
08009194:  01a9        add      r1, sp, #4
08009196:  4ff08040    mov.w    r0, #0x40000000
0800919a:  fbf7a9fc    bl       #0x8004af0
0800919e:  0021        movs     r1, #0
080091a0:  4ff08040    mov.w    r0, #0x40000000
080091a4:  fbf7f6fc    bl       #0x8004b94
080091a8:  01a9        add      r1, sp, #4
080091aa:  4ff08040    mov.w    r0, #0x40000000
080091ae:  fbf7fffc    bl       #0x8004bb0
080091b2:  0021        movs     r1, #0
080091b4:  4ff08040    mov.w    r0, #0x40000000
080091b8:  fbf74afd    bl       #0x8004c50
080091bc:  0121        movs     r1, #1
080091be:  8807        lsls     r0, r1, #0x1e
080091c0:  fbf714fc    bl       #0x80049ec
080091c4:  0121        movs     r1, #1
080091c6:  8807        lsls     r0, r1, #0x1e
080091c8:  fbf71ffc    bl       #0x8004a0a
080091cc:  09b0        add      sp, #0x24
080091ce:  00bd        pop      {pc}

; ======== sub_080091d0  called from 8003c28
080091d0:  70b5        push     {r4, r5, r6, lr}
080091d2:  0446        mov      r4, r0
080091d4:  0e46        mov      r6, r1
080091d6:  1546        mov      r5, r2
080091d8:  022c        cmp      r4, #2
080091da:  0adc        bgt      #0x80091f2
080091dc:  4ff08040    mov.w    r0, #0x40000000
080091e0:  8089        ldrh     r0, [r0, #0xc]
080091e2:  4ff6fd71    movw     r1, #0xfffd
080091e6:  0840        ands     r0, r1
080091e8:  8907        lsls     r1, r1, #0x1e
080091ea:  8881        strh     r0, [r1, #0xc]
080091ec:  2846        mov      r0, r5
080091ee:  b047        blx      r6
080091f0:  11e0        b        #0x8009216
080091f2:  0948        ldr      r0, [pc, #0x24]  ; =0x20001ffc SRAM
080091f4:  0660        str      r6, [r0]
080091f6:  4560        str      r5, [r0, #4]
080091f8:  4ff08040    mov.w    r0, #0x40000000
080091fc:  808c        ldrh     r0, [r0, #0x24]
080091fe:  2044        add      r0, r4
08009200:  4ff08041    mov.w    r1, #0x40000000
08009204:  8886        strh     r0, [r1, #0x34]
08009206:  4ff6fd70    movw     r0, #0xfffd
0800920a:  0882        strh     r0, [r1, #0x10]
0800920c:  8007        lsls     r0, r0, #0x1e
0800920e:  8089        ldrh     r0, [r0, #0xc]
08009210:  40f00200    orr      r0, r0, #2
08009214:  8881        strh     r0, [r1, #0xc]
08009216:  70bd        pop      {r4, r5, r6, pc}
08009218:  20001ffc    .word  0x20001ffc  SRAM

; ======== sub_0800921c  called from 800774e,8007328,8007dee,8007c72,8007d5e,8007002,800701e
0800921c:  70b5        push     {r4, r5, r6, lr}
0800921e:  0446        mov      r4, r0
08009220:  0e46        mov      r6, r1
08009222:  1546        mov      r5, r2
08009224:  022c        cmp      r4, #2
08009226:  0bdc        bgt      #0x8009240
08009228:  4ff08040    mov.w    r0, #0x40000000
0800922c:  8089        ldrh     r0, [r0, #0xc]
0800922e:  4ff6fb71    movw     r1, #0xfffb
08009232:  0840        ands     r0, r1
08009234:  4ff08041    mov.w    r1, #0x40000000
08009238:  8881        strh     r0, [r1, #0xc]
0800923a:  2846        mov      r0, r5
0800923c:  b047        blx      r6
0800923e:  11e0        b        #0x8009264
08009240:  0948        ldr      r0, [pc, #0x24]  ; =0x20001ffc SRAM
08009242:  8660        str      r6, [r0, #8]
08009244:  c560        str      r5, [r0, #0xc]
08009246:  4ff08040    mov.w    r0, #0x40000000
0800924a:  808c        ldrh     r0, [r0, #0x24]
0800924c:  2044        add      r0, r4
0800924e:  4ff08041    mov.w    r1, #0x40000000
08009252:  0887        strh     r0, [r1, #0x38]
08009254:  4ff6fb70    movw     r0, #0xfffb
08009258:  0882        strh     r0, [r1, #0x10]
0800925a:  0846        mov      r0, r1
0800925c:  8089        ldrh     r0, [r0, #0xc]
0800925e:  40f00400    orr      r0, r0, #4
08009262:  8881        strh     r0, [r1, #0xc]
08009264:  70bd        pop      {r4, r5, r6, pc}
08009266:  0000        .short 0x0000
08009268:  20001ffc    .word  0x20001ffc  SRAM

; ======== sub_0800926c  called from 8008276,8008216,8008206,80082d8,8007eb2
0800926c:  70b5        push     {r4, r5, r6, lr}
0800926e:  0446        mov      r4, r0
08009270:  0e46        mov      r6, r1
08009272:  1546        mov      r5, r2
08009274:  022c        cmp      r4, #2
08009276:  0bdc        bgt      #0x8009290
08009278:  4ff08040    mov.w    r0, #0x40000000
0800927c:  8089        ldrh     r0, [r0, #0xc]
0800927e:  4ff6f771    movw     r1, #0xfff7
08009282:  0840        ands     r0, r1
08009284:  4ff08041    mov.w    r1, #0x40000000
08009288:  8881        strh     r0, [r1, #0xc]
0800928a:  2846        mov      r0, r5
0800928c:  b047        blx      r6
0800928e:  11e0        b        #0x80092b4
08009290:  0948        ldr      r0, [pc, #0x24]  ; =0x20001ffc SRAM
08009292:  0661        str      r6, [r0, #0x10]
08009294:  4561        str      r5, [r0, #0x14]
08009296:  4ff08040    mov.w    r0, #0x40000000
0800929a:  808c        ldrh     r0, [r0, #0x24]
0800929c:  2044        add      r0, r4
0800929e:  4ff08041    mov.w    r1, #0x40000000
080092a2:  8887        strh     r0, [r1, #0x3c]
080092a4:  4ff6f770    movw     r0, #0xfff7
080092a8:  0882        strh     r0, [r1, #0x10]
080092aa:  0846        mov      r0, r1
080092ac:  8089        ldrh     r0, [r0, #0xc]
080092ae:  40f00800    orr      r0, r0, #8
080092b2:  8881        strh     r0, [r1, #0xc]
080092b4:  70bd        pop      {r4, r5, r6, pc}
080092b6:  0000        .short 0x0000
080092b8:  20001ffc    .word  0x20001ffc  SRAM

; ======== sub_080092bc  called from 8000266
080092bc:  10b5        push     {r4, lr}
080092be:  0029        cmp      r1, #0
080092c0:  0ad0        beq      #0x80092d8
080092c2:  0878        ldrb     r0, [r1]
080092c4:  0028        cmp      r0, #0
080092c6:  07d0        beq      #0x80092d8
080092c8:  0548        ldr      r0, [pc, #0x14]  ; =0x159e 
080092ca:  7844        add      r0, pc
080092cc:  f9f7b6f9    bl       #0x800263c
080092d0:  0028        cmp      r0, #0
080092d2:  01d0        beq      #0x80092d8
080092d4:  0020        movs     r0, #0
080092d6:  10bd        pop      {r4, pc}
080092d8:  0248        ldr      r0, [pc, #8]  ; =0x1596 
080092da:  7844        add      r0, pc
080092dc:  10bd        pop      {r4, pc}
080092de:  0000        .short 0x0000
080092e0:  0000159e    .word  0x0000159e  
080092e4:  00001596    .word  0x00001596  

; ======== sub_080092e8  called from 800025a
080092e8:  10b5        push     {r4, lr}
080092ea:  0029        cmp      r1, #0
080092ec:  0ad0        beq      #0x8009304
080092ee:  0878        ldrb     r0, [r1]
080092f0:  0028        cmp      r0, #0
080092f2:  07d0        beq      #0x8009304
080092f4:  0548        ldr      r0, [pc, #0x14]  ; =0x158e 
080092f6:  7844        add      r0, pc
080092f8:  f9f7a0f9    bl       #0x800263c
080092fc:  0028        cmp      r0, #0
080092fe:  01d0        beq      #0x8009304
08009300:  0020        movs     r0, #0
08009302:  10bd        pop      {r4, pc}
08009304:  0248        ldr      r0, [pc, #8]  ; =0x1586 
08009306:  7844        add      r0, pc
08009308:  10bd        pop      {r4, pc}
0800930a:  0000        .short 0x0000
0800930c:  0000158e    .word  0x0000158e  
08009310:  00001586    .word  0x00001586  

; ======== sub_08009314  called from 80054e8
08009314:  21f00042    bic      r2, r1, #0x80000000
08009318:  a2f16052    sub.w    r2, r2, #0x38000000
0800931c:  b2f5801f    cmp.w    r2, #0x100000
08009320:  01f00043    and      r3, r1, #0x80000000
08009324:  28bf        it       hs
08009326:  d2f17f6c    rsbs.w   ip, r2, #0xff00000
0800932a:  0bd9        bls      #0x8009344
0800932c:  5fea001c    lsls.w   ip, r0, #4
08009330:  43eac202    orr.w    r2, r3, r2, lsl #3
08009334:  42eb5070    adc.w    r0, r2, r0, lsr #29
08009338:  18bf        it       ne
0800933a:  7047        bx       lr
0800933c:  28bf        it       hs
0800933e:  20f00100    bic      r0, r0, #1
08009342:  7047        bx       lr
08009344:  b2f5801f    cmp.w    r2, #0x100000
08009348:  bcbf        itt      lt
0800934a:  1846        mov      r0, r3
0800934c:  7047        bx       lr
0800934e:  ea4f        .short 0xea4f
08009350:  f51c0c41    .word  0xf51c0c41  
08009354:  d2021f00    .word  0xd2021f00  
08009358:  f0004608    .word  0xf0004608  
0800935c:  b570bc1c    .word  0xb570bc1c  
08009360:  f896f000    .word  0xf896f000  
08009364:  89000000    .word  0x89000000  
08009368:  bff6f7ff    .word  0xbff6f7ff  float -1.92944
0800936c:  4000f04f    .word  0x4000f04f  float 2.01467
08009370:  0080f5a0    .word  0x0080f5a0  
08009374:  00004770    .word  0x00004770  
08009378:  f04f4902    .word  0xf04f4902  
0800937c:  f0000000    .word  0xf0000000  
08009380:  bf00bd7f    .word  0xbf00bd7f  float -0.502891
08009384:  7ff80000    .word  0x7ff80000  
08009388:  4910        asrs     r1, r1, #1
0800938a:  58bf        it       pl
0800938c:  c1f14041    rsb.w    r1, r1, #-0x40000000
08009390:  5b10        asrs     r3, r3, #1
08009392:  58bf        it       pl
08009394:  c3f14043    rsb.w    r3, r3, #-0x40000000
08009398:  8b42        cmp      r3, r1
0800939a:  eff30080    mrs      r0, apsr
0800939e:  7047        bx       lr

; ======== sub_080093a0  called from 80054d2,8007a2c,8007a4c
080093a0:  51ea030c    orrs.w   ip, r1, r3
080093a4:  17d4        bmi      #0x80093d6
080093a6:  1cf5801f    cmn.w    ip, #0x100000
080093aa:  58bf        it       pl
080093ac:  bcf5801f    cmp.w    ip, #0x100000
080093b0:  00f10680    bmi.w    #0x80093c0
080093b4:  9942        cmp      r1, r3
080093b6:  18bf        it       ne
080093b8:  7047        bx       lr
080093ba:  08bf        it       eq
080093bc:  9042        cmp      r0, r2
080093be:  7047        bx       lr
080093c0:  f511d707    .word  0xf511d707  
080093c4:  bf581f80    .word  0xbf581f80  float -0.844231
080093c8:  1f80f513    .word  0x1f80f513  
080093cc:  4299d419    .word  0x4299d419  float 76.9143
080093d0:  4770        .short 0x4770
080093d2:  8942        cmp      r1, r1
080093d4:  7047        bx       lr
080093d6:  1cf5801f    cmn.w    ip, #0x100000
080093da:  08d5        bpl      #0x80093ee
080093dc:  bcf5801f    cmp.w    ip, #0x100000
080093e0:  f7d5        bpl      #0x80093d2
080093e2:  8b42        cmp      r3, r1
080093e4:  18bf        it       ne
080093e6:  7047        bx       lr
080093e8:  08bf        it       eq
080093ea:  8242        cmp      r2, r0
080093ec:  7047        bx       lr
080093ee:  4ff4001c    mov.w    ip, #0x200000
080093f2:  1ceb410f    cmn.w    ip, r1, lsl #1
080093f6:  38bf        it       lo
080093f8:  1ceb430f    cmn.w    ip, r3, lsl #1
080093fc:  01d2        bhs      #0x8009402
080093fe:  8b42        cmp      r3, r1
08009400:  7047        bx       lr
08009402:  70b5        push     {r4, r5, r6, lr}
08009404:  00f044f8    bl       #0x8009490
08009408:  9224        movs     r4, #0x92
0800940a:  4900        lsls     r1, r1, #1
0800940c:  4ff00051    mov.w    r1, #0x20000000
08009410:  4ff08053    mov.w    r3, #0x10000000
08009414:  fff7b8bf    b.w      #0x8009388

; ======== sub_08009418  called from 8008ad2,80074a8
08009418:  51ea030c    orrs.w   ip, r1, r3
0800941c:  17d4        bmi      #0x800944e
0800941e:  1cf5801f    cmn.w    ip, #0x100000
08009422:  58bf        it       pl
08009424:  bcf5801f    cmp.w    ip, #0x100000
08009428:  00f10680    bmi.w    #0x8009438
0800942c:  9942        cmp      r1, r3
0800942e:  18bf        it       ne
08009430:  7047        bx       lr
08009432:  08bf        it       eq
08009434:  9042        cmp      r0, r2
08009436:  7047        bx       lr
08009438:  f511d707    .word  0xf511d707  
0800943c:  bf581f80    .word  0xbf581f80  float -0.844231
08009440:  1f80f513    .word  0x1f80f513  
08009444:  4299d419    .word  0x4299d419  float 76.9143
08009448:  4770        .short 0x4770
0800944a:  8942        cmp      r1, r1
0800944c:  7047        bx       lr
0800944e:  1cf5801f    cmn.w    ip, #0x100000
08009452:  08d5        bpl      #0x8009466
08009454:  bcf5801f    cmp.w    ip, #0x100000
08009458:  f7d5        bpl      #0x800944a
0800945a:  8b42        cmp      r3, r1
0800945c:  18bf        it       ne
0800945e:  7047        bx       lr
08009460:  08bf        it       eq
08009462:  8242        cmp      r2, r0
08009464:  7047        bx       lr
08009466:  4ff4001c    mov.w    ip, #0x200000
0800946a:  1ceb410f    cmn.w    ip, r1, lsl #1
0800946e:  38bf        it       lo
08009470:  1ceb430f    cmn.w    ip, r3, lsl #1
08009474:  01d2        bhs      #0x800947a
08009476:  8b42        cmp      r3, r1
08009478:  7047        bx       lr
0800947a:  70b5        push     {r4, r5, r6, lr}
0800947c:  00f008f8    bl       #0x8009490
08009480:  9224        movs     r4, #0x92
08009482:  4900        lsls     r1, r1, #1
08009484:  4ff00051    mov.w    r1, #0x20000000
08009488:  4ff08053    mov.w    r3, #0x10000000
0800948c:  fff77cbf    b.w      #0x8009388

; ======== sub_08009490  called from 800947c,8009404
08009490:  0ef1020e    add.w    lr, lr, #2
08009494:  2ef0030e    bic      lr, lr, #3
08009498:  5ef8046b    ldr      r6, [lr], #4
0800949c:  3642        tst      r6, r6
0800949e:  05d4        bmi      #0x80094ac
080094a0:  012a        cmp      r2, #1
080094a2:  43eb0305    adc.w    r5, r3, r3
080094a6:  15f5001f    cmn.w    r5, #0x200000
080094aa:  12d8        bhi      #0x80094d2
080094ac:  0128        cmp      r0, #1
080094ae:  41eb010c    adc.w    ip, r1, r1
080094b2:  1cf5001f    cmn.w    ip, #0x200000
080094b6:  0cd8        bhi      #0x80094d2
080094b8:  0ed1        bne      #0x80094d8
080094ba:  4fead17c    lsr.w    ip, r1, #0x1f
080094be:  15f5001f    cmn.w    r5, #0x200000
080094c2:  0ceb4c0c    add.w    ip, ip, ip, lsl #1
080094c6:  0cf1020c    add.w    ip, ip, #2
080094ca:  08bf        it       eq
080094cc:  4cebd37c    adc.w    ip, ip, r3, lsr #31
080094d0:  04e0        b        #0x80094dc
080094d2:  4ff0080c    mov.w    ip, #8
080094d6:  01e0        b        #0x80094dc
080094d8:  4fead37c    lsr.w    ip, r3, #0x1f
080094dc:  0ceb4c05    add.w    r5, ip, ip, lsl #1
080094e0:  26fa05f6    lsr.w    r6, r6, r5
080094e4:  06f00706    and      r6, r6, #7
080094e8:  b6f1040c    subs.w   ip, r6, #4
080094ec:  06d2        bhs      #0x80094fc
080094ee:  0eeb860c    add.w    ip, lr, r6, lsl #2
080094f2:  bde87040    pop.w    {r4, r5, r6, lr}
080094f6:  4cf0010c    orr      ip, ip, #1
080094fa:  6047        bx       ip
080094fc:  dfe80cf0    tbb      [pc, ip]  ; cases 8009512 8009516 8009504 8009504 800959e 80096e0 8009500 8009582
08009500:  090b        lsrs     r1, r1, #0xc
08009502:  0202        lsls     r2, r0, #8
08009504:  4ff00041    mov.w    r1, #-0x80000000
08009508:  4ff00000    mov.w    r0, #0
0800950c:  a1f50021    sub.w    r1, r1, #0x80000
08009510:  70bd        pop      {r4, r5, r6, pc}
08009512:  1946        mov      r1, r3
08009514:  1046        mov      r0, r2
08009516:  0128        cmp      r0, #1
08009518:  51eb0104    adcs.w   r4, r1, r1
0800951c:  18bf        it       ne
0800951e:  d4f50014    rsbs.w   r4, r4, #0x200000
08009522:  84bf        itt      hi
08009524:  0020        movs     r0, #0
08009526:  01f00041    and      r1, r1, #0x80000000
0800952a:  70bd        pop      {r4, r5, r6, pc}
0800952c:  f5a00808    .word  0xf5a00808  
08009530:  ea4f1100    .word  0xea4f1100  
08009534:  47700131    .word  0x47700131  float 61441.2

; ======== sub_08009538  called from 8008abc,8007492,8005522
08009538:  53ea010c    orrs.w   ip, r3, r1
0800953c:  17d4        bmi      #0x800956e
0800953e:  1cf5801f    cmn.w    ip, #0x100000
08009542:  58bf        it       pl
08009544:  bcf5801f    cmp.w    ip, #0x100000
08009548:  00f10680    bmi.w    #0x8009558
0800954c:  8b42        cmp      r3, r1
0800954e:  18bf        it       ne
08009550:  7047        bx       lr
08009552:  08bf        it       eq
08009554:  8242        cmp      r2, r0
08009556:  7047        bx       lr
08009558:  f513d707    .word  0xf513d707  
0800955c:  bf581f80    .word  0xbf581f80  float -0.844231
08009560:  1f80f511    .word  0x1f80f511  
08009564:  428bd419    .word  0x428bd419  float 69.9143
08009568:  4770        .short 0x4770
0800956a:  9b42        cmp      r3, r3
0800956c:  7047        bx       lr
0800956e:  1cf5801f    cmn.w    ip, #0x100000
08009572:  08d5        bpl      #0x8009586
08009574:  bcf5801f    cmp.w    ip, #0x100000
08009578:  f7d5        bpl      #0x800956a
0800957a:  9942        cmp      r1, r3
0800957c:  18bf        it       ne
0800957e:  7047        bx       lr
08009580:  08bf        it       eq
08009582:  9042        cmp      r0, r2
08009584:  7047        bx       lr
08009586:  4ff4001c    mov.w    ip, #0x200000
0800958a:  1ceb430f    cmn.w    ip, r3, lsl #1
0800958e:  38bf        it       lo
08009590:  1ceb410f    cmn.w    ip, r1, lsl #1
08009594:  01d2        bhs      #0x800959a
08009596:  9942        cmp      r1, r3
08009598:  7047        bx       lr
0800959a:  0fb4        push     {r0, r1, r2, r3}
0800959c:  0cbc        pop      {r2, r3}
0800959e:  03bc        pop      {r0, r1}
080095a0:  fff76bbf    b.w      #0x800947a

; ======== sub_080095a4  called from 8008ab2,8008ac8,8007488,800749e
080095a4:  4300        lsls     r3, r0, #1
080095a6:  4fead30c    lsr.w    ip, r3, #3
080095aa:  4fea3c0c    rrx      ip, ip
080095ae:  4340        eors     r3, r0
080095b0:  1fbf        itttt    ne
080095b2:  4007        lsls     r0, r0, #0x1d
080095b4:  0cf16051    add.w    r1, ip, #0x38000000
080095b8:  13f0fe4f    tst.w    r3, #0x7f000000
080095bc:  7047        bx       lr
080095be:  f01c        .short 0xf01c
080095c0:  d1036f00    .word  0xd1036f00  
080095c4:  f00c2000    .word  0xf00c2000  
080095c8:  47704100    .word  0x47704100  float 61505
080095cc:  4300f00c    .word  0x4300f00c  float 128.938
080095d0:  7050ea43    .word  0x7050ea43  
080095d4:  ea40b510    .word  0xea40b510  
080095d8:  f00000cc    .word  0xf00000cc  
080095dc:  bf00fa96    .word  0xbf00fa96  float -0.503824
080095e0:  92000000    .word  0x92000000  
080095e4:  0100ea4f    .word  0x0100ea4f  
080095e8:  bfa0f7ff    .word  0xbfa0f7ff  float -1.25757
080095ec:  4100f04f    .word  0x4100f04f  float 8.05867
080095f0:  0000f04f    .word  0x0000f04f  
080095f4:  2100f5a1    .word  0x2100f5a1  
080095f8:  00004770    .word  0x00004770  

; ======== sub_080095fc  called from 8008b46,80070be,8008f4c,8008f58,8008f66,8008f96,8008fa8,800882e
080095fc:  90ea010f    teq.w    r0, r1
08009600:  48bf        it       mi
08009602:  81f00041    eor      r1, r1, #0x80000000
08009606:  00f1c683    bmi.w    #0x8009d96
0800960a:  421a        subs     r2, r0, r1
0800960c:  3cbf        itt      lo
0800960e:  801a        subs     r0, r0, r2
08009610:  8918        adds     r1, r1, r2
08009612:  4fead052    lsr.w    r2, r0, #0x17
08009616:  4ff07f4c    mov.w    ip, #-0x1000000
0800961a:  1cea410f    tst.w    ip, r1, lsl #1
0800961e:  a2ebd153    sub.w    r3, r2, r1, lsr #23
08009622:  18bf        it       ne
08009624:  9cea026f    teq.w    ip, r2, lsl #24
08009628:  00f03b80    beq.w    #0x80096a2
0800962c:  4ff0004c    mov.w    ip, #-0x80000000
08009630:  4cea0020    orr.w    r0, ip, r0, lsl #8
08009634:  4cea0121    orr.w    r1, ip, r1, lsl #8
08009638:  21fa03fc    lsr.w    ip, r1, r3
0800963c:  10eb0c0c    adds.w   ip, r0, ip
08009640:  1ed2        bhs      #0x8009680
08009642:  02f1ff32    add.w    r2, r2, #-1
08009646:  5fea1c20    lsrs.w   r0, ip, #8
0800964a:  40ebc250    adc.w    r0, r0, r2, lsl #23
0800964e:  38bf        it       lo
08009650:  7047        bx       lr
08009652:  1cf07f0f    tst.w    ip, #0x7f
08009656:  4fea400c    lsl.w    ip, r0, #1
0800965a:  18bf        it       ne
0800965c:  bcf17f4f    cmp.w    ip, #-0x1000000
08009660:  38bf        it       lo
08009662:  7047        bx       lr
08009664:  c3f12003    rsb.w    r3, r3, #0x20
08009668:  9940        lsls     r1, r3
0800966a:  08bf        it       eq
0800966c:  20f00100    bic      r0, r0, #1
08009670:  bcf17f4f    cmp.w    ip, #-0x1000000
08009674:  38bf        it       lo
08009676:  7047        bx       lr
08009678:  a0f1c040    sub.w    r0, r0, #0x60000000
0800967c:  00f08bba    b.w      #0x8009b96
08009680:  4fea3c00    rrx      r0, ip
08009684:  000a        lsrs     r0, r0, #8
08009686:  40ebc250    adc.w    r0, r0, r2, lsl #23
0800968a:  28bf        it       hs
0800968c:  1cf0ff0f    tst.w    ip, #0xff
08009690:  4fea400c    lsl.w    ip, r0, #1
08009694:  e6d0        beq      #0x8009664
08009696:  18bf        it       ne
08009698:  bcf17f4f    cmp.w    ip, #-0x1000000
0800969c:  38bf        it       lo
0800969e:  7047        bx       lr
080096a0:  eae7        b        #0x8009678
080096a2:  ea9c        .short 0xea9c
080096a4:  d0056f02    .word  0xd0056f02  
080096a8:  0f5cea10    .word  0x0f5cea10  
080096ac:  f000bf08    .word  0xf000bf08  
080096b0:  47704000    .word  0x47704000  float 61504
080096b4:  f000b510    .word  0xf000b510  
080096b8:  bf00fa28    .word  0xbf00fa28  float -0.503817
080096bc:  3ebefb64    .word  0x3ebefb64  
080096c0:  f0004801    .word  0xf0004801  
080096c4:  bf00bbdd    .word  0xbf00bbdd  float -0.502867
080096c8:  7fc00000    .word  0x7fc00000  
080096cc:  4010        asrs     r0, r0, #1
080096ce:  58bf        it       pl
080096d0:  c0f14040    rsb.w    r0, r0, #-0x40000000
080096d4:  4910        asrs     r1, r1, #1
080096d6:  58bf        it       pl
080096d8:  c1f14041    rsb.w    r1, r1, #-0x40000000
080096dc:  8142        cmp      r1, r0
080096de:  eff30080    mrs      r0, apsr
080096e2:  7047        bx       lr

; ======== sub_080096e4  called from 8008aea,8007572,8007078,8007096,80070ae,80070d8,8005a24,8005a2c
080096e4:  4ff47f0c    mov.w    ip, #0xff0000
080096e8:  1cead012    ands.w   r2, ip, r0, lsr #7
080096ec:  1ebf        ittt     ne
080096ee:  1cead113    ands.w   r3, ip, r1, lsr #7
080096f2:  92ea0c0f    teq.w    r2, ip
080096f6:  93ea0c0f    teq.w    r3, ip
080096fa:  00f08580    beq.w    #0x8009808
080096fe:  90ea010f    teq.w    r0, r1
08009702:  48bf        it       mi
08009704:  42f48072    orr      r2, r2, #0x100
08009708:  40f4000c    orr      ip, r0, #0x800000
0800970c:  41f40000    orr      r0, r1, #0x800000
08009710:  2cf07f41    bic      r1, ip, #0xff000000
08009714:  20f07f40    bic      r0, r0, #0xff000000
08009718:  00b5        push     {lr}
0800971a:  8142        cmp      r1, r0
0800971c:  a2eb0302    sub.w    r2, r2, r3
08009720:  0ff2081c    addw     ip, pc, #0x108
08009724:  aceb504e    sub.w    lr, ip, r0, lsr #17
08009728:  c0f10000    rsb.w    r0, r0, #0
0800972c:  9ef800e0    ldrb.w   lr, [lr]
08009730:  4fea4e0e    lsl.w    lr, lr, #1
08009734:  00fb0efc    mul      ip, r0, lr
08009738:  38bf        it       lo
0800973a:  4900        lsls     r1, r1, #1
0800973c:  4fea2c1c    asr.w    ip, ip, #4
08009740:  02f5fa02    add.w    r2, r2, #0x7d0000
08009744:  0cfb0ef3    mul      r3, ip, lr
08009748:  4feace1e    lsl.w    lr, lr, #7
0800974c:  4fea112c    lsr.w    ip, r1, #8
08009750:  4feac121    lsl.w    r1, r1, #0xb
08009754:  0eeb635e    add.w    lr, lr, r3, asr #21
08009758:  42eb2242    adc.w    r2, r2, r2, asr #16
0800975c:  0efb0cfc    mul      ip, lr, ip
08009760:  4fea1c53    lsr.w    r3, ip, #0x14
08009764:  00fb0311    mla      r1, r0, r3, r1
08009768:  4fea112c    lsr.w    ip, r1, #8
0800976c:  4fea0131    lsl.w    r1, r1, #0xc
08009770:  0efb0cfc    mul      ip, lr, ip
08009774:  4feadc4c    lsr.w    ip, ip, #0x13
08009778:  00fb0c11    mla      r1, r0, ip, r1
0800977c:  c142        cmn      r1, r0
0800977e:  28bf        it       hs
08009780:  0918        adds     r1, r1, r0
08009782:  4ceb0333    adc.w    r3, ip, r3, lsl #12
08009786:  5df804eb    ldr      lr, [sp], #4
0800978a:  10eb4101    adds.w   r1, r0, r1, lsl #1
0800978e:  43ebc250    adc.w    r0, r3, r2, lsl #23
08009792:  b2f57c0f    cmp.w    r2, #0xfc0000
08009796:  38bf        it       lo
08009798:  7047        bx       lr
0800979a:  29d5        bpl      #0x80097f0
0800979c:  12f0f00f    tst.w    r2, #0xf0
080097a0:  1cbf        itt      ne
080097a2:  00f1c040    add.w    r0, r0, #0x60000000
080097a6:  00f00040    and      r0, r0, #0x80000000
080097aa:  7047        bx       lr
080097ac:  83828100    .word  0x83828100  
080097b0:  87868584    .word  0x87868584  
080097b4:  8c8b8988    .word  0x8c8b8988  
080097b8:  918f8e8d    .word  0x918f8e8d  
080097bc:  96959392    .word  0x96959392  
080097c0:  9c9a9997    .word  0x9c9a9997  
080097c4:  a2a09f9d    .word  0xa2a09f9d  
080097c8:  a8a7a5a3    .word  0xa8a7a5a3  
080097cc:  b0aeacaa    .word  0xb0aeacaa  
080097d0:  b7b5b3b2    .word  0xb7b5b3b2  
080097d4:  c0bebcb9    .word  0xc0bebcb9  float -5.96054
080097d8:  c9c7c5c2    .word  0xc9c7c5c2  float -1.63654e+06
080097dc:  d4d1cecc    .word  0xd4d1cecc  
080097e0:  dfdcd9d7    .word  0xdfdcd9d7  
080097e4:  ece9e6e2    .word  0xece9e6e2  
080097e8:  faf7f3f0    .word  0xfaf7f3f0  
080097ec:  000000fe    .word  0x000000fe  
080097f0:  4fea400c    lsl.w    ip, r0, #1
080097f4:  0cf1807c    add.w    ip, ip, #0x1000000
080097f8:  bcf17e4f    cmp.w    ip, #-0x2000000
080097fc:  28bf        it       hs
080097fe:  7047        bx       lr
08009800:  b0f1c040    subs.w   r0, r0, #0x60000000
08009804:  00f0c7b9    b.w      #0x8009b96
08009808:  90ea010f    teq.w    r0, r1
0800980c:  0cead113    and.w    r3, ip, r1, lsr #7
08009810:  48bf        it       mi
08009812:  42f48072    orr      r2, r2, #0x100
08009816:  6245        cmp      r2, ip
08009818:  38bf        it       lo
0800981a:  6345        cmp      r3, ip
0800981c:  07d2        bhs      #0x800982e
0800981e:  13f47f0f    tst.w    r3, #0xff0000
08009822:  16d0        beq      #0x8009852
08009824:  80ea0100    eor.w    r0, r0, r1
08009828:  00f00040    and      r0, r0, #0x80000000
0800982c:  7047        bx       lr
0800982e:  10b5        push     {r4, lr}
08009830:  00f06bf9    bl       #0x8009b0a
08009834:  097e        ldrb     r1, [r1, #0x18]
08009836:  fc3e        subs     r6, #0xfc
08009838:  00f005b8    b.w      #0x8009846
0800983c:  80ea0100    eor.w    r0, r0, r1
08009840:  00f00040    and      r0, r0, #0x80000000
08009844:  7047        bx       lr
08009846:  80ea0100    eor.w    r0, r0, r1
0800984a:  00f00040    and      r0, r0, #0x80000000
0800984e:  00f0a2b9    b.w      #0x8009b96
08009852:  12f47f0f    tst.w    r2, #0xff0000
08009856:  04bf        itt      eq
08009858:  0248        ldr      r0, [pc, #8]  ; =0x7fc00000 
0800985a:  7047        bx       lr
0800985c:  0001ea80    .word  0x0001ea80  
08009860:  b999f000    .word  0xb999f000  
08009864:  7fc00000    .word  0x7fc00000  

; ======== sub_08009868  called from 800881e,8008bd6,8008be4,8007cb0
08009868:  50ea010c    orrs.w   ip, r0, r1
0800986c:  00f11380    bmi.w    #0x8009896
08009870:  1cf5000f    cmn.w    ip, #0x800000
08009874:  58bf        it       pl
08009876:  bcf5000f    cmp.w    ip, #0x800000
0800987a:  01d4        bmi      #0x8009880
0800987c:  8842        cmp      r0, r1
0800987e:  7047        bx       lr
08009880:  07d7        bvc      #0x8009892
08009882:  10f5000f    cmn.w    r0, #0x800000
08009886:  58bf        it       pl
08009888:  11f5000f    cmn.w    r1, #0x800000
0800988c:  15d4        bmi      #0x80098ba
0800988e:  8842        cmp      r0, r1
08009890:  7047        bx       lr
08009892:  8942        cmp      r1, r1
08009894:  7047        bx       lr
08009896:  f51c        .short 0xf51c
08009898:  d5040f00    .word  0xd5040f00  
0800989c:  0f00f5bc    .word  0x0f00f5bc  
080098a0:  4281d5f7    .word  0x4281d5f7  float 64.9179
080098a4:  f04f4770    .word  0xf04f4770  
080098a8:  eb1c7c80    .word  0xeb1c7c80  
080098ac:  bf380f40    .word  0xbf380f40  float -0.718983
080098b0:  0f41eb1c    .word  0x0f41eb1c  
080098b4:  4281d201    .word  0x4281d201  float 64.9102
080098b8:  4770        .short 0x4770
080098ba:  10b5        push     {r4, lr}
080098bc:  00f025f9    bl       #0x8009b0a
080098c0:  9224        movs     r4, #0x92
080098c2:  4900        lsls     r1, r1, #1
080098c4:  4ff00050    mov.w    r0, #0x20000000
080098c8:  4ff08051    mov.w    r1, #0x10000000
080098cc:  fff7febe    b.w      #0x80096cc

; ======== sub_080098d0  called from 8008dbe,8008df4,80083ba,80083ca,80083d8,80083e8,80083f6,8008406
080098d0:  4100        lsls     r1, r0, #1
080098d2:  0b0e        lsrs     r3, r1, #0x18
080098d4:  d3f19e02    rsbs.w   r2, r3, #0x9e
080098d8:  08d9        bls      #0x80098ec
080098da:  50f40003    orrs     r3, r0, #0x800000
080098de:  4fea0323    lsl.w    r3, r3, #8
080098e2:  23fa02f0    lsr.w    r0, r3, r2
080098e6:  48bf        it       mi
080098e8:  4042        rsbs     r0, r0, #0
080098ea:  7047        bx       lr
080098ec:  10b5        push     {r4, lr}
080098ee:  00f00cf9    bl       #0x8009b0a
080098f2:  00bf        nop      
080098f4:  4992        str      r2, [sp, #0x124]
080098f6:  2480        strh     r4, [r4]
080098f8:  0020        movs     r0, #0
080098fa:  7047        bx       lr
080098fc:  4200f06f    .word  0x4200f06f  bit-band TIM3+0x383 bit 3
08009900:  0020ea82    .word  0x0020ea82  
08009904:  00004770    .word  0x00004770  

; ======== sub_08009908  called from 8008862,80078ae,8007902,8007956,80087b2,800506c,800508c
08009908:  c10d        lsrs     r1, r0, #0x17
0800990a:  d1f19e02    rsbs.w   r2, r1, #0x9e
0800990e:  06db        blt      #0x800991e
08009910:  4fea0023    lsl.w    r3, r0, #8
08009914:  43f00043    orr      r3, r3, #0x80000000
08009918:  23fa02f0    lsr.w    r0, r3, r2
0800991c:  7047        bx       lr
0800991e:  0042        tst      r0, r0
08009920:  07d5        bpl      #0x8009932
08009922:  4fea4001    lsl.w    r1, r0, #1
08009926:  b1f1fe4f    cmp.w    r1, #0x7f000000
0800992a:  02d2        bhs      #0x8009932
0800992c:  4ff00000    mov.w    r0, #0
08009930:  7047        bx       lr
08009932:  10b5        push     {r4, lr}
08009934:  00f0e9f8    bl       #0x8009b0a
08009938:  4992        str      r2, [sp, #0x124]
0800993a:  2480        strh     r4, [r4]
0800993c:  0020        movs     r0, #0
0800993e:  7047        bx       lr
08009940:  0020ea6f    .word  0x0020ea6f  
08009944:  00004770    .word  0x00004770  

; ======== sub_08009948  called from 8008dc4,80083c0,80083de,80083fc,800841a,8008438,8008456,8008474
08009948:  10f00041    ands     r1, r0, #0x80000000
0800994c:  48bf        it       mi
0800994e:  4042        rsbs     r0, r0, #0
08009950:  b0fa80f3    clz      r3, r0
08009954:  10fa03f2    lsls.w   r2, r0, r3
08009958:  c3f19d03    rsb.w    r3, r3, #0x9d
0800995c:  0bd0        beq      #0x8009976
0800995e:  51eac351    orrs.w   r1, r1, r3, lsl #23
08009962:  01eb1220    add.w    r0, r1, r2, lsr #8
08009966:  5306        lsls     r3, r2, #0x19
08009968:  38bf        it       lo
0800996a:  7047        bx       lr
0800996c:  00f10100    add.w    r0, r0, #1
08009970:  08bf        it       eq
08009972:  20f00100    bic      r0, r0, #1
08009976:  7047        bx       lr

; ======== sub_08009978  called from 8008836,800472c,8004736,8004746,8005050,800505c,8005074
08009978:  b0fa80f3    clz      r3, r0
0800997c:  10fa03f2    lsls.w   r2, r0, r3
08009980:  c3f19d03    rsb.w    r3, r3, #0x9d
08009984:  0ad0        beq      #0x800999c
08009986:  d905        lsls     r1, r3, #0x17
08009988:  01eb1220    add.w    r0, r1, r2, lsr #8
0800998c:  5306        lsls     r3, r2, #0x19
0800998e:  38bf        it       lo
08009990:  7047        bx       lr
08009992:  00f10100    add.w    r0, r0, #1
08009996:  08bf        it       eq
08009998:  20f00100    bic      r0, r0, #1
0800999c:  7047        bx       lr
0800999e:  0000        .short 0x0000

; ======== sub_080099a0  called from 8008dd0,800848c,800750c,80074ea,80074c8,800747c,8007c02,8007c96
080099a0:  50ea010c    orrs.w   ip, r0, r1
080099a4:  00f11380    bmi.w    #0x80099ce
080099a8:  1cf5000f    cmn.w    ip, #0x800000
080099ac:  58bf        it       pl
080099ae:  bcf5000f    cmp.w    ip, #0x800000
080099b2:  01d4        bmi      #0x80099b8
080099b4:  8842        cmp      r0, r1
080099b6:  7047        bx       lr
080099b8:  07d7        bvc      #0x80099ca
080099ba:  10f5000f    cmn.w    r0, #0x800000
080099be:  58bf        it       pl
080099c0:  11f5000f    cmn.w    r1, #0x800000
080099c4:  15d4        bmi      #0x80099f2
080099c6:  8842        cmp      r0, r1
080099c8:  7047        bx       lr
080099ca:  8942        cmp      r1, r1
080099cc:  7047        bx       lr
080099ce:  f51c        .short 0xf51c
080099d0:  d5040f00    .word  0xd5040f00  
080099d4:  0f00f5bc    .word  0x0f00f5bc  
080099d8:  4281d5f7    .word  0x4281d5f7  float 64.9179
080099dc:  f04f4770    .word  0xf04f4770  
080099e0:  eb1c7c80    .word  0xeb1c7c80  
080099e4:  bf380f40    .word  0xbf380f40  float -0.718983
080099e8:  0f41eb1c    .word  0x0f41eb1c  
080099ec:  4281d201    .word  0x4281d201  float 64.9102
080099f0:  4770        .short 0x4770
080099f2:  10b5        push     {r4, lr}
080099f4:  00f089f8    bl       #0x8009b0a
080099f8:  9224        movs     r4, #0x92
080099fa:  4900        lsls     r1, r1, #1
080099fc:  4ff00050    mov.w    r0, #0x20000000
08009a00:  4ff08051    mov.w    r1, #0x10000000
08009a04:  fff762be    b.w      #0x80096cc

; ======== sub_08009a08  called from 8008ae0,8008b22,8008b30,8008b3e,800751a,8007524,800757e,8007588
08009a08:  4ff47f0c    mov.w    ip, #0xff0000
08009a0c:  1cead012    ands.w   r2, ip, r0, lsr #7
08009a10:  1ebf        ittt     ne
08009a12:  1cead113    ands.w   r3, ip, r1, lsr #7
08009a16:  92ea0c0f    teq.w    r2, ip
08009a1a:  93ea0c0f    teq.w    r3, ip
08009a1e:  00f04780    beq.w    #0x8009ab0
08009a22:  90ea010f    teq.w    r0, r1
08009a26:  48bf        it       mi
08009a28:  42f48072    orr      r2, r2, #0x100
08009a2c:  4ff0004c    mov.w    ip, #-0x80000000
08009a30:  4cea0020    orr.w    r0, ip, r0, lsl #8
08009a34:  4cea0121    orr.w    r1, ip, r1, lsl #8
08009a38:  02eb0302    add.w    r2, r2, r3
08009a3c:  a0fb0113    umull    r1, r3, r0, r1
08009a40:  a2f50002    sub.w    r2, r2, #0x800000
08009a44:  0029        cmp      r1, #0
08009a46:  18bf        it       ne
08009a48:  43f00103    orr      r3, r3, #1
08009a4c:  5b00        lsls     r3, r3, #1
08009a4e:  28bf        it       hs
08009a50:  4fea3303    rrx      r3, r3
08009a54:  42eb2242    adc.w    r2, r2, r2, asr #16
08009a58:  5fea132c    lsrs.w   ip, r3, #8
08009a5c:  4cebc250    adc.w    r0, ip, r2, lsl #23
08009a60:  2ebf        itee     hs
08009a62:  bceb436f    cmp.w    ip, r3, lsl #25
08009a66:  b2f57c0f    cmp.w    r2, #0xfc0000
08009a6a:  7047        bx       lr
08009a6c:  6c03ea4f    .word  0x6c03ea4f  
08009a70:  4f00f1bc    .word  0x4f00f1bc  
08009a74:  f020bf08    .word  0xf020bf08  
08009a78:  f5b20001    .word  0xf5b20001  
08009a7c:  bf380f7c    .word  0xbf380f7c  float -0.718986
08009a80:  d50b4770    .word  0xd50b4770  
08009a84:  02fff082    .word  0x02fff082  
08009a88:  3f80f512    .word  0x3f80f512  float 1.00748
08009a8c:  4770bfc8    .word  0x4770bfc8  float 61631.8
08009a90:  40c0f100    .word  0x40c0f100  float 6.02942
08009a94:  f000bfd8    .word  0xf000bfd8  
08009a98:  47704000    .word  0x47704000  float 61504
08009a9c:  0c00f500    .word  0x0c00f500  
08009aa0:  0c4cea5f    .word  0x0c4cea5f  
08009aa4:  4770bf48    .word  0x4770bf48  float 61631.3
08009aa8:  40c0f1b0    .word  0x40c0f1b0  float 6.0295
08009aac:  b873f000    .word  0xb873f000  
08009ab0:  0f01ea90    .word  0x0f01ea90  
08009ab4:  13d1ea0c    .word  0x13d1ea0c  
08009ab8:  f442bf48    .word  0xf442bf48  
08009abc:  45627280    .word  0x45627280  float 3623.16
08009ac0:  4563bf38    .word  0x4563bf38  float 3643.95
08009ac4:  ea80d204    .word  0xea80d204  
08009ac8:  f0000001    .word  0xf0000001  
08009acc:  47704000    .word  0x47704000  float 61504
08009ad0:  f000b510    .word  0xf000b510  
08009ad4:  bf00f81a    .word  0xbf00f81a  float -0.503786
08009ad8:  3e010089    .word  0x3e010089  
08009adc:  b807f000    .word  0xb807f000  
08009ae0:  b809f000    .word  0xb809f000  
08009ae4:  0c41ea5f    .word  0x0c41ea5f  
08009ae8:  6c1cea5f    .word  0x6c1cea5f  
08009aec:  ea80d008    .word  0xea80d008  
08009af0:  f0000001    .word  0xf0000001  
08009af4:  ea5fb850    .word  0xea5fb850  
08009af8:  ea5f0c40    .word  0xea5f0c40  
08009afc:  d1f66c1c    .word  0xd1f66c1c  
08009b00:  4000f04f    .word  0x4000f04f  float 2.01467
08009b04:  0080f5a0    .word  0x0080f5a0  
08009b08:  4770        .short 0x4770

; ======== sub_08009b0a  called from 80098ee,80099f4,8009830,8009e64,80098bc,8009934
08009b0a:  0ef1020e    add.w    lr, lr, #2
08009b0e:  2ef0030e    bic      lr, lr, #3
08009b12:  5ef8044b    ldr      r4, [lr], #4
08009b16:  2442        tst      r4, r4
08009b18:  04d4        bmi      #0x8009b24
08009b1a:  4fea4102    lsl.w    r2, r1, #1
08009b1e:  b2f17f4f    cmp.w    r2, #-0x1000000
08009b22:  11d8        bhi      #0x8009b48
08009b24:  4fea4003    lsl.w    r3, r0, #1
08009b28:  b3f17f4f    cmp.w    r3, #-0x1000000
08009b2c:  0cd8        bhi      #0x8009b48
08009b2e:  0ed1        bne      #0x8009b4e
08009b30:  4fead07c    lsr.w    ip, r0, #0x1f
08009b34:  b2f17f4f    cmp.w    r2, #-0x1000000
08009b38:  0ceb4c0c    add.w    ip, ip, ip, lsl #1
08009b3c:  0cf1020c    add.w    ip, ip, #2
08009b40:  08bf        it       eq
08009b42:  4cebd17c    adc.w    ip, ip, r1, lsr #31
08009b46:  04e0        b        #0x8009b52
08009b48:  4ff0080c    mov.w    ip, #8
08009b4c:  01e0        b        #0x8009b52
08009b4e:  4fead17c    lsr.w    ip, r1, #0x1f
08009b52:  0ceb4c03    add.w    r3, ip, ip, lsl #1
08009b56:  24fa03f4    lsr.w    r4, r4, r3
08009b5a:  04f00704    and      r4, r4, #7
08009b5e:  b4f1040c    subs.w   ip, r4, #4
08009b62:  06d2        bhs      #0x8009b72
08009b64:  0eeb840c    add.w    ip, lr, r4, lsl #2
08009b68:  bde81040    pop.w    {r4, lr}
08009b6c:  4cf0010c    orr      ip, ip, #1
08009b70:  6047        bx       ip
08009b72:  dfe80cf0    tbb      [pc, ip]  ; cases 8009b84 8009b86 8009b7a 8009b7a 8009c14 8009d56 8009b76 8009bf6
08009b76:  0708        lsrs     r7, r0, #0x20
08009b78:  0202        lsls     r2, r0, #8
08009b7a:  4ff00040    mov.w    r0, #-0x80000000
08009b7e:  a0f58000    sub.w    r0, r0, #0x400000
08009b82:  10bd        pop      {r4, pc}
08009b84:  0846        mov      r0, r1
08009b86:  4200        lsls     r2, r0, #1
08009b88:  18bf        it       ne
08009b8a:  d2f18072    rsbs.w   r2, r2, #0x1000000
08009b8e:  88bf        it       hi
08009b90:  00f00040    and      r0, r0, #0x80000000
08009b94:  10bd        pop      {r4, pc}
08009b96:  ff21        movs     r1, #0xff
08009b98:  41ead050    orr.w    r0, r1, r0, lsr #23
08009b9c:  c005        lsls     r0, r0, #0x17
08009b9e:  7047        bx       lr

; ======== sub_08009ba0  called from 8006c98,8008de4,800849a,800746a,80074b6,80074d8,80074f8,8006caa
08009ba0:  51ea000c    orrs.w   ip, r1, r0
08009ba4:  00f11380    bmi.w    #0x8009bce
08009ba8:  1cf5000f    cmn.w    ip, #0x800000
08009bac:  58bf        it       pl
08009bae:  bcf5000f    cmp.w    ip, #0x800000
08009bb2:  01d4        bmi      #0x8009bb8
08009bb4:  8142        cmp      r1, r0
08009bb6:  7047        bx       lr
08009bb8:  07d7        bvc      #0x8009bca
08009bba:  11f5000f    cmn.w    r1, #0x800000
08009bbe:  58bf        it       pl
08009bc0:  10f5000f    cmn.w    r0, #0x800000
08009bc4:  15d4        bmi      #0x8009bf2
08009bc6:  8142        cmp      r1, r0
08009bc8:  7047        bx       lr
08009bca:  8942        cmp      r1, r1
08009bcc:  7047        bx       lr
08009bce:  f51c        .short 0xf51c
08009bd0:  d5040f00    .word  0xd5040f00  
08009bd4:  0f00f5bc    .word  0x0f00f5bc  
08009bd8:  4288d5f7    .word  0x4288d5f7  float 68.4179
08009bdc:  f04f4770    .word  0xf04f4770  
08009be0:  eb1c7c80    .word  0xeb1c7c80  
08009be4:  bf380f41    .word  0xbf380f41  float -0.718983
08009be8:  0f40eb1c    .word  0x0f40eb1c  
08009bec:  4288d201    .word  0x4288d201  float 68.4102
08009bf0:  4770        .short 0x4770
08009bf2:  80ea0100    eor.w    r0, r0, r1
08009bf6:  81ea0001    eor.w    r1, r1, r0
08009bfa:  80ea0100    eor.w    r0, r0, r1
08009bfe:  fff7f8be    b.w      #0x80099f2
08009c02:  0000        movs     r0, r0

; ======== sub_08009c04  called from 8008edc
08009c04:  5fea400c    lsls.w   ip, r0, #1
08009c08:  5fea1c6c    lsrs.w   ip, ip, #0x18
08009c0c:  bcf17f03    subs.w   r3, ip, #0x7f
08009c10:  14d4        bmi      #0x8009c3c
08009c12:  d3f11702    rsbs.w   r2, r3, #0x17
08009c16:  40f31c80    ble.w    #0x8009c52
08009c1a:  4ff0010c    mov.w    ip, #1
08009c1e:  0cfa02fc    lsl.w    ip, ip, r2
08009c22:  acf10103    sub.w    r3, ip, #1
08009c26:  0340        ands     r3, r0
08009c28:  b3eb5c02    subs.w   r2, r3, ip, lsr #1
08009c2c:  20ea0300    bic.w    r0, r0, r3
08009c30:  08bf        it       eq
08009c32:  10ea0c0f    tst.w    r0, ip
08009c36:  88bf        it       hi
08009c38:  6044        add      r0, ip
08009c3a:  7047        bx       lr
08009c3c:  b3f1ff3f    cmp.w    r3, #-1
08009c40:  28bf        it       hs
08009c42:  5fea002c    lsls.w   ip, r0, #8
08009c46:  00f00040    and      r0, r0, #0x80000000
08009c4a:  88bf        it       hi
08009c4c:  40f07e50    orr      r0, r0, #0x3f800000
08009c50:  7047        bx       lr
08009c52:  f1bc        .short 0xf1bc
08009c54:  bfb80fff    .word  0xbfb80fff  float -1.43799
08009c58:  b5104770    .word  0xb5104770  
08009c5c:  ff55f7ff    .word  0xff55f7ff  
08009c60:  beb6db40    .word  0xbeb6db40  

; ======== sub_08009c64  called from 8008f8a,8008f14,800507c
08009c64:  80f00040    eor      r0, r0, #0x80000000
08009c68:  90ea010f    teq.w    r0, r1
08009c6c:  7ff5cdac    bpl.w    #0x800960a
08009c70:  81f00041    eor      r1, r1, #0x80000000
08009c74:  00f08fb8    b.w      #0x8009d96

; ======== sub_08009c78  called from 8009030
08009c78:  4fead051    lsr.w    r1, r0, #0x17
08009c7c:  0029        cmp      r1, #0
08009c7e:  88bf        it       hi
08009c80:  d1f1ff02    rsbs.w   r2, r1, #0xff
08009c84:  40f27580    bls.w    #0x8009d72
08009c88:  01f17d01    add.w    r1, r1, #0x7d
08009c8c:  4fea0020    lsl.w    r0, r0, #8
08009c90:  70b5        push     {r4, r5, r6, lr}
08009c92:  4908        lsrs     r1, r1, #1
08009c94:  40f00040    orr      r0, r0, #0x80000000
08009c98:  38bf        it       lo
08009c9a:  4008        lsrs     r0, r0, #1
08009c9c:  0ea2        adr      r2, #0x38
08009c9e:  430e        lsrs     r3, r0, #0x19
08009ca0:  040c        lsrs     r4, r0, #0x10
08009ca2:  d25c        ldrb     r2, [r2, r3]
08009ca4:  02fb02f3    mul      r3, r2, r2
08009ca8:  04fb03f3    mul      r3, r4, r3
08009cac:  c3f14043    rsb.w    r3, r3, #-0x40000000
08009cb0:  a3fb0254    umull    r5, r4, r3, r2
08009cb4:  ed0d        lsrs     r5, r5, #0x17
08009cb6:  45ea4422    orr.w    r2, r5, r4, lsl #9
08009cba:  02fb02f3    mul      r3, r2, r2
08009cbe:  a0fb0354    umull    r5, r4, r0, r3
08009cc2:  6d42        rsbs     r5, r5, #0
08009cc4:  c4f14044    rsb.w    r4, r4, #-0x40000000
08009cc8:  38bf        it       lo
08009cca:  641e        subs     r4, r4, #1
08009ccc:  a2fb0535    umull    r3, r5, r2, r5
08009cd0:  0023        movs     r3, #0
08009cd2:  e2fb0453    umlal    r5, r3, r2, r4
08009cd6:  ea0b        lsrs     r2, r5, #0xf
08009cd8:  42ea4342    orr.w    r2, r2, r3, lsl #17
08009cdc:  a0fb0232    umull    r3, r2, r0, r2
08009ce0:  12f14004    adds.w   r4, r2, #0x40
08009ce4:  a2f12103    sub.w    r3, r2, #0x21
08009ce8:  e409        lsrs     r4, r4, #7
08009cea:  03f07f03    and      r3, r3, #0x7f
08009cee:  1f2b        cmp      r3, #0x1f
08009cf0:  32d9        bls      #0x8009d58
08009cf2:  04ebc150    add.w    r0, r4, r1, lsl #23
08009cf6:  70bd        pop      {r4, r5, r6, pc}
08009cf8:  f3f7fafe    .word  0xf3f7fafe  
08009cfc:  e6e9ecf0    .word  0xe6e9ecf0  
08009d00:  dcdee1e4    .word  0xdcdee1e4  
08009d04:  d2d4d7d9    .word  0xd2d4d7d9  
08009d08:  caccced0    .word  0xcaccced0  float -6.71114e+06
08009d0c:  c2c4c6c8    .word  0xc2c4c6c8  float -98.3882
08009d10:  bcbdbfc1    .word  0xbcbdbfc1  
08009d14:  b6b7b9ba    .word  0xb6b7b9ba  
08009d18:  b0b2b3b4    .word  0xb0b2b3b4  
08009d1c:  abacaeaf    .word  0xabacaeaf  
08009d20:  a7a8a9aa    .word  0xa7a8a9aa  
08009d24:  a2a3a4a6    .word  0xa2a3a4a6  
08009d28:  9e9fa0a1    .word  0x9e9fa0a1  
08009d2c:  9b9c9d9e    .word  0x9b9c9d9e  
08009d30:  9798999a    .word  0x9798999a  
08009d34:  94959697    .word  0x94959697  
08009d38:  91929393    .word  0x91929393  
08009d3c:  8e8f9090    .word  0x8e8f9090  
08009d40:  8c8c8d8e    .word  0x8c8c8d8e  
08009d44:  898a8a8b    .word  0x898a8a8b  
08009d48:  87878889    .word  0x87878889  
08009d4c:  84858686    .word  0x84858686  
08009d50:  82838384    .word  0x82838384  
08009d54:  8182        .short 0x8182
08009d56:  8180        strh     r1, [r0, #4]
08009d58:  04fb04f6    mul      r6, r4, r4
08009d5c:  b6eb0046    subs.w   r6, r6, r0, lsl #16
08009d60:  03d5        bpl      #0x8009d6a
08009d62:  e642        cmn      r6, r4
08009d64:  48bf        it       mi
08009d66:  641c        adds     r4, r4, #1
08009d68:  c3e7        b        #0x8009cf2
08009d6a:  a642        cmp      r6, r4
08009d6c:  58bf        it       pl
08009d6e:  641c        adds     r4, r4, #1
08009d70:  bfe7        b        #0x8009cf2
08009d72:  f011        .short 0xf011
08009d74:  d1020fff    .word  0xd1020fff  
08009d78:  4000f000    .word  0x4000f000  float 2.01465
08009d7c:  b5104770    .word  0xb5104770  
08009d80:  fec3f7ff    .word  0xfec3f7ff  
08009d84:  beffdb7f    .word  0xbeffdb7f  

; ======== sub_08009d88  called from 8008f1a,8008f20,8008f26,8007d2e,8008998,80077c2,8007816
08009d88:  90ea010f    teq.w    r0, r1
08009d8c:  48bf        it       mi
08009d8e:  81f00041    eor      r1, r1, #0x80000000
08009d92:  3ff53aac    bmi.w    #0x800960a
08009d96:  421a        subs     r2, r0, r1
08009d98:  04d8        bhi      #0x8009da4
08009d9a:  82f00042    eor      r2, r2, #0x80000000
08009d9e:  a0eb0200    sub.w    r0, r0, r2
08009da2:  1144        add      r1, r2
08009da4:  4fead052    lsr.w    r2, r0, #0x17
08009da8:  4ff07f4c    mov.w    ip, #-0x1000000
08009dac:  1cea410f    tst.w    ip, r1, lsl #1
08009db0:  a2ebd153    sub.w    r3, r2, r1, lsr #23
08009db4:  18bf        it       ne
08009db6:  9cea026f    teq.w    ip, r2, lsl #24
08009dba:  4ad0        beq      #0x8009e52
08009dbc:  4ff0004c    mov.w    ip, #-0x80000000
08009dc0:  4cea0020    orr.w    r0, ip, r0, lsl #8
08009dc4:  4cea0121    orr.w    r1, ip, r1, lsl #8
08009dc8:  21fa03fc    lsr.w    ip, r1, r3
08009dcc:  b0eb0c0c    subs.w   ip, r0, ip
08009dd0:  0fd4        bmi      #0x8009df2
08009dd2:  12f0fe0f    tst.w    r2, #0xfe
08009dd6:  36d0        beq      #0x8009e46
08009dd8:  5fea4c00    lsls.w   r0, ip, #1
08009ddc:  1dd5        bpl      #0x8009e1a
08009dde:  0012        asrs     r0, r0, #8
08009de0:  40ebc250    adc.w    r0, r0, r2, lsl #23
08009de4:  38bf        it       lo
08009de6:  7047        bx       lr
08009de8:  1cf03f0f    tst.w    ip, #0x3f
08009dec:  18bf        it       ne
08009dee:  7047        bx       lr
08009df0:  0be0        b        #0x8009e0a
08009df2:  a2f10102    sub.w    r2, r2, #1
08009df6:  5fea1c20    lsrs.w   r0, ip, #8
08009dfa:  40ebc250    adc.w    r0, r0, r2, lsl #23
08009dfe:  38bf        it       lo
08009e00:  7047        bx       lr
08009e02:  1cf07f0f    tst.w    ip, #0x7f
08009e06:  18bf        it       ne
08009e08:  7047        bx       lr
08009e0a:  c3f12003    rsb.w    r3, r3, #0x20
08009e0e:  9940        lsls     r1, r3
08009e10:  14bf        ite      ne
08009e12:  401e        subs     r0, r0, #1
08009e14:  20f00100    bic      r0, r0, #1
08009e18:  7047        bx       lr
08009e1a:  8008        lsrs     r0, r0, #2
08009e1c:  4fea1223    lsr.w    r3, r2, #8
08009e20:  08bf        it       eq
08009e22:  7047        bx       lr
08009e24:  b0fa80fc    clz      ip, r0
08009e28:  a2eb0c02    sub.w    r2, r2, ip
08009e2c:  ccf1280c    rsb.w    ip, ip, #0x28
08009e30:  60fa0cf0    ror.w    r0, r0, ip
08009e34:  93ea122f    teq.w    r3, r2, lsr #8
08009e38:  04bf        itt      eq
08009e3a:  00ebc250    add.w    r0, r0, r2, lsl #23
08009e3e:  7047        bx       lr
08009e40:  4feac370    lsl.w    r0, r3, #0x1f
08009e44:  7047        bx       lr
08009e46:  130a        lsrs     r3, r2, #8
08009e48:  5feadc10    lsrs.w   r0, ip, #7
08009e4c:  08bf        it       eq
08009e4e:  7047        bx       lr
08009e50:  f6e7        b        #0x8009e40
08009e52:  9cea026f    teq.w    ip, r2, lsl #24
08009e56:  04d0        beq      #0x8009e62
08009e58:  10ea5c0f    tst.w    r0, ip, lsr #1
08009e5c:  08bf        it       eq
08009e5e:  0020        movs     r0, #0
08009e60:  7047        bx       lr
08009e62:  10b5        push     {r4, lr}
08009e64:  fff751fe    bl       #0x8009b0a
08009e68:  40df        svc      #0x40
08009e6a:  f63e        subs     r6, #0xf6
08009e6c:  81f00040    eor      r0, r1, #0x80000000
08009e70:  7047        bx       lr
08009e72:  f04f        .short 0xf04f
08009e74:  47700000    .word  0x47700000  float 61440
08009e78:  b817f7f7    .word  0xb817f7f7  
08009e7c:  b94cf7f7    .word  0xb94cf7f7  
08009e80:  030ff00c    .word  0x030ff00c  
08009e84:  bf082b09    .word  0xbf082b09  float -0.531907
08009e88:  f0002008    .word  0xf0002008  
08009e8c:  2b0a8085    .word  0x2b0a8085  
08009e90:  2b08d00b    .word  0x2b08d00b  
08009e94:  4770bf18    .word  0x4770bf18  float 61631.1
08009e98:  f01cbf08    .word  0xf01cbf08  
08009e9c:  d00a0f40    .word  0xd00a0f40  
08009ea0:  0000f04f    .word  0x0000f04f  
08009ea4:  0100f04f    .word  0x0100f04f  
08009ea8:  f01c4770    .word  0xf01c4770  
08009eac:  bf180f40    .word  0xbf180f40  float -0.593983
08009eb0:  4000f04f    .word  0x4000f04f  float 2.01467
08009eb4:  f01c4770    .word  0xf01c4770  
08009eb8:  d0080f10    .word  0xd0080f10  
08009ebc:  4370f020    .word  0x4370f020  float 240.938
08009ec0:  427ff000    .word  0x427ff000  float 63.9844
08009ec4:  01d3ea42    .word  0x01d3ea42  
08009ec8:  7043ea4f    .word  0x7043ea4f  
08009ecc:  f0004770    .word  0xf0004770  
08009ed0:  f0214060    .word  0xf0214060  
08009ed4:  ea42427f    .word  0xea42427f  
08009ed8:  f0010200    .word  0xf0010200  
08009edc:  ea40407f    .word  0xea40407f  
08009ee0:  47707072    .word  0x47707072  float 61552.4

; ======== sub_08009ee4  called from 80079dc,8007a38
08009ee4:  4ff0ff0c    mov.w    ip, #0xff
08009ee8:  4cf4e06c    orr      ip, ip, #0x700
08009eec:  1cea1153    ands.w   r3, ip, r1, lsr #20
08009ef0:  1cbf        itt      ne
08009ef2:  9cea030c    eors.w   ip, ip, r3
08009ef6:  9445        cmp      ip, r2
08009ef8:  c2bf        ittt     gt
08009efa:  da42        cmn      r2, r3
08009efc:  01eb0251    add.w    r1, r1, r2, lsl #20
08009f00:  7047        bx       lr
08009f02:  2b00        .short 0x2b00
08009f04:  f1bcd00d    .word  0xf1bcd00d  
08009f08:  d00f0f00    .word  0xd00f0f00  
08009f0c:  f0012a00    .word  0xf0012a00  
08009f10:  bfa44100    .word  0xbfa44100  float -1.28323
08009f14:  41e0f041    .word  0x41e0f041  float 28.1173
08009f18:  617ff041    .word  0x617ff041  
08009f1c:  0000f04f    .word  0x0000f04f  
08009f20:  f0014770    .word  0xf0014770  
08009f24:  f04f4100    .word  0xf04f4100  
08009f28:  47700000    .word  0x47700000  float 61440
08009f2c:  3301ea50    .word  0x3301ea50  
08009f30:  0c9bf04f    .word  0x0c9bf04f  
08009f34:  f04cbf18    .word  0xf04cbf18  
08009f38:  f47f6c80    .word  0xf47f6c80  
08009f3c:  4770aa1d    .word  0x4770aa1d  float 61610.1

; ======== sub_08009f40  called from 8005a54,8005a64,8005a74
08009f40:  4ff0ff02    mov.w    r2, #0xff
08009f44:  12ead052    ands.w   r2, r2, r0, lsr #23
08009f48:  1cbf        itt      ne
08009f4a:  92f0ff03    eors     r3, r2, #0xff
08009f4e:  8b42        cmp      r3, r1
08009f50:  c2bf        ittt     gt
08009f52:  d142        cmn      r1, r2
08009f54:  00ebc150    add.w    r0, r0, r1, lsl #23
08009f58:  7047        bx       lr
08009f5a:  2a00        .short 0x2a00
08009f5c:  2b00d00a    .word  0x2b00d00a  
08009f60:  2900d00b    .word  0x2900d00b  
08009f64:  4000f000    .word  0x4000f000  float 2.01465
08009f68:  f040bfa4    .word  0xf040bfa4  
08009f6c:  f44040fe    .word  0xf44040fe  
08009f70:  47700000    .word  0x47700000  float 61440
08009f74:  4000f000    .word  0x4000f000  float 2.01465
08009f78:  02434770    .word  0x02434770  
08009f7c:  0c0bf04f    .word  0x0c0bf04f  
08009f80:  f04cbf18    .word  0xf04cbf18  
08009f84:  f47f6c80    .word  0xf47f6c80  
08009f88:  4770ab9b    .word  0x4770ab9b  float 61611.6
08009f8c:  bbc0f7f7    .word  0xbbc0f7f7  
08009f90:  b91af7f8    .word  0xb91af7f8  
08009f94:  baa8f7f8    .word  0xbaa8f7f8  
08009f98:  1f80f41c    .word  0x1f80f41c  
08009f9c:  f41cd011    .word  0xf41cd011  
08009fa0:  d0032fe0    .word  0xd0032fe0  
08009fa4:  31ccea6f    .word  0x31ccea6f  
08009fa8:  47700049    .word  0x47700049  float 61440.3
08009fac:  5040f04f    .word  0x5040f04f  
08009fb0:  8200f3ef    .word  0x8200f3ef  
08009fb4:  4270f022    .word  0x4270f022  float 60.2345
08009fb8:  0200ea42    .word  0x0200ea42  
08009fbc:  8800f382    .word  0x8800f382  
08009fc0:  f04f4770    .word  0xf04f4770  
08009fc4:  47700000    .word  0x47700000  float 61440
08009fc8:  0800a4b4    .word  0x0800a4b4  flash
08009fcc:  0800a834    .word  0x0800a834  flash
08009fd0:  08005db9    .word  0x08005db9  flash
08009fd4:  0800a4c4    .word  0x0800a4c4  flash
08009fd8:  0800a35c    .word  0x0800a35c  flash
08009fdc:  08005e11    .word  0x08005e11  flash
08009fe0:  0800a508    .word  0x0800a508  flash
08009fe4:  0800a834    .word  0x0800a834  flash
08009fe8:  08005ee1    .word  0x08005ee1  flash
08009fec:  0800a4dc    .word  0x0800a4dc  flash
08009ff0:  0800a834    .word  0x0800a834  flash
08009ff4:  08005f41    .word  0x08005f41  flash
08009ff8:  0800a4a0    .word  0x0800a4a0  flash
08009ffc:  0800a47c    .word  0x0800a47c  flash
0800a000:  08005ff9    .word  0x08005ff9  flash
0800a004:  0800a4ac    .word  0x0800a4ac  flash
0800a008:  0800a834    .word  0x0800a834  flash
0800a00c:  0800610d    .word  0x0800610d  flash
0800a010:  0800a51c    .word  0x0800a51c  flash
0800a014:  0800a39c    .word  0x0800a39c  flash
0800a018:  08006139    .word  0x08006139  flash
0800a01c:  0800a4cc    .word  0x0800a4cc  flash
0800a020:  0800a834    .word  0x0800a834  flash
0800a024:  08006211    .word  0x08006211  flash
0800a028:  0800a500    .word  0x0800a500  flash
0800a02c:  0800a43c    .word  0x0800a43c  flash
0800a030:  08006275    .word  0x08006275  flash
0800a034:  0800a498    .word  0x0800a498  flash
0800a038:  0800a458    .word  0x0800a458  flash
0800a03c:  080062d5    .word  0x080062d5  flash
0800a040:  0800a4e8    .word  0x0800a4e8  flash
0800a044:  0800a384    .word  0x0800a384  flash
0800a048:  08006375    .word  0x08006375  flash
0800a04c:  0800a4b8    .word  0x0800a4b8  flash
0800a050:  0800a374    .word  0x0800a374  flash
0800a054:  08006425    .word  0x08006425  flash
0800a058:  0800a4a8    .word  0x0800a4a8  flash
0800a05c:  0800a390    .word  0x0800a390  flash
0800a060:  08006501    .word  0x08006501  flash
0800a064:  0800a4f4    .word  0x0800a4f4  flash
0800a068:  0800a41c    .word  0x0800a41c  flash
0800a06c:  08006615    .word  0x08006615  flash
0800a070:  0800a4f8    .word  0x0800a4f8  flash
0800a074:  0800a834    .word  0x0800a834  flash
0800a078:  080066f9    .word  0x080066f9  flash
0800a07c:  0800a4ec    .word  0x0800a4ec  flash
0800a080:  0800a834    .word  0x0800a834  flash
0800a084:  08006771    .word  0x08006771  flash
0800a088:  0800a4d4    .word  0x0800a4d4  flash
0800a08c:  0800a834    .word  0x0800a834  flash
0800a090:  08006a15    .word  0x08006a15  flash
0800a094:  0800a510    .word  0x0800a510  flash
0800a098:  0800a3a8    .word  0x0800a3a8  flash
0800a09c:  08006a59    .word  0x08006a59  flash
0800a0a0:  0800a4bc    .word  0x0800a4bc  flash
0800a0a4:  0800a834    .word  0x0800a834  flash
0800a0a8:  08006aed    .word  0x08006aed  flash
0800a0ac:  00485b1b    .word  0x00485b1b  
0800a0b0:  4a325b1b    .word  0x4a325b1b  float 2.92218e+06
0800a0b4:  4b5b1b00    .word  0x4b5b1b00  float 1.43593e+07
0800a0b8:  4a5b1b00    .word  0x4a5b1b00  float 3.58982e+06
0800a0bc:  00000000    .word  0x00000000  
0800a0c0:  00000000    .word  0x00000000  
0800a0c4:  00000001    .word  0x00000001  
0800a0c8:  00000000    .word  0x00000000  
0800a0cc:  00000000    .word  0x00000000  
0800a0d0:  00000000    .word  0x00000000  
0800a0d4:  00000000    .word  0x00000000  
0800a0d8:  00000001    .word  0x00000001  
0800a0dc:  00800000    .word  0x00800000  
0800a0e0:  00800000    .word  0x00800000  
0800a0e4:  00800000    .word  0x00800000  
0800a0e8:  00000080    .word  0x00000080  
0800a0ec:  00000080    .word  0x00000080  
0800a0f0:  00800000    .word  0x00800000  
0800a0f4:  00800000    .word  0x00800000  
0800a0f8:  00000000    .word  0x00000000  
0800a0fc:  00000000    .word  0x00000000  
0800a100:  00000000    .word  0x00000000  
0800a104:  00000000    .word  0x00000000  
0800a108:  00000001    .word  0x00000001  
0800a10c:  00000001    .word  0x00000001  
0800a110:  00000000    .word  0x00000000  
0800a114:  00000001    .word  0x00000001  
0800a118:  00000001    .word  0x00000001  
0800a11c:  00000001    .word  0x00000001  
0800a120:  00010000    .word  0x00010000  
0800a124:  00010000    .word  0x00010000  
0800a128:  00010000    .word  0x00010000  
0800a12c:  00010000    .word  0x00010000  
0800a130:  00000000    .word  0x00000000  
0800a134:  00000000    .word  0x00000000  
0800a138:  00000001    .word  0x00000001  
0800a13c:  00000001    .word  0x00000001  
0800a140:  00000000    .word  0x00000000  
0800a144:  00000000    .word  0x00000000  
0800a148:  00000000    .word  0x00000000  
0800a14c:  00020000    .word  0x00020000  
0800a150:  00020000    .word  0x00020000  
0800a154:  00020000    .word  0x00020000  
0800a158:  00020000    .word  0x00020000  
0800a15c:  00020000    .word  0x00020000  
0800a160:  00000002    .word  0x00000002  
0800a164:  00000002    .word  0x00000002  
0800a168:  00000000    .word  0x00000000  
0800a16c:  00000001    .word  0x00000001  
0800a170:  00000000    .word  0x00000000  
0800a174:  00000000    .word  0x00000000  
0800a178:  00000000    .word  0x00000000  
0800a17c:  00000000    .word  0x00000000  
0800a180:  00000001    .word  0x00000001  
0800a184:  00800000    .word  0x00800000  
0800a188:  00800000    .word  0x00800000  
0800a18c:  00800000    .word  0x00800000  
0800a190:  00000080    .word  0x00000080  
0800a194:  00000080    .word  0x00000080  
0800a198:  00800000    .word  0x00800000  
0800a19c:  00800000    .word  0x00800000  
0800a1a0:  00000000    .word  0x00000000  
0800a1a4:  00000000    .word  0x00000000  
0800a1a8:  00000001    .word  0x00000001  
0800a1ac:  00000001    .word  0x00000001  
0800a1b0:  00000000    .word  0x00000000  
0800a1b4:  00000000    .word  0x00000000  
0800a1b8:  00000000    .word  0x00000000  
0800a1bc:  00010000    .word  0x00010000  
0800a1c0:  00010000    .word  0x00010000  
0800a1c4:  00010000    .word  0x00010000  
0800a1c8:  00010000    .word  0x00010000  
0800a1cc:  00010000    .word  0x00010000  
0800a1d0:  00000001    .word  0x00000001  
0800a1d4:  00000001    .word  0x00000001  
0800a1d8:  00000000    .word  0x00000000  
0800a1dc:  00000000    .word  0x00000000  
0800a1e0:  00000000    .word  0x00000000  
0800a1e4:  00000000    .word  0x00000000  
0800a1e8:  00000001    .word  0x00000001  
0800a1ec:  00000001    .word  0x00000001  
0800a1f0:  00000000    .word  0x00000000  
0800a1f4:  00000002    .word  0x00000002  
0800a1f8:  00000002    .word  0x00000002  
0800a1fc:  00000002    .word  0x00000002  
0800a200:  00020000    .word  0x00020000  
0800a204:  00020000    .word  0x00020000  
0800a208:  00020000    .word  0x00020000  
0800a20c:  00020000    .word  0x00020000  
0800a210:  00000000    .word  0x00000000  
0800a214:  00000000    .word  0x00000000  
0800a218:  33323130    .word  0x33323130  
0800a21c:  37363534    .word  0x37363534  
0800a220:  42413938    .word  0x42413938  float 48.3059
0800a224:  46454443    .word  0x46454443  float 12625.1
0800a228:  00583040    .word  0x00583040  
0800a22c:  33323130    .word  0x33323130  
0800a230:  37363534    .word  0x37363534  
0800a234:  62613938    .word  0x62613938  
0800a238:  66656463    .word  0x66656463  
0800a23c:  00783040    .word  0x00783040  
0800a240:  08000004    .word  0x08000004  flash
0800a244:  00000000    .word  0x00000000  
0800a248:  02000000    .word  0x02000000  
0800a24c:  00000100    .word  0x00000100  
0800a250:  32313010    .word  0x32313010  
0800a254:  36353433    .word  0x36353433  
0800a258:  61393837    .word  0x61393837  
0800a25c:  65646362    .word  0x65646362  
0800a260:  00707866    .word  0x00707866  
0800a264:  33323130    .word  0x33323130  
0800a268:  37363534    .word  0x37363534  
0800a26c:  42413938    .word  0x42413938  float 48.3059
0800a270:  46454443    .word  0x46454443  float 12625.1
0800a274:  00005058    .word  0x00005058  
0800a278:  00000000    .word  0x00000000  
0800a27c:  a2f9836e    .word  0xa2f9836e  
0800a280:  4e441529    .word  0x4e441529  float 8.2243e+08
0800a284:  fc2757d1    .word  0xfc2757d1  
0800a288:  f534ddc0    .word  0xf534ddc0  
0800a28c:  db629599    .word  0xdb629599  
0800a290:  3c439041    .word  0x3c439041  
0800a294:  fe5163ab    .word  0xfe5163ab  
0800a298:  00004002    .word  0x00004002  
0800a29c:  a0000000    .word  0xa0000000  
0800a2a0:  00000000    .word  0x00000000  
0800a2a4:  00004005    .word  0x00004005  
0800a2a8:  c8000000    .word  0xc8000000  float -131072
0800a2ac:  00000000    .word  0x00000000  
0800a2b0:  0000400c    .word  0x0000400c  
0800a2b4:  9c400000    .word  0x9c400000  
0800a2b8:  00000000    .word  0x00000000  
0800a2bc:  00004019    .word  0x00004019  
0800a2c0:  bebc2000    .word  0xbebc2000  
0800a2c4:  00000000    .word  0x00000000  
0800a2c8:  00004034    .word  0x00004034  
0800a2cc:  8e1bc9bf    .word  0x8e1bc9bf  
0800a2d0:  04000000    .word  0x04000000  
0800a2d4:  000040b5    .word  0x000040b5  
0800a2d8:  d0cf4b50    .word  0xd0cf4b50  
0800a2dc:  cfe20766    .word  0xcfe20766  
0800a2e0:  00000001    .word  0x00000001  
0800a2e4:  0000416c    .word  0x0000416c  
0800a2e8:  aa51823e    .word  0xaa51823e  
0800a2ec:  34a7eedf    .word  0x34a7eedf  
0800a2f0:  00000001    .word  0x00000001  
0800a2f4:  000042d9    .word  0x000042d9  
0800a2f8:  e2a0b5dc    .word  0xe2a0b5dc  
0800a2fc:  971f303a    .word  0x971f303a  
0800a300:  ffffffff    .word  0xffffffff  
0800a304:  000045b4    .word  0x000045b4  
0800a308:  c8a025fd    .word  0xc8a025fd  float -327984
0800a30c:  4fc1a3e9    .word  0x4fc1a3e9  
0800a310:  ffffffff    .word  0xffffffff  
0800a314:  00003fff    .word  0x00003fff  
0800a318:  80000000    .word  0x80000000  
0800a31c:  00000000    .word  0x00000000  
0800a320:  00003fff    .word  0x00003fff  
0800a324:  80000000    .word  0x80000000  
0800a328:  00000000    .word  0x00000000  
0800a32c:  20435345    .word  0x20435345  
0800a330:  20746f6e    .word  0x20746f6e  
0800a334:  6e6e7572    .word  0x6e6e7572  
0800a338:  0d676e69    .word  0x0d676e69  
0800a33c:  0000000a    .word  0x0000000a  
0800a340:  20435345    .word  0x20435345  
0800a344:  7473756d    .word  0x7473756d  
0800a348:  20656220    .word  0x20656220  
0800a34c:  706f7473    .word  0x706f7473  
0800a350:  20646570    .word  0x20646570  
0800a354:  73726966    .word  0x73726966  
0800a358:  000a0d74    .word  0x000a0d74  
0800a35c:  6572663c    .word  0x6572663c  
0800a360:  6e657571    .word  0x6e657571  
0800a364:  203e7963    .word  0x203e7963  
0800a368:  7275643c    .word  0x7275643c  
0800a36c:  6f697461    .word  0x6f697461  
0800a370:  00003e6e    .word  0x00003e6e  
0800a374:  63696d3c    .word  0x63696d3c  
0800a378:  65736f72    .word  0x65736f72  
0800a37c:  646e6f63    .word  0x646e6f63  
0800a380:  00003e73    .word  0x00003e73  
0800a384:  6765643c    .word  0x6765643c  
0800a388:  73656572    .word  0x73656572  
0800a38c:  0000003e    .word  0x0000003e  
0800a390:  7261743c    .word  0x7261743c  
0800a394:  3e746567    .word  0x3e746567  
0800a398:  00000000    .word  0x00000000  
0800a39c:  7265703c    .word  0x7265703c  
0800a3a0:  746e6563    .word  0x746e6563  
0800a3a4:  0000003e    .word  0x0000003e  
0800a3a8:  3e7a483c    .word  0x3e7a483c  
0800a3ac:  00000000    .word  0x00000000  
0800a3b0:  00433249    .word  0x00433249  
0800a3b4:  41534944    .word  0x41534944  float 13.2054
0800a3b8:  44454d52    .word  0x44454d52  float 789.208
0800a3bc:  00000000    .word  0x00000000  
0800a3c0:  504f5453    .word  0x504f5453  
0800a3c4:  00444550    .word  0x00444550  
0800a3c8:  4e4e5552    .word  0x4e4e5552  float 8.65425e+08
0800a3cc:  00474e49    .word  0x00474e49  
0800a3d0:  52415453    .word  0x52415453  
0800a3d4:  474e4954    .word  0x474e4954  float 52809.3
0800a3d8:  00000000    .word  0x00000000  
0800a3dc:  004d5052    .word  0x004d5052  
0800a3e0:  004d5750    .word  0x004d5750  
0800a3e4:  004e4143    .word  0x004e4143  
0800a3e8:  56524553    .word  0x56524553  
0800a3ec:  0000004f    .word  0x0000004f  
0800a3f0:  4e45504f    .word  0x4e45504f  float 8.27594e+08
0800a3f4:  4f4f4c5f    .word  0x4f4f4c5f  
0800a3f8:  00000050    .word  0x00000050  
0800a3fc:  2d455250    .word  0x2d455250  
0800a400:  52415453    .word  0x52415453  
0800a404:  00000054    .word  0x00000054  
0800a408:  54524155    .word  0x54524155  
0800a40c:  00000000    .word  0x00000000  
0800a410:  55524854    .word  0x55524854  
0800a414:  00005453    .word  0x00005453  
0800a418:  0000574f    .word  0x0000574f  
0800a41c:  5453494c    .word  0x5453494c  
0800a420:  5b207c20    .word  0x5b207c20  
0800a424:  5241503c    .word  0x5241503c  
0800a428:  54454d41    .word  0x54454d41  
0800a42c:  203e5245    .word  0x203e5245  
0800a430:  6c61763c    .word  0x6c61763c  
0800a434:  5d3e6575    .word  0x5d3e6575  
0800a438:  00000000    .word  0x00000000  
0800a43c:  4d57505b    .word  0x4d57505b  float 2.25773e+08
0800a440:  55207c20    .word  0x55207c20  
0800a444:  20545241    .word  0x20545241  
0800a448:  3249207c    .word  0x3249207c  
0800a44c:  207c2043    .word  0x207c2043  
0800a450:  5d4e4143    .word  0x5d4e4143  
0800a454:  00000000    .word  0x00000000  
0800a458:  45504f5b    .word  0x45504f5b  float 3332.96
0800a45c:  4f4c5f4e    .word  0x4f4c5f4e  
0800a460:  7c20504f    .word  0x7c20504f  
0800a464:  4d505220    .word  0x4d505220  float 2.1844e+08
0800a468:  54207c20    .word  0x54207c20  
0800a46c:  53555248    .word  0x53555248  
0800a470:  207c2054    .word  0x207c2054  
0800a474:  56524553    .word  0x56524553  
0800a478:  00005d4f    .word  0x00005d4f  
0800a47c:  4145525b    .word  0x4145525b  float 12.3326
0800a480:  207c2044    .word  0x207c2044  
0800a484:  54495257    .word  0x54495257  
0800a488:  207c2045    .word  0x207c2045  
0800a48c:  41464544    .word  0x41464544  float 12.3919
0800a490:  5d544c55    .word  0x5d544c55  
0800a494:  00000000    .word  0x00000000  
0800a498:  65646f6d    .word  0x65646f6d  
0800a49c:  00000000    .word  0x00000000  
0800a4a0:  666e6f63    .word  0x666e6f63  
0800a4a4:  00006769    .word  0x00006769  
0800a4a8:  006d7072    .word  0x006d7072  
0800a4ac:  61736964    .word  0x61736964  
0800a4b0:  00006d72    .word  0x00006d72  
0800a4b4:  006d7261    .word  0x006d7261  
0800a4b8:  006d7770    .word  0x006d7770  
0800a4bc:  73726576    .word  0x73726576  
0800a4c0:  006e6f69    .word  0x006e6f69  
0800a4c4:  70656562    .word  0x70656562  
0800a4c8:  00000000    .word  0x00000000  
0800a4cc:  706c6568    .word  0x706c6568  
0800a4d0:  00000000    .word  0x00000000  
0800a4d4:  706f7473    .word  0x706f7473  
0800a4d8:  00000000    .word  0x00000000  
0800a4dc:  746f6f62    .word  0x746f6f62  
0800a4e0:  64616f6c    .word  0x64616f6c  
0800a4e4:  00007265    .word  0x00007265  
0800a4e8:  00736f70    .word  0x00736f70  
0800a4ec:  74617473    .word  0x74617473  
0800a4f0:  00007375    .word  0x00007375  
0800a4f4:  00746573    .word  0x00746573  
0800a4f8:  72617473    .word  0x72617473  
0800a4fc:  00000074    .word  0x00000074  
0800a500:  75706e69    .word  0x75706e69  
0800a504:  00000074    .word  0x00000074  
0800a508:  616e6962    .word  0x616e6962  
0800a50c:  00007972    .word  0x00007972  
0800a510:  656c6574    .word  0x656c6574  
0800a514:  7274656d    .word  0x7274656d  
0800a518:  00000079    .word  0x00000079  
0800a51c:  79747564    .word  0x79747564  
0800a520:  00000000    .word  0x00000000  
0800a524:  66312e25    .word  0x66312e25  
0800a528:  00252520    .word  0x00252520  
0800a52c:  41464e49    .word  0x41464e49  float 12.3941
0800a530:  00000043    .word  0x00000043  
0800a534:  41464e50    .word  0x41464e50  float 12.3941
0800a538:  00000043    .word  0x00000043  
0800a53c:  5f4d5750    .word  0x5f4d5750  
0800a540:  5f4e494d    .word  0x5f4e494d  
0800a544:  49524550    .word  0x49524550  float 861269
0800a548:  0000444f    .word  0x0000444f  
0800a54c:  52415453    .word  0x52415453  
0800a550:  54535f54    .word  0x54535f54  
0800a554:  5f535045    .word  0x5f535045  
0800a558:  49524550    .word  0x49524550  float 861269
0800a55c:  0000444f    .word  0x0000444f  
0800a560:  5f4d5750    .word  0x5f4d5750  
0800a564:  5f58414d    .word  0x5f58414d  
0800a568:  49524550    .word  0x49524550  float 861269
0800a56c:  0000444f    .word  0x0000444f  
0800a570:  56524553    .word  0x56524553  
0800a574:  00445f4f    .word  0x00445f4f  
0800a578:  4e554853    .word  0x4e554853  float 8.94572e+08
0800a57c:  45525f54    .word  0x45525f54  float 3365.96
0800a580:  54534953    .word  0x54534953  
0800a584:  45434e41    .word  0x45434e41  float 3124.89
0800a588:  00000000    .word  0x00000000  
0800a58c:  41564441    .word  0x41564441  float 13.3917
0800a590:  0045434e    .word  0x0045434e  
0800a594:  52415453    .word  0x52415453  
0800a598:  5f505554    .word  0x5f505554  
0800a59c:  45444f4d    .word  0x45444f4d  float 3140.96
0800a5a0:  00000000    .word  0x00000000  
0800a5a4:  52415453    .word  0x52415453  
0800a5a8:  4c415f54    .word  0x4c415f54  float 5.06914e+07
0800a5ac:  5f4e4749    .word  0x5f4e4749  
0800a5b0:  544c4f56    .word  0x544c4f56  
0800a5b4:  00454741    .word  0x00454741  
0800a5b8:  52415453    .word  0x52415453  
0800a5bc:  4f565f54    .word  0x4f565f54  
0800a5c0:  4741544c    .word  0x4741544c  float 49492.3
0800a5c4:  00000045    .word  0x00000045  
0800a5c8:  5f4d5750    .word  0x5f4d5750  
0800a5cc:  5f4d5052    .word  0x5f4d5052  
0800a5d0:  4c414353    .word  0x4c414353  float 5.06627e+07
0800a5d4:  00000045    .word  0x00000045  
0800a5d8:  56524553    .word  0x56524553  
0800a5dc:  43535f4f    .word  0x43535f4f  float 211.372
0800a5e0:  00454c41    .word  0x00454c41  
0800a5e4:  52415453    .word  0x52415453  
0800a5e8:  4c415f54    .word  0x4c415f54  float 5.06914e+07
0800a5ec:  5f4e4749    .word  0x5f4e4749  
0800a5f0:  454d4954    .word  0x454d4954  float 3284.58
0800a5f4:  00000000    .word  0x00000000  
0800a5f8:  44554142    .word  0x44554142  float 853.02
0800a5fc:  5441525f    .word  0x5441525f  
0800a600:  00000045    .word  0x00000045  
0800a604:  56524553    .word  0x56524553  
0800a608:  414d5f4f    .word  0x414d5f4f  float 12.8358
0800a60c:  41525f58    .word  0x41525f58  float 13.1483
0800a610:  00004554    .word  0x00004554  
0800a614:  5f4d5750    .word  0x5f4d5750  
0800a618:  565f4948    .word  0x565f4948  
0800a61c:  45554c41    .word  0x45554c41  float 3412.77
0800a620:  00000000    .word  0x00000000  
0800a624:  5f4d5750    .word  0x5f4d5750  
0800a628:  5f4e494d    .word  0x5f4e494d  
0800a62c:  554c4156    .word  0x554c4156  
0800a630:  00000045    .word  0x00000045  
0800a634:  5f4d5750    .word  0x5f4d5750  
0800a638:  565f4f4c    .word  0x565f4f4c  
0800a63c:  45554c41    .word  0x45554c41  float 3412.77
0800a640:  00000000    .word  0x00000000  
0800a644:  5f4d5750    .word  0x5f4d5750  
0800a648:  5f58414d    .word  0x5f58414d  
0800a64c:  554c4156    .word  0x554c4156  
0800a650:  00000045    .word  0x00000045  
0800a654:  5f544546    .word  0x5f544546  
0800a658:  4b415242    .word  0x4b415242  float 1.26695e+07
0800a65c:  00474e49    .word  0x00474e49  
0800a660:  52415453    .word  0x52415453  
0800a664:  54535f54    .word  0x54535f54  
0800a668:  5f535045    .word  0x5f535045  
0800a66c:  45434341    .word  0x45434341  float 3124.2
0800a670:  0000004c    .word  0x0000004c  
0800a674:  66302e25    .word  0x66302e25  
0800a678:  4d505220    .word  0x4d505220  float 2.1844e+08
0800a67c:  00000000    .word  0x00000000  
0800a680:  5f444142    .word  0x5f444142  
0800a684:  45544544    .word  0x45544544  float 3396.33
0800a688:  5f535443    .word  0x5f535443  
0800a68c:  41534944    .word  0x41534944  float 13.2054
0800a690:  00004d52    .word  0x00004d52  
0800a694:  54314646    .word  0x54314646  
0800a698:  004d5245    .word  0x004d5245  
0800a69c:  54314c43    .word  0x54314c43  
0800a6a0:  004d5245    .word  0x004d5245  
0800a6a4:  31524854    .word  0x31524854  
0800a6a8:  4d524554    .word  0x4d524554  float 2.20485e+08
0800a6ac:  00000000    .word  0x00000000  
0800a6b0:  54324646    .word  0x54324646  
0800a6b4:  004d5245    .word  0x004d5245  
0800a6b8:  54324c43    .word  0x54324c43  
0800a6bc:  004d5245    .word  0x004d5245  
0800a6c0:  32524854    .word  0x32524854  
0800a6c4:  4d524554    .word  0x4d524554  float 2.20485e+08
0800a6c8:  00000000    .word  0x00000000  
0800a6cc:  54334c43    .word  0x54334c43  
0800a6d0:  004d5245    .word  0x004d5245  
0800a6d4:  54344c43    .word  0x54344c43  
0800a6d8:  004d5245    .word  0x004d5245  
0800a6dc:  54354c43    .word  0x54354c43  
0800a6e0:  004d5245    .word  0x004d5245  
0800a6e4:  52455449    .word  0x52455449  
0800a6e8:  0000004d    .word  0x0000004d  
0800a6ec:  52455450    .word  0x52455450  
0800a6f0:  0000004d    .word  0x0000004d  
0800a6f4:  52415453    .word  0x52415453  
0800a6f8:  54535f54    .word  0x54535f54  
0800a6fc:  5f535045    .word  0x5f535045  
0800a700:  004d554e    .word  0x004d554e  
0800a704:  464e4f43    .word  0x464e4f43  float 13203.8
0800a708:  565f4749    .word  0x565f4749  
0800a70c:  49535245    .word  0x49535245  float 865572
0800a710:  00004e4f    .word  0x00004e4f  
0800a714:  5f4d5052    .word  0x5f4d5052  
0800a718:  5341454d    .word  0x5341454d  
0800a71c:  00504c5f    .word  0x00504c5f  
0800a720:  56524553    .word  0x56524553  
0800a724:  00505f4f    .word  0x00505f4f  
0800a728:  54495753    .word  0x54495753  
0800a72c:  465f4843    .word  0x465f4843  float 14290.1
0800a730:  00514552    .word  0x00514552  
0800a734:  4f544f4d    .word  0x4f544f4d  
0800a738:  4f505f52    .word  0x4f505f52  
0800a73c:  0053454c    .word  0x0053454c  
0800a740:  4e414c42    .word  0x4e414c42  float 8.1075e+08
0800a744:  474e494b    .word  0x474e494b  float 52809.3
0800a748:  43494d5f    .word  0x43494d5f  float 201.302
0800a74c:  00534f52    .word  0x00534f52  
0800a750:  5f4d5750    .word  0x5f4d5750  
0800a754:  50574f4c    .word  0x50574f4c  
0800a758:  00535341    .word  0x00535341  
0800a75c:  5f58414d    .word  0x5f58414d  
0800a760:  52525543    .word  0x52525543  
0800a764:  00544e45    .word  0x00544e45  
0800a768:  5f4d5750    .word  0x5f4d5750  
0800a76c:  5f4e494d    .word  0x5f4e494d  
0800a770:  52415453    .word  0x52415453  
0800a774:  00000054    .word  0x00000054  
0800a778:  444f4f47    .word  0x444f4f47  float 829.239
0800a77c:  5445445f    .word  0x5445445f  
0800a780:  53544345    .word  0x53544345  
0800a784:  4154535f    .word  0x4154535f  float 13.2704
0800a788:  00005452    .word  0x00005452  
0800a78c:  56524553    .word  0x56524553  
0800a790:  55445f4f    .word  0x55445f4f  
0800a794:  00005954    .word  0x00005954  
0800a798:  66302e25    .word  0x66302e25  
0800a79c:  75616220    .word  0x75616220  
0800a7a0:  00000064    .word  0x00000064  
0800a7a4:  00652b25    .word  0x00652b25  
0800a7a8:  00006625    .word  0x00006625  
0800a7ac:  66302e25    .word  0x66302e25  
0800a7b0:  00000000    .word  0x00000000  
0800a7b4:  66322e25    .word  0x66322e25  
0800a7b8:  00000000    .word  0x00000000  
0800a7bc:  322e3225    .word  0x322e3225  
0800a7c0:  00000066    .word  0x00000066  
0800a7c4:  66332e25    .word  0x66332e25  
0800a7c8:  00000000    .word  0x00000000  
0800a7cc:  66352e25    .word  0x66352e25  
0800a7d0:  00000000    .word  0x00000000  
0800a7d4:  66312e25    .word  0x66312e25  
0800a7d8:  67656420    .word  0x67656420  
0800a7dc:  00000000    .word  0x00000000  
0800a7e0:  66312e25    .word  0x66312e25  
0800a7e4:  67656420    .word  0x67656420  
0800a7e8:  0000732f    .word  0x0000732f  
0800a7ec:  66322e25    .word  0x66322e25  
0800a7f0:  67654420    .word  0x67654420  
0800a7f4:  00000073    .word  0x00000073  
0800a7f8:  66302e25    .word  0x66302e25  
0800a7fc:  00736d20    .word  0x00736d20  
0800a800:  66332e25    .word  0x66332e25  
0800a804:  686f6d20    .word  0x686f6d20  
0800a808:  0000736d    .word  0x0000736d  
0800a80c:  66312e25    .word  0x66312e25  
0800a810:  706d4120    .word  0x706d4120  
0800a814:  00000073    .word  0x00000073  
0800a818:  66322e25    .word  0x66322e25  
0800a81c:  6c6f5620    .word  0x6c6f5620  
0800a820:  00007374    .word  0x00007374  
0800a824:  66302e25    .word  0x66302e25  
0800a828:  00737520    .word  0x00737520  
0800a82c:  66312e25    .word  0x66312e25  
0800a830:  7a484b20    .word  0x7a484b20  
0800a834:  00000000    .word  0x00000000  
0800a838:  0800a994    .word  0x0800a994  flash
0800a83c:  20000000    .word  0x20000000  SRAM
0800a840:  000003c8    .word  0x000003c8  
0800a844:  0800016c    .word  0x0800016c  flash
0800a848:  0800aadc    .word  0x0800aadc  flash
0800a84c:  200003c8    .word  0x200003c8  SRAM
0800a850:  000022b0    .word  0x000022b0  
0800a854:  080001c8    .word  0x080001c8  flash
0800a858:  00000000    .word  0x00000000  
0800a85c:  7ff00000    .word  0x7ff00000  
0800a860:  ffffffff    .word  0xffffffff  
0800a864:  7fefffff    .word  0x7fefffff  
0800a868:  0000001c    .word  0x0000001c  
0800a86c:  00000043    .word  0x00000043  
0800a870:  fffffff8    .word  0xfffffff8  
0800a874:  0000000c    .word  0x0000000c  
0800a878:  0000000e    .word  0x0000000e  
0800a87c:  0000000f    .word  0x0000000f  
0800a880:  0000002e    .word  0x0000002e  
0800a884:  00000110    .word  0x00000110  
0800a888:  00000043    .word  0x00000043  
0800a88c:  fffffff8    .word  0xfffffff8  
0800a890:  40404000    .word  0x40404000  float 3.00391
0800a894:  40404040    .word  0x40404040  float 3.00392
0800a898:  41414040    .word  0x41414040  float 12.0782
0800a89c:  40414141    .word  0x40414141  float 3.01961
0800a8a0:  40404040    .word  0x40404040  float 3.00392
0800a8a4:  40404040    .word  0x40404040  float 3.00392
0800a8a8:  40404040    .word  0x40404040  float 3.00392
0800a8ac:  40404040    .word  0x40404040  float 3.00392
0800a8b0:  02020540    .word  0x02020540  
0800a8b4:  02020202    .word  0x02020202  
0800a8b8:  02020202    .word  0x02020202  
0800a8bc:  02020202    .word  0x02020202  
0800a8c0:  20202002    .word  0x20202002  
0800a8c4:  20202020    .word  0x20202020  
0800a8c8:  02202020    .word  0x02202020  
0800a8cc:  02020202    .word  0x02020202  
0800a8d0:  90900202    .word  0x90900202  
0800a8d4:  90909090    .word  0x90909090  
0800a8d8:  10101010    .word  0x10101010  
0800a8dc:  10101010    .word  0x10101010  
0800a8e0:  10101010    .word  0x10101010  
0800a8e4:  10101010    .word  0x10101010  
0800a8e8:  10101010    .word  0x10101010  
0800a8ec:  02020202    .word  0x02020202  
0800a8f0:  88880202    .word  0x88880202  
0800a8f4:  88888888    .word  0x88888888  
0800a8f8:  08080808    .word  0x08080808  
0800a8fc:  08080808    .word  0x08080808  
0800a900:  08080808    .word  0x08080808  
0800a904:  08080808    .word  0x08080808  
0800a908:  08080808    .word  0x08080808  
0800a90c:  02020202    .word  0x02020202  
0800a910:  00000040    .word  0x00000040  
0800a914:  00000000    .word  0x00000000  
0800a918:  00000000    .word  0x00000000  
0800a91c:  00000000    .word  0x00000000  
0800a920:  00000000    .word  0x00000000  
0800a924:  00000000    .word  0x00000000  
0800a928:  00000000    .word  0x00000000  
0800a92c:  00000000    .word  0x00000000  
0800a930:  00000000    .word  0x00000000  
0800a934:  00000000    .word  0x00000000  
0800a938:  00000000    .word  0x00000000  
0800a93c:  00000000    .word  0x00000000  
0800a940:  00000000    .word  0x00000000  
0800a944:  00000000    .word  0x00000000  
0800a948:  00000000    .word  0x00000000  
0800a94c:  00000000    .word  0x00000000  
0800a950:  00000000    .word  0x00000000  
0800a954:  00000000    .word  0x00000000  
0800a958:  00000000    .word  0x00000000  
0800a95c:  00000000    .word  0x00000000  
0800a960:  00000000    .word  0x00000000  
0800a964:  00000000    .word  0x00000000  
0800a968:  00000000    .word  0x00000000  
0800a96c:  00000000    .word  0x00000000  
0800a970:  00000000    .word  0x00000000  
0800a974:  00000000    .word  0x00000000  
0800a978:  00000000    .word  0x00000000  
0800a97c:  00000000    .word  0x00000000  
0800a980:  00000000    .word  0x00000000  
0800a984:  00000000    .word  0x00000000  
0800a988:  00000000    .word  0x00000000  
0800a98c:  00000000    .word  0x00000000  
0800a990:  00000000    .word  0x00000000  
0800a994:  02012d41    .word  0x02012d41  
0800a998:  10040403    .word  0x10040403  
0800a99c:  08070609    .word  0x08070609  
0800a9a0:  06040209    .word  0x06040209  
0800a9a4:  4aa28408    .word  0x4aa28408  float 5.32532e+06
0800a9a8:  01186904    .word  0x01186904  
0800a9ac:  a3e01354    .word  0xa3e01354  
0800a9b0:  a4080814    .word  0xa4080814  
0800a9b4:  08b0081b    .word  0x08b0081b  
0800a9b8:  1a04e41a    .word  0x1a04e41a  
0800a9bc:  b41a0c18    .word  0xb41a0c18  
0800a9c0:  04c01a08    .word  0x04c01a08  
0800a9c4:  1a04fc1a    .word  0x1a04fc1a  
0800a9c8:  c81a04d0    .word  0xc81a04d0  float -157715
0800a9cc:  04f01a04    .word  0x04f01a04  
0800a9d0:  1a04dc1a    .word  0x1a04dc1a  
0800a9d4:  e81a2010    .word  0xe81a2010  
0800a9d8:  04401a08    .word  0x04401a08  
0800a9dc:  13042c1a    .word  0x13042c1a  
0800a9e0:  0814a704    .word  0x0814a704  
0800a9e4:  081ba594    .word  0x081ba594  
0800a9e8:  ec1b04f8    .word  0xec1b04f8  
0800a9ec:  041944a6    .word  0x041944a6  
0800a9f0:  1a04941a    .word  0x1a04941a  
0800a9f4:  9c1a04b0    .word  0x9c1a04b0  
0800a9f8:  04b81a04    .word  0x04b81a04  
0800a9fc:  1a04cc1a    .word  0x1a04cc1a  
0800aa00:  dc1a04d4    .word  0xdc1a04d4  
0800aa04:  28781a04    .word  0x28781a04  
0800aa08:  2a04401a    .word  0x2a04401a  
0800aa0c:  3c190864    .word  0x3c190864  
0800aa10:  1a088c1a    .word  0x1a088c1a  
0800aa14:  781a04b8    .word  0x781a04b8  
0800aa18:  20801a0c    .word  0x20801a0c  
0800aa1c:  1a085c1a    .word  0x1a085c1a  
0800aa20:  341a0428    .word  0x341a0428  
0800aa24:  183c1a04    .word  0x183c1a04  
0800aa28:  1a04601a    .word  0x1a04601a  
0800aa2c:  341a1824    .word  0x341a1824  
0800aa30:  04141a04    .word  0x04141a04  
0800aa34:  1a04441a    .word  0x1a04441a  
0800aa38:  c81a1c68    .word  0xc81a1c68  float -157810
0800aa3c:  18542a18    .word  0x18542a18  
0800aa40:  2c1a0819    .word  0x2c1a0819  
0800aa44:  0ca41a04    .word  0x0ca41a04  
0800aa48:  2980c02a    .word  0x2980c02a  
0800aa4c:  1a04190c    .word  0x1a04190c  
0800aa50:  4c2a0cf4    .word  0x4c2a0cf4  float 4.45777e+07
0800aa54:  1a081940    .word  0x1a081940  
0800aa58:  142a3050    .word  0x142a3050  
0800aa5c:  1a04196c    .word  0x1a04196c  
0800aa60:  701a0420    .word  0x701a0420  
0800aa64:  18041a18    .word  0x18041a18  
0800aa68:  1a08d81a    .word  0x1a08d81a  
0800aa6c:  ac1a10a8    .word  0xac1a10a8  
0800aa70:  04981a04    .word  0x04981a04  
0800aa74:  1a04c41a    .word  0x1a04c41a  
0800aa78:  190a04cc    .word  0x190a04cc  
0800aa7c:  1a1104a4    .word  0x1a1104a4  
0800aa80:  049990a8    .word  0x049990a8  
0800aa84:  1a14ec1a    .word  0x1a14ec1a  
0800aa88:  44290818    .word  0x44290818  float 676.126
0800aa8c:  0c1a0429    .word  0x0c1a0429  
0800aa90:  102c5a0c    .word  0x102c5a0c  
0800aa94:  04e928a9    .word  0x04e928a9  
0800aa98:  2980741a    .word  0x2980741a  
0800aa9c:  04b45a24    .word  0x04b45a24  
0800aaa0:  f89a6069    .word  0xf89a6069  
0800aaa4:  5a2c6950    .word  0x5a2c6950  
0800aaa8:  241a9cbc    .word  0x241a9cbc  
0800aaac:  290829b0    .word  0x290829b0  
0800aab0:  04e01a04    .word  0x04e01a04  
0800aab4:  3190d42a    .word  0x3190d42a  
0800aab8:  49011302    .word  0x49011302  float 528688
0800aabc:  04807a14    .word  0x04807a14  
0800aac0:  14890a69    .word  0x14890a69  
0800aac4:  89301009    .word  0x89301009  
0800aac8:  10019a48    .word  0x10019a48  
0800aacc:  22e90a69    .word  0x22e90a69  
0800aad0:  fa781209    .word  0xfa781209  
0800aad4:  0a690402    .word  0x0a690402  
0800aad8:  0000e401    .word  0x0000e401  
0800aadc:  ffffffff    .word  0xffffffff  
0800aae0:  ffffffff    .word  0xffffffff  
0800aae4:  ffffffff    .word  0xffffffff  
0800aae8:  ffffffff    .word  0xffffffff  
0800aaec:  ffffffff    .word  0xffffffff  
0800aaf0:  ffffffff    .word  0xffffffff  
0800aaf4:  ffffffff    .word  0xffffffff  
0800aaf8:  ffffffff    .word  0xffffffff  
0800aafc:  ffffffff    .word  0xffffffff  
