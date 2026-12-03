-- cria o banco e escolhe usar ele
CREATE DATABASE mini_blog;

USE mini_blog;
 
-- cria a tabela usuario
CREATE TABLE usuario (
  id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  email VARCHAR(100)
);

CREATE TABLE postagem (
  id INT PRIMARY KEY AUTO_INCREMENT,
  titulo VARCHAR(100) NOT NULL,
  texto TEXT,
  data DATE,
  -- coluna que guarda o id do usuario
  id_usuario INT,
  -- aponta para o id da tabela usuario
  FOREIGN KEY (id_usuario) REFERENCES usuario(id)
);

-- insere um usuario (sem o id)
INSERT INTO usuario (nome, email) VALUES ('Ana', 'ana@email.com');
-- insere uma postagem da Ana (id_usuario = 1)
INSERT INTO postagem (titulo, texto, data, id_usuario)
VALUES ('Oi', 'Meu primeiro post', '2026-11-04', 1);
-- mostra os dados
SELECT * FROM postagem;



