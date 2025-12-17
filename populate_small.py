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

try:
    conn.autocommit = False

    # Carreras
    for _ in range(5):
        cur.execute(
            "INSERT INTO carreras (nombre, duracion_semestres) VALUES (%s, %s)",
            (fake.job(), 9)
        )

    # Profesores
    for _ in range(10):
        cur.execute(
            "INSERT INTO profesores (nombre, correo, especialidad) VALUES (%s, %s, %s)",
            (fake.name(), fake.email(), fake.word())
        )

    # Estudiantes
    for i in range(50):
        cur.execute(
            """
            INSERT INTO estudiantes (matricula, nombre, correo, fecha_nacimiento, id_carrera)
            VALUES (%s, %s, %s, %s, %s)
            """,
            (f"2023{i}", fake.name(), fake.email(), fake.date_of_birth(), 1)
        )

    conn.commit()
    print("Poblado leve completado")

except Exception as e:
    conn.rollback()
    print("Error:", e)

finally:
    cur.close()
    conn.close()
