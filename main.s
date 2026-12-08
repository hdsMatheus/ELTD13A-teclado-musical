;=======================================================================================
; Integrantes:
;   GABRIEL DAVI SILVA RESENDE  - 2024003923
;   MATHEUS HENRIQUE DE SOUZA   - 2024001320
;=======================================================================================

;---------------------------------------EQUATES---------------------------------------
;Registros do módulo RCC (0x40021000 - 0x400213FF)
RCC_APB2ENR EQU 0x40021000+0x18
RCC_APB1ENR EQU 0x40021000+0x1C
	
TIM2_ARR	EQU 0x40000000+0x2C
TIM2_SR		EQU 0x40000000+0x10
TIM2_CR1	EQU 0x40000000+0x00
TIM2_PSC	EQU 0x40000000+0x28

TIM3_ARR	EQU 0x40000400+0x2C
TIM3_SR		EQU 0x40000400+0x10
TIM3_CR1	EQU 0x40000400+0x00
TIM3_PSC	EQU 0x40000400+0x28
TIM3_CCMR2	EQU 0x40000400+0x1C
TIM3_CCER	EQU 0x40000400+0x20
TIM3_CCR3	EQU 0x40000400+0x3C

;Registros do AFIO (0x40010000 - 0x400103FF)
AFIO_MAPR   EQU 0x40010000+0x04

;Registros da GPIOA (0x40010800 - 0x40010BFF)
GPIOA_CRL   EQU 0x40010800
GPIOA_CRH   EQU 0x40010800+0x04
GPIOA_IDR   EQU 0x40010800+0x08
GPIOA_ODR   EQU 0x40010800+0x0C
GPIOA_BSRR  EQU 0x40010800+0x10
GPIOA_BRR   EQU 0x40010800+0x14

;Registros da GPIOB (0x40010C00 - 0x40010FFF)
GPIOB_CRL   EQU 0x40010C00
GPIOB_CRH   EQU 0x40010C00+0x04
GPIOB_IDR   EQU 0x40010C00+0x08
GPIOB_ODR   EQU 0x40010C00+0x0C
GPIOB_BSRR  EQU 0x40010C00+0x10
GPIOB_BRR   EQU 0x40010C00+0x14

;Registros da GPIOC (0x40011000 - 0x400113FF)
GPIOC_CRL   EQU 0x40011000
GPIOC_CRH   EQU 0x40011000+0x04
GPIOC_IDR   EQU 0x40011000+0x08
GPIOC_ODR   EQU 0x40011000+0x0C
GPIOC_BSRR  EQU 0x40011000+0x10
GPIOC_BRR   EQU 0x40011000+0x14

;Equates para os LEDs
LED1	  EQU 0x0001
LED2	  EQU 0x0002
LED3	  EQU 0x0004
LED4	  EQU 0x8000
LED5	  EQU 0x0100
LED6	  EQU 0x0040
LED7	  EQU 0x0020
APAGA	  EQU 0x0000

;Controlde do LCD
LCD_EN      EQU 0x1000      
LCD_RS      EQU 0x8000     
	
ADC1_BASE 	EQU 0x40012400
ADC1_SR 	EQU ADC1_BASE+0x0000
ADC1_DR 	EQU ADC1_BASE+0x004C
ADC1_CR2 	EQU ADC1_BASE+0x0008
ADC1_SMPR2 	EQU ADC1_BASE+0x0010
ADC1_SQR3 	EQU ADC1_BASE+0x0034
	
;Máscaras de configuração
hab_gpiob_gpioa_afio EQU 0x1D       ;afion_0+iopaen_2+iopben_3=0x0D
JTAG_GPIO            EQU 0x02000000 ;remapeia JTAG para GPIO

;Quantidade de músicas disponíveis no menu 3 (ver Tabela_Musicas)
NUM_MUS              EQU 4
TAM_TAB              EQU 72         ;tamanho de cada Tabela_psc (18 DCD x 4 bytes)

;---------------------------------------USO DOS REGISTRADORES (persistentes)---------------------------------------
; R6  = música selecionada (0 = Cruzeiro, 1 = Star Wars, 2 = Harry Potter, 3 = Chocobo)   -> NÃO usar R6 como temporário sem push/pop
; R9  = tecla pressionada (retorno de tecla_id)
; R10 = endereço da tabela de PSC da oitava atual (Tabela_psc_1 a Tabela_psc_4, em sequência)
; R11 = menu atual (0 = Duty Cycle, 1 = Oitava, 2 = Música)
; R12 = última nota mostrada no LCD

;---------------------------------------TABELAS---------------------------------------
					AREA tab_lookup, DATA, READONLY
					ALIGN
Tabela_psc_1
	DCD		0, 0, 0, 0, 0, 2751, 2451, 2183, 2061, 1836, 1635, 1457, 0, 2597, 2313, 1945, 1733, 1544
		
Tabela_psc_2
	DCD		0, 0, 0, 0, 0, 1375, 1225, 1092, 1030, 918, 818, 728, 0, 1298, 1157, 972, 866, 772

Tabela_psc_3
	DCD		0, 0, 0, 0, 0, 688, 613, 546, 515, 459, 409, 364, 0, 649, 579, 486, 433, 386
		
Tabela_psc_4
	DCD		0, 0, 0, 0, 0, 344, 306, 273, 258, 230, 205, 182, 0, 325, 289, 243, 217, 193
		
		
