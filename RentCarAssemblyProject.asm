.MODEL SMALL
.STACK 100h
.DATA


Welcome DB 0AH,0DH," Welcome to the Car Rental System! $"
Display DB 0AH,0DH,0AH,0DH," 1. View all available vehicles and their details "
DB , 0AH,0DH," 2. Reserve a vehicle of your choice ", 0AH,0DH," 3. Calculate and Display your total rental cost "
DB , 0AH,0DH," 4. Close the program ", 0AH,0DH,"    Enter your choice ", 0AH,0DH," $"                                                                                                                                                                                                                                                                                                                                                                                                             
BreakMsg DB 0AH,0DH," CHOICE IS INVALID$"

CAR_INFO DB " Available Cars And Prices: ",0AH,0DH
DB "|-----------------------------------------------------------|",0AH,0DH
DB "|  CAR NUMBER  |  CAR TYPE  |   CAR MODEL   | PRICE PER DAY |",0AH,0DH
DB "|-----------------------------------------------------------|",0AH,0DH
DB "|    Car 001   |   Sedan    | Toyota Camry  |   100 SAR     |",0AH,0DH
DB "|-----------------------------------------------------------|",0AH,0DH
DB "|    Car 002   |    SUV     | Ford Explorer |   150 SAR     |",0AH,0DH
DB "|-----------------------------------------------------------|",0AH,0DH
DB "|    Car 003   |   Truck    | Niassan Titan |   200 SAR     |",0AH,0DH
DB "|-----------------------------------------------------------|",0AH,0DH,'$'           

MsgNumOfDays DB 0AH,0DH," How many Days Would You Like To Rent It?: $" 
MsgDiscount DB 0AH,0DH," If Memeber Press 1 to get (15%): $"  
MsgBill DB 0AH,0DH," Your Total Bill : $"
MsgCarNum DB 0AH,0DH," Select Your Car By Entering The Car Number $"
MsgCarNotAv DB 0AH,0DH," CAR IS NOT AVAILABLE",0AH,0DH,"$"
MsgCarAv DB 0AH,0DH," THE SELECTION PROCESS SUCCEED",0AH,0DH,"$" 
Available DB 0 ; (0=NotAv , 1=Av) 
Price DW ?
DiscAmount DW 15                   
DIVISION DW 100


     
     
     
     
.CODE
MAIN PROC                                                                                    
   
    MOV AX,@DATA
    MOV DS,AX 
    
    ; Displays the Welcome message 
        
    MOV AH, 9
    LEA DX, Welcome
    INT 21H
    

 MENU:
   
    ; Displays the menu options 
    
    MOV AH, 9
    LEA DX, Display
    INT 21H

    ; gets user input
    MOV AH, 1
    INT 21H
         
         
    ; process user input
    CMP AL, "1"
    JE VIEW_CARS
    CMP AL, "2"
    JE RESERVE_CARS
    CMP AL, "3"
    JE CALC_COST
    CMP AL, "4"
    JE EXIT 
          
          
    ; incase the user chooses an invalid option    
    MOV AH, 9 
    Lea DX, BreakMsg
    INT 21H
     
    JMP MENU
     
    ;-------------------------------------------------  
    
    
  ; Display vehicles  
  VIEW_CARS:
    
    MOV AH, 9
    LEA DX, CAR_INFO
    INT 21H 
    
    
    JMP MENU
    
    ;-------------------------------------------------
         
    
 RESERVE_CARS: 
  
   
   MOV AH,9
   LEA DX,MsgCarNum
   INT 21H 
  
    
   ; reseve user input in decimal
         
   CALL INDEC 
    
      
   CMP AX,001
   JE FirstChoice
   CMP AX,002
   JE SecoundChoice
   CMP AX,003
   JE ThirdChoice
    
    ; incase invalid choice   
      JMP WRONG
               
               
   FirstChoice:
   MOV Price,100
   ; available
   MOV Available, 1
    
     JMP MsgAv

   SecoundChoice: 
   MOV Price,150
   ; available 
   MOV Available, 1
     
     JMP MsgAv
     
   ThirdChoice:
   MOV Price,200
   ; not available
   MOV Available, 1 
   
    JMP MsgAv
    
   ; incase user put a wrong choice
   WRONG:
   MOV Price, 0 
   ; not available
   MOV Available, 0
     
     JMP MsgAv
      
   ; availability status  
   MsgAv:
   CMP Available, 1
   JNE MsgCarNot 
   
   ; Display if car available
   MOV Ah,9
   Lea DX, MsgCarAv
   INT 21H

    JMP MENU
    
   MsgCarNot:
   
   ; Display if car not available
   MOV AH,9
   Lea DX, MsgCarNotAv
   INT 21H 
  
   JMP MENU
    
  ;------------------------------------------------- 
  
 ; calc     
 CALC_COST:   
  
   MOV AH,9
   LEA DX,MsgNumOfDays
   INT 21H
  
   
   CALL INDEC
  
   
   MUL Price
   MOV Price,AX 
   JMP Bill  
      
   
    
    
   Bill:
   
    
    MOV AH,9
    LEA DX,MsgBill
    INT 21H
    
    MOV AX,Price
    CALL OUTDEC
    
    MOV AH,9
    LEA DX,MsgDiscount
    INT 21H
    
     
    MOV AH,1
    INT 21H   
    
    CMP AL,"1"
    JE DisCount15
    JMP DisBill 
    
    
    DisCount15:
    MOV AX,Price
    MUL DiscAmount
    DIV DIVISION ;200*40/100
    
    SUB Price,AX
    
    
    DisBill: 
    MOV AH,9
    LEA DX,MsgBill
    INT 21H
    
    MOV AX,Price
    CALL OUTDEC
    
    
    JMP MENU
    
  ; exit user from program   
  EXIT:
    
      
    MOV AH, 4ch
    INT 21H     
          
            
            
            
        MAIN Endp 
         
        INCLUDE "INDEC.asm" 
        INCLUDE "OUTDEC.asm" 
        
        END MAIN

                                  