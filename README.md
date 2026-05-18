E possivel roda um banco sqlite somente no nevegador, mas com algumas limitações importantes.

O `fetch()` no navegador **não consegue consultar diretamente um arquivo `.sqlite`** como se fosse uma API. O navegador apenas baixa o arquivo bruto. Para usar SQLite no front-end, você tem 3 opções principais:

---

# 1. Baixar o `.sqlite` do GitHub e ler no navegador (melhor opção sem backend)

Você pode armazenar o banco no GitHub e carregar ele usando:

* `fetch()`
* `sql.js` (SQLite compilado para WebAssembly)

## Fluxo

```txt
GitHub -> fetch() -> ArrayBuffer -> sql.js -> consultas SQL
```

---

# Exemplo Completo

## Estrutura

```txt
db.sqlite
index.html
```

---

## Hospede o SQLite no GitHub

Exemplo:

```txt
https://raw.githubusercontent.com/USUARIO/REPO/main/db.sqlite
```

---

# HTML + JS

```html
<!DOCTYPE html>
<html>
<head>
  <title>SQLite no Browser</title>
</head>
<body>

<h1>Usuarios</h1>
<pre id="output"></pre>

<script src="https://cdnjs.cloudflare.com/ajax/libs/sql.js/1.8.0/sql-wasm.js"></script>

<script>
async function carregarDB() {

    const SQL = await initSqlJs({
        locateFile: file =>
        `https://cdnjs.cloudflare.com/ajax/libs/sql.js/1.8.0/${file}`
    });

    // baixa o sqlite do github
    const response = await fetch(
        "https://raw.githubusercontent.com/USUARIO/REPO/main/db.sqlite"
    );

    const buffer = await response.arrayBuffer();

    // abre banco
    const db = new SQL.Database(new Uint8Array(buffer));

    // executa query
    const resultado = db.exec("SELECT * FROM usuarios");

    document.getElementById("output").textContent =
        JSON.stringify(resultado, null, 2);
}

carregarDB();
</script>

</body>
</html>
```

---

# Vantagens

* Sem backend
* Funciona no GitHub Pages
* Fácil deploy
* Tudo client-side

---

# Limitações IMPORTANTES

## 1. Banco fica público

Qualquer pessoa pode baixar:

```txt
db.sqlite
```

Então:

* NÃO coloque:

  * senhas
  * tokens
  * dados privados

---

## 2. Não dá para salvar alterações no GitHub

No navegador:

```js
INSERT
UPDATE
DELETE
```

funcionam apenas na memória.

Você NÃO consegue fazer:

```js
fetch("github...")
```

e salvar mudanças no arquivo remoto.

GitHub não é banco de dados.

---

## 3. Banco grande fica lento

SQLite inteiro é baixado para o navegador.

Exemplo:

* 2 MB → OK
* 50 MB → ruim
* 500 MB → inviável

---

# 2. Melhor alternativa: transformar SQLite em JSON

Se os dados forem simples:

```txt
SQLite -> JSON -> GitHub
```

Você pode consumir direto:

```js
const dados = await fetch("dados.json").then(r => r.json())
```

Muito mais rápido.

---

# 3. Melhor solução profissional

Use backend/API:

| Tecnologia       | Uso                 |
| ---------------- | ------------------- |
| Node.js + SQLite | Melhor opção        |
| Supabase         | Fácil               |
| Firebase         | Tempo real          |
| PocketBase       | SQLite + API pronta |
| Cloudflare D1    | SQLite serverless   |

---

# Melhor arquitetura para projeto pequeno

## Front-end puro

```txt
GitHub Pages
+
JSON
```

---

## Front-end + SQLite real

```txt
HTML + JS
+
PocketBase
```

ou:

```txt
Node.js API
+
SQLite
```

---

# Dica importante sobre GitHub RAW

Use:

```txt
raw.githubusercontent.com
```

e não:

```txt
github.com
```

Porque:

* `github.com` retorna HTML
* `raw.githubusercontent.com` retorna o arquivo real

---

# Exemplo correto

```js
fetch("https://raw.githubusercontent.com/user/repo/main/db.sqlite")
```

---

# Conclusão

Sim, é possível:

* guardar `.sqlite` no GitHub
* baixar com `fetch()`
* consultar usando `sql.js`

Mas:

* o banco será público
* não dá para persistir alterações
* funciona melhor para leitura de dados estáticos

Para aplicações reais com login, cadastro e escrita de dados, use uma API/backend.

```sql
-- Cria tabela de usuários
CREATE TABLE usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    idade INTEGER,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Inserindo dados de teste
INSERT INTO usuarios (nome, email, idade) VALUES
('João Silva', 'joao@email.com', 25),
('Maria Souza', 'maria@email.com', 30),
('Carlos Lima', 'carlos@email.com', 22),
('Ana Costa', 'ana@email.com', 28),
('Pedro Santos', 'pedro@email.com', 35);

-- Outra tabela de exemplo
CREATE TABLE posts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER,
    titulo TEXT NOT NULL,
    conteudo TEXT,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (usuario_id)
    REFERENCES usuarios(id)
);

-- Inserindo posts
INSERT INTO posts (usuario_id, titulo, conteudo) VALUES
(1, 'Meu primeiro post', 'Conteúdo do primeiro post'),
(2, 'Aprendendo SQLite', 'SQLite é muito leve e rápido'),
(1, 'JavaScript + SQLite', 'Usando sql.js no navegador'),
(3, 'GitHub Pages', 'Hospedando projetos estáticos');
```

Depois salve isso em um arquivo:

```txt
database.sql
```

E execute:

```bash
sqlite3 db.sqlite < database.sql
```

Isso vai gerar:

```txt
db.sqlite
```

Aí você pode subir o arquivo no GitHub e consumir via `fetch()` no navegador.
