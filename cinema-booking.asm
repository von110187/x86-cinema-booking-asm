.MODEL SMALL
.STACK 100
.DATA

 NUMPASS DB 0
 GETPASS LABEL BYTE
 MAXN DB 9
 ACTN DB ?
 INPUTPASS DB 21 DUP("$")
 GETCHECKPASS LABEL BYTE
 MAX DB 9
 ACT DB ?
 INPUTCHECKPASS DB 21 DUP("$")
 INAME DB 10 DUP (?)
 PROMPTU DB 13,10,"Enter Username < 6 character only >: $"
 PROMPTC DB "Confirm Password: $"
 PROMPTP DB "Enter Your Password <8 Character only>: $"
 PROMPTS DB "Successfully Registered! $"
 PROMPTM DB "PASSWORD LENGTH MAXIMUM IS 8 $"
 PROMPTE DB "PLEASE INCLUDE ATLEAST A SPECIAL CHARACTER OR DIGIT! $"
 PROMPTRCP DB "CONFIRM PASSWORD IS NOT MATCH WITH THE PASSWORD! $"
 NL DB 0DH,0AH,"$"
 COUNT DB 0

MAINLOGO 	 DB 13,10,"/%%%%%,        %%%%%%    ,%%%%%%%%%%%%%%,        (%%%%%%%%%%%%*     "
      		 DB 13,10,"/%%%%%%%     %%%%%%%    ,%%%%,.,,,%%%%%%     %%%%%%#, .,#%%%%%%   " 
   			 DB 13,10,"/%%%%%%%%,  %%%%%%%%%    ,%%%%       (%%%%   ,%%%%#          %%%%%  " 
   			 DB 13,10,"/%%%% %%%%%%%%%./%%%%    ,%%%%  %%%%%%%%,    %%%%%            %%%%# " 
 			 DB 13,10,"/%%%%  ,%%%%%(  /%%%%    ,%%%%  %%%%%%%%%%   %%%%%            %%%%# "
 			 DB 13,10,"/%%%%           /%%%%    ,%%%%        *%%%%  ,%%%%#          %%%%%  "
 			 DB 13,10,"/%%%%           /%%%%    ,%%%%,,,,,,*%%%%%%   .%%%%%%#,..,#%%%%%#   "
 			 DB 13,10,"/%%%%           /%%%%    ,%%%%%%%%%%%%%%%,       (%%%%%%%%%%%%*    $"
	
 ;----MAIN MENU
 MAIN1 DB 13,10, "================"
       DB 13,10,"|     MENU      |"
	   DB 13,10,"|===============|"
	   DB 13,10,"|1.Register     |"
       DB 13,10,"|===============|$"
 MAIN2 DB 13,10,"|2.Login        |"
       DB 13,10,"|===============|$"
 MAIN3 DB 13,10,"|3.EXIT         |"
       DB 13,10,"|===============|$"
	
	;------REGISTER
 REGTT DB 13,10,13,10,"*******REGISTER********$"
 STR1 DB 13,10,13,10,"Enter Username: $"
 STR2 DB 13,10,"Enter Password : $"
 IUNAME DB 6 DUP(0)
 IPSW DB 4 DUP(0)
 
 ;LOGIN
 LOGIN DB 13,10,13,10,"********LOGIN*********$"
 VMSG1 DB 13,1O,"YOU HAVE KEYIN COREECT USERNAME$"
 VMSG2 DB "YOU HAVE SUCCESSFULL LOGIN!$"
 IMSG1 DB "INVALID USERNAME OR PLEASE CHECK WHETHER HAVE REGISTER BEFORE OR NOT.$"
 IMSG2 DB "LOGIN FAILED$"
 UNAME DB 6 DUP(0)
 UPSW DB 4 DUP(0)
	
;----OPTION
CHOICE DB 13,10,13,10,"PLEASE ENTER YOUR CHOICE(1-3): $"

