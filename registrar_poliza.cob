 
       IDENTIFICATION DIVISION.
       PROGRAM-ID. REGISTRO-POLIZAS.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 USER-RESPONSE PIC X(1) VALUE "Y".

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
           PERFORM 1125-PROCESS
           GOBACK.
       
       1000-GENERATE-PROCESS.
           CALL 'PIDE-DATOS-POLIZA' USING LISTA-POLIZAS
           .

       1125-PROCESS.
           PERFORM UNTIL USER-RESPONSE = "N"
             PERFORM 1000-GENERATE-PROCESS
             DISPLAY "¿Le gustaría agregar otra póliza? (Y,N): "
             ACCEPT USER-RESPONSE
             MOVE FUNCTION UPPER-CASE(USER-RESPONSE) 
                     TO USER-RESPONSE
           END-PERFORM
           .
           
