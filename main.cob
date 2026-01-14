       
       IDENTIFICATION DIVISION.
       PROGRAM-ID. MAIN-PROG.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.
       

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-USER-OPTION PIC 9(1) VALUE 0.
       01 WS-USER-RESPONSE PIC X(1) VALUE "Y".

       PROCEDURE DIVISION.
           PERFORM 1000-INIT
           PERFORM 2000-END
           .

       1000-INIT.
           PERFORM UNTIL WS-USER-RESPONSE = "N"
               DISPLAY "Bienvenido/a al sistema principal"
               PERFORM 1100-SHOW-MENU
               DISPLAY "Por favor, elija una opción: "
               ACCEPT WS-USER-OPTION
               CALL 'EVALUATE-OPTIONS' USING WS-USER-OPTION 
               DISPLAY "¿Le gustaría realizar otra operación? (Y/N)"
               ACCEPT WS-USER-RESPONSE
               MOVE FUNCTION UPPER-CASE(WS-USER-RESPONSE) TO
                    WS-USER-RESPONSE
           END-PERFORM 
           .
       
       1100-SHOW-MENU.
           DISPLAY "======== OPCIONES DISPONIBLES ========"
           DISPLAY "[0].Salir del programa."
           DISPLAY "[1].Registrar nueva póliza."
           DISPLAY "[2].Ver todas las pólizas disponibles."
           DISPLAY "[3].Dar de baja una póliza."
           DISPLAY "[4].Mostrar pólizas por cliente (DNI)."
           DISPLAY "======================================"
           .

       2000-END.
           DISPLAY "Saliendo del programa.¡Hasta pronto!"
           STOP RUN.
