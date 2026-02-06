Pipeline ETL – Cadastramento Escolar

Objetivo

Este projeto implementa uma pipeline de dados (ETL) em Python para simular o processo de cadastramento escolar, extraindo dados de um banco MySQL, transformando-os conforme regras de negócio e carregando o resultado em um arquivo estruturado para análise.

O projeto foi desenvolvido com foco em boas práticas de dados, organização de código e uso realista de SQL + Python.

Arquitetura da Pipeline (ETL)
MySQL (escola_portfolio)
        ↓
     extract.py
        ↓
    transform.py
        ↓
      load.py
        ↓
dados_matriculas_tratados.csv

 Tecnologias Utilizadas

Python 3

Pandas

MySQL

mysql-connector-python

Git & GitHub

Arquitetura ETL

Estrutura do Projeto
cadastramento-alunos-etl/
│
├── extract.py          # Extração dos dados do MySQL
├── transform.py        # Limpeza e transformação dos dados
├── load.py             # Execução da pipeline e carga final
├── db_connection.py    # Conexão com o banco de dados
├── dados_matriculas_tratados.csv
├── requirements.txt
└── README.md
🔄 Etapas da Pipeline
1️⃣ Extract (Extração)

Conecta ao banco MySQL

Executa consulta SQL com JOIN entre tabelas

Retorna os dados em um DataFrame Pandas

Colunas extraídas:

id_aluno

aluno

curso

data_matricula

Transform (Transformação)

Renomeia colunas para padrão analítico

Remove registros nulos

Cria a coluna ano_matricula

Organiza os dados para consumo analítico

Exemplo de saída:

id_aluno | nome_aluno | curso | data_matricula | ano_matricula
3️⃣ Load (Carga)

Salva os dados tratados em arquivo CSV

Pronto para uso em:

Power BI

Excel

Dashboards

Data Warehouse

▶️ Como Executar o Projeto
1️⃣ Clonar o repositório
git clone https://github.com/SEU_USUARIO/cadastramento-alunos-etl.git
cd cadastramento-alunos-etl
2️⃣ Criar ambiente virtual (opcional)
python -m venv .venv
.venv\Scripts\activate
3️⃣ Instalar dependências
pip install -r requirements.txt
4️⃣ Configurar o banco MySQL

Criar o banco escola_portfolio

Executar o script SQL de criação das tabelas

Inserir os dados de exemplo

5️⃣ Executar a pipeline
python load.py

O arquivo dados_matriculas_tratados.csv será gerado automaticamente.


Autor

Brendo Barbosa Silva
Estudante de Análise e Desenvolvimento de Sistemas e Ciência de dados
Foco em Dados, Automação e Engenharia de Dados. 