Harry_Table
    ; REST inicial removido para começar direto
    DCD 2449, 417  ; D4
    DCD 1837, 625  ; G4
    DCD 1545, 208  ; Bb4 (AS4)
    DCD 1636, 417  ; A4
    DCD 1837, 833  ; G4
    DCD 1227, 417  ; D5
    DCD 1377, 1250 ; C5
    DCD 1636, 1250 ; A4
    DCD 1837, 625  ; G4
    DCD 1545, 208  ; Bb4
    DCD 1636, 417  ; A4
    DCD 2063, 833  ; F4
    DCD 1735, 417  ; G#4
    DCD 2449, 2500 ; D4 (Longa)
    DCD 2449, 417  ; D4
    
    ; Parte 2
    DCD 1837, 625  ; G4
    DCD 1545, 208  ; Bb4
    DCD 1636, 417  ; A4
    DCD 1837, 833  ; G4
    DCD 1227, 417  ; D5
    DCD 1032, 833  ; F5
    DCD 1093, 417  ; E5
    DCD 1158, 833  ; Eb5
    DCD 1457, 417  ; B4
    DCD 1158, 625  ; Eb5
    DCD 1227, 208  ; D5
    DCD 1300, 417  ; C#5
    DCD 1377, 833  ; C5 (Corrigido para oitava certa na conversao)
    DCD 1735, 417  ; G#4 (Ab4)
    DCD 1837, 2500 ; G4 (Fim dramático)
    
    DCD 0xFFFFFFFF, 0 ; FIM DA MUSICA (-1)

;---------------------------------------MÚSICA 1: CRUZEIRO---------------------------------------
Cruzeiro_Table
    ; Hino do Cruzeiro (Jadir Ambrosio) - 2/4, seminima = 100 bpm (600 ms)
    ; c1 Am
    DCD 1636, 900   ; A4
    DCD 1457, 150   ; B4
    DCD 1377, 150   ; C5
    ; c2 E
    DCD 1457, 900   ; B4
    DCD 1377, 150   ; C5
    DCD 1227, 150   ; D5
    ; c3 Am
    DCD 1377, 900   ; C5
    DCD 1457, 150   ; B4
    DCD 1636, 150   ; A4
    ; c4 E
    DCD 1457, 300   ; B4
    DCD 1735, 300   ; G#4
    DCD 2184, 300   ; E4
    DCD 2184, 300   ; E4
    ; c5 Am  Existe um grande
    DCD 1636, 300   ; A4
    DCD 1377, 300   ; C5
    DCD 1457, 300   ; B4
    DCD 1636, 300   ; A4
    ; c6 E7  clube na ci-
    DCD 1735, 300   ; G#4
    DCD 1227, 300   ; D5
    DCD 1377, 300   ; C5
    DCD 1457, 300   ; B4
    ; c7 Am  da-
    DCD 1457, 1200  ; B4
    ; c8     de que
    DCD 1636, 900   ; A4
    DCD 1636, 300   ; A4
    ; c9 A   mora dentro
    DCD 1545, 300   ; Bb4
    DCD 1636, 300   ; A4
    DCD 1093, 300   ; E5
    DCD 1227, 300   ; D5
    ; c10 A7 do meu cora-
    DCD 1300, 300   ; C#5
    DCD 1636, 300   ; A4
    DCD 1032, 300   ; F5
    DCD 1093, 300   ; E5
    ; c11-12 Dm ção / eu
    DCD 1227, 2100  ; D5
    DCD 1032, 300   ; F5
    ; c13 E7 vivo cheio
    DCD 1093, 300   ; E5
    DCD 1032, 300   ; F5
    DCD 1093, 300   ; E5
    DCD 1227, 300   ; D5
    ; c14-15 de vaidade
    DCD 1377, 600   ; C5
    DCD 1457, 300   ; B4
    DCD 1457, 600   ; B4
    DCD 1636, 600   ; A4
    DCD 2184, 300   ; E4
    ; c16    pois na reali-
    DCD 1636, 300   ; A4
    DCD 1457, 300   ; B4
    DCD 1377, 300   ; C5
    DCD 1227, 300   ; D5
    ; c17 D7 dade é um gran-
    DCD 1093, 300   ; E5
    DCD 1227, 300   ; D5
    DCD 1377, 300   ; C5
    DCD 1636, 300   ; A4
    ; c18    de campe-
    DCD 1946, 300   ; F#4
    DCD 1636, 300   ; A4
    DCD 1377, 300   ; C5
    DCD 1093, 300   ; E5
    ; c19-20 G7 ão / Nos gra-
    DCD 1227, 1800  ; D5
    DCD 1093, 300   ; E5
    DCD 1032, 300   ; F5
    ; c21 C  mados de
    DCD 918, 450   ; G5
    DCD 818, 450   ; A5
    DCD 918, 300   ; G5
    ; c22    Minas Ge-
    DCD 1032, 450   ; F5
    DCD 1093, 450   ; E5
    DCD 1227, 300   ; D5
    ; c23-24 Dm rais / Temos
    DCD 1636, 1800  ; A4
    DCD 1227, 300   ; D5
    DCD 1093, 300   ; E5
    DCD 0xFFFFFFFF, 0 ; FIM DA MUSICA (-1)

;---------------------------------------MÚSICA 2: STAR WARS---------------------------------------
StarWars_Table
    ; Tema principal de Star Wars, transposto para Dó maior (tonalidade original: Si bemol)
    ; Durações já descontam os 50 ms de pausa que o toca_music coloca depois de cada nota
    ; (tercina = 110, 1/4 = 430, 1/2 = 910, longa = 1870)
    DCD 1837, 110   ; G4   (anacruse em tercina)
    DCD 1837, 110   ; G4
    DCD 1837, 110   ; G4
    DCD 1377, 910   ; C5
    DCD 918,  910   ; G5
    DCD 1032, 110   ; F5   (tercina)
    DCD 1093, 110   ; E5
    DCD 1227, 110   ; D5
    DCD 688,  910   ; C6
    DCD 918,  430   ; G5
    DCD 1032, 110   ; F5   (tercina)
    DCD 1093, 110   ; E5
    DCD 1227, 110   ; D5
    DCD 688,  910   ; C6
    DCD 918,  430   ; G5
    DCD 1032, 110   ; F5   (tercina)
    DCD 1093, 110   ; E5
    DCD 1032, 110   ; F5
    DCD 1227, 1870  ; D5   (longa)
    DCD 0xFFFFFFFF, 0 ; FIM DA MUSICA (-1)