;THANKS MESSAGE
 THANKSMSG DB 13,10,"THANKS FOR USING OUR SYSTEM. HAVE A NICE DAY$"
			
			
 lG_WELCOME_MSG1 DB 13,10,13,10,"========================= $"
 LG_WELCOME_MSG2 DB 13,10,"| WELCOME TO MBO CINEMA |$"
 LG_WELCOME_MSG3 DB 13,10,"========================= $"
 
 SUCCESSFULL_LG_MENU DB 13,10,13,10,"============================"
                  DB 13,10,"|         WELCOME          | "
                  DB 13,10,"|==========================| "
                  DB 13,10,"|  1. INFORMATION MOVIES   | "
			      DB 13,10,"|  2. FOOD ORDER           | "
			      DB 13,10,"|  3. WALLET               | "
				  DB 13,10,"|  4. MAKE PAYMENT         | "
				  DB 13,10,"|  5. CANCELLATION         | "
			      DB 13,10,"|  6. EXIT                 | "
				  DB 13,10,"|==========================| $"
 SUCCESSFULL_LG_MENU_CHOICE DB 13,10,"PLEASE SELECT YOUR CHOICE (1-6) : $"
 
 SUCCESSFULL_LG_INVALID_MSG DB 13,10,"YOU ONLY CAN CHOOSE NUMBER(1-5) ONLY $"
 
 LG_COUNT DB 0
 
 INFORMATION_MOVIES_MSG DB 13,10,"==============================================================="
                        DB 13,10,"|*** *** *** *** *** **INFORMATION MOVIES *** *** *** *** ***  |"
                        DB 13,10,"================================================================"
                        DB 13,10,"| NO.|  MOVIES      | DESCRIPTION |  SHOW   |  DATE    | PRICE |"
						DB 13,10,"|    |   NAME       |             |  TIMES  |          |       |"
						DB 13,10,"|--------------------------------------------------------------|"
                        DB 13,10,"| 1. | AVENGERS III | IT IS UNDER | 6.30PM- | 2/8/2021 |RM20.00|"
			            DB 13,10,"|    |              |     P18     | 8.30PM  |          |       |"
						DB 13,10,"|--------------------------------------------------------------|"
			            DB 13,10,"| 2. | ULTRAMAN     | IT IS UNDER | 4.30PM- | 2/8/2021 |RM17.00|"
			            DB 13,10,"|    |              |     P13     | 5.30PM  |          |       |"
					    DB 13,10,"|--------------------------------------------------------------|"
			            DB 13,10,"| 3. | TRAIN TO     | IT IS UNDER | 8.45PM- | 5/8/2021 |RM17.00|"
			            DB 13,10,"|    |  BUSAN       |     P18     | 11.00PM |          |       |"
					    DB 13,10,"|--------------------------------------------------------------|"
					    DB 13,10,"| 4. | VANGUARD     | IT IS UNDER | 1.00PM- |12/8/2021 |RM19.00|"
			            DB 13,10,"|    |              |     P13     | 3.30PM  |          |       |"
					    DB 13,10,"|--------------------------------------------------------------|"
						DB 13,10,"| 5. | ENTER THE    | IT IS UNDER | 4.30PM- |14/8/2021 |RM17.00|"
			            DB 13,10,"|    | FAT DRAGON   |     P13     | 5.30PM  |          |       |"
					    DB 13,10,"|--------------------------------------------------------------|$"
						
 INFORMATION_MOVIES_CHOICE DB 13,10,13,10,"PLEASE SELECT THE NUMBER OF MOVIE :  $"	

 INFORMATION_MOVIES_CONTINUE DB 13,10,13,10,"DO YOU WANT TO CONITINUE (Y/N): $" 
 
 ;INVALID INPUT MESSAGE
 NVMSG DB 13,10,"YOU CAN ONLY CHOOSE (1-5). PLEASE ENTER AGAIN. $"
 
;---INVALID MOVIE CHOOSE (1-6) 
 MOVIECHOOSEIN_MSG DB 13,10,"YOU CAN ONLY CHOOSE (1-6). PLEASE ENTER AGAIN. $"

 INFORMATION_SUMMARY DB 13,10,"YOU HAVE SUCCESSFULL ORDER MOVIE --> $ "
					 
 
 INFORMATION_MOVIES_TICKET_SELECT DB 13,10,13,10,"ENTER NUMBER OF TICKET YOU NEED : $"
 
 MOVIE_TICKET_TOTAL DB 0
 
 MOVIE_NUMBER DB 0
		
 MOVIE_PACKAGE DB "TICKET OF MOVIE NUMBER$"
 
 NOREGISTER DB "YOU HAVE NOT REGISTER ! $"
 
 MOVIE_SMR1 DB 13,10,13,10 DUP ("======="),"$"
 
 
 NEWLINE DB 10,13,"$" ;----FO=FOOD ORDER
 FO_DISMENU DB 13,10,10 DUP("====")
			DB 13,10,"|~~~~~~~~~~~~~~FOOD ORDER~~~~~~~~~~~~~~|"
			DB 13,10,10 DUP("====")
			DB 13,10,"| NO.|   FOOD    |   DRINK  |  PRICE   |"
			DB 13,10,"+--------------------------------------+"
			DB 13,10,"| 1. | Popcorn(L)|   Pepsi  | RM 32.00 |"
			DB 13,10,"+--------------------------------------+"
			DB 13,10,"| 2. | Popcorn(S)|   Pepsi  | RM 16.00 |"
			DB 13,10,"+--------------------------------------+"
			DB 13,10,"| 3. | Hotdog(L) |   Pepsi  | RM 10.00 |"
			DB 13,10,"+--------------------------------------+"
			DB 13,10,"| 4. | Hotdog(S) |   Pepsi  | RM 8.00  |"
			DB 13,10,"+--------------------------------------+$"
		
 
 FO_SMR1 DB 13,10,10 DUP ("======="),"$"
 FO_SMR2 DB " YOU HAVE ORDERED SUCCESSFULLY  --> $"
 
 FO_USERSL DB 13,10,"SELECT PACKAGE (1-4): $"
 FO_SLTPCK DB 13,10,"NUMBER OF PACKAGE:$"
 TOPROMPT DB 13,10,"ARE YOU WANT TO CONTINUE(Y/N): $"
 
 FO_PCK DB 0
 FO_NUMPCK DB 0
 FO_TYPE DB 0
 FO_TTL DB 0
 FO_PACKAGE DB "SETS OF PACKAGE NO.$"
  FO_ERROR DB 13,10,"YOU ARE ADD THE VALUE MINIMUM RM 100$"
 FO_ERROR2 DB 13,10,"!! PLEASE INPUT A VALID OPTION (Y/N)$"
 ;--------------------------wallet
  WL_DISMENU DB 13,10,10 DUP("====")
			DB 13,10,"|~~~~~~~~~~~~~~~~WALLET~~~~~~~~~~~~~~~~|"
			DB 13,10,10 DUP("===="),"$"
			
 WL_TTLAST DB 13,10,"TOTAL ASSETS :RM $"
 WL_USERADD DB 13,10,"PLEASE ENTER THE AMOUNT YOU WANT TO ADD ON  >> RM $"
 

 WL_CRTVALUE DW ?
 
 WL_SMR1 DB 13,10,10 DUP ("======="),"$"
 WL_SMR2 DB " YOU HAVE TOTAL ADDED THE WALLET VALUE SUCCESSFULLY   --> RM $"
 WL_SMR3 DB 13,10,"YOU ARE ADD THE VALUE MINIMUM <RM 100>$"
 WL_NEWVALUE DW ?
 WL_VALUE DW ?

 WL_ERROR DB 13,10,"!!! PLEASE INPUT A VALID NUMBER !!!$"
 HUNDRED db 100
 TEN db 10
 

TITLE1 DB 13,10,"============================"
       DB 13,10,"|~~~~~~~MAKE PAYMENT~~~~~~~|"
	   DB 13,10,"============================$"

P_MSG_TICKET_PURCHASE DB 13,10,"No of Ticket Purchase > $"
P_MSG_TOTAL_TICKET_FEE DB 13,10,"Total Fee of Ticket   > $"
P_MSG_FOOD_FEE DB 13,10,"Fee of Food           > $"
P_MSG_PAY_FEE DB 13,10,"Fee Needed to Pay     > $"
P_MSG_SERVICE_CHARGE DB 13,10,"Service Charge        > $"
P_MSG_SERVICE_CHARGE_PERCENT DB "0.059$"
P_MSG_SERVICE_CHARGE_PRICE DB "     > $"
P_MSG_TOTAL_AMOUNT DB 13,10,"Total Amount          > $"
P_CONFIRM1 DB 13,10,13,10,"Are You Confirm to Pay(Y/N) : $"
P_RM DB "RM $"
P_SST DB "SST $"
P_MSG_SUCCESS1 DB 13,10,"==============================================================="
               DB 13,10,"|You have successfully purchased it !!! Total amount RM$"
			   
P_MSG_SUCCESS2 DB "    |"
               DB 13,10,"===============================================================$"
P_MSG_ERROR DB 13,10,"Wrong code. Please try again$"
P_FEE_PER_TICKET DB 0
P_TOTAL_TICKET_FEE DW 0
P_FEE_PER_FOOD DB 0
P_TOTAL_FOOD_FEE DW 0
P_TOTAL_FEE DW 0
P_SERVICE_CHARGE DW 0
P_SERVICE_CHARGE_PRICE DW 0
P_TOTAL_AMOUNT DW 0

MOVIE_TICKET_TOTAL2 DB 0
P_TOTAL_TICKET_FEE2 DW 0
P_TOTAL_FOOD_FEE2 DW 0
P_TOTAL_FEE2 DW 0
P_SERVICE_CHARGE2 DW 0
P_SERVICE_CHARGE_PRICE2 DW 0
P_TOTAL_AMOUNT2 DW 0


TITLE2 DB 13,10,"=================================="
       DB 13,10,"|~~~~~~~CANCELATION TICKET~~~~~~~|"
	   DB 13,10,"==================================$"

CONFIRM2 DB 13,10,13,10,"Are You Confirm to Cancel Ticket(Y/N) : $"
MSG_SUCCESS2 DB 13,10,"=================================================="
             DB 13,10,"|You have successfully cancelled the ticket !!!  |"
			 DB 13,10,"==================================================$"

        
 

.CODE                  
MAIN PROC FAR
 MOV AX,@DATA
 MOV DS,AX

;-----OUTPUT LOGO
LOGO:
 MOV AH,09H
 LEA DX,MAINLOGO
 INT 21H

 
;-------OUTPUT WELCOME MSG
 MOV AH,09H
 LEA DX,LG_WELCOME_MSG1
 INT 21H
 
 LEA DX,LG_WELCOME_MSG2
 INT 21H
 
 LEA DX,LG_WELCOME_MSG3
 INT 21H
 

;--------------------MAIN MENU--------------------	
MAINMENU:
 MOV AH,02H
 MOV DL,10
 INT 21H

 MOV DL,13
 INT 21H

 MOV AH,09H
 LEA DX,MAIN1
 INT 21H
	
 MOV AH,09H
 LEA DX,MAIN2
 INT 21H
 
 MOV AH,09H
 LEA DX,MAIN3
 INT 21H
	
 MOV AH,09H
 LEA DX,CHOICE
 INT 21H

;----GET USER INPUT
 MOV AH,01H	
 INT 21H
 


;-----COMPARE USER INPUT	
 CMP AL,31H		
 JNAE INVALID
 CMP AL,33H
 JBE VALID
 JNB INVALID
	
;---CHECK VALIDATION
VALID:
 JMP VALIDCHK
	
INVALID:
 MOV AH,09H
 LEA DX,NVMSG
 INT 21H
 JMP MAINMENU
	
VALIDCHK:
 CMP AL,31H
 JE REGISTER
 CMP AL,32H
 JE LOGIN_OPTION
 INT 21H
 CMP AL,33H
 JE BYEMESSAGE

BYEMESSAGE:
 JMP EXIT

