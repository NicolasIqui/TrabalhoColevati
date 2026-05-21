.data
msg1: .asciiz "\nDigite um numero de 1 a 9999: "
msg2: .asciiz "\nNumero palindromo!"
msg3: .asciiz "\nPalindromo anterior mais proximo: "
.text
main:

leitura:
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    move $t0, $v0        # numero digitado

    # o que o usuairo nao pode digitar
    li $s1, 1
    ble $t0, $s1, leitura  # neste caso o numero nao pode ser 1 ou menor que 1

    # define limite superior antes de usar
    li $s2, 10000
    bge $t0, $s2, leitura #neste caso o numero n pode ser 10000 ou maior
 
    # guarda original
    move $s0, $t0

    li $s4, 0
    move $t2, $s4  #t2 sera o invertido e ele vai começar como 0
    li $s3, 10

inverter: #loop para eu poder inverter o numero e testar o palindromo
    beq $t0, $s4, fim_inverter

    div $t0, $s3    #ex 123   
    mflo $t0        # 12 e o  resultado da divisao
    mfhi $t4        #  sobra 3  que eu colocarei no t2 e dps multiplicarei para ficar como dezena
     # 
    mul $t2, $t2, $s3 #0=0*10
    add $t2, $t2, $t4   # t2=t2+t4    t2= 0+ 3 neste exemplo
    #quando rodar dnv vai ser t0 que no caso e 12 divido por 10 vai  sobrar 1
    # e colocar 2 no outro numero e na  outra vez que rodar vai colocar 
    # o 1 que falta 
    j inverter

fim_inverter:
    beq $s0, $t2, eh_palindromo

    addi $s0, $s0, -1 # testa o anterior

procurar:
    move $t0, $s0       #copia para teste
    move $t2, $s4        # $s4 ja definido acima

inverter2: # outro loop para eu poder inverter o numero novo jaq eu estou procurando o palindromo
    beq $t0, $s4, comparar2

    # $s3 ja definido acima
    div $t0, $s3
    mflo $t0
    mfhi $t4

    mul $t2, $t2, $s3
    add $t2, $t2, $t4
    j inverter2

comparar2:
    beq $s0, $t2, mostrar   # se isso aqui foi verdadeiro achou o palindromo anterior
    addi $s0, $s0, -1
    j procurar


eh_palindromo:
    li $v0, 4
    la $a0, msg2
    syscall
    j fim

mostrar:
    li $v0, 4
    la $a0, msg3
    syscall

    li $v0, 1
    move $a0, $s0
    syscall

fim:
    li $v0, 10
    syscall