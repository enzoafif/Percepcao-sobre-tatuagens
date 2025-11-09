CREATE TABLE PercepcoesSobreTatuagens (
    [Data] NVARCHAR(100) NULL,
    [Idade] NVARCHAR(100) NULL,
    [Genero] NVARCHAR(50) NULL,
    [Escolaridade] NVARCHAR(150) NULL,
    [Cargo] NVARCHAR(200) NULL,
    [ClasseSocial] NVARCHAR(100) NULL,
    [PossuiTatuagem] NVARCHAR(10) NULL,
    [QuantasTatuagens] NVARCHAR(50) NULL,
    [ParteCorpo] NVARCHAR(300) NULL,
    [SeArrepende] NVARCHAR(10) NULL,
    [InfluenciaImagemProfissional] INT NULL,
    [SentiriaConfortavelSendoAtendidoPorAlguemComTatuagens] INT NULL,
    [TatuagensAssociadasComComportamentosNegativos] FLOAT NULL,
    [ContratariaComTatuagensVisiveis] INT NULL,
    [TatuagensSofremPreconceito] INT NULL,
    [PresenciouPreconceitoComTatuagens] NVARCHAR(10) NULL,
    [Localidade] NVARCHAR(100) NULL
);

BULK INSERT PercepcoesSobreTatuagens
FROM 'C:\Percepcoes.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

