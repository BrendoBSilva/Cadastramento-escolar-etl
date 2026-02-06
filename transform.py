import pandas as pd
from extract import extract_matriculas

def transform_matriculas(df):
    print("🔄 Iniciando transformação")
    print("Colunas recebidas:", df.columns)

    # 🔁 Padronização de nomes
    df = df.rename(columns={
        "aluno": "nome_aluno",
        "curso": "nome_curso"
    })

    # ✅ Remover registros incompletos
    df = df.dropna(subset=["nome_aluno", "nome_curso", "data_matricula"])

    # ✨ Padronizar textos
    df["nome_aluno"] = df["nome_aluno"].str.title()
    df["nome_curso"] = df["nome_curso"].str.upper()

    # 📅 Converter data
    df["data_matricula"] = pd.to_datetime(df["data_matricula"])

    # ➕ Coluna derivada
    df["ano_matricula"] = df["data_matricula"].dt.year

    print("✅ Transformação concluída")
    print(df.head())

    return df


if __name__ == "__main__":
    df = extract_matriculas()
    df_tratado = transform_matriculas(df)
