# Projeto Final: Smart Contract de Registro e Recompensa 🚀
**Unidade 2 | Capítulo 2 - Residência em TIC 29**

Este repositório contém o desenvolvimento de um Smart Contract em Solidity que simula um sistema de governança e incentivos para pesquisadores, utilizando a rede Ethereum (simulada via Remix VM).

## 🎯 Objetivo da Tarefa
O propósito deste projeto é consolidar os conhecimentos fundamentais sobre:
* **Funcionamento da EVM (Ethereum Virtual Machine)**: Como o código é executado de forma descentralizada.
* **Gestão de Gas**: Entender o custo computacional de alterar estados na blockchain.
* **Segurança Criptográfica**: Uso de `require()` para validações e controle de acesso.
* **Simulação de Tokens**: Criação de um sistema de balanço e saldo (mapping).

---

## 🛠️ Arquitetura do Contrato

O contrato `RegistroDeUsuariosComRecompensa.sol` foi estruturado com os seguintes componentes técnicos:

1. **Estrutura de Dados (`struct`)**: Define o objeto `Usuario` contendo nome, status de registro e saldo de recompensas.
2. **Mapeamento (`mapping`)**: Armazena de forma eficiente a relação entre o endereço da carteira (`address`) e os dados do usuário.
3. **Eventos (`event`)**: Emitem logs na blockchain (`UsuarioRegistrado` e `RecompensaEnviada`), permitindo a rastreabilidade fora da rede (off-chain).
4. **Modificadores de Segurança**: Validações que impedem registros duplicados e garantem que apenas usuários cadastrados recebam recompensas.

---

## 🚀 Guia de Execução e Testes

Para reproduzir este experimento no **Remix IDE**, siga estes passos:

### 1. Compilação
* Use o compilador Solidity versão **0.8.0** ou superior para garantir proteções nativas contra *overflow* aritmético.

### 2. Deploy (Implantação)
* **Ambiente**: Selecione `Remix VM (Cancun)`.
* **Ação**: Clique em `Deploy`. O contrato será instanciado com um endereço único.

### 3. Interação (Fluxo de Teste)
* **Registro**: Chame a função `registrarUsuario` passando seu nome. Verifique o log de sucesso.
* **Recompensa**: Chame a função `recompensarUsuario` informando o endereço da conta e a quantidade de tokens.
* **Consulta**: Utilize a função `consultarUsuario` (ou o botão azul do mapping) para validar se o saldo foi atualizado permanentemente.

---

## 📊 Conceitos de Blockchain Aplicados

* **O que é Gas neste projeto?**: Cada vez que chamamos `registrarUsuario`, pagamos uma taxa de Gas para que os mineradores processem a alteração do estado (gravação do nome na storage).
* **Diferença para Contratos Tradicionais**: Ao contrário de um contrato em papel ou banco de dados centralizado, este contrato é **autoexecutável** e **imutável**; uma vez em deploy, suas regras não podem ser alteradas.

---
**Desenvolvido por:** [Seu Nome]  
**Área de Pesquisa:** Inteligência Artificial e Software Testing.