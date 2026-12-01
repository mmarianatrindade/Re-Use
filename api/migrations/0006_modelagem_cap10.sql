-- Alinha o esquema ao modelo de dados da Atividade 01 (entrega do cap. 10):
-- Usuário, Item, Foto do Item e Avaliação com os atributos e tipos do documento.

-- Usuário: email_confirmado BOOLEAN (substitui a data email_confirmado_em).
ALTER TABLE users ADD COLUMN email_confirmado BOOLEAN NOT NULL DEFAULT 0;
UPDATE users SET email_confirmado = 1 WHERE email_confirmado_em IS NOT NULL;
ALTER TABLE users DROP COLUMN email_confirmado_em;

-- Item: usuario_id e preco DECIMAL(10,2) em reais (substitui preco_centavos).
ALTER TABLE listings RENAME COLUMN user_id TO usuario_id;
ALTER TABLE listings ADD COLUMN preco DECIMAL(10,2);
UPDATE listings SET preco = preco_centavos / 100.0 WHERE preco_centavos IS NOT NULL;
ALTER TABLE listings DROP COLUMN preco_centavos;

-- Foto do Item: item_id e arquivo.
ALTER TABLE listing_images RENAME COLUMN listing_id TO item_id;
ALTER TABLE listing_images RENAME COLUMN chave TO arquivo;

-- Avaliação: a referência ao anúncio passa a se chamar item_id.
ALTER TABLE ratings RENAME COLUMN listing_id TO item_id;
