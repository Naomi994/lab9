

mov $0b10000000 , % al    #set bit command byte A 

						              #Group A Mode 0 

					                # Port A is an output, and port C is an output  

                           # Group B Mode 0 

 			         		         # Port B output, Port C output 
  mov $0x643, %dx	# Program port 0x643 of device      

 out %al, %dx  	          # display, I/O address 0x643 

 

	mov $0, %bx  

	mov $ 1, %bp 

 

show_theWord:  

	mov $500, %si     # holds the starting position of SHE 

loop: 	 

	mov $0b01111001, %al    # put this number into the al register  

	mov %bl, % cl                    # move bl into cl  

	call helper                         # light up the item for a small amount of time  

 

	mov $0b01110110, % al  

	mov %bl, %cl  

	inc %cl 

call helper  

 

mov $0b01101101, % al  

	mov %bl, %cl 

	add $2, %cl  

	call helper  

 

	dec %di 

	jnz loop 

 

	add %bp, %bx 

	cmp $5, %bx  

	je flip 

	cmp $0, %bx  

	je flip  

	jmp show_theWord 

flip:  

	neg %bp		# flip +1 to –1  

	jmp show_theWord  

display: 

	mov $0x641, %dx		# Port B address 

	out %al, %dx  

	mov $1, %al 

	shl %cl, %al 

	mov $0x640, %dx 		# Port A address  

	out %al, %dx  

 

	mov $200, %si		 

 

delay: 

	dec %si 

	jnz delay  

	 

	mov $0, %al 

	out %al, %dx 

ret 
