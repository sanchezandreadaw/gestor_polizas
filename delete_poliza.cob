       
       IDENTIFICATION DIVISION.
       PROGRAM-ID. DELETE-POLIZA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-INDEX PIC 9(2) VALUE ZEROES.
       01 WS-USER-RESPONSE PIC X(1) VALUE "Y".
       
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
           PERFORM 1100-PROCESS
           GOBACK.

       1000-PIDE-INDEX.
           DISPLAY "Introduce la posición de la póliza a eliminar "
                    "(1-30)"
           ACCEPT WS-INDEX

           IF WS-INDEX < 1 OR WS-INDEX > 30
                   DISPLAY "La posición debe estar entre 1 y 30."
           ELSE 
               DISPLAY "Eliminando póliza...."
               MOVE ZEROES TO NUM-POLIZA(WS-INDEX)
               MOVE SPACES TO NOMBRE-TITULAR(WS-INDEX)
               MOVE SPACES TO APELLIDOS-TITULAR(WS-INDEX)
               MOVE SPACES TO DNI-TITULAR(WS-INDEX)
               MOVE SPACES TO TIPO-SEGURO(WS-INDEX)
               MOVE ZEROES TO SUMA-ASEGURADA(WS-INDEX)
               MOVE ZEROES TO PRIMA(WS-INDEX)
               MOVE SPACES TO FECHA-INICIAL(WS-INDEX)
               DISPLAY "Póliza eliminada correctamente"
           END-IF     
           .

       
       1100-PROCESS.
           PERFORM UNTIL WS-USER-RESPONSE = "N"
               PERFORM 1000-PIDE-INDEX
               DISPLAY "¿Desea eliminar otra póliza? (Y/N): "
               ACCEPT WS-USER-RESPONSE
               MOVE FUNCTION UPPER-CASE(WS-USER-RESPONSE) 
                             TO WS-USER-RESPONSE
           END-PERFORM
           .
