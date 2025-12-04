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
