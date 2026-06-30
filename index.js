// API CRUD + servidor da interface web - Aluguel de Carros
// 4 entidades: Cliente, Veiculo, Funcionario, Locacao
// SQL explícito (sem ORM). Serve também a página em /public.

const express = require("express");
const path = require("path");
const mysql = require("mysql2/promise");

const app = express();
app.use(express.json());
app.use(express.static(path.join(__dirname, "public"))); // serve a interface

// ---- Conexão (pool) ----
// XAMPP: usuário root SEM senha. Se instalou MySQL com senha, preencha "password".
const pool = mysql.createPool({
  host: "localhost",
  user: "root",
  password: "",
  database: "aluguel_carros",
  waitForConnections: true,
  connectionLimit: 10,
});

function tratarErro(res, erro) {
  console.error(erro);
  res.status(500).json({ erro: erro.message });
}

// ============================================================
// CLIENTE  (id, nome, cpf, cnh, email)
// ============================================================
app.post("/clientes", async (req, res) => {
  try {
    const { nome, cpf, cnh, email } = req.body;
    const [r] = await pool.query(
      "INSERT INTO Cliente (nome, cpf, cnh, email) VALUES (?, ?, ?, ?)",
      [nome, cpf, cnh, email]
    );
    res.status(201).json({ id: r.insertId, ...req.body });
  } catch (e) { tratarErro(res, e); }
});

app.get("/clientes", async (req, res) => {
  try {
    const [linhas] = await pool.query("SELECT * FROM Cliente");
    res.json(linhas);
  } catch (e) { tratarErro(res, e); }
});

app.put("/clientes/:id", async (req, res) => {
  try {
    const { nome, cpf, cnh, email } = req.body;
    const [r] = await pool.query(
      "UPDATE Cliente SET nome = ?, cpf = ?, cnh = ?, email = ? WHERE id = ?",
      [nome, cpf, cnh, email, req.params.id]
    );
    if (r.affectedRows === 0) return res.status(404).json({ erro: "Cliente não encontrado" });
    res.json({ id: Number(req.params.id), ...req.body });
  } catch (e) { tratarErro(res, e); }
});

app.delete("/clientes/:id", async (req, res) => {
  try {
    const [r] = await pool.query("DELETE FROM Cliente WHERE id = ?", [req.params.id]);
    if (r.affectedRows === 0) return res.status(404).json({ erro: "Cliente não encontrado" });
    res.json({ mensagem: "Removido" });
  } catch (e) { tratarErro(res, e); }
});

// ============================================================
// VEICULO  (id, placa, cor, quilometragem, ano, status_veiculo,
//           id_modelo, id_categoria, id_filial)
// ============================================================
app.post("/veiculos", async (req, res) => {
  try {
    const { placa, cor, quilometragem, ano, status_veiculo, id_modelo, id_categoria, id_filial } = req.body;
    const [r] = await pool.query(
      `INSERT INTO Veiculo (placa, cor, quilometragem, ano, status_veiculo, id_modelo, id_categoria, id_filial)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
      [placa, cor, quilometragem, ano, status_veiculo, id_modelo, id_categoria, id_filial]
    );
    res.status(201).json({ id: r.insertId, ...req.body });
  } catch (e) { tratarErro(res, e); }
});

app.get("/veiculos", async (req, res) => {
  try {
    const [linhas] = await pool.query("SELECT * FROM Veiculo");
    res.json(linhas);
  } catch (e) { tratarErro(res, e); }
});

app.put("/veiculos/:id", async (req, res) => {
  try {
    const { placa, cor, quilometragem, ano, status_veiculo, id_modelo, id_categoria, id_filial } = req.body;
    const [r] = await pool.query(
      `UPDATE Veiculo SET placa = ?, cor = ?, quilometragem = ?, ano = ?, status_veiculo = ?,
        id_modelo = ?, id_categoria = ?, id_filial = ? WHERE id = ?`,
      [placa, cor, quilometragem, ano, status_veiculo, id_modelo, id_categoria, id_filial, req.params.id]
    );
    if (r.affectedRows === 0) return res.status(404).json({ erro: "Veículo não encontrado" });
    res.json({ id: Number(req.params.id), ...req.body });
  } catch (e) { tratarErro(res, e); }
});

app.delete("/veiculos/:id", async (req, res) => {
  try {
    const [r] = await pool.query("DELETE FROM Veiculo WHERE id = ?", [req.params.id]);
    if (r.affectedRows === 0) return res.status(404).json({ erro: "Veículo não encontrado" });
    res.json({ mensagem: "Removido" });
  } catch (e) { tratarErro(res, e); }
});

// ============================================================
// FUNCIONARIO  (id, nome, cpf, cargo, id_filial)
// ============================================================
app.post("/funcionarios", async (req, res) => {
  try {
    const { nome, cpf, cargo, id_filial } = req.body;
    const [r] = await pool.query(
      "INSERT INTO Funcionario (nome, cpf, cargo, id_filial) VALUES (?, ?, ?, ?)",
      [nome, cpf, cargo, id_filial]
    );
    res.status(201).json({ id: r.insertId, ...req.body });
  } catch (e) { tratarErro(res, e); }
});

app.get("/funcionarios", async (req, res) => {
  try {
    const [linhas] = await pool.query("SELECT * FROM Funcionario");
    res.json(linhas);
  } catch (e) { tratarErro(res, e); }
});

app.put("/funcionarios/:id", async (req, res) => {
  try {
    const { nome, cpf, cargo, id_filial } = req.body;
    const [r] = await pool.query(
      "UPDATE Funcionario SET nome = ?, cpf = ?, cargo = ?, id_filial = ? WHERE id = ?",
      [nome, cpf, cargo, id_filial, req.params.id]
    );
    if (r.affectedRows === 0) return res.status(404).json({ erro: "Funcionário não encontrado" });
    res.json({ id: Number(req.params.id), ...req.body });
  } catch (e) { tratarErro(res, e); }
});

app.delete("/funcionarios/:id", async (req, res) => {
  try {
    const [r] = await pool.query("DELETE FROM Funcionario WHERE id = ?", [req.params.id]);
    if (r.affectedRows === 0) return res.status(404).json({ erro: "Funcionário não encontrado" });
    res.json({ mensagem: "Removido" });
  } catch (e) { tratarErro(res, e); }
});

// ============================================================
// LOCACAO  (id, datas..., valor_total, status_locacao,
//           id_cliente, id_veiculo, id_funcionario)
// ============================================================
app.post("/locacoes", async (req, res) => {
  try {
    const { data_locacao, data_retirada, data_prevista_devolucao, data_devolucao,
      valor_total, status_locacao, id_cliente, id_veiculo, id_funcionario } = req.body;
    const [r] = await pool.query(
      `INSERT INTO Locacao (data_locacao, data_retirada, data_prevista_devolucao, data_devolucao,
        valor_total, status_locacao, id_cliente, id_veiculo, id_funcionario)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [data_locacao, data_retirada, data_prevista_devolucao, data_devolucao || null,
       valor_total, status_locacao, id_cliente, id_veiculo, id_funcionario]
    );
    res.status(201).json({ id: r.insertId, ...req.body });
  } catch (e) { tratarErro(res, e); }
});

// READ com JOIN para mostrar nome do cliente, placa e funcionário
app.get("/locacoes", async (req, res) => {
  try {
    const [linhas] = await pool.query(
      `SELECT l.*, c.nome AS nome_cliente, v.placa AS placa_veiculo, f.nome AS nome_funcionario
       FROM Locacao l
       JOIN Cliente c     ON l.id_cliente     = c.id
       JOIN Veiculo v     ON l.id_veiculo     = v.id
       JOIN Funcionario f ON l.id_funcionario = f.id`
    );
    res.json(linhas);
  } catch (e) { tratarErro(res, e); }
});

app.put("/locacoes/:id", async (req, res) => {
  try {
    const { data_locacao, data_retirada, data_prevista_devolucao, data_devolucao,
      valor_total, status_locacao, id_cliente, id_veiculo, id_funcionario } = req.body;
    const [r] = await pool.query(
      `UPDATE Locacao SET data_locacao = ?, data_retirada = ?, data_prevista_devolucao = ?,
        data_devolucao = ?, valor_total = ?, status_locacao = ?,
        id_cliente = ?, id_veiculo = ?, id_funcionario = ? WHERE id = ?`,
      [data_locacao, data_retirada, data_prevista_devolucao, data_devolucao || null,
       valor_total, status_locacao, id_cliente, id_veiculo, id_funcionario, req.params.id]
    );
    if (r.affectedRows === 0) return res.status(404).json({ erro: "Locação não encontrada" });
    res.json({ id: Number(req.params.id), ...req.body });
  } catch (e) { tratarErro(res, e); }
});

app.delete("/locacoes/:id", async (req, res) => {
  try {
    const [r] = await pool.query("DELETE FROM Locacao WHERE id = ?", [req.params.id]);
    if (r.affectedRows === 0) return res.status(404).json({ erro: "Locação não encontrada" });
    res.json({ mensagem: "Removido" });
  } catch (e) { tratarErro(res, e); }
});

// ============================================================
const PORTA = process.env.PORT || 3000;
app.listen(PORTA, () => {
  console.log(`Servidor rodando em http://localhost:${PORTA}`);
});