;---------------------------------------MÚSICA 4: CHOCOBO THEME (FF)---------------------------------------
Chocobo_Table
    ; Transcrito da partitura enviada: 4/4, semínima = 120 bpm (1/4 = 500 ms), sem armadura de clave
    ; Durações já descontam os 50 ms de pausa depois de cada nota
    ; (1/16 = 75, 1/8 = 200, 1/4 = 450, 1/4. = 700, 1/2 = 950)
    ; compasso 1
    DCD 1227, 450   ; D5 (1/4)
    DCD 1457, 200   ; B4 (1/8)
    DCD 1837, 200   ; G4 (1/8)
    DCD 2184, 200   ; E4 (1/8)
    DCD 1227, 200   ; D5 (1/8)
    DCD 1457, 200   ; B4 (1/8)
    DCD 1837, 200   ; G4 (1/8)
    ; compasso 2
    DCD 1457, 450   ; B4 (1/4)
    DCD 1837, 450   ; G4 (1/4)
    DCD 1457, 700   ; B4 (1/4.)
    DCD 1636, 200   ; A4 (1/8)
    ; compasso 3
    DCD 1837, 200   ; G4 (1/8)
    DCD 1837, 75   ; G4 (1/16)
    DCD 1636, 75   ; A4 (1/16)
    DCD 1837, 200   ; G4 (1/8)
    DCD 2063, 200   ; F4 (1/8)
    DCD 1837, 700   ; G4 (1/4.)
    DCD 2063, 200   ; F4 (1/8)
    ; compasso 4
    DCD 1837, 200   ; G4 (1/8)
    DCD 1837, 75   ; G4 (1/16)
    DCD 1457, 75   ; B4 (1/16)
    DCD 1227, 200   ; D5 (1/8)
    DCD 1093, 200   ; E5 (1/8)
    DCD 1032, 950   ; F5 (1/2)
    ; compasso 5
    DCD 1227, 450   ; D5 (1/4)
    DCD 1457, 200   ; B4 (1/8)
    DCD 1837, 200   ; G4 (1/8)
    DCD 2184, 200   ; E4 (1/8)
    DCD 1227, 200   ; D5 (1/8)
    DCD 1457, 200   ; B4 (1/8)
    DCD 1837, 200   ; G4 (1/8)
    ; compasso 6
    DCD 1457, 450   ; B4 (1/4)
    DCD 1837, 450   ; G4 (1/4)
    DCD 1457, 700   ; B4 (1/4.)
    DCD 1636, 200   ; A4 (1/8)
    ; compasso 7
    DCD 1837, 200   ; G4 (1/8)
    DCD 1837, 75   ; G4 (1/16)
    DCD 1636, 75   ; A4 (1/16)
    DCD 1837, 200   ; G4 (1/8)
    DCD 2063, 200   ; F4 (1/8)
    DCD 1837, 700   ; G4 (1/4.)
    DCD 2063, 200   ; F4 (1/8)
    ; compasso 8
    DCD 1837, 200   ; G4 (1/8)
    DCD 1837, 75   ; G4 (1/16)
    DCD 1457, 75   ; B4 (1/16)
    DCD 1227, 200   ; D5 (1/8)
    DCD 1093, 200   ; E5 (1/8)
    DCD 1032, 950   ; F5 (1/2)
    ; compasso 9
    DCD 1093, 450   ; E5 (1/4)
    DCD 1377, 200   ; C5 (1/8)
    DCD 1636, 200   ; A4 (1/8)
    DCD 1946, 200   ; F#4 (1/8)
    DCD 1636, 200   ; A4 (1/8)
    DCD 1377, 200   ; C5 (1/8)
    DCD 1093, 200   ; E5 (1/8)
    ; compasso 10
    DCD 1227, 450   ; D5 (1/4)
    DCD 918, 450   ; G5 (1/4)
    DCD 1227, 700   ; D5 (1/4.)
    DCD 1457, 200   ; B4 (1/8)
    ; compasso 11
    DCD 1377, 450   ; C5 (1/4)
    DCD 1636, 200   ; A4 (1/8)
    DCD 1946, 200   ; F#4 (1/8)
    DCD 2449, 200   ; D4 (1/8)
    DCD 1946, 200   ; F#4 (1/8)
    DCD 1636, 200   ; A4 (1/8)
    DCD 1377, 200   ; C5 (1/8)
    ; compasso 12
    DCD 1457, 200   ; B4 (1/8)
    DCD 1457, 75   ; B4 (1/16)
    DCD 1377, 75   ; C5 (1/16)
    DCD 1457, 200   ; B4 (1/8)
    DCD 1636, 200   ; A4 (1/8)
    DCD 1457, 950   ; B4 (1/2)
    ; compasso 13
    DCD 1093, 450   ; E5 (1/4)
    DCD 1377, 200   ; C5 (1/8)
    DCD 1636, 200   ; A4 (1/8)
    DCD 1946, 200   ; F#4 (1/8)
    DCD 1636, 200   ; A4 (1/8)
    DCD 1377, 200   ; C5 (1/8)
    DCD 1093, 200   ; E5 (1/8)
    ; compasso 14
    DCD 1227, 450   ; D5 (1/4)
    DCD 918, 450   ; G5 (1/4)
    DCD 1227, 700   ; D5 (1/4.)
    DCD 1457, 200   ; B4 (1/8)
    ; compasso 15
    DCD 1636, 200   ; A4 (1/8)
    DCD 1636, 75   ; A4 (1/16)
    DCD 1457, 75   ; B4 (1/16)
    DCD 1636, 200   ; A4 (1/8)
    DCD 1837, 200   ; G4 (1/8)
    DCD 1636, 700   ; A4 (1/4.)
    DCD 1837, 200   ; G4 (1/8)
    ; compasso 16
    DCD 1636, 200   ; A4 (1/8)
    DCD 1636, 75   ; A4 (1/16)
    DCD 1457, 75   ; B4 (1/16)
    DCD 1377, 200   ; C5 (1/8)
    DCD 1227, 200   ; D5 (1/8)
    DCD 1093, 450   ; E5 (1/4)
    DCD 973, 450   ; F#5 (1/4)
    ; compasso 17
    DCD 918, 450   ; G5 (1/4)
    DCD 0xFFFFFFFF, 0 ; FIM DA MUSICA (-1)

