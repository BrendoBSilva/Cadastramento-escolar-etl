import pandas as pd
from db_connection import get_connection

def extract_matriculas():
    query = """
        SELECT 
            a.id_aluno,
            a.nome AS aluno,
            c.nome AS curso,
            m.data_matricula
        FROM matricula m
        JOIN aluno a ON m.id_aluno = a.id_aluno
        JOIN cursos c ON m.id_curso = c.id_curso;
    """

    conn = get_connection()

    if conn is None:
        raise RuntimeError("Erro na conexão com o banco")

    df = pd.read_sql(query, conn)
    conn.close()
    return df


if __name__ == "__main__":
    df = extract_matriculas()
    print(df.head())
    print("Total de registros:", len(df))


