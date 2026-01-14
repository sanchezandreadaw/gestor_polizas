       
       IDENTIFICATION DIVISION.
       PROGRAM-ID. PIDE-DATOS-POLIZA.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 DNI-EXISTE PIC X(1).
       01 NUM-P-EXISTE PIC X(1).

       01 NUM-POLIZAS PIC 99 VALUE 0.

       01 NEW-NUM PIC 9(2).
       01 NEW-NAME PIC X(30).
       01 NEW-APELLIDOS PIC X(30).
       01 NEW-DNI PIC X(9).
       01 NEW-TIPO PIC X(20).
       01 NEW-SUMA PIC 9(5).
       01 NEW-PRIMA PIC 9(5).
       01 NEW-INITIAL-DATE PIC X(10).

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
           PERFORM 1000-PIDE-INFO
           PERFORM 1100-SAVE-POLIZA           
           GOBACK.

       1000-PIDE-INFO.
           DISPLAY "========== Datos de la póliza ============="

           DISPLAY "Número de póliza: "
           ACCEPT NEW-NUM
           CALL 'COMPRUEBA-POLIZA' USING LISTA-POLIZAS NEW-NUM 
                                   NUM-P-EXISTE
           IF NUM-P-EXISTE = "Y"
               DISPLAY "El número de póliza ya ha sido registrado."
               GOBACK 
           END-IF
                                  
           DISPLAY "Nombre del titular: "
           ACCEPT NEW-NAME
      
           DISPLAY "Apellidos del titular: "
           ACCEPT NEW-APELLIDOS
                 
           DISPLAY "DNI del titular: "
           ACCEPT NEW-DNI
           CALL 'COMPRUEBA-DNI' USING LISTA-POLIZAS NEW-DNI DNI-EXISTE

           IF DNI-EXISTE = "Y"
               DISPLAY "El número de DNI ya ha sido registrado."
               GOBACK
           END-IF
 
           DISPLAY "Tipo de seguro (hogar, vida, automóvil): "
           ACCEPT NEW-TIPO
      
           DISPLAY "Suma asegurada: "
           ACCEPT NEW-SUMA
      
           DISPLAY "Prima: "
           ACCEPT NEW-PRIMA
      
           DISPLAY "Fecha de inicio de la póliza: "
           ACCEPT NEW-INITIAL-DATE
           
           .

       1100-SAVE-POLIZA.
           ADD 1 TO NUM-POLIZAS
           SET IDX TO NUM-POLIZAS
           MOVE NEW-NUM TO NUM-POLIZA(IDX)
           MOVE NEW-NAME TO NOMBRE-TITULAR(IDX)
           MOVE NEW-APELLIDOS TO APELLIDOS-TITULAR(IDX)
           MOVE NEW-DNI TO DNI-TITULAR(IDX)
           MOVE NEW-TIPO TO TIPO-SEGURO(IDX)
           MOVE NEW-SUMA TO SUMA-ASEGURADA(IDX)
           MOVE NEW-PRIMA TO PRIMA(IDX)
           MOVE NEW-INITIAL-DATE TO FECHA-INICIAL(IDX)
           DISPLAY "Poliza guardada correctamente."
           .
           