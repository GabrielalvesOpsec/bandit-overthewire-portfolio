# 🛡️ Relatório Técnico: Fundamentos de Linux & Cybersecurity
## Resolução Prática de Desafios OverTheWire (Bandit) — Níveis 0 ao 11

**Autor:** Gabriel dos Santos Alves  
**Ambiente:** Kali Linux | Documentado via Obsidian & Google Antigravity

---

## 📑 1. Introdução e Escopo
Este documento reúne as anotações e análises estruturadas dos níveis iniciais do wargame *Bandit*. O objetivo principal foi consolidar habilidades essenciais de linha de comando (CLI), entender permissões de arquivos, realizar análise forense básica em arquivos de dados e decodificar fluxos de informação diretamente pelo terminal.

---

## 🛠️ 2. Walkthrough Técnico dos Níveis

### 🌐 Bandit Nível 0
* **Conceito:** Inicialização de conexões criptografadas remotas.
* **Lógica:** Uso do protocolo SSH (Secure Shell) para obter acesso ao servidor seguro de testes, especificando uma porta de comunicação não padrão (`2220`) exigida pelo laboratório.
* **Comando:**
  ```bash
  ssh bandit0@bandit.labs.overthewire.org -p 2220
  ```
> [!NOTE]
> **Senha para o próximo nível:** `bandit0`

---

### 📄 Bandit Nível 0 ➔ Nível 1
* **Conceito:** Leitura de arquivos e navegação essencial.
* **Lógica:** Listagem do conteúdo do diretório de entrada (home) e uso de um utilitário de concatenação para extrair a senha guardada em um arquivo de texto ASCII padrão.
* **Comandos:**
  ```bash
  ls
  cat readme
  ```
> [!NOTE]
> **Senha para o próximo nível:** `NH2SXQ39kl6yRnd6gB15tS9ZFF0Yg9bE`

---

### 🎯 Bandit Nível 1 ➔ Nível 2
* **Conceito:** Tratamento de caracteres especiais e metacaracteres no terminal.
* **Lógica:** O arquivo alvo possui o nome `-`. No Linux, o hífen isolado indica a inserção de opções/flags para um comando. Para evitar que o terminal interprete o nome do arquivo como um parâmetro inválido, especificou-se o caminho relativo explícito (`./-`).
* **Comando:**
  ```bash
  cat ./-
  ```
> [!NOTE]
> **Senha para o próximo nível:** `r49vclgsk3s9bocg8lbdfg9bcmv8vN5R`

---

### 🌀 Bandit Nível 2 ➔ Nível 3
* **Conceito:** Manipulação de strings com espaços em branco em sistemas POSIX.
* **Lógica:** Espaços em branco servem como delimitadores de argumentos na linha de comando. Para ler um arquivo que possui espaços no nome (uma técnica comum para confundir administradores), envolveu-se o nome completo em aspas duplas, tratando-o como um argumento único.
* **Comando:**
  ```bash
  cat "spaces in this filename"
  ```
> [!NOTE]
> **Senha para o próximo nível:** `MNnH7AnSmw9dB6w9u7sc6bclcL7tGYJP`

---

### 🔍 Bandit Nível 3 ➔ Nível 4
* **Conceito:** Identificação de arquivos ocultos (Dotfiles).
* **Lógica:** Arquivos e diretórios cujos nomes iniciam com um ponto (`.`) são ocultados por padrão pelo utilitário `ls`. Para revelar a pasta escondida e seu conteúdo, utilizou-se a flag de listagem ampla (`-a`).
* **Comandos:**
  ```bash
  cd inhere
  ls -a
  cat .hidden
  ```
> [!NOTE]
> **Senha para o próximo nível:** `2WmrST2gol79vclgsk3s9bocg8lbdFg9`

---

### 🕵️‍♂️ Bandit Nível 4 ➔ Nível 5
* **Conceito:** Inspeção forense de cabeçalhos de arquivos (Magic Bytes).
* **Lógica:** Diante de vários arquivos com nomes padronizados, utilizou-se o comando `file` para examinar a estrutura interna de cada um deles, localizando o único arquivo que continha texto legível (`ASCII text`) invez de dados binários compactados.
* **Comandos:**
  ```bash
  cd inhere
  file ./*
  cat ./-file07
  ```
> [!NOTE]
> **Senha para o próximo nível:** `4oQY7g9M6ai5nr7wo1RonrzFjj9yIrG2`

---

