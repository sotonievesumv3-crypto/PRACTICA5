import psycopg2
from faker import Faker

fake = Faker()

conn = psycopg2.connect(
    host="db",
    database="academico",
    user="postgres",
    password="postgres"
)
cur = conn.cursor()

estudiantes = [
    (f"2024{i}", fake.name(), fake.email(), fake.date_of_birth(), 1)
    for i in range(5000)
]

cur.executemany(
    """
    INSERT INTO estudiantes (matricula, nombre, correo, fecha_nacimiento, id_carrera)
    VALUES (%s, %s, %s, %s, %s)
    """,
    estudiantes
)

conn.commit()
print("Poblado moderado completado")
cur.close()
conn.close()
