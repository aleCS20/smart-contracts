// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title RegistroDeUsuariosComRecompensa
 * @dev Projeto Final: Unidade 2 | Capítulo 2
 */
contract RegistroDeUsuariosComRecompensa {
    
    struct Usuario {
        string nome;
        bool registrado;
        uint256 saldo;
    }

    mapping(address => Usuario) public usuarios;

    // Eventos obrigatórios para monitoramento na EVM
    event UsuarioRegistrado(address indexed carteira, string nome);
    event RecompensaEnviada(address indexed carteira, uint256 valor);

    /**
     * @dev Registra um novo pesquisador no sistema.
     * Aplica validação de segurança para evitar duplicidade.
     */
    function registrarUsuario(string memory _nome) public {
        require(!usuarios[msg.sender].registrado, "Usuario ja possui registro.");
        
        usuarios[msg.sender] = Usuario(_nome, true, 0);
        
        emit UsuarioRegistrado(msg.sender, _nome);
    }

    /**
     * @dev Distribui recompensas (Simulação de Token).
     * O 'Gas' é consumido aqui para processar a alteração de estado.
     */
    function recompensarUsuario(address _carteira, uint256 _quantidade) public {
        require(usuarios[_carteira].registrado, "Carteira nao registrada.");
        
        usuarios[_carteira].saldo += _quantidade;
        
        emit RecompensaEnviada(_carteira, _quantidade);
    }
}