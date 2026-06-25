<div align="center">

# 🖥️ Projeto 7 – Sistema de Consulta e Atualização de Clientes

Aplicação **COBOL + CICS/KICKS + BMS + VSAM** desenvolvida para simular uma aplicação online em ambiente Mainframe.

<p>

![COBOL](https://img.shields.io/badge/COBOL-Mainframe-00599C?style=for-the-badge)
![CICS](https://img.shields.io/badge/CICS-Online-success?style=for-the-badge)
![VSAM](https://img.shields.io/badge/VSAM-Arquivos-blue?style=for-the-badge)
![BMS](https://img.shields.io/badge/BMS-Tela%203270-orange?style=for-the-badge)

</p>

![Status](https://img.shields.io/badge/Status-Concluído-brightgreen?style=flat-square)
![GitHub last commit](https://img.shields.io/github/last-commit/AndreyDiasFerreira/Projeto7-CICS-ConsultaClientes?style=flat-square)

</div>

---

# 📖 Sobre

Este projeto implementa uma aplicação online utilizando conceitos de **COBOL/CICS**, com interface em **BMS** e acesso a um arquivo **VSAM** de clientes.

## 🎯 Objetivos

- Consultar clientes (PF5)
- Atualizar telefone e cidade (PF6)
- Navegação em tela 3270
- Utilizar comandos CICS/KICKS
- Manipular arquivo VSAM

---

# 🛠️ Tecnologias

| Tecnologia | Uso |
|------------|-----|
| COBOL | Regra de negócio |
| CICS / KICKS | Processamento online |
| BMS | Interface 3270 |
| VSAM | Persistência |
| JCL | Compilação |

---

# 🏗️ Arquitetura

<div align="center">

![Arquitetura](Diagramas/Arquitetura.png)

</div>

```text
Terminal 3270
      │
      ▼
Transação CLIE
      │
      ▼
Programa CLIPGM
      │
      ▼
Mapa BMS MAPCLI
      │
      ▼
Arquivo VSAM CLIENTES
```

---

# 🖥️ Layout esperado

```text
****************************************
*      CONSULTA DE CLIENTES            *
****************************************

Código Cliente: ______

Nome..........: ______________________

Telefone......: ______________

Cidade........: ______________________

Mensagem......: ______________________

PF3=Sair     PF5=Consultar     PF6=Salvar
```

---

# 🔄 Fluxogramas

<div align="center">

## PF5 – Consultar

<img src="Fluxogramas/PF5-Consultar.png" width="700">

<br><br>

## PF6 – Salvar

<img src="Fluxogramas/PF6-Salvar.png" width="700">

</div>

---

# 📂 Estrutura

```text
Projeto7-CICS-ConsultaClientes
├── COBOL/
│   └── CLIPGM.cbl
├── BMS/
│   └── MAPCLI.bms
├── VSAM/
│   └── CLIENTES.txt
├── JCL/
│   ├── BUILDP7.jcl
│   └── MAPP7.jcl
├── Diagramas/
├── Fluxogramas/
└── README.md
```

---

# 📸 Screenshots

> Adicione aqui seus próprios prints do ambiente TK5/KICKS.

<div align="center">

| Tela | Imagem |
|------|--------|
| Tela principal | `screenshots/tela-principal.png` |
| Compilação | `screenshots/compilacao.png` |
| BMS | `screenshots/mapa-bms.png` |

</div>

---

# 👨‍💻 Autor

**Andrey Dias Ferreira**

Projeto desenvolvido para fins acadêmicos na disciplina de COBOL/CICS.

---

<div align="center">

### ⭐ Obrigado por visitar este projeto!

</div>