LOGIN_OPTION:
JMP MENU1	

REGISTER:
 
;PROMPT FOR USERNAME
		MOV AH,09H
		LEA DX,PROMPTU
		INT 21H
	
		MOV CX,6
		MOV SI,0
GETID:
		;GET USERNAME
		MOV AH,01H
		INT 21H
		MOV INAME[SI],AL
		INC SI
		LOOP GETID
        
		;NL
		MOV AH,09H
		LEA DX,NL
		INT 21H
	
REINPUT:
MOV AH,09H
LEA DX,PROMPTP
INT 21H

MOV AH,09H
LEA DX,NL
INT 21H


;CAPTURE THE INPUT STRING
MOV AH,0AH
LEA DX,GETPASS
INT 21H

MOV AH,09H
LEA DX,NL
INT 21H

MOV SI,0
MOV CH,0H
MOV CL,ACTN

LOOPPASS:
    CMP INPUTPASS[SI],'!'
	JB SKIP
	CMP INPUTPASS[SI],'@'
	JA SKIP
	INC COUNT
	
	SKIP:
	   INC SI
	INC NUMPASS
LOOP LOOPPASS

    CMP COUNT,1
	JB NOSPECIALCHAR
	CMP NUMPASS,8
	JB MOREPASS
	JMP MAINMENU
MOREPASS:
 MOV AH,09H
    LEA DX,NL
    INT 21H
	
    MOV AH,09H
    LEA DX,PROMPTM
    INT 21H
	
	 MOV AH,09H
    LEA DX,NL
    INT 21H
	
   
	MOV NUMPASS,0
	JMP REINPUT
	
NOSPECIALCHAR:
    MOV AH,09H
    LEA DX,NL
    INT 21H
	
    MOV AH,09H
    LEA DX,PROMPTE
    INT 21H
	
	MOV AH,09H
    LEA DX,NL
    INT 21H
	
	 MOV COUNT,0
	MOV NUMPASS,0
	JMP REINPUT
 JMP MAINMENU

MENU1:
 CALL LOGINMESSAGE
;--------------------LOGIN--------------------	
LOGINMESSAGE:
 MOV AH,09
 LEA DX,LOGIN
 INT 21H
	
PROMPT:
 MOV AH,09H
 LEA DX,STR1
 INT 21H

 MOV CX,6
 MOV SI,0
 
GETUNAME:
 MOV AH,01H
 INT 21H
 MOV UNAME[SI],AL
 INC SI
 LOOP GETUNAME
	
 MOV SI,0
	
CHKU:
 CMP SI,6
 JE PRINTU
 JNE CHKNEXTU

CHKNEXTU:
 MOV BL,INAME[SI]
 CMP BL,UNAME[SI]
 JE NEXTU
 JNE ERRORU

NEXTU:
 INC SI
 JMP CHKU

PRINTU:
 MOV AH,02H
 MOV DL,10
 INT 21H
 
 MOV DL,13
 INT 21H

 MOV AH,09H
 MOV BL,02H
 MOV CX,32
 INT 10H

 MOV AH,09H
 LEA DX,VMSG1
 INT 21H
 JMP PSW 

ERRORU:
 MOV AH,2
 MOV DL,10
 INT 21H

 MOV DL,13
 INT 21H

 MOV AH,09H
 MOV BL,04H
 MOV CX,69
 INT 10H

 MOV AH,09H
 LEA DX,IMSG1
 INT 21H
 JMP MAINMENU   

PSW:
 MOV AH,09h
 LEA DX,STR2
 INT 21H
 
 MOV SI,0
 MOV CX,8

GETPSW:
 MOV AH,07H
 INT 21H
 MOV UPSW[SI],AL
 INC SI
 LOOP GETPSW	

 MOV SI,0

CHK:
 CMP SI,8
 JE PRINT
 JNE CHKNEXT
	
CHKNEXT:
 MOV BL,INPUTPASS[SI]
 CMP BL,UPSW[SI]
 JE NEXT_1
 JNE ERROR
	
NEXT_1:
 INC SI
 JMP CHK
	
PRINT:
 MOV AH,2
 MOV DL,10
 INT 21H

 MOV DL,13
 INT 21H

 MOV AH,09H
 MOV BL,02H
 MOV CX,27
 INT 10H
 
 MOV AH,09H
 LEA DX,VMSG2
 INT 21H
 JMP MENU 
	
ERROR:
 MOV AH,02H
 MOV DL,10
 INT 21H

 MOV DL,13
 INT 21H

 MOV AH,09H
 MOV BL,04H
 MOV CX,14
 INT 10H

 MOV AH,09H
 LEA DX,IMSG2
 INT 21H
 JMP PSW
 
SUCCESSFULL PROC
 
MENU:
 MOV AH,09H
 LEA DX,SUCCESSFULL_LG_MENU
 INT 21H

 MOV AH,09H
 LEA DX,SUCCESSFULL_LG_MENU_CHOICE
 INT 21H
 
;--USER INPUT
 MOV AH,01H
 INT 21H

 CMP AL,31H
 JE OPTION_MOVIE
 CMP AL,32H
 JE OPTION_FOOD
 CMP AL,33H
 JE OPTION_WALLET
 CMP AL,34H
 JE OPTION_MAKE_PAYMENT
 CMP AL,35H
 JE OPTION_CANCELLATION
 CMP AL,36H
 JMP EXIT
 
 SUCCESSFULL ENDP
 