;---------------------------------------TABELAS DE NOTAS (para o LCD)---------------------------------------
; indexadas pelo número da tecla (R9). Teclas 5-11 = naturais, 13-17 = sustenidos
Nota_letra
	DCB 0,0,0,0,0,'C','D','E','F','G','A','B',0,'C','D','F','G','A'
Nota_sust
	DCB 0,0,0,0,0,' ',' ',' ',' ',' ',' ',' ',0,'#','#','#','#','#'

;---------------------------------------TEXTOS DO LCD---------------------------------------
str_menu0	DCB "1/3 Duty",0
str_menu1	DCB "2/3 Oitava",0
str_menu2	DCB "3/3 Mus:",0
str_status	DCB "D:  % Oit:",0
str_mus1	DCB "Cruzeiro",0
str_mus2	DCB "StarWars",0
str_mus3	DCB "HarryPot",0
str_mus4	DCB "Chocobo ",0
str_toca	DCB "Tocando...    %",0
					ALIGN

; Tabelas de ponteiros (para facilitar adicionar menus/músicas)
Titulos
	DCD str_menu0, str_menu1, str_menu2

Nomes_Musicas
	DCD str_mus1, str_mus2, str_mus3, str_mus4

Tabela_Musicas
	DCD Cruzeiro_Table, StarWars_Table, Harry_Table, Chocobo_Table

				  EXPORT __main
                  AREA   proj, CODE, READONLY
__main
;---------------------------------------CONFIGURAÇÕES INICIAIS---------------------------------------
    ; Habilitando remapeamento da JTAG(0), GPIOA(2) e GPIOB(3)
                  LDR  R1, =RCC_APB2ENR
                  LDR  R0, [R1]
                  ORR  R0, R0, #hab_gpiob_gpioa_afio 
                  STR  R0, [R1]                      
    ; Remapeando JTAG para GPIO
                  LDR  R1, =AFIO_MAPR                
                  LDR  R0, =JTAG_GPIO                
                  STR  R0, [R1]                       

    ; Configurando GPIOA (saidas e entradas)
                  LDR  R1, =GPIOA_CRL
                  LDR  R0, =0x43344333               
                  STR  R0, [R1]
                  LDR  R1, =GPIOA_CRH
                  LDR  R0, =0x34433443               
                  STR  R0, [R1]

    ; Configurando a GPIOB como entrada
                  LDR  R1, =GPIOB_CRL
                  LDR  R0, =0x4444440B               
                  STR  R0, [R1]
                  LDR  R1, =GPIOB_CRH
                  LDR  R0, =0x44444444               
                  STR  R0, [R1]
				  
	; Configurando a GPIOC como entrada
                  LDR  R1, =GPIOC_CRL
                  LDR  R0, =0x00000000               
                  STR  R0, [R1]
                  LDR  R1, =GPIOC_CRH
                  LDR  R0, =0x44400000              
                  STR  R0, [R1]
				  
				  ;1. Habilitar clock do TIM3 no RCC_APB1ENR
				  LDR R1, =RCC_APB1ENR
				  LDR R0, [R1]
				  ORR R0, R0, #0x03        ; Habilita bit 1 (TIM3EN)
				  STR R0, [R1]
				  
				  LDR R0, =RCC_APB2ENR
				  LDR R1, [R0]
				  ORR R1, R1, #0x2FC ;hab tbm o adc1
				  STR R1, [R0]
				  
				  LDR R0, =TIM3_CCMR2
				  MOV R1, #0x0068
				  STR R1, [R0]
				  
				  LDR R0, =TIM3_CCER
				  MOV R1, #0x0100
				  STR R1, [R0]
				  
				  LDR R0, =TIM3_CCR3
				  MOV R1, #10
				  STR R1, [R0]
				  
				  LDR R0, =TIM3_CR1
				  MOV R1, #0x01
				  STR R1, [R0]
				  
				  ;Configura o ARR para 99
				  MOV R0, #99
				  LDR R2, =TIM3_ARR
				  STR R0, [R2]
				   
				  LDR R10, =Tabela_psc_1 ;R10 inicia com 1 oitava
				  
				  ;Ligar o ADC1
				  LDR R0,=ADC1_CR2
				  LDR R1,[R0]
				  ORR R1,R1,#0x01
				  STR R1,[R0]

				  ;Configurar a sequência de amostragem
				  LDR R0,=ADC1_SQR3
				  MOV R1,#0x09 ; amostra 0 recebe canal 9
				  STR R1,[R0]

				  ;Configurar o tempo de amostragem da amostra 0
				  LDR R0,=ADC1_SMPR2
				  MOV R1,#0x0000 ;valor padrão
				  STR R1,[R0]
				  
				  BL   lcd_init
				  
				  ;estado inicial do menu
				  MOV R11, #0      ;menu 0 = Duty Cycle
				  MOV R6, #0       ;música 0 = Cruzeiro
				  BL desenha_menu  ;printa o menu inicial
				  
				  MOV R12, #0      ;R12 guarda ultima nota mostrada (só atualiza lcd se mudar)

;---------------------------------- MAIN -----------------------------------------
repete			  BL tecla_id
				  
				  CMP R9, #0 ;se R9 == 0, nada apertado
				  BEQ soltou_tecla ;para parar de tocar
				  
				  CMP R9, #4 ;SW1..SW4 = teclas do menu
				  BLE tecla_menu
				  
				  CMP R9, #12 ;SW12 = executar
				  BEQ tecla_executa
				  
				  ;demais teclas = notas: toca antes de ir pro lcd (pra n ter delay)
				  MOV R0, R9
				  BL psc_cfg 
				  BL toca_nota
				  
				  ;se não mudou a nota (R12), não atualiza LCD
				  CMP R9, R12
				  BEQ repete
				  MOV R12, R9 ;atualiza ultima nota
				  BL mostra_nota_lcd
				  B repete

soltou_tecla
				  BL desliga_buzzer ;para de tocar se n tiver nada pressionado
				  B repete

