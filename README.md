# 🛡️ OverTheWire Bandit: Fundamentos de Linux & Cybersecurity

![Cybersecurity](https://img.shields.io/badge/Area-Cybersecurity%20%26%20Pentest-red?style=for-the-badge&logo=target)
![Linux](https://img.shields.io/badge/OS-Linux%20%2F%20Kali-blue?style=for-the-badge&logo=linux)
![Bash](https://img.shields.io/badge/Shell-Bash%20%26%20Scripts-green?style=for-the-badge&logo=gnu-bash)
![License](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)

Este repositório serve como um portfólio técnico documentando a minha jornada e resolução prática dos desafios do wargame **Bandit (OverTheWire)**, cobrindo do **Nível 0 ao 11**. 

O objetivo principal deste projeto é demonstrar proficiência em administração de sistemas Linux, navegação por linha de comando (CLI), pipelines de manipulação de dados, decodificação de criptografia de transporte e análise forense de cabeçalhos de arquivos.

---

## 📂 Estrutura do Repositório

```bash
bandit-portfolio/
├── README.md                 # Apresentação do projeto e competências
├── docs/
│   └── bandit-0-11.md        # Relatório técnico e walkthrough dos níveis
└── scripts/
    └── connect.sh            # Script utilitário para automação de conexões SSH
```

---

## 🛠️ Competências e Conceitos Consolidados

Durante a resolução dos níveis 0 ao 11, foram desenvolvidas e consolidadas as seguintes habilidades técnicas:

1. **Navegação e Manipulação Avançada de Arquivos (POSIX):**
   * Tratamento de metacaracteres no terminal (ex: leitura de arquivos com hífen `cat ./-`).
   * Manipulação de strings complexas e nomes de arquivos com espaços em branco.
   * Identificação e visualização de arquivos ocultos (Dotfiles).
2. **Análise Forense e Inspeção de Dados:**
   * Análise estrutural de assinaturas de arquivos (`Magic Bytes` / comando `file`).
   * Extração de strings legíveis por humanos de arquivos compilados binários (`strings`).
3. **Filtragem e Auditoria de Sistemas:**
   * Utilização de buscas profundas com filtros de tamanho, propriedade de usuários e grupos (`find`).
   * Criação de pipelines robustos de processamento de texto (`grep`, `sort`, `uniq`).
   * Redirecionamento de descritores de arquivo e descarte de fluxos de erro (`2>/dev/null`).
4. **Criptografia e Codificação:**
   * Decodificação de fluxos binários convertidos em texto puro (`Base64`).
   * Protocolo de transporte seguro de credenciais via conexões `SSH` em portas não-padrão.

---

## 📖 Walkthrough dos Níveis

A documentação detalhada passo a passo de cada nível, explicando o **Conceito**, a **Lógica Aplicada**, o **Comando Executado** e a **Senha Obtida** está disponível na pasta dedicada:

👉 **[Acesse o Walkthrough Completo (Nível 0 a 11)](./docs/bandit-0-11.md)**

---

## 🤖 Automação: Script Auxiliar de Conexão

Para demonstrar capacidade de automação em scripts de administração, criei um helper interativo em Shell Script que facilita a conexão com os servidores do Bandit e gerencia a lógica da porta de entrada.

### Como usar o Script:
```bash
# Dar permissão de execução
chmod +x scripts/connect.sh

# Executar o script passando o nível desejado
./scripts/connect.sh 0
```

---

## 🎓 Sobre o Autor

* **Nome:** Gabriel dos Santos Alves
* **Foco:** Cibersegurança, SOC N1, Segurança de Infraestrutura, Segurança de Aplicações e Linux.
* **Portfólio e Currículo:** [gabrielalvesopsec.github.io](https://gabrielalvesopsec.github.io/)
* **GitHub:** [github.com/GabrielalvesOpsec](https://github.com/GabrielalvesOpsec)
* **LinkedIn:** [linkedin.com/in/gabriel-alves-sec](https://www.linkedin.com/in/gabriel-alves-sec/)

---

## ⚖️ Licença

Este projeto está licenciado sob a licença [MIT](./LICENSE). Consulte o arquivo de licença para mais detalhes.
