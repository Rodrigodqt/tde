#Exercicio 1: Ordenar a sequencia 4,3,9,5,2,1 em forma crescente utilizando registradores disponiveis no mars. A saida deve ser de 1,2,3,4,5,9

.data
	array: .word 4,3,9,5,2,1
	array_size: .word 6
	nova_linha: .asciiz "\n"
	ano_nascimento: .word 2001 
	
.text
.globl main
main:
	lw $t1, array_size             #Carrega no registrador T1 o tamanho do array
	addi $t1,$t1,-1                # Definindo o tamanho máximo de loop I do array ( no caso n-1)
	
primeiro_loop:
	li $t2, 0                      #Iteravel "J"
	la $t3,array                   #Carrega o array no endereço T3
	
segundo_loop:
	bge $t2,$t1 fim_loop           #Sai do loop interno quando alcancar o ultimo elemento

	lw $t4, 0($t3)                 #Carrega no registrador T4 o valor do array na posição J
	lw $t5, 4($t3)                 #Carrega no registrador T5 o valor do array na posição J+1
	
	bge $t4,$t5,trocar
	blt $t4,$t5,prox_elemento
	
	
trocar:
	sw $t5,0($t3)
	sw $t4, 4($t3)

prox_elemento:
	addi $t3,$t3,4
	addi $t2,$t2,1
	
	j segundo_loop
 
fim_loop:
	addi $t1,$t1,-1
	bgtz $t1, primeiro_loop
	
#printar o array
la $t6, array
lw $t7, array_size
li $t8, 0

print_loop:
	beq $t8,$t7,quebrar_linha
	
	li $v0, 1
	lw $a0,0($t6)
	syscall
	
	addi $t6,$t6,4
	addi $t8,$t8,1
	j	print_loop
	
quebrar_linha:
	li $v0, 4
	la $a0, nova_linha
	syscall
	
#Exercicio 2 
#O segundo programa serÃ¡ de realizar a soma do ano do nascimento dos acadÃªmicos do grupo, e entregar a soma como saÃ­da. Em caso de estar sozinho, realize a soma com 2025, e apresente na saÃ­da.
	
lw $t1, ano_nascimento
addi $t1,$t1,2025

printar_ex2:
	li $v0,1
	la $a0, ($t1)
	syscall

fim:
	li $v0,10
	syscall
	