;---------------- teclas de navegação do menu ----------------
tecla_menu
				  BL desliga_buzzer
				  CMP R9, #3
				  BEQ menu_anterior   ;SW3 = volta
				  CMP R9, #4
				  BEQ menu_proximo    ;SW4 = avança
				  
				  ;SW1 (avança/aumenta) e SW2 (volta/diminui) = altera a opção dentro do menu atual
				  BL ajusta_opcao
				  BL espera_soltar
				  B repete

menu_anterior
				  CMP R11, #0
				  MOVEQ R11, #2        ;do primeiro volta pro último
				  SUBNE R11, R11, #1
				  B muda_menu

menu_proximo
				  CMP R11, #2
				  MOVEQ R11, #0        ;do último vai pro primeiro
				  ADDNE R11, R11, #1

muda_menu
				  BL desenha_menu
				  BL espera_soltar
				  MOV R12, #0          ;a nota some do LCD no redesenho, então força reimpressão
				  B repete

;---------------- SW12 = executa (menu 3: toca a música) ----------------
tecla_executa
				  CMP R11, #2
				  BNE repete           ;nos menus 1 e 2 o SW12 não faz nada

exec_musica
				  BL desliga_buzzer
				  BL toca_music
				  BL espera_soltar     ;espera soltar pra não repetir
				  MOV R12, #0
				  B repete
				  
				  LTORG

;---------------------------------- sub_rotinas do menu -----------------------------------------
; Limpa o LCD, desenha o título (linha 1) e o status fixo (linha 2)
;   linha 1: "1/3 Duty" | "2/3 Oitava" | "3/3 Mus:Cruzeiro"
;   linha 2: "D:10% Oit:1 N:C#"  (duty, oitava e nota atual)
desenha_menu
				  PUSH {R0, R1, R4, LR}
				  MOV R4, #0x01        ;clear
				  BL lcd_command
				  MOV R0, #2           ;delay pra limpar
				  BL delay_ms
				  MOV R4, #0x80        ;linha 1, coluna 0
				  BL lcd_command
				  LDR R1, =Titulos
				  LDR R0, [R1, R11, LSL #2]
				  BL print_str
				  BL atualiza_valor    ;nome da música (só no menu 3)
				  
				  MOV R4, #0xC0        ;linha 2, coluna 0
				  BL lcd_command
				  LDR R0, =str_status  ;"D:  % Oit:"
				  BL print_str
				  BL mostra_duty
				  BL mostra_oit
				  POP {R0, R1, R4, LR}
				  BX LR

; Imprime string terminada em 0 apontada por R0 na posição atual do cursor
print_str
				  PUSH {R0, R4, LR}
ps_loop
				  LDRB R4, [R0], #1
				  CMP R4, #0
				  BEQ ps_fim
				  BL lcd_data
				  B ps_loop
ps_fim
				  POP {R0, R4, LR}
				  BX LR

; No menu 3, escreve o nome da música selecionada na linha 1 (depois de "3/3 Mus:")
atualiza_valor
				  PUSH {R0, R1, R4, LR}
				  CMP R11, #2
				  BEQ av_mus
				  B av_fim

av_mus
				  ;menu 3: nome da música
				  MOV R4, #0x88
				  BL lcd_command
				  LDR R1, =Nomes_Musicas
				  LDR R0, [R1, R6, LSL #2]
				  BL print_str

				  MOV R4, #0x88
				  BL lcd_command
				  LDR R1, =Nomes_Musicas
				  LDR R0, [R1, R6, LSL #2]
				  BL print_str
av_fim
				  POP {R0, R1, R4, LR}
				  BX LR

; Escreve as 2 casas do duty cycle em 0xC2
mostra_duty
				  PUSH {R0-R5, LR}
				  MOV R4, #0xC2
				  BL lcd_command
				  LDR R0, =TIM3_CCR3
				  LDR R3, [R0]
				  MOV R5, #10             ; Divisor
				  UDIV R1, R3, R5         ; R1 = dezena
				  MUL R2, R1, R5
				  SUB R2, R3, R2          ; R2 = unidade
				  ADD R4, R1, #'0'
				  BL lcd_data
				  ADD R4, R2, #'0'
				  BL lcd_data
				  POP {R0-R5, LR}
				  BX LR

; Escreve o número da oitava atual (1 a 4) em 0xCA
mostra_oit
				  PUSH {R0, R1, R4, LR}
				  MOV R4, #0xCA
				  BL lcd_command
				  LDR R0, =Tabela_psc_1
				  SUB R0, R10, R0         ; deslocamento da tabela atual
				  MOV R1, #TAM_TAB
				  UDIV R0, R0, R1         ; 0..3
				  ADD R4, R0, #'1'
				  BL lcd_data
				  POP {R0, R1, R4, LR}
				  BX LR

; Altera a opção do menu atual. R9 = 1 (SW1, avança/aumenta) ou 2 (SW2, volta/diminui)
ajusta_opcao
				  PUSH {R0-R3, LR}
				  CMP R11, #0
				  BEQ aj_duty
				  CMP R11, #1
				  BEQ aj_oitava
				  
				  ;menu 2: troca de música (limitado entre 0 e NUM_MUS-1)
				  CMP R9, #1
				  ADDEQ R6, R6, #1
				  SUBNE R6, R6, #1
				  CMP R6, #0
				  MOVLT R6, #0
				  CMP R6, #(NUM_MUS-1)
				  MOVGT R6, #(NUM_MUS-1)
				  B aj_fim

aj_oitava
				  CMP R9, #1
				  ADDEQ R10, R10, #TAM_TAB  ;SW1 -> próxima oitava
				  SUBNE R10, R10, #TAM_TAB  ;SW2 -> oitava anterior
				  
				  LDR R0, =Tabela_psc_1     ;não passa da oitava 1
				  CMP R10, R0
				  MOVLO R10, R0
				  LDR R0, =Tabela_psc_4     ;não passa da oitava 4
				  CMP R10, R0
				  MOVHI R10, R0
				  B aj_fim

aj_duty
				  LDR R2, =TIM3_CCR3
				  LDR R3, [R2]
				  
				  CMP R9, #1
				  ADDEQ R3, R3, #5     ;SW1 aumenta
				  SUBNE R3, R3, #5     ;SW2 diminui
				  
				  ;não passa do ARR (99)
				  LDR R1, =TIM3_ARR
				  LDR R1, [R1]
				  CMP R3, R1
				  MOVGT R3, R1
				  
				  ;não passa de 0
				  CMP R3, #0
				  MOVLT R3, #0
				  
				  STR R3, [R2]         ;salva novo valor no CCR3 (define largura do pulso)

aj_fim
				  BL mostra_duty
				  BL mostra_oit
				  BL atualiza_valor
				  POP {R0-R3, LR}
				  BX LR

; Mostra a nota (tecla R9) no canto inferior direito: "N:C#"
mostra_nota_lcd
				  PUSH {R0, R4, LR}
				  MOV R4, #0xCC
				  BL lcd_command
				  MOV R4, #'N'
				  BL lcd_data
				  MOV R4, #':'
				  BL lcd_data
				  LDR R0, =Nota_letra
				  LDRB R4, [R0, R9]
				  BL lcd_data
				  LDR R0, =Nota_sust
				  LDRB R4, [R0, R9]
				  BL lcd_data
				  POP {R0, R4, LR}
				  BX LR

;---------------------------------- sub_rotinas das funcionalidades -----------------------------------------
desliga_buzzer
				PUSH {LR, R0, R1}
				LDR R0, =TIM3_CCER
			    MOV R1, #0x0000
				STR R1, [R0]
				POP {R1, R0, LR}
				BX LR
				
psc_cfg
				PUSH {R0, R1, R2, R3, R4, LR}
				LSL R0, R0, #2 ;R0 tem valor da tecla e R10 lista da oitava. shift de 2 pois é DCD
				LDR R1, [R10, R0] ;Pré-indexado
				
				BL ler_adc
				MOV R4, R1 ;R4 recebe valor atual do PSC para calcular o próximo tom
				LSR R4, R4, #3 ;proximo tem freq 12.5% maior, logo PSC 12,5% menor (12.5% == 1/8)
				MUL R3, R3, R4 ;calcula quanto tem que subtrair do PSC (valor na escala do ADC)
				LSR R3, R3, #12 ;/4096 pra normalizar da escala do potenciômetro
				SUBS R1, R1, R3 ;aplica o bending
				LDR R2, =TIM3_PSC
				STR R1, [R2] ;atualiza o valor				
	
				POP {LR, R4, R3, R2, R1, R0}
				BX LR

               
ler_adc
                PUSH {R0, R1}
                ;iniciar conversao
                LDR R0,=ADC1_CR2
                LDR R1,[R0]
                ORR R1,R1,#0x01 ;escreve 1 dnv no bit
                STR R1,[R0]
                
                ;monitorar final da conversão no bit eoc
carrega_sr      LDR R0,=ADC1_SR
                LDR R1,[R0]
                TST R1,#0x02
                BEQ carrega_sr
                
                ;ler o valor convertido em ADCx_DR.
                LDR R0,=ADC1_DR
                LDR R3,[R0]    ;guarda valor do ADC em R3
                POP {R1, R0}
                BX LR			

				
toca_nota
				PUSH {LR, R0, R1}
				LDR R0, =TIM3_CCER
				MOV R1, #0x0100 ;habilita o buffer de saida
				STR R1, [R0]
				POP {R1, R0, LR}
				BX LR
				
				LTORG 

; Toca a música selecionada em R6 (usa Tabela_Musicas)
toca_music
				PUSH {R1, R4, LR}
				LDR R1, =Tabela_Musicas
				LDR R4, [R1, R6, LSL #2]
				BL toca_tabela
				POP {R1, R4, LR}
				BX LR

; Toca uma tabela de pares (PSC, duração ms) terminada em -1. R4 = endereço da tabela
toca_tabela
				PUSH {LR, R0, R1, R2, R4}
				MOV R2, R4              ;guarda o endereço da tabela
				
				;mostra "Tocando..." na linha 1
				MOV R4, #0x80
				BL lcd_command
				LDR R0, =str_toca
				BL print_str
				
				MOV R4, R2              ;R4 volta a apontar pra tabela
				BL espera_soltar        ;espera soltar o SW12 que iniciou (senão pararia na hora)

loop_musica
                BL mostra_tempo   ;mostra a velocidade atual (pot) na linha 1
                LDR R1, [R4], #4  ;lê psc da nota (soma 4 pra ir pra duração) -> pós indexado
                LDR R0, [R4], #4  ;lê duração (soma 4 pra manter R4 já na próxima nota)
                
                CMP R1, #-1       
                BEQ fim_musica
                
                CMP R1, #0
                BEQ toca_pausa
                
                ;toca nota normal
                LDR R2, =TIM3_PSC
                STR R1, [R2]
                
                BL toca_nota
                BL delay_tempo    ; Espera nota tocar (duração escalada pelo pot)
                CMP R9, #12       ; SW12 apertado durante a nota? então para
                BEQ fim_musica
                BL desliga_buzzer ; Pausa articulada
                
                PUSH {R0} ;da push pra manter a duração das notas quando voltar
                MOV R0, #50 ;pausa entre uma nota e outra
                BL delay_tempo
                POP {R0}
                CMP R9, #12       ; SW12 apertado durante a pausa? então para
                BEQ fim_musica
				
				B loop_musica

toca_pausa
                BL delay_tempo 
                CMP R9, #12       ; SW12 apertado durante a pausa? então para
                BEQ fim_musica
                B loop_musica

fim_musica                
                BL desliga_buzzer
				BL desenha_menu   ;volta o menu pro LCD
                POP {LR, R0, R1, R2, R4}
                BX LR
				
; Lê o potenciômetro e devolve em R2 a velocidade em unidades de 1/4096:
;   pot no mínimo = 2048 (0,5x, metade do bpm) | pot no máximo = 8191 (2x, o dobro do bpm)
le_velocidade
				PUSH {R3, LR}
				BL ler_adc               ;R3 = 0..4095
				ADD R2, R3, R3, LSR #1   ;R2 = ADC * 1,5
				ADD R2, R2, #2048        ;R2 = 2048 .. 8191
				POP {R3, LR}
				BX LR

; Espera R0 ms "musicais" (sai antes se o SW12 for apertado: R9 = 12). A cada fatia de 10 ms reais relê o pot, então o bpm muda
; mesmo no meio de uma nota longa. Velocidade 1x = 4096 -> 10 ms reais consomem 10 ms musicais.
delay_tempo
				PUSH {R0-R4, LR}
				MOV R9, #0               ;R9 devolve a tecla vista na última fatia (12 = SW12 -> parar)
				LSL R1, R0, #12          ;restante = duração * 4096
dt_loop
				CMP R1, #0
				BLE dt_fim
				BL le_velocidade         ;R2 = velocidade atual
				MOV R0, #10
				BL delay_ms              ;fatia de 10 ms
				BL tecla_id              ;confere se o SW12 foi apertado
				CMP R9, #12
				BEQ dt_fim               ;sai na hora; toca_music vê o R9 = 12 e encerra
				MOV R4, #10
				MUL R2, R2, R4           ;consumo da fatia = 10 * velocidade
				SUB R1, R1, R2
				B dt_loop
dt_fim
				POP {R0-R4, LR}
				BX LR

; Mostra o tempo em % (50 a 199) na linha 1, posições 0x8B-0x8D ("Tocando...    %")
mostra_tempo
				PUSH {R0-R5, LR}
				BL le_velocidade         ;R2 = velocidade (4096 = 100%)
				MOV R3, #100
				MUL R2, R2, R3
				LSR R2, R2, #12          ;R2 = porcentagem
				MOV R4, #0x8B
				BL lcd_command
				MOV R5, #100
				UDIV R0, R2, R5          ;centena
				MUL R1, R0, R5
				SUB R2, R2, R1
				CMP R0, #0
				MOVEQ R4, #' '
				ADDNE R4, R0, #'0'
				BL lcd_data
				MOV R5, #10
				UDIV R0, R2, R5          ;dezena
				MUL R1, R0, R5
				SUB R2, R2, R1           ;unidade
				ADD R4, R0, #'0'
				BL lcd_data
				ADD R4, R2, #'0'
				BL lcd_data
				POP {R0-R5, LR}
				BX LR

espera_soltar
			      PUSH {LR}
loop_espera
				  BL tecla_id		;lê tecla
				  CMP R9, #0		
				  BNE loop_espera	;se R9!=0, fica preso no loop (ainda ta pressionada, n é pra ficar mudando sem parar)
				  BL delay_debounce
				  POP {LR}
				  BX LR
			
tecla_id
                  PUSH {LR, R6, R7, R8}
                  MOV R9, #0 ;se n pressionar nenhuma tecla, vai ficar com 0
                  
                  LDR  R6, =GPIOB_IDR ;verifica as teclas da gpiob
                  LDR  R7, [R6]
                  

                  ;sw1 - PB12
                  RORS R8, R7, #0x0D ;mascara para deslocar o bit 13 vezes (12 vai pro carry)
                  MOVCC R9, #1
                  ;sw2 - PB13
                  RORS R8, R7, #0x0E
                  MOVCC R9, #2
                  ;sw3 - PB14
                  RORS R8, R7, #0x0F
                  MOVCC R9, #3
                  ;sw4 - PB15
                  RORS R8, R7, #0x10
                  MOVCC R9, #4
                  ;sw5 - PB5
                  RORS R8, R7, #0x06
                  MOVCC R9, #5
                  ;sw6 - PB4
                  RORS R8, R7, #0x05
                  MOVCC R9, #6
                  ;sw7 - PB3
                  RORS R8, R7, #0x04
                  MOVCC R9, #7
                  ;sw10 - PB8
                  RORS R8, R7, #0x09
                  MOVCC R9, #10
                  ;sw11 - PB9
                  RORS R8, R7, #0x0A
                  MOVCC R9, #11
				  ;sw12 - PB11
				  RORS R8, R7, #0x0C  
				  MOVCC R9, #12
                  ;sw13 - PB10
                  RORS R8, R7, #0xB
                  MOVCC R9, #13
				  
				;--------GPIOA---------
                  LDR  R6, =GPIOA_IDR
                  LDR  R7, [R6]
                  ;sw8 - PA3
                  RORS R8, R7, #0x04
                  MOVCC R9, #8
                  ;sw9 - PA4
                  RORS R8, R7, #0x05
                  MOVCC R9, #9
                  ;sw14 - PA7
                  RORS R8, R7, #0x08
                  MOVCC R9, #14
				  
				;--------GPIOC---------
                  LDR  R6, =GPIOC_IDR
                  LDR  R7, [R6]
                  ;sw15 - PC15
                  RORS R8, R7, #0x10
                  MOVCC R9, #15
                  ;sw16 - PC14
                  RORS R8, R7, #0x0F
                  MOVCC R9, #16
                  ;sw17 - PC13
                  RORS R8, R7, #0x0E
                  MOVCC R9, #17
                  POP {R8, R7, R6, LR}
                  BX LR
				  
				  LTORG

lcd_command
                  PUSH {LR,R4,R5,R7,R8,R10,R11}
    ; nibble mais significativo
                  AND  R5, R4, #0xF0                  ; elimina o nible menos significativo
                  LSR  R5, R5, #4
                  AND  R7, R5, #0x08                  ; separando o bit 7
                  LSL  R10, R7, #8
                  AND  R7, R5, #0x04                  ; separando o bit 6
                  LSL  R7, R7, #3
                  ORR  R10, R10, R7
                  AND  R7, R5, #0x02                  ; separando o bit 5
                  LSL  R7, R7, #5
                  ORR  R10, R10, R7
                  AND  R7, R5, #0x01                  ; separando o bit 4
                  LSL  R7, R7, #8
                  ORR  R10, R10, R7

                  LDR  R11, =LCD_RS
                  BIC  R10, R10, R11
                  BIC  R10, R10, #LCD_EN
                  LDR  R8, =GPIOA_ODR
                  STR  R10, [R8]                      ; EN=0, RS=0
                  BL   delay                          ; minimo 40ns
                  ORR  R10, R10, #LCD_EN              ; EN=1, RS=0, RW=0
                  STR  R10, [R8]
                  BL   delay                          ; minimo 230ns
                  BIC  R10, R10, #LCD_EN
                  STR  R10, [R8]                      ; EN=0, RS=0, RW=0
                  BL   delay                          ; minimo 10ns

    ; nibble menos significativos
                  AND  R5, R4, #0x0F
                  AND  R7, R5, #0x08                  ; separando o bit 7
                  LSL  R10, R7, #8
                  AND  R7, R5, #0x04                  ; separando o bit 6
                  LSL  R7, R7, #3
                  ORR  R10, R10, R7
                  AND  R7, R5, #0x02                  ; separando o bit 5
                  LSL  R7, R7, #5
                  ORR  R10, R10, R7
                  AND  R7, R5, #0x01                  ; separando o bit 4
                  LSL  R7, R7, #8
                  ORR  R10, R10, R7

                  LDR  R11, =LCD_RS
                  BIC  R10, R10, R11     ; RS = 0
                  
                  
                  BIC  R10, R10, #LCD_EN 
                  
                  LDR  R8, =GPIOA_ODR
                  STR  R10, [R8]                      ; EN=0, RS=1, RW=1
                  BL   delay                          ; minimo 40ns
                  
                  
                  
                  ORR  R10, R10, #LCD_EN              ; EN=1
                  STR  R10, [R8]
                  BL   delay                          ; minimo 230ns
                  BIC  R10, R10, #LCD_EN
                  STR  R10, [R8]
                  BL   delay                          ; minimo 10ns
                  POP  {R11,R10,R8,R7,R5,R4,LR}
                  BX   LR

lcd_data
                  PUSH {LR,R4,R5,R7,R8,R10,R11}
                  AND  R5, R4, #0xF0                  ; elimina o nible menos significativo
                  LSR  R5, R5, #4
                  AND  R7, R5, #0x08                  ; separando o bit 7
                  LSL  R10, R7, #8
                  AND  R7, R5, #0x04                  ; separando o bit 6
                  LSL  R7, R7, #3
                  ORR  R10, R10, R7
                  AND  R7, R5, #0x02                  ; separando o bit 5
                  LSL  R7, R7, #5
                  ORR  R10, R10, R7
                  AND  R7, R5, #0x01                  ; separando o bit 4
                  LSL  R7, R7, #8
                  ORR  R10, R10, R7

                  LDR  R11, =LCD_RS
                  ORR  R10, R10, R11
                  BIC  R10, R10, #LCD_EN
                  LDR  R8, =GPIOA_ODR
                  STR  R10, [R8]                      ; EN=0, RS=1, RW=1
                  BL   delay                          ; minimo 40ns
                  ORR  R10, R10, #LCD_EN              ; EN=1, RS=0, RW=0
                  STR  R10, [R8]
                  BL   delay                          ; minimo 230ns
                  BIC  R10, R10, #LCD_EN
                  STR  R10, [R8]
                  BL   delay                          ; minimo 10ns

                  AND  R5, R4, #0x0F
                  AND  R7, R5, #0x08                  ; separando o bit 7
                  LSL  R10, R7, #8
                  AND  R7, R5, #0x04                  ; separando o bit 6
                  LSL  R7, R7, #3
                  ORR  R10, R10, R7
                  AND  R7, R5, #0x02                  ; separando o bit 5
                  LSL  R7, R7, #5
                  ORR  R10, R10, R7
                  AND  R7, R5, #0x01                  ; separando o bit 4
                  LSL  R7, R7, #8
                  ORR  R10, R10, R7

                  ORR  R10, R10, R11
                  
                  
                  BIC  R10, R10, #LCD_EN
                  
                  LDR  R8, =GPIOA_ODR
                  STR  R10, [R8]                      ; EN=0, RS=1, RW=1
                  BL   delay                          ; minimo 40ns
                  ORR  R10, R10, #LCD_EN              ; EN=1, RS=0, RW=0
                  STR  R10, [R8]
                  BL   delay                          ; minimo 230ns
                  BIC  R10, R10, #LCD_EN
                  STR  R10, [R8]
                  BL   delay                          ; minimo 10ns
                  POP  {R11,R10,R8,R7,R5,R4,LR}
                  BX   LR

lcd_init
                  PUSH {LR,R4}
                  MOV  R4, #0x33
                  BL   lcd_command
                  MOV  R4, #0x32
                  BL   lcd_command
                  MOV  R4, #0x28   ; function set: 4 bits, 2 LINHAS, fonte 5x8
                  BL   lcd_command
                  MOV  R4, #0x0C
                  BL   lcd_command
                  MOV  R4, #0x01
                  BL   lcd_command
                  BL   delay
                  MOV  R4, #0x06
                  BL   lcd_command
                  POP  {R4,LR}
                  BX   LR

; subrotina de delay
delay
                  PUSH {LR,R0,R1}
                  LDR  R0, =1                         
d_L1
                  LDR  R1, =2000                      
d_L2
                  SUBS R1, R1, #1
                  BNE  d_L2
                  SUBS R0, R0, #1
                  BNE  d_L1
                  POP  {R1,R0,LR}
                  BX   LR
				  
;delay específico pra debounce
delay_debounce
                  PUSH {LR,R0}
                  LDR  R0, =800000 
db_loop
                  SUBS R0, R0, #1
                  BNE  db_loop
                  POP  {R0,LR}
                  BX   LR
				  
delay_ms
                PUSH {LR, R0, R1}
d_loop_ms_1
                LDR R1, =10000  ; Aprox 1ms
d_loop_ms_2
                SUBS R1, R1, #1
                BNE d_loop_ms_2
                SUBS R0, R0, #1
                BNE d_loop_ms_1
                POP {R1, R0, LR}
                BX LR
				
				  END