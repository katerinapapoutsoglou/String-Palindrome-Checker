.data
buffer: .space 512

give_str: .asciiz "Please, give a string of characters:"
str: .asciiz "String "
symmetric: .asciiz " is symmetric."
not_symmetric: .asciiz " is not symmetric"

.text
.globl main

main:
	li $v0, 4
	la $a0, give_str
	syscall

	li $v0, 8          
        la $a0, buffer     
        li $a1, 512
               
	syscall
	
	la $a0, buffer           #arxh string(meta tha exei to telos)
	la $s1, buffer           #arxh string
	la $t3, buffer
	addi $s0,$s0,-1    
	
	for :
	lb $t0, 0($a0)           # load byte from the address
    	beqz $t0, continue	  #check for null terminator
        addi $a0, $a0, 1        
        addi $s0, $s0, 1         # s0, lenght tou string
   
    		 j for     

	continue :
	
	addi $t9,$0,2 	   #diaresi me 2
	div $s0,$t9
	mflo $t8		 #fores epanalhpshs
	
	addi $a0, $a0, -2
	add $t7,$0,$0
	
	sb $0,buffer($s0)        #/n -> /0 
	
	beqz $s0,end
	
	jal is_symmetric_str
	
	
	
	is_symmetric:
	li $v0, 4
	la $a0, str
	syscall
	
	li $v0, 4
	move $a0, $t3
	syscall
	
	li $v0, 4
	la $a0, symmetric
	syscall
	
	lw $s1,8($sp)    #dimorfosi stack
	lw $a0,4($sp)
	lw $ra,0($sp)
	
	addi $sp,$sp,12
   	 
   	 jr $ra
   	 
   	is_not_symmetric:
   	
   	li $v0, 4
	la $a0, str
	syscall
	
	li $v0, 4
	move $a0, $t3
	syscall
	
	li $v0, 4
	la $a0, not_symmetric
	syscall 
	
	lw $s1,8($sp)		#stack
	lw $a0,4($sp)
	lw $ra,0($sp)
	
	addi $sp,$sp,12
   	 
   	 j end
   	 	 
   	 
   	 
	is_symmetric_str :
		
	addi $sp,$sp,-12		#desmefsi stack
	sw $ra,0($sp)
	sw $a0,4($sp)   	        #teleftaio gramma
	sw $s1, 8($sp)  		#prwto gramma
		
	ble $t8,$t7,is_symmetric 
	
	lbu $t4,0($a0) #teleftaio grmma 
	lbu $t5,0($s1)#prwto gramma
	
	bne $t4,$t5,is_not_symmetric
	
	addi $a0,$a0,-1
	addi $s1,$s1,1
	addi $t7,$t7,1
	
	jal is_symmetric_str

   	
    end :
        li $v0,10
	syscall


    

