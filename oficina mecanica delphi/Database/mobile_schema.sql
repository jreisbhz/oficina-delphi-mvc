-- Banco de Dados Local para o Aplicativo (Tablet) - SQLite
CREATE TABLE IF NOT EXISTS VeiculoLocal (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    IdServidor INTEGER, -- ID gravado na nuvem (MySQL)
    IdCliente INTEGER,
    Placa VARCHAR(10) UNIQUE NOT NULL,
    Marca VARCHAR(50),
    Modelo VARCHAR(50),
    AnoFabricacao INTEGER,
    Chassi VARCHAR(20),
    FotoPlacaPath VARCHAR(255),
    Sincronizado BOOLEAN DEFAULT 0,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS ClienteLocal (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    IdServidor INTEGER,
    Nome VARCHAR(150),
    Telefone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS OrdemServicoLocal (
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    IdServidor INTEGER,
    IdVeiculoLocal INTEGER,
    ProblemaRelatado TEXT,
    CondicoesEntrada TEXT,
    Sincronizado BOOLEAN DEFAULT 0
);