OPTION_MOVIE:
CALL MOVIE

OPTION_FOOD:
CALL FOOD
  
OPTION_WALLET:
CALL USER_WALLET 

OPTION_MAKE_PAYMENT:
CALL PAYMENT

OPTION_CANCELLATION:
CALL CANCELLATION

OPTION_SUCCESFULL:
CALL SUCCESSFULL
 
MOVIE:
 MOV AH,09H
 LEA DX,INFORMATION_MOVIES_MSG
 INT 21H
 
SELECT:
 MOV AH,09H 
 LEA DX,INFORMATION_MOVIES_CHOICE
 INT 21H

;---USER INPUT  
 MOV AH,01H		
 INT 21H
 SUB AL,30H
 CMP AL,5  ;---------CHECK USER INPUT
 JA SELECT
 
 ADD AL,30H
 MOV MOVIE_NUMBER,AL

TICKET:
;---OUTPUT STRING (TICKET SELECT)
 MOV AH,09H
 LEA DX,INFORMATION_MOVIES_TICKET_SELECT
 INT 21H
 
;----USER INPUT TICKET
 MOV AH,01H
 INT 21H
 SUB AL,30H
 CMP AL,50
 JA TICKET
 
 ADD AL,30H
 MOV MOVIE_TICKET_TOTAL,AL
 
 MOV AH,09H
 LEA DX,MOVIE_SMR1
 INT 21H
 
 MOV AH,09H
 LEA DX,INFORMATION_SUMMARY 
 INT 21H
 
 MOV AH,02H
 MOV DL,MOVIE_TICKET_TOTAL
 INT 21H
 MOV DL,20H
 INT 21H
 
 MOV AH,09H
 LEA DX,MOVIE_PACKAGE
 INT 21H
 
 MOV AH,02H
 MOV DL,20H
 INT 21H
 MOV DL,MOVIE_NUMBER
 INT 21H
 
 MOV AH,09H
 LEA DX,MOVIE_SMR1
 INT 21H
 
 ;---OUTPUT STRING(CONTINUE)
 MOV AH,09H
 LEA DX,INFORMATION_MOVIES_CONTINUE
 INT 21H

;---USER INPUT CONTINUE
 MOV AH,01H
 INT 21H
 
 CMP AL,'Y'
 JE MOVIE
 CMP AL,'N'
 JMP MENU
 
FOOD PROC
 
FO_FOOD:
 MOV AH,09H
 LEA DX,FO_DISMENU
 INT 21H
 ADD AL,30H
 
FO_SELECT:
 MOV FO_TTL,0
 MOV AH,09H
 LEA DX,NEWLINE
 INT 21H
 LEA DX,FO_USERSL  ;--------PROMPT USER TO SELEC THE PACKAGE
 INT 21H
 MOV AH,01H   ;----------USER KEY IN NUMBER OF PACKGAGE
 INT 21H
 SUB AL,30H
 CMP AL,4   ;---------CHECK USER INPUT
 JA FO_SELECT


 ADD AL,30H
 MOV FO_PCK,AL

 MOV AH,09H
 LEA DX,FO_SLTPCK  ;--------PROMPT USER TO KEY IN THE QUANITTY OF PACKAGE
 INT 21H
 MOV AH,01H   ;----------USER KEY IN QUANTITY OF PACKGAGE
 INT 21H
 ADD FO_TTL,AL
 
 MOV AH,09H
 LEA DX,NEWLINE ;PRINT NEWLINE
 INT 21H
 LEA DX,FO_SMR1 ;-------SUMMARY USER ORDERED
 INT 21H
 MOV AH,09H
 LEA DX,NEWLINE 
 INT 21H
 MOV AH,02H
 MOV DL,02
 INT 21H
 MOV AH,09H
 LEA DX,FO_SMR2
 INT 21H 

 MOV AH,02H
 MOV DL,FO_TTL  ;----------DISPLAY USER ORDER FOOD
 INT 21H
 MOV AH,02H
 MOV DL,20H 
 INT 21H
 MOV AH,09H
 LEA DX,FO_PACKAGE
 INT 21H
 MOV AH,02H
 MOV DL,FO_PCK
 INT 21H
 
 MOV AH,09H
 LEA DX,FO_SMR1
 INT 21H 
 
FO_VALIDATE:
 LEA DX,NEWLINE 
 INT 21H
 LEA DX,TOPROMPT  ;----------PROMPT USER WANT OT CONTINUE OR NOT
 INT 21H
 
 MOV AH,01H
 INT 21H

 
 CMP AL,'Y'    ;----------IF USER KEYIN Y ,THEN GO BACK MENU,ELSE CONTINUE TO ORDER
 JNE ERROR3
 CMP AL,'y'    ;----------IF USER KEYIN Y ,THEN GO BACK MENU,ELSE CONTINUE TO ORDER
 JNE ERROR3
 CMP AL,'Y'    ;----------IF USER KEYIN Y ,THEN GO BACK MENU,ELSE CONTINUE TO ORDER
 JMP FO_FOOD
 CMP AL,'y'    ;----------IF USER KEYIN Y ,THEN GO BACK MENU,ELSE CONTINUE TO ORDER
 JMP FO_FOOD

 
ERROR3:
 CMP AL,'N'
 JE VALIDATE_MENU
 CMP AL,'n'
 JE VALIDATE_MENU
 CMP AL,'Y'    ;----------IF USER KEYIN Y ,THEN GO BACK MENU,ELSE CONTINUE TO ORDER
 JNE ERROR3
 CMP AL,'y'    ;----------IF USER KEYIN Y ,THEN GO BACK MENU,ELSE CONTINUE TO ORDER
 JMP FO_FOOD
 MOV AH,09H
 LEA DX,FO_ERROR2
 INT 21H

 JMP FO_VALIDATE
 
VALIDATE_MENU:
 JMP SUCCESSFULL
 
FOOD ENDP

USER_WALLET PROC

 
 ;--------------------------WALLET
  WL_WALLET:
 MOV AH,09H
 LEA DX,WL_DISMENU  ;----TITLE
 INT 21H
 
 MOV AH,09H
 LEA DX,NEWLINE 
 INT 21H
 LEA DX,NEWLINE
 INT 21H
 LEA DX,WL_TTLAST
 INT 21H


 
CRT_VALUE:
 MOV AX,WL_CRTVALUE ;---------DISPALY CURRENT ASSEST VALUE
 CALL CALCULATE
 

GOT_ADDVALUE:
 MOV AH,09H
 LEA DX,WL_SMR3
 INT 21H
 
 LEA DX,WL_USERADD  ;--------USER INPUT THE VALUE THEY WANT TO ADD
 INT 21H

 MOV AH,01H
 INT 21H  
 CMP AL,30H
 JB CHECK
 CMP AL,39H
 JA CHECK
 SUB AL,30H
 MUL HUNDRED                   
 ADD WL_NEWVALUE,AX
 
 MOV AH,01H
 INT 21H
 CMP AL,30H
 JB CHECK
 CMP AL,39H
 JA CHECK
 SUB AL,30H
 MUL TEN                   
 ADD WL_NEWVALUE,AX

 MOV AH,01H
 INT 21H  
 CMP AL,30H
 JB CHECK
 CMP AL,39H
 JA CHECK
 SUB AL,30H 
 MOV AH,0
 ADD WL_NEWVALUE,AX

SUCCESSFULLY:
 CALL DISPLAY      ;---------CALL THE DISPLAY FUNCTION
 CALL WL_TOPROMPT   ;----------TO PROMPT THE USER WHETHER WANT TO CONTINUE OR NOT
 
CHECK:
 MOV AL,0
 MOV AH,09H
 LEA DX,WL_ERROR ;-----------VALIDATION USER'S INPUT
 INT 21H
 JMP GOT_ADDVALUE
 
DISPLAY PROC
 MOV AH,09H
 LEA DX,NEWLINE ;PRINT NEWLINE
 INT 21H
 LEA DX,WL_SMR1 ;-------SUMMARY USER ADDED VALUE
 INT 21H
 LEA DX,NEWLINE 
 INT 21H
 MOV AH,02H
 MOV DL,036
 INT 21H
 MOV AH,09H
 LEA DX,WL_SMR2
 INT 21H
 
 MOV AX,WL_NEWVALUE
 CALL CALCULATE
 
 MOV AH,09H
 LEA DX,WL_SMR1
 INT 21H
 LEA DX,WL_TTLAST
 INT 21H
 
 MOV AX,WL_NEWVALUE
 MOV WL_CRTVALUE,AX
 CALL CALCULATE

 LEA DX,NEWLINE 
 INT 21H
 RET
 DISPLAY ENDP
 
WL_TOPROMPT PROC
 MOV AH,09H
 LEA DX,TOPROMPT  ;----------PROMPT USER WANT OT CONTINUE OR NOT
 INT 21H
 MOV AH,01H
 INT 21H

 CMP AL,'N'
 JE VALIDATE_MENU1
 CMP AL,'Y'
 JMP GOT_ADDVALUE
 RET
 
VALIDATE_MENU1:
 JMP SUCCESSFULL
 
WL_TOPROMPT ENDP

 

CALCULATE PROC 
 
 MOV CX,0   
 MOV BX,10 
MORE:
 MOV DX,0   
 DIV BX
 PUSH DX     
 INC CX      
 TEST AX,AX
 JNZ  MORE    
NEXT:
 POP DX
 ADD DL,48   
 MOV AH,02H  
 INT 21H
 LOOP NEXT
 RET
CALCULATE ENDP 
 
USER_WALLET ENDP



PAYMENT PROC

MOV AH,09H
LEA DX,TITLE1
INT 21H

MOV AH,09H
LEA DX,P_MSG_TICKET_PURCHASE
INT 21H

MOV AH,02H
MOV DL,MOVIE_TICKET_TOTAL
INT 21H

MOV AH,09H
LEA DX,P_MSG_TOTAL_TICKET_FEE
INT 21H

MOV AH,09H
LEA DX,P_RM
INT 21H

MOV AL, MOVIE_NUMBER
SUB AL,30H
CMP AL, 1
JE T_RM20

CMP AL, 2
JE T_RM17

CMP AL, 3
JE T_RM17

CMP AL, 4
JE T_RM19

CMP AL, 5
JE T_RM17
JNE T_RM0

T_RM20:
 MOV P_FEE_PER_TICKET, 20
 JMP P1
 
T_RM17:
 MOV P_FEE_PER_TICKET, 17
 JMP P1
 
T_RM19:
 MOV P_FEE_PER_TICKET, 19
 JMP P1
 
T_RM0:
 MOV P_FEE_PER_TICKET, 0
 JMP P1
 
P1:
 ADD AL,30H
 MOV MOVIE_NUMBER, AL
 MOV AL, P_FEE_PER_TICKET
 MOV BL, MOVIE_TICKET_TOTAL
 SUB BL, 30H
 MUL BL
 MOV P_TOTAL_TICKET_FEE, AX
 
 xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more1:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more1    ;Continu until AX is empty
next1:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next1    ;Continu for all digits (*)

MOV AH,09H
LEA DX,P_MSG_FOOD_FEE
INT 21H

MOV AH,09H
LEA DX,P_RM
INT 21H

MOV AL, FO_PCK
SUB AL,30H
CMP AL, 1
JE F_RM32

CMP AL, 2
JE F_RM16

CMP AL, 3
JE F_RM10

CMP AL, 4
JE F_RM8
JNE F_RM0

F_RM32:
 MOV P_FEE_PER_FOOD, 32
 JMP P2

F_RM16:
 MOV P_FEE_PER_FOOD, 16
 JMP P2
 
F_RM10:
 MOV P_FEE_PER_FOOD, 10
 JMP P2
 
F_RM8:
 MOV P_FEE_PER_FOOD, 8
 JMP P2
 
F_RM0:
 MOV P_FEE_PER_FOOD, 0
 JMP P2

P2:
 ADD AL,30H
 MOV FO_PCK, AL
 MOV AL, P_FEE_PER_FOOD
 MOV BL, FO_TTL
 SUB BL, 30H
 MUL BL
 MOV P_TOTAL_FOOD_FEE, AX
 
 xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more2:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more2    ;Continu until AX is empty
next2:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next2    ;Continu for all digits (*)
 
 
MOV AH,09H
LEA DX,P_MSG_PAY_FEE
INT 21H

MOV AH,09H
LEA DX,P_RM
INT 21H

 MOV AX, P_TOTAL_TICKET_FEE
 ADD AX, P_TOTAL_FOOD_FEE
 MOV P_TOTAL_FEE, AX

  xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more3:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more3    ;Continu until AX is empty
next3:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next3    ;Continu for all digits (*)

MOV AH,09H
LEA DX,P_MSG_SERVICE_CHARGE
INT 21H

MOV AH,09H
LEA DX,P_SST
INT 21H

MOV AH,02H
MOV DL,28H
INT 21H

MOV AH,09H
LEA DX,P_MSG_SERVICE_CHARGE_PERCENT
INT 21H

MOV AH,02H
MOV DL,29H
INT 21H

MOV AH,02H
MOV DL,25H
INT 21H

MOV AH,09H
LEA DX,P_MSG_SERVICE_CHARGE_PRICE
INT 21H

MOV AH,09H
LEA DX,P_RM
INT 21H

 MOV AX, P_TOTAL_FEE
 MOV BX, 59
 MUL BX
 MOV BX, 1000
 DIV BX
 MOV P_SERVICE_CHARGE, AX
 
 xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more4:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more4    ;Continu until AX is empty
next4:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next4    ;Continu for all digits (*)

MOV AH,09H
LEA DX,P_MSG_TOTAL_AMOUNT
INT 21H

MOV AH,09H
LEA DX,P_RM
INT 21H

MOV AX, P_TOTAL_FEE
ADD AX, P_SERVICE_CHARGE
MOV P_TOTAL_AMOUNT, AX

 xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more5:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more5    ;Continu until AX is empty
next5:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next5    ;Continu for all digits (*)



 MOV AH,09H
 LEA DX,NEWLINE 
 INT 21H
 LEA DX,NEWLINE
 INT 21H
 LEA DX,WL_TTLAST
 INT 21H
 
 MOV AX,WL_NEWVALUE
 CALL CALCULATE


L1:
 MOV AH,09H
 LEA DX,P_CONFIRM1
 INT 21H

 MOV AH,01H
 INT 21H

CHECK_UPPER_Y:
 CMP AL,"Y"
 JNE CHECK_LOWER_Y
 JMP SUCCESS1
 
CHECK_LOWER_Y:
 CMP AL,"y"
 JNE CHECK_UPPER_N
 JMP SUCCESS1
  
CHECK_UPPER_N:
 CMP AL,"N"
 JNE CHECK_LOWER_N
 JMP SUCCESSFULL
 
CHECK_LOWER_N:
 CMP AL,"n"
 JNE ERROR1
 JMP SUCCESSFULL

SUCCESS1:
 MOV AH,09H
 LEA DX,P_MSG_SUCCESS1
 INT 21H
 
 MOV AX, P_TOTAL_AMOUNT
 xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more11:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more11    ;Continu until AX is empty
next11:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next11    ;Continu for all digits (*)
 
 MOV AL, MOVIE_TICKET_TOTAL
 MOV MOVIE_TICKET_TOTAL2, AL
 MOV AX, P_TOTAL_TICKET_FEE
 MOV P_TOTAL_TICKET_FEE2, AX
 MOV AX, P_TOTAL_FOOD_FEE
 MOV P_TOTAL_FOOD_FEE2, AX
 MOV AX, P_TOTAL_FEE
 MOV P_TOTAL_FEE2, AX
 MOV AX, P_SERVICE_CHARGE
 MOV P_SERVICE_CHARGE2, AX
 MOV AX, P_TOTAL_AMOUNT
 MOV P_TOTAL_AMOUNT2, AX
 
 MOV AH,09H
 LEA DX,P_MSG_SUCCESS2
 INT 21H
 
 
 MOV AH,09H
 LEA DX,NEWLINE 
 INT 21H
 LEA DX,NEWLINE
 INT 21H
 LEA DX,WL_TTLAST
 INT 21H
 
 
 MOV AX,WL_NEWVALUE
 SUB AX,P_TOTAL_AMOUNT
 CALL CALCULATE
 
 
 
 JMP SUCCESSFULL

