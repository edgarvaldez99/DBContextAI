"""Configura Vanna con un proveedor AI compatible con OpenAI y sirve la UI."""

import os

from openai import OpenAI  # type: ignore[import-not-found]
from vanna.legacy.chromadb import ChromaDB_VectorStore  # type: ignore
from vanna.legacy.flask import VannaFlaskApp
from vanna.legacy.openai import OpenAI_Chat  # type: ignore

from train import train_vanna

# Proveedor AI (cualquier API compatible con OpenAI)
ai_client = OpenAI(
    base_url=os.environ["OPENAI_API_BASE"],
    api_key=os.environ["OPENAI_API_KEY"],
)


# pylint: disable-next=too-few-public-methods
class VannaAI(ChromaDB_VectorStore, OpenAI_Chat):  # type: ignore[misc]
    """Vanna con ChromaDB como vector store y un LLM compatible con OpenAI."""

    def __init__(self, config=None):  # type: ignore[no-untyped-def]
        ChromaDB_VectorStore.__init__(self, config=config)
        OpenAI_Chat.__init__(self, client=ai_client, config=config)


vn = VannaAI(
    config={
        "model": os.environ.get("OPENAI_MODEL", "llama-3.3-70b-versatile"),
        "path": os.environ.get("CHROMA_PATH", "./chroma_data"),
    }
)

# Conectar a PostgreSQL
vn.connect_to_postgres(
    host=os.environ.get("DB_HOST", "localhost"),
    dbname=os.environ.get("DB_NAME", "ecommerce"),
    user=os.environ.get("DB_USER", "postgres"),
    password=os.environ.get("DB_PASSWORD", "postgres"),
    port=int(os.environ.get("DB_PORT", "5432")),
)

# Entrenar con DDL y contexto
train_vanna(vn)

# Iniciar servidor Flask (incluye <vanna-chat> web component)
app = VannaFlaskApp(
    vn,
    title="DBContextAI - ChatGPT sobre tu Base de Datos",
    subtitle="Pregúntale lo que quieras sobre los datos de e-commerce",
    show_training_data=False,
    allow_llm_to_see_data=True,
    logo="https://img.icons8.com/fluency/96/database.png",
    ask_results_correct=False,
)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)
