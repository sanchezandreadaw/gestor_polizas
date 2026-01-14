       
       IDENTIFICATION DIVISION.
       PROGRAM-ID. COMPRUEBA-DNI.

       DATA DIVISION.
       WORKING-STORAGE SECTION.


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

       01 L-NEW-DNI PIC X(9).
       01 L-DNI-EXISTE PIC X(1).

       PROCEDURE DIVISION USING LISTA-POLIZAS L-NEW-DNI 
                                       L-DNI-EXISTE.
           PERFORM 1000-SEARCH-DNI
           GOBACK.

       1000-SEARCH-DNI.
           SET IDX TO 1
           SEARCH POLIZA-ARRAY
                   AT END 
                       MOVE "N" TO L-DNI-EXISTE
                   WHEN DNI-TITULAR(IDX) = L-NEW-DNI
                       MOVE "Y" TO L-DNI-EXISTE
           END-SEARCH
           .

