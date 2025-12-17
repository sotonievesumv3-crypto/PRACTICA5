import psycopg2
import io
from faker import Faker

fake = Faker()

conn = psycopg2.connect(
    host="db",
    database="academico",
    user="postgres",
    password="postgres"
)
cur = conn.cursor()

buffer = io.StringIO()

for i in range(100000):
    buffer.write(
        f"2025{i},{fake.name()},{fake.email()},{fake.date_of_birth()},1\n"
    )

buffer.seek(0)

cur.copy_from(
    buffer,
    'estudiantes',
    sep=',',
    columns=('matricula', 'nombre', 'correo', 'fecha_nacimiento', 'id_carrera')
)

conn.commit()
print("Poblado masivo completado")
cur.close()
conn.close()
