CREATE DATABASE IF NOT EXISTS oficina_mecanica;
USE oficina_mecanica;

CREATE TABLE IF NOT EXISTS Cliente (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(150) NOT NULL,
    TipoPessoa CHAR(1) DEFAULT 'F', 
    CPF_CNPJ VARCHAR(20) UNIQUE,
    RG_IE VARCHAR(20),
    DataNascimento DATE,
    Telefone1 VARCHAR(20) NOT NULL,
    Telefone2 VARCHAR(20),
    Email VARCHAR(100),
    CEP VARCHAR(10),
    Endereco VARCHAR(150),
    Numero VARCHAR(20),
    Complemento VARCHAR(50),
    Bairro VARCHAR(100),
    Cidade VARCHAR(100),
    UF CHAR(2),
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Veiculo (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    IdCliente INT,
    Placa VARCHAR(10) UNIQUE NOT NULL,
    Renavam VARCHAR(15),
    Chassi VARCHAR(20),
    Marca VARCHAR(50) NOT NULL,
    Modelo VARCHAR(50) NOT NULL,
    AnoFabricacao INT,
    AnoModelo INT,
    Cor VARCHAR(30),
    Combustivel VARCHAR(20), 
    Quilometragem INT DEFAULT 0,
    StatusOCR VARCHAR(10), 
    FotoPlacaPath VARCHAR(255), 
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT FK_Veiculo_Cliente FOREIGN KEY (IdCliente) REFERENCES Cliente (Id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS Produto (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    CodigoBarras VARCHAR(50),
    Referencia VARCHAR(50),
    Descricao VARCHAR(150) NOT NULL,
    Marca VARCHAR(50),
    UnidadeMedida VARCHAR(5) DEFAULT 'UN',
    PrecoCusto DECIMAL(10,2) DEFAULT 0.0,
    PrecoVenda DECIMAL(10,2) NOT NULL DEFAULT 0.0,
    EstoqueAtual DECIMAL(10,2) DEFAULT 0.0,
    EstoqueMinimo DECIMAL(10,2) DEFAULT 0.0,
    Localizacao VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS Servico (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    Descricao VARCHAR(150) NOT NULL,
    PrecoBase DECIMAL(10,2) NOT NULL DEFAULT 0.0,
    TempoEstimadoMinutos INT DEFAULT 60
);

CREATE TABLE IF NOT EXISTS Mecanico (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(150) NOT NULL,
    CPF VARCHAR(15),
    Especialidade VARCHAR(100),
    ComissaoPercentual DECIMAL(5,2) DEFAULT 0.0,
    DataAdmissao DATE
);

CREATE TABLE IF NOT EXISTS OrdemServico (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    IdCliente INT NOT NULL,
    IdVeiculo INT NOT NULL,
    IdMecanico INT,
    DataEntrada DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataPrevisaoSaida DATETIME,
    DataConclusao DATETIME,
    Status VARCHAR(20) DEFAULT 'ABERTA', 
    ProblemaRelatado TEXT,
    Observacoes TEXT,
    CondicoesEntrada TEXT, 
    TotalProdutos DECIMAL(10,2) DEFAULT 0.0,
    TotalServicos DECIMAL(10,2) DEFAULT 0.0,
    ValorDesconto DECIMAL(10,2) DEFAULT 0.0,
    ValorTotal DECIMAL(10,2) DEFAULT 0.0,
    CONSTRAINT FK_OS_Cliente FOREIGN KEY (IdCliente) REFERENCES Cliente (Id),
    CONSTRAINT FK_OS_Veiculo FOREIGN KEY (IdVeiculo) REFERENCES Veiculo (Id),
    CONSTRAINT FK_OS_Mecanico FOREIGN KEY (IdMecanico) REFERENCES Mecanico (Id)
);

CREATE TABLE IF NOT EXISTS OrdemServico_ItemProduto (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    IdOrdemServico INT NOT NULL,
    IdProduto INT NOT NULL,
    Quantidade DECIMAL(10,2) NOT NULL DEFAULT 1.0,
    ValorUnitario DECIMAL(10,2) NOT NULL,
    ValorTotal DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_OSItemProd_OS FOREIGN KEY (IdOrdemServico) REFERENCES OrdemServico (Id) ON DELETE CASCADE,
    CONSTRAINT FK_OSItemProd_Produto FOREIGN KEY (IdProduto) REFERENCES Produto (Id)
);

CREATE TABLE IF NOT EXISTS OrdemServico_ItemServico (
    Id INT PRIMARY KEY AUTO_INCREMENT,
    IdOrdemServico INT NOT NULL,
    IdServico INT NOT NULL,
    IdMecanicoExecutor INT, 
    Quantidade DECIMAL(10,2) NOT NULL DEFAULT 1.0,
    ValorUnitario DECIMAL(10,2) NOT NULL,
    ValorTotal DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_OSItemServ_OS FOREIGN KEY (IdOrdemServico) REFERENCES OrdemServico (Id) ON DELETE CASCADE,
    CONSTRAINT FK_OSItemServ_Servico FOREIGN KEY (IdServico) REFERENCES Servico (Id),
    CONSTRAINT FK_OSItemServ_Mecanico FOREIGN KEY (IdMecanicoExecutor) REFERENCES Mecanico (Id)
);
