       
       IDENTIFICATION DIVISION.
       PROGRAM-ID. VER-POLIZAS.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.


       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 FORMAT-NUMBER PIC ZZ.ZZ9.
       01 INDEX-FORMAT PIC Z9.

       01 TOTAL-POLIZAS PIC 9(2) VALUE 30.
       01 WS-INDEX PIC 9(2) VALUE 0.

       LINKAGE SECTION.
       01 LISTA-POLIZAS.
           05 POLIZA-ARRAY OCCURS 30 TIMES
               INDEXED BY IDX.
               10 NUM-POLIZA PIC 9(2).
               10 NOMBRE-TITULAR PIC X(30).
               10 APELLIDOS-TITULAR PIC X(30).
               10 DNI-TITULAR PIC X(9).
               10 TIPO-SEGURO PIC X(20).
               10 SUMA-ASEGURADA PIC 9(5).
               10 PRIMA PIC 9(5).
               10 FECHA-INICIAL PIC X(10).

       PROCEDURE DIVISION USING LISTA-POLIZAS.
           PERFORM 1000-SHOW-POLIZAS
           GOBACK.

       1000-SHOW-POLIZAS.
           MOVE INDEX-FORMAT TO WS-INDEX
           PERFORM VARYING WS-INDEX FROM 1 BY 1
                UNTIL WS-INDEX > TOTAL-POLIZAS
                  IF NOMBRE-TITULAR(WS-INDEX) = SPACES
                    EXIT PERFORM 
                  ELSE   
                    DISPLAY "========================================"
                    DISPLAY "Número de póliza: " NUM-POLIZA(WS-INDEX)
                    DISPLAY "Nombre: " NOMBRE-TITULAR(WS-INDEX)
                    DISPLAY "Apellidos: " APELLIDOS-TITULAR(WS-INDEX)
                    DISPLAY "DNI: " DNI-TITULAR(WS-INDEX)
                    DISPLAY "Tipo: " TIPO-SEGURO(WS-INDEX)
                    DISPLAY "Suma: " SUMA-ASEGURADA(WS-INDEX)
                    DISPLAY "Prima: " PRIMA(WS-INDEX)
                    DISPLAY "Fecha de inicio: " FECHA-INICIAL(WS-INDEX)
                    DISPLAY "========================================="
           END-PERFORM
           .
           