from transform import transform_matriculas
from extract import extract_matriculas

def load_csv(df, caminho="dados_matriculas_tratados.csv"):
    df.to_csv(caminho, index=False, encoding="utf-8")
    print(f"📁 Arquivo salvo com sucesso em: {caminho}")


if __name__ == "__main__":
    df = extract_matriculas()
    df_tratado = transform_matriculas(df)
    load_csv(df_tratado)

