       
       IDENTIFICATION DIVISION.
       PROGRAM-ID. COMPRUEBA-POLIZA.
      
       DATA DIVISION.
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
       01 L-NEW-NUM PIC 9(2).
       01 L-NUM-P-EXISTE PIC X(1).

       PROCEDURE DIVISION USING LISTA-POLIZAS L-NEW-NUM L-NUM-P-EXISTE. 
           PERFORM 1000-SEARCH-POLIZA
           GOBACK
           .
       
       1000-SEARCH-POLIZA.
           SET IDX TO 1
           SEARCH POLIZA-ARRAY
               AT END
                   MOVE "N" TO L-NUM-P-EXISTE
               WHEN NUM-POLIZA(IDX) = L-NEW-NUM
                   MOVE "Y" TO L-NUM-P-EXISTE
           END-SEARCH
           .

