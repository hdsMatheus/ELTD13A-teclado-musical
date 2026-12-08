# PERGUNTAS PARA FAZER PARA OS ALUNOS

## Leitura das teclas e menus

1. Ao pressionar SW5, qual caminho o programa percorre em [main.s](main.s) até o buzzer tocar a nota Dó?
2. Por que a rotina `tecla_id` lê três portas GPIO? O que ela devolve em `R9` quando nenhuma tecla está pressionada?
3. Como o valor de `R11` determina se SW1 vai alterar o timbre, a oitava ou a música?

## Frequência e timbre

4. Com `ARR = 99`, quantas contagens formam um período do PWM? Que valor deve ser escrito em `TIM3_CCR3` para obter 25% de duty cycle?
5. Se a mesma tecla continuar pressionada e o valor de `TIM3_PSC` diminuir, o som fica mais grave ou mais agudo? Por quê?
6. Como `R10` permite que uma mesma tecla toque notas em quatro oitavas diferentes?
7. Como vocês demonstrariam na placa a diferença entre alterar o timbre e mudar a oitava?

## Potenciômetro, músicas e LCD

8. Como a leitura do canal 9 do ADC1 chega à rotina `psc_cfg` e produz o efeito de bend?
9. Durante uma música, como o potenciômetro altera a duração das notas sem mudar a afinação?
10. Como o programa detecta um novo toque em SW12 para interromper a reprodução?
11. Por que o programa guarda a última nota em `R12`? O que aconteceria se o LCD fosse atualizado a cada passagem pelo laço principal?
12. Para adicionar uma quinta música, quais tabelas e limites do menu precisariam ser alterados?
