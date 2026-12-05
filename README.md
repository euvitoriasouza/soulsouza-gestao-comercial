# 📊 SoulSouza Gestão Comercial

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-336791?style=for-the-badge&logoColor=white)

## 📌 Sobre o projeto

O SoulSouza Gestão Comercial é um Projeto Integrador do curso Técnico em Análise e Desenvolvimento de Sistemas do Senac.

A ideia surgiu a partir de uma necessidade observada no ambiente profissional: facilitar o acompanhamento de metas, resultados e indicadores comerciais.

## 🎯 Objetivo

Centralizar informações comerciais e facilitar o acompanhamento do desempenho dos vendedores.

## 🗄️ Estrutura do banco de dados

O banco de dados relacional é composto por quatro tabelas:

- **Vendedor:** cadastro dos vendedores.
- **Indicador:** cadastro dos indicadores comerciais.
- **Meta:** definição das metas por vendedor e indicador.
- **Resultado:** registro dos resultados acumulados.
- 
## 📐 Diagrama Entidade-Relacionamento (DER)

O diagrama apresenta a estrutura do banco de dados, suas entidades, atributos e relacionamentos.

![Diagrama Entidade-Relacionamento](modelo-er.png)

### Relacionamentos

- Vendedor → Meta (1:N)
- Indicador → Meta (1:N)
- Meta → Resultado (1:N)

## 🛠️ Tecnologias utilizadas

- MySQL
- MySQL Workbench
- SQL

## 📚 Conhecimentos aplicados

- Modelagem de banco de dados relacional
- Chaves primárias e estrangeiras
- Integridade referencial
- Restrições de unicidade
- Operações CRUD (INSERT, SELECT, UPDATE e DELETE)

## 🚧 Status do projeto

Em desenvolvimento.

Etapa de estruturação do banco de dados e operações básicas SQL concluída.

## ⚠️ Observações

Os nomes, metas e resultados utilizados são fictícios. As marcas mencionadas possuem finalidade exclusivamente ilustrativa e acadêmica.

**Atenção:** o script utiliza DROP DATABASE, que exclui o banco de dados existente. Execute apenas em ambiente de testes.

---

### 👩‍💻 Desenvolvido por

Vitória Souza — Estudante de Análise e Desenvolvimento de Sistemas | Senac.