ERROR1:
 MOV AH,09H
 LEA DX,P_MSG_ERROR
 INT 21H
 JMP L1

PAYMENT ENDP


CANCELLATION PROC

MOV AH,09H
LEA DX,TITLE2
INT 21H

MOV AH,09H
LEA DX,P_MSG_TICKET_PURCHASE
INT 21H

MOV AH,02H
MOV DL,MOVIE_TICKET_TOTAL2
INT 21H

MOV AH,09H
LEA DX,P_MSG_TOTAL_TICKET_FEE
INT 21H

MOV AH,09H
LEA DX,P_RM
INT 21H

MOV AX, P_TOTAL_TICKET_FEE2
 xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more6:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more6    ;Continu until AX is empty
next6:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next6    ;Continu for all digits (*)

MOV AH,09H
LEA DX,P_MSG_FOOD_FEE
INT 21H

MOV AH,09H
LEA DX,P_RM
INT 21H

MOV AX, P_TOTAL_FOOD_FEE2
 xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more7:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more7    ;Continu until AX is empty
next7:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next7    ;Continu for all digits (*)

MOV AH,09H
LEA DX,P_MSG_PAY_FEE
INT 21H

MOV AH,09H
LEA DX,P_RM
INT 21H

MOV AX, P_TOTAL_FEE2
 xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more8:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more8    ;Continu until AX is empty
next8:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next8    ;Continu for all digits (*)

MOV AH,09H
LEA DX,P_MSG_SERVICE_CHARGE
INT 21H

MOV AH,09H
LEA DX,P_SST
INT 21H

MOV AH,02H
MOV DL,28H
INT 21H

MOV AH,09H
LEA DX,P_MSG_SERVICE_CHARGE_PERCENT
INT 21H

MOV AH,02H
MOV DL,29H
INT 21H

MOV AH,02H
MOV DL,25H
INT 21H

MOV AH,09H
LEA DX,P_MSG_SERVICE_CHARGE_PRICE
INT 21H

MOV AH,09H
LEA DX,P_RM
INT 21H

MOV AX, P_SERVICE_CHARGE2
 xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more9:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more9    ;Continu until AX is empty
next9:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next9    ;Continu for all digits (*)

MOV AH,09H
LEA DX,P_MSG_TOTAL_AMOUNT
INT 21H

MOV AH,09H
LEA DX,P_RM
INT 21H

MOV AX, P_TOTAL_AMOUNT2
 xor  cx,cx   ;Counts the digits
 mov  bx,10   ;Fixed divider
more10:
 xor  dx,dx   ;Word division needs to zero DX!
 div  bx
 push dx      ;Remainder [0,9]
 inc  cx      ;One digit more
 test ax,ax
 jnz  more10    ;Continu until AX is empty
next10:
 pop  dx
 add  dl,48   ;Turn into a character, from [0,9] to ["0","9"]
 mov  ah,02h  ;DOS DisplayCharacter function
 int  21h
 loop next10    ;Continu for all digits (*)

L2:
 MOV AH,09H
 LEA DX,CONFIRM2
 INT 21H

 MOV AH,01H
 INT 21H

CHECK_UPPER_Y2:
 CMP AL,"Y"
 JNE CHECK_LOWER_Y2
 JMP SUCCESS2
 
CHECK_LOWER_Y2:
 CMP AL,"y"
 JNE CHECK_UPPER_N2
 JMP SUCCESS2
 
CHECK_UPPER_N2:
 CMP AL,"N"
 JNE CHECK_LOWER_N2
 JMP SUCCESSFULL
 
CHECK_LOWER_N2:
 CMP AL,"n"
 JNE ERROR2
 JMP SUCCESSFULL

SUCCESS2:
 
 MOV AH,09H
 LEA DX,NEWLINE 
 INT 21H
 LEA DX,NEWLINE
 INT 21H
 LEA DX,WL_TTLAST
 INT 21H
 
 MOV AX,WL_NEWVALUE
 CALL CALCULATE
 
 MOV MOVIE_TICKET_TOTAL2, 0
 MOV P_TOTAL_TICKET_FEE2, 0
 MOV P_TOTAL_FOOD_FEE2, 0
 MOV P_TOTAL_FEE2, 0
 MOV P_SERVICE_CHARGE_PRICE2, 0
 MOV P_TOTAL_AMOUNT2, 0
 
 MOV AH,09H
 LEA DX,MSG_SUCCESS2
 INT 21H
 
 JMP SUCCESSFULL

ERROR2:
 MOV AH,09H
 LEA DX,P_MSG_ERROR
 INT 21H
 JMP L2
 
 CANCELLATION ENDP

EXIT:
 MOV AH,09H
 LEA DX,THANKSMSG
 INT 21H
 MOV AH,4CH
 INT 21H
MAIN ENDP
END MAIN