### 📦 Bandit Nível 5 ➔ Nível 6
* **Conceito:** Filtragem profunda em árvores de diretórios complexas.
* **Lógica:** O arquivo estava enterrado em múltiplas subpastas com restrições específicas: legível por humanos, não-executável e com exatos 1033 bytes. O utilitário `du` mapeou os tamanhos reais de forma exata e o `grep` filtrou o alvo.
* **Comando:**
  ```bash
  du -a --apparent-size -b . | grep "^1033"
  ```
> [!TIP]
> **Análise das flags:** `-a` (avalia arquivos individuais), `--apparent-size` (tamanho real dos dados), `-b` (saída estritamente em bytes). O caractere `^` no grep isola linhas que iniciam com o valor desejado.

> [!NOTE]
> **Senha para o próximo nível:** `HMo96qhMWaC2SvDotA4r9EgZkulOeSBW`

---

### ⚔️ Bandit Nível 6 ➔ Nível 7
* **Conceito:** Auditoria de privilégios de Usuários/Grupos e manipulação de fluxos de erro.
* **Lógica:** A flag procurada pertencia a um usuário específico (`bandit7`) e grupo (`bandit6`) fora da home. Realizou-se uma busca varrendo a raiz `/` aplicando o redirecionamento `2>/dev/null` para descartar avisos de acesso negado gerados por diretórios restritos do sistema.
* **Comando:**
  ```bash
  find / -user bandit7 -group bandit6 -size 33c 2>/dev/null
  ```
> [!NOTE]
> **Senha para o próximo nível:** `AnRE7v82KzQlfxgAI2d1zYbr1u9pr3E3`

---

### 🧵 Bandit Nível 7 ➔ Nível 8
* **Conceito:** Extração de padrões em repositórios massivos de dados.
* **Lógica:** O arquivo `data.txt` possuía dimensões massivas. Em vez de despejar todo o texto na tela, empregou-se o `grep` para atuar diretamente sobre o arquivo, recuperando exclusivamente a linha que continha a string correspondente à dica do nível.
* **Comando:**
  ```bash
  grep "millionth" data.txt
  ```
> [!NOTE]
> **Senha para o próximo nível:** `AV1ljMayciFxbnUokuQmJFw6QC9VKtub`

---

### 📊 Bandit Nível 8 ➔ Nível 9
* **Conceito:** Processamento de fluxos e remoção de redundâncias.
* **Lógica:** A informação necessária era a única linha não repetida em um arquivo altamente poluído. Como o comando `uniq` exige adjacência para identificar duplicatas, realizou-se primeiro a ordenação alfabética com o `sort`, enviando o resultado via pipe (`|`) para o `uniq -u`.
* **Comando:**
  ```bash
  sort data.txt | uniq -u
  ```
> [!NOTE]
> **Senha para o próximo nível:** `7x1OSvuAu7sGAHqHVcBDPirRe9T03kxl`

---

### 💾 Bandit Nível 9 ➔ Nível 10
* **Conceito:** Engenharia reversa básica e extração de Strings em binários.
* **Lógica:** O arquivo de dados estava compilado em formato binário ilegível para comandos de texto comuns. Utilizou-se o comando `strings` para rastrear sequências imprimíveis de caracteres humanos dentro do binário, filtrando pela estrutura delimitadora indicada.
* **Comando:**
  ```bash
  strings data.txt | grep "==="
  ```
> [!NOTE]
> **Senha para o próximo nível:** `truKL6mbT9u0geKuOoVGW3JZKhndE3BG`

---

### 🔐 Bandit Nível 10 ➔ Nível 11
* **Conceito:** Criptografia de transporte e decodificação Base64.
* **Lógica:** Os dados estavam representados em formato Base64 (codificação usada comumente para transferir fluxos binários sobre canais de texto ASCII). Para extrair a string original e revelar o segredo em texto claro, utilizou-se a flag de decodificação (`-d`).
* **Comando:**
  ```bash
  base64 -d data.txt
  ```
> [!NOTE]
> **Senha para o próximo nível:** `6zFOY6HwUsDj5rL9UvyhU7MCmv8vN5Ro`

---

## 🎯 3. Conclusão e Competências Adquiridas
O progresso até este estágio solidificou o entendimento prático sobre pipelines corporificados no Linux, gerenciamento de permissões de propriedade de grupos, ocultação de arquivos e leitura forense de assinaturas de dados. Essas competências constituem os pilares fundamentais para o desenvolvimento de scripts defensivos e na condução de testes de intrusão mais avançados.
