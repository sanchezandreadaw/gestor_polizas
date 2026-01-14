       
       IDENTIFICATION DIVISION.
       PROGRAM-ID. 'EVALUATE-OPTIONS'.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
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


       LINKAGE SECTION.
       01 L-USER-OPTION PIC 9(1).

       PROCEDURE DIVISION USING L-USER-OPTION.
           EVALUATE L-USER-OPTION
               WHEN 0 
                 DISPLAY "Saliendo del sistema..."
               WHEN 1
                  CALL 'REGISTRO-POLIZAS' USING LISTA-POLIZAS 
               WHEN 2 
                  CALL 'VER-POLIZAS' USING LISTA-POLIZAS
               WHEN 3 
                  CALL 'DELETE-POLIZA' USING LISTA-POLIZAS
               WHEN 4 
                 CALL 'MOSTRAR-POLIZAS-CLIENTE' USING LISTA-POLIZAS       
              WHEN OTHER
                DISPLAY "Opción no disponible."
           END-EVALUATE
           GOBACK.

