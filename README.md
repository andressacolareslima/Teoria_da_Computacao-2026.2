
# Implementação da Linguagem L

Trabalho desenvolvido para a disciplina de Teoria da Computação da UFC - Campus Quixadá.

**Discente:** Andressa Colares  
**Professor:** Alexandre Arruda  
**Semestre:** 2026.2

## Sobre o trabalho

Escolhi a primeira opção do trabalho, que consiste em implementar a linguagem L com suas três instruções básicas:

- `V ← V + 1`: incremento;
- `V ← V - 1`: decremento;
- `IF V ≠ 0 GOTO L`: salto condicional.

Utilizei Julia por já ter familiaridade com a linguagem. Para demonstrar o funcionamento da implementação, fiz dois exemplos de execução: soma e multiplicação.

## Implementação

Utilizei um dicionário para representar a memória e outro para armazenar os rótulos. As instruções foram organizadas em um vetor de tuplas.

A implementação conta com quatro variáveis de entrada (X1, X2, X3 e X4), quatro variáveis auxiliares (Z1, Z2, Z3 e Z4) e uma variável de saída (Y).

As entradas são fornecidas por arquivos de texto, que devem conter exatamente quatro números naturais, um por linha.

## Arquivos

- `operacao_soma_l.jl`: programa de soma.
- `operacao_mul_l.jl`: programa de multiplicação.
- `valores_soma.txt`: entradas da soma.
- `valores_mult.txt`: entradas da multiplicação.

## Instalação do Julia

Caso não tenha o Julia instalado, siga os passos abaixo.

### Windows

No PowerShell, execute:

```powershell
winget install --name Julia --id 9NJNWW8PVKMN -e -s msstore
```

Também é possível baixar pelo site oficial:

https://julialang.org/downloads/

### Linux

No terminal, execute:

```bash
curl -fsSL https://install.julialang.org | sh
```

Após a instalação, abra novamente o terminal e verifique se o Julia foi instalado corretamente:

```bash
julia --version
```

## Como executar

Clone ou baixe o repositório e abra o terminal na pasta do projeto.

Não é necessário instalar bibliotecas adicionais.

### Soma

A soma é realizada utilizando X1 e X2. Os valores iniciais do arquivo `valores_soma.txt` são:

```text
10
100
0
0
```

Execute:

```bash
julia operacao_soma_l.jl
```

Resultado esperado: `110`.

### Multiplicação

A multiplicação é realizada utilizando X3 e X4 por meio de somas sucessivas. Os valores iniciais do arquivo `valores_mult.txt` são:

```text
0
0
7
8
```

Execute:

```bash
julia operacao_mul_l.jl
```

Resultado esperado: `56`.

## Visualização dos snapshots

Para acompanhar o estado das variáveis durante a execução, basta adicionar `-v` ao comando:

```bash
julia operacao_soma_l.jl -v
```

ou

```bash
julia operacao_mul_l.jl -v
```

Ao final da execução, o valor de Y será exibido.

## Outros testes

Para testar outras entradas, basta alterar os valores dos arquivos de texto.

Alguns exemplos de resultados esperados:

| Operação | Entradas utilizadas | Resultado |
| --- | --- | --- |
| Soma | 3 e 2 | 5 |
| Soma | 0 e 5 | 5 |
| Soma | 0 e 0 | 0 |
| Multiplicação | 3 e 2 | 6 |
| Multiplicação | 0 e 5 | 0 |
| Multiplicação | 5 e 0 | 0 |
