       
       IDENTIFICATION DIVISION.
       PROGRAM-ID. MOSTRAR-POLIZAS-CLIENTE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-USER-RESPONSE PIC X(1) VALUE "Y".
       01 WS-USER-DNI PIC X(9) VALUE SPACES.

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
           PERFORM 1200-PROCESS
           GOBACK.
       

       1000-SEARCH-POLIZAS.
           DISPLAY "Introduce el DNI del cliente:  "
           ACCEPT WS-USER-DNI
           MOVE FUNCTION TRIM(WS-USER-DNI) TO WS-USER-DNI
           .
       
       1100-SEARCH-DATE.
           SEARCH POLIZA-ARRAY
               AT END
                   DISPLAY "No se ha encontrado ningún cliente "
                            "con DNI " WS-USER-DNI
              WHEN DNI-TITULAR(IDX) = WS-USER-DNI
                  DISPLAY "Cliente encontrado: "
                  DISPLAY "Número de póliza: " NUM-POLIZA(IDX)
                  DISPLAY "Nombre: " NOMBRE-TITULAR(IDX)
                  DISPLAY "Apellidos: " APELLIDOS-TITULAR(IDX)
                  DISPLAY "DNI: " DNI-TITULAR(IDX)
                  DISPLAY "Tipo: " TIPO-SEGURO(IDX)
                  DISPLAY "Suma: " SUMA-ASEGURADA(IDX)
                  DISPLAY "Prima: " PRIMA(IDX)
                  DISPLAY "Fecha de inicio: " FECHA-INICIAL(IDX)
           END-SEARCH
           .
       
       1200-PROCESS. 
           PERFORM UNTIL WS-USER-RESPONSE = "N"
               PERFORM 1000-SEARCH-POLIZAS
               PERFORM 1100-SEARCH-DATE
               DISPLAY "¿Le gustaría realizar otra búsqueda? (y/n): "
               ACCEPT WS-USER-RESPONSE
               MOVE FUNCTION UPPER-CASE(WS-USER-RESPONSE)
                       TO WS-USER-RESPONSE
           END-PERFORM
           .

    
       

       