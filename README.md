# Trabalho de Linguagens de Programação

Compilador desenvolvido em Haskell.

## 📋 Requisitos

- **GHCup** (instalador da toolchain Haskell)
- **GHC** (Glasgow Haskell Compiler)
- **Cabal** (build tool)
- **Happy** (parser generator)

---

## Instalação – macOS

### 1. Instalar GHCup

Execute no terminal:

```bash
curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org | sh
```

Siga o instalador (recomenda-se responder Y para tudo).

### 2. Instalar GHC e Cabal

```bash
ghcup install ghc recommended
ghcup install cabal
ghcup set ghc recommended
ghcup set cabal latest
```

### 3. Instalar Happy

```bash
cabal update
cabal install happy
```

Adicionar Happy ao PATH:

```bash
echo 'export PATH="$HOME/.cabal/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

Verificação:

```bash
happy --version
```

---

## 🪟 Instalação – Windows

### 1. Instalar GHCup

Baixe o instalador em: [https://www.haskell.org/ghcup/](https://www.haskell.org/ghcup/)

Escolha instalar:
- GHC
- Cabal
- HLS (opcional)

### 2. Instalar Happy

No PowerShell ou CMD:

```powershell
cabal update
cabal install happy
```

O executável ficará em:
```
C:\Users\SEU_USUARIO\AppData\Roaming\cabal\bin
```

**Adicione esse caminho ao PATH:**

1. Abra "Editar variáveis de ambiente"
2. Edite "Path"
3. Adicione o caminho acima
4. Salve

Verificação:

```powershell
happy --version
```

---

## 🐧 Instalação – Linux (Ubuntu, Debian, Fedora, Arch)

### 1. Instalar dependências

**Ubuntu/Debian:**
```bash
sudo apt update
sudo apt install build-essential curl
```

**Fedora:**
```bash
sudo dnf install gcc make curl
```

**Arch:**
```bash
sudo pacman -Sy base-devel curl
```

### 2. Instalar GHCup

```bash
curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org | sh
```

Depois:

```bash
ghcup install ghc recommended
ghcup install cabal
ghcup set ghc recommended
ghcup set cabal latest
```

### 3. Instalar Happy

```bash
cabal update
cabal install happy
echo 'export PATH="$HOME/.cabal/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

Verificação:

```bash
happy --version
```

---

## 🛠️ Compilação do Projeto (padrão para todo OS)

### 1. Gerar o arquivo Parser.hs

```bash
happy -o Parser.hs Parser.y
```

### 2. Compilar com Cabal

```bash
cabal build
```

### 3. Executar o compilador

```bash
cabal run TrabalhoLP
```

---

## ⚠️ Observações Importantes

- O arquivo `Parser.hs` é gerado automaticamente a partir de `Parser.y`.
- **Não edite `Parser.hs` manualmente.**
- Sempre gere novamente o parser após modificar `Parser.y`:
  ```bash
  happy -o Parser.hs Parser.y
  ```
- Se o comando `happy` não funcionar, verifique se o diretório do Cabal está no PATH.

## Arquivos do Projeto

### Main.hs
Ponto de entrada do programa, lê a entrada, chama o lexer, o parser, o verificador de tipos e depois o interpretador.

### Lexer.hs / Lexer.x
Responsável por ler o código-fonte e transformar o texto em tokens.  
Cada token representa algo importante, como números, nomes, operadores e símbolos.

### Parser.y
Arquivo da gramática usado pelo Happy.  
Define como os tokens devem ser combinados para formar expressões e comandos da linguagem.

### Parser.hs
Arquivo gerado automaticamente pelo Happy a partir do Parser.y.  
Ele faz a análise sintática de verdade, transformando os tokens em uma árvore sintática (AST).  
Não deve ser editado manualmente!!

### TypeChecker.hs
Faz a verificação de tipos.  
Confere se tudo no programa faz sentido, como operações, variáveis e funções.  
Se algo estiver errado, ele gera um ERRO DE TIPO.

### Interpreter.hs
Executa o programa. Percorre a AST e calcula os valores, seguindo as regras da linguagem criada.

### TrabalhoLP.cabal
Arquivo de configuração do Cabal. Criamos apenas pra facilitar o build.
Define dependências, módulos, versão e como o projeto deve ser compilado.

---

## 🚀 Operações Suportadas

Este compilador implementa um **cálculo lambda simplesmente tipado** com as seguintes funcionalidades:

### 1. Operações Aritméticas
- **Soma (`+`)**: Adiciona dois números
  ```
  3 + 5        → 8
  10 + 20      → 30
  ```

- **Multiplicação (`*`)**: Multiplica dois números
  ```
  4 * 2        → 8
  5 * 3        → 15
  ```

### 2. Operações Booleanas
- **Valores booleanos**: `true` e `false`
  ```
  true         → true
  false        → false
  ```

- **E lógico (`&&`)**: Retorna true se ambos forem true
  ```
  true && true    → true
  true && false   → false
  false && false  → false
  ```

- **OU lógico (`||`)**: Retorna true se pelo menos um for true
  ```
  true || false   → true
  false || false  → false
  true || true    → true
  ```

### 3. Operações com Listas
- **Lista vazia (`[]`)**: Representa uma lista sem elementos
  ```
  []                             → []
  ```

- **Listas literais**: Listas de números ou booleanos
  ```
  [1, 2, 3]                      → [1, 2, 3]
  [true, false]                  → [true, false]
  ```

- **`head`**: Retorna o primeiro elemento da lista
  ```
  head [1, 2, 3]                 → 1
  head [10]                      → 10
  ```

- **`tail`**: Retorna a lista sem o primeiro elemento
  ```
  tail [1, 2, 3]                 → [2, 3]
  tail (tail [1, 2, 3, 4])       → [3, 4]
  ```

- **`IsEmpty`**: Verifica se a lista está vazia
  ```
  IsEmpty []                     → true
  IsEmpty [1]                    → false
  ```

- **Operações combinadas**: Uso de head/tail com outras operações
  ```
  head [10] + head [20]          → 30
  ```

### 4. Estruturas de Controle
- **Condicional (`if-then-else`)**: Avalia uma condição e retorna um valor
  ```
  if true then 5 else 10           → 5
  if false then 1 else 2           → 2
  if true && false then 10 else 20 → 20
  ```

### 5. Cálculo Lambda Tipado (Funções)
- **Definição de função**: Usa a sintaxe `\variável:Tipo. corpo`
  ```
  \x:Num. x + 1                    → função que adiciona 1
  \x:Bool. if x then 10 else 20    → função que retorna 10 ou 20
  ```

- **Aplicação de função**: Aplica argumentos a funções
  ```
  (\x:Num. x + 1) 5                → 6
  (\x:Num. x * 2) 10               → 20
  ```

- **Funções de ordem superior**: Funções que recebem ou retornam funções
  ```
  \f:Num->Num. \x:Num. f (f x)     → aplica f duas vezes
  ```

### 6. Variáveis
- **Uso de variáveis** em lambdas e expressões
  ```
  \x:Num. \y:Num. x + y            → função que soma dois números
  (\x:Num. x + x) 5                → 10
  ```

### 7. Sistema de Tipos
O compilador verifica tipos automaticamente:
- **`Num`**: Tipo numérico
- **`Bool`**: Tipo booleano
- **`Tipo1 -> Tipo2`**: Tipo função (de Tipo1 para Tipo2)

Exemplos de verificação de tipos:
```
5 + true                          → ERRO DE TIPO (não pode somar número com booleano)
if 10 then 5 else 3               → ERRO DE TIPO (condição deve ser booleana)
(\x:Num. x + 1) true              → ERRO DE TIPO (argumento deve ser Num)
```

### 8. Parênteses
- **Agrupamento de expressões**: Controla a ordem de avaliação
  ```
  (1 + 2) * 3                      → 9
  1 + (2 * 3)                      → 7
  ```

---

## 📝 Exemplos de Uso

Após executar `cabal run TrabalhoLP`, você pode testar as seguintes expressões:

```
> 42
Tokens: [TokenNum 42]
AST: Num 42
Tipo: TNum
Resultado: Num 42

> true && false
Tokens: [TokenTrue,TokenAnd,TokenFalse]
AST: And BTrue BFalse
Tipo: TBool
Resultado: BFalse

> 3 + 5 * 2
Tokens: [TokenNum 3,TokenPlus,TokenNum 5,TokenTimes,TokenNum 2]
AST: Add (Num 3) (Times (Num 5) (Num 2))
Tipo: TNum
Resultado: Num 13

> if true then 10 else 20
Tokens: [TokenIf,TokenTrue,TokenThen,TokenNum 10,TokenElse,TokenNum 20]
AST: If BTrue (Num 10) (Num 20)
Tipo: TNum
Resultado: Num 10

> \x:Num. x + 1
Tokens: [TokenLambda,TokenVar "x",TokenColon,TokenTNum,TokenDot,TokenVar "x",TokenPlus,TokenNum 1]
AST: Lam "x" TNum (Add (Var "x") (Num 1))
Tipo: TFun TNum TNum
Resultado: Lam "x" TNum (Add (Var "x") (Num 1))

> (\x:Num. x + 1) 5
Tokens: [TokenLParen,TokenLambda,TokenVar "x",TokenColon,TokenTNum,TokenDot,TokenVar "x",TokenPlus,TokenNum 1,TokenRParen,TokenNum 5]
AST: App (Paren (Lam "x" TNum (Add (Var "x") (Num 1)))) (Num 5)
Tipo: TNum
Resultado: Num 6

> \f:Num->Num. \x:Num. f x
Tokens: [TokenLambda,TokenVar "f",TokenColon,TokenTNum,TokenArrow,TokenTNum,TokenDot,TokenLambda,TokenVar "x",TokenColon,TokenTNum,TokenDot,TokenVar "f",TokenVar "x"]
AST: Lam "f" (TFun TNum TNum) (Lam "x" TNum (App (Var "f") (Var "x")))
Tipo: TFun (TFun TNum TNum) (TFun TNum TNum)
Resultado: Lam "f" (TFun TNum TNum) (Lam "x" TNum (App (Var "f") (Var "x")))
```

Para sair do REPL, digite `quit`, `exit` ou `:q`.

---

## 🎯 Gramática da Linguagem

```
Expressões:
  n                              (números inteiros)
  true | false                   (booleanos)
  E1 + E2                        (adição)
  E1 * E2                        (multiplicação)
  E1 && E2                       (E lógico)
  E1 || E2                       (OU lógico)
  if E then E1 else E2           (condicional)
  x                              (variável)
  \x:T. E                        (função lambda)
  E1 E2                          (aplicação de função)
  (E)                            (parênteses)

Tipos:
  Num                            (tipo numérico)
  Bool                           (tipo booleano)
  T1 -> T2                       (tipo função)
```
