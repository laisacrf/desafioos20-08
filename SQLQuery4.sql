CREATE TABLE Filmes (
    Id INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    AnoFilmes INT NOT NULL,
    Duracao INT NOT NULL
);

CREATE TABLE Atores(
    Id INT PRIMARY KEY,
    PrimeiroNome VARCHAR(20) NOT NULL,
    UltimoNome VARCHAR(20) NOT NULL,
    Genero VARCHAR(1) NOT NULL
);

CREATE TABLE ElencoFilme(
    Id INT PRIMARY KEY,
    IdAtor INT NOT NULL,
    IdFilme INT NOT NULL,
    Papel VARCHAR(30) NOT NULL
);

CREATE TABLE FilmesGenero (
    Id INT PRIMARY KEY,
    IdGenero INT,
    IdFilme INT
);

CREATE TABLE Generos(
    Id INT PRIMARY KEY,
    Genero VARCHAR(20) NOT NULL
);

INSERT INTO Filmes (Id, Nome, AnoFilmes, Duracao) VALUES
(1, 'O Poderoso Chefão', 1972, 175),
(2, 'Forrest Gump', 1994, 142),
(3, 'Titanic', 1997, 195),
(4, 'Clube da Luta', 1999, 139),
(5, 'Matrix', 1999, 136),
(6, 'O Senhor dos Anéis: A Sociedade do Anel', 2001, 178),
(7, 'Gladiador', 2000, 155),
(8, 'A Origem', 2010, 148),
(9, 'Interestelar', 2014, 169),
(10, 'Parasita', 2019, 132);



SELECT * FROM Filmes;

SELECT * FROM Filmes ORDER BY AnoFilmes ASC;

SELECT * FROM Filmes WHERE Nome = 'De Volta Para o Futuro';

SELECT * FROM Filmes WHERE AnoFilmes = 1997;

SELECT * FROM Filmes WHERE AnoFilmes >= 2000;

SELECT * FROM Filmes WHERE Duracao > 100 AND Duracao < 150 ORDER BY Duracao ASC;

SELECT AnoFilmes, COUNT(*) AS Quantidade FROM Filmes GROUP BY AnoFilmes ORDER BY Quantidade DESC;

SELECT PrimeiroNome, UltimoNome FROM Atores WHERE Genero = 'M';

SELECT PrimeiroNome, UltimoNome FROM Atores WHERE Genero = 'F' ORDER BY PrimeiroNome ASC;

SELECT Filmes.Nome, Generos.Genero
FROM Filmes
JOIN FilmesGenero ON Filmes.Id = FilmesGenero.IdFilme
JOIN Generos ON FilmesGenero.IdGenero = Generos.Id;

SELECT Filmes.Nome, Generos.Genero
FROM Filmes
JOIN FilmesGenero ON Filmes.Id = FilmesGenero.IdFilme
JOIN Generos ON FilmesGenero.IdGenero = Generos.Id
WHERE Generos.Genero = 'Mistério';

SELECT Filmes.Nome, Atores.PrimeiroNome, Atores.UltimoNome, ElencoFilme.Papel
FROM Filmes
JOIN ElencoFilme ON Filmes.Id = ElencoFilme.IdFilme
JOIN Atores ON ElencoFilme.IdAtor = Atores.Id;
