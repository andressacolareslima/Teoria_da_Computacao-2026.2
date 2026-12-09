
# Implementação da Linguagem L

## Sobre o projeto

Este projeto foi desenvolvido como atividade da disciplina de Teoria da Computação do curso de Ciência da Computação da Universidade Federal do Ceará (UFC), Campus Quixadá.

O objetivo é implementar um interpretador da linguagem L utilizando a linguagem de programação Julia, demonstrando seu funcionamento por meio de operações de soma e multiplicação.

## Funcionalidades

O interpretador implementa as três instruções fundamentais da linguagem L:

| Instrução | Descrição |
| --- | --- |
| `V ← V + 1` | Incrementa o valor da variável V em uma unidade. |
| `V ← V - 1` | Decrementa o valor da variável V, respeitando o limite inferior de zero. |
| `IF V ≠ 0 GOTO L` | Realiza um salto para o rótulo L caso V seja diferente de zero. |

A implementação possui:

- Quatro variáveis de entrada (X1, X2, X3 e X4),
- Quatro variáveis locais (Z1, Z2, Z3 e Z4),
- Uma variável de saída (Y),
- Leitura das entradas por arquivos de texto,
- Validação da quantidade de entradas,
- Validação de números naturais,
- Controle de execução por meio de rótulos,
- Exibição dos estados das variáveis (snapshots) utilizando a opção `-v`.

## Estrutura do projeto

```text
.
├── operacao_soma_l.jl
├── operacao_mul_l.jl
├── valores_soma.txt
├── valores_mult.txt
└── README.md
```

| Arquivo | Descrição |
| --- | --- |
| `operacao_soma_l.jl` | Implementação do interpretador com o programa de soma. |
| `operacao_mul_l.jl` | Implementação do interpretador com o programa de multiplicação. |
| `valores_soma.txt` | Valores de entrada para a soma. |
| `valores_mult.txt` | Valores de entrada para a multiplicação. |
| `README.md` | Documentação do projeto. |

## Pré-requisitos

- Julia instalado no computador;
- Terminal Linux ou PowerShell no Windows.

## Instalação do Julia

### Windows

Abra o PowerShell e execute:

```powershell
winget install --name Julia --id 9NJNWW8PVKMN -e -s msstore
```

Também é possível instalar o Julia diretamente pelo site oficial:

https://julialang.org/downloads/

Após a instalação, feche e abra novamente o terminal.

Verifique se a instalação foi realizada corretamente:

```powershell
julia --version
```

### Linux

Abra o terminal e execute:

```bash
curl -fsSL https://install.julialang.org | sh
```

Siga as instruções apresentadas pelo instalador.

Após a instalação, abra um novo terminal e verifique a versão instalada:

```bash
julia --version
```

## Como executar o projeto

Baixe os arquivos do repositório por meio da opção **Code > Download ZIP**, disponível no GitHub ou clone o projeto em sua máquina.

Extraia os arquivos e abra o terminal na pasta do projeto.

Os comandos de execução são os mesmos no Windows e no Linux.

### Operação de soma

O programa realiza a soma das variáveis X1 e X2.

O arquivo `valores_soma.txt` contém os seguintes valores:

```text
10
100
0
0
```

Para executar:

```bash
julia operacao_soma_l.jl
```

Resultado esperado:

```text
110
```

### Operação de multiplicação

O programa realiza a multiplicação das variáveis X3 e X4 por meio de somas sucessivas.

O arquivo `valores_mult.txt` contém os seguintes valores:

```text
0
0
7
8
```

Para executar:

```bash
julia operacao_mul_l.jl
```

Resultado esperado:

```text
56
```

## Modo de execução detalhado

A opção `-v` permite visualizar o estado das variáveis antes da execução e após cada instrução executada.

Para visualizar os snapshots da soma:

```bash
julia operacao_soma_l.jl -v
```

Para visualizar os snapshots da multiplicação:

```bash
julia operacao_mul_l.jl -v
```

Ao final da execução, o valor da variável Y é apresentado como resultado.

## Realização de testes

Para testar outros valores, basta modificar o conteúdo dos arquivos de entrada.

Cada arquivo deve conter exatamente quatro números naturais, sendo um número por linha.

### Testes da soma

| X1 | X2 | X3 | X4 | Resultado esperado |
| --- | --- | --- | --- | --- |
| 10 | 100 | 0 | 0 | 110 |
| 3 | 2 | 0 | 0 | 5 |
| 0 | 5 | 0 | 0 | 5 |
| 5 | 0 | 0 | 0 | 5 |
| 0 | 0 | 0 | 0 | 0 |

### Testes da multiplicação

| X1 | X2 | X3 | X4 | Resultado esperado |
| --- | --- | --- | --- | --- |
| 0 | 0 | 7 | 8 | 56 |
| 0 | 0 | 3 | 2 | 6 |
| 0 | 0 | 0 | 5 | 0 |
| 0 | 0 | 5 | 0 | 0 |
| 0 | 0 | 0 | 0 | 0 |

## Considerações sobre a implementação

As instruções da linguagem L são representadas por um vetor de tuplas. A memória e os rótulos são representados por dicionários.

O encerramento ocorre quando todas as instruções são executadas ou quando um salto é realizado para um rótulo inexistente.

A implementação utiliza os três comandos fundamentais da linguagem L.

## Informações acadêmicas

- **Instituição:** Universidade Federal do Ceará — Campus Quixadá
- **Curso:** Ciência da Computação
- **Disciplina:** Teoria da Computação
- **Professor:** Alexandre Arruda
- **Semestre:** 2026.2
- **Discente:** Andressa Colares

