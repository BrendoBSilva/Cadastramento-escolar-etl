from pip._internal.cli.cmdoptions import python

import mysql.connector

conexao = mysql.connector.connect(
    host="localhost",
    user="root",
    password="I6x8h5c9@",
    database="escola_portfolio"
)

cursor = conexao.cursor()

print("Conectado ao MySQL com sucesso!")

query = """
SELECT
    a.nome AS aluno,
    c.nome AS curso,
    m.data_matricula
FROM matricula m
JOIN aluno a ON m.id_aluno = a.id_aluno
JOIN cursos c ON m.id_curso = c.id_curso
"""

cursor.execute(query)
resultados = cursor.fetchall()

for linha in resultados:
    print(linha)

cursor.callproc(
    'sp_matricular_aluno',
    (1, 3, '2025-04-01')
)

conexao.commit()
print("Matrícula realizada com sucesso!")







