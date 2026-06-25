       IDENTIFICATION DIVISION.
       PROGRAM-ID. CLIPGM.
       AUTHOR. ANDREY DIAS FERREIRA.

       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01  WS-CODCLI                 PIC X(06).
       01  WS-NOME                   PIC X(30).
       01  WS-TELEFONE               PIC X(15).
       01  WS-CIDADE                 PIC X(20).
       01  WS-MENSAGEM               PIC X(30).
       01  WS-RESP                   PIC S9(4) COMP.
       01  WS-TAM-REG                PIC S9(4) COMP VALUE +71.

       01  WS-PF3                    PIC X VALUE X'F3'.
       01  WS-PF5                    PIC X VALUE X'F5'.
       01  WS-PF6                    PIC X VALUE X'F6'.

       01  WS-REG-CLIENTE.
           05  CLI-CODCLI            PIC X(06).
           05  CLI-NOME              PIC X(30).
           05  CLI-TELEFONE          PIC X(15).
           05  CLI-CIDADE            PIC X(20).

           COPY MAPCLI.

       PROCEDURE DIVISION.

       INICIAR.
           MOVE SPACES TO WS-CODCLI
           MOVE SPACES TO WS-NOME
           MOVE SPACES TO WS-TELEFONE
           MOVE SPACES TO WS-CIDADE
           MOVE 'DIGITE CODIGO E PF5.' TO WS-MENSAGEM
           GO TO ENVIAR-TELA.

       RECEBER-TELA.
           EXEC KICKS
                RECEIVE MAP('TELACLI')
                        MAPSET('MAPCLI')
                        INTO(TELACLII)
                        NOHANDLE
           END-EXEC

           IF EIBAID = WS-PF3
              GO TO ENCERRAR
           END-IF

           IF EIBAID = WS-PF5
              GO TO CONSULTAR-CLIENTE
           END-IF

           IF EIBAID = WS-PF6
              GO TO SALVAR-CLIENTE
           END-IF

           MOVE 'USE PF3 PF5 OU PF6.' TO WS-MENSAGEM
           GO TO ENVIAR-TELA.

       CONSULTAR-CLIENTE.
           MOVE CODCLII TO WS-CODCLI

           IF WS-CODCLI = SPACES
              GO TO SEM-CODIGO
           END-IF

           MOVE ZERO TO WS-RESP

           EXEC KICKS
                READ DATASET('CLIENTES')
                     INTO(WS-REG-CLIENTE)
                     RIDFLD(WS-CODCLI)
                     RESP(WS-RESP)
                     NOHANDLE
           END-EXEC

           IF WS-RESP = ZERO
              GO TO CLIENTE-ENCONTRADO
           END-IF

           IF WS-RESP = 13
              GO TO CLIENTE-NAO-ENCONTRADO
           END-IF

           MOVE 'ERRO NA CONSULTA.' TO WS-MENSAGEM
           GO TO ENVIAR-TELA.

       SALVAR-CLIENTE.
           MOVE CODCLII TO WS-CODCLI
           MOVE TELI    TO WS-TELEFONE
           MOVE CIDADEI TO WS-CIDADE

           IF WS-CODCLI = SPACES
              GO TO SEM-CODIGO
           END-IF

           MOVE ZERO TO WS-RESP

           EXEC KICKS
                READ DATASET('CLIENTES')
                     INTO(WS-REG-CLIENTE)
                     RIDFLD(WS-CODCLI)
                     UPDATE
                     RESP(WS-RESP)
                     NOHANDLE
           END-EXEC

           IF WS-RESP = ZERO
              GO TO ATUALIZAR-CLIENTE
           END-IF

           IF WS-RESP = 13
              GO TO CLIENTE-NAO-ENCONTRADO
           END-IF

           MOVE 'ERRO NA CONSULTA.' TO WS-MENSAGEM
           GO TO ENVIAR-TELA.

       SEM-CODIGO.
           MOVE 'INFORME O CODIGO.' TO WS-MENSAGEM
           GO TO ENVIAR-TELA.

       CLIENTE-ENCONTRADO.
           MOVE CLI-NOME     TO WS-NOME
           MOVE CLI-TELEFONE TO WS-TELEFONE
           MOVE CLI-CIDADE   TO WS-CIDADE
           MOVE 'CLIENTE ENCONTRADO.' TO WS-MENSAGEM
           GO TO ENVIAR-TELA.

       CLIENTE-NAO-ENCONTRADO.
           MOVE SPACES TO WS-NOME
           MOVE SPACES TO WS-TELEFONE
           MOVE SPACES TO WS-CIDADE
           MOVE 'CLIENTE NAO ENCONTRADO.' TO WS-MENSAGEM
           GO TO ENVIAR-TELA.

       ATUALIZAR-CLIENTE.
           MOVE WS-TELEFONE TO CLI-TELEFONE
           MOVE WS-CIDADE   TO CLI-CIDADE
           MOVE ZERO TO WS-RESP

           EXEC KICKS
                REWRITE DATASET('CLIENTES')
                        FROM(WS-REG-CLIENTE)
                        LENGTH(WS-TAM-REG)
                        RESP(WS-RESP)
                        NOHANDLE
           END-EXEC

           IF WS-RESP = ZERO
              GO TO ALTERACAO-OK
           END-IF

           MOVE 'ERRO AO ATUALIZAR.' TO WS-MENSAGEM
           GO TO ENVIAR-TELA.

       ALTERACAO-OK.
           MOVE CLI-NOME     TO WS-NOME
           MOVE CLI-TELEFONE TO WS-TELEFONE
           MOVE CLI-CIDADE   TO WS-CIDADE
           MOVE 'ALTERACAO REALIZADA.' TO WS-MENSAGEM
           GO TO ENVIAR-TELA.

       ENVIAR-TELA.
           MOVE LOW-VALUES TO TELACLIO

           MOVE 6 TO CODCLIL
           MOVE WS-CODCLI TO CODCLIO

           MOVE 30 TO NOMEL
           MOVE WS-NOME TO NOMEO

           MOVE 15 TO TELL
           MOVE WS-TELEFONE TO TELO

           MOVE 20 TO CIDADEL
           MOVE WS-CIDADE TO CIDADEO

           MOVE 30 TO MSGL
           MOVE WS-MENSAGEM TO MSGO

           EXEC KICKS
                SEND MAP('TELACLI')
                     MAPSET('MAPCLI')
                     FROM(TELACLIO)
                     ERASE
                     FREEKB
           END-EXEC

           GO TO RECEBER-TELA.

       ENCERRAR.
           EXEC KICKS
                RETURN
           END-EXEC.
