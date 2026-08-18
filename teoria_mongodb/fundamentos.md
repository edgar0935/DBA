# Investigación Teórica: Fundamentos de MongoDB y NoSQL

## 1. ¿Qué es una base de datos no relacional y qué es MongoDB?
* **Base de datos no relacional (NoSQL):** Es un sistema de almacenamiento que no utiliza el esquema rígido de tablas, filas y columnas tradicional. No requiere claves foráneas obligatorias ni estructuras estrictas para guardar la información.
* **MongoDB:** Es uno de los gestores NoSQL más populares del mercado. Se basa en el modelo orientado a documentos, guardando la información en un formato muy flexible similar a JSON (técnicamente denominado BSON).


## 2. Conceptos Clave: Colección, Documento y Campo
Para entender MongoDB, es útil comparar sus elementos con el mundo relacional:

* **Colección:** Es el equivalente a una *tabla*. Es el contenedor donde se agrupa un conjunto de documentos similares (por ejemplo, la colección `videojuegos`).
* **Documento:** Es el equivalente a un *registro* o *fila*. Es la unidad básica de datos guardada en formato JSON dentro de una colección.
* **Campo:** Es el equivalente a una *columna*. Representa el par clave-valor dentro de un documento (por ejemplo, `"titulo": "Halo Infinite"`).


## 3. Diferencias Principales: Tabla Relacional vs Colección de Documentos

| Característica    | Tabla Relacional (PostgreSQL)                      |                    Colección de Documentos (MongoDB)              |
| **Estructura**    | Esquema rígido y fijo (definido previamente).      |        Esquema dinámico y flexible (varía por documento).         |
| **Relaciones**    | Manejo estricto con `FOREIGN KEY` y `JOIN`.        |  Datos embebidos dentro del mismo documento o referencias libres. |
| **Escalabilidad** | Principalmente vertical (requiere mayor hardware). | Horizontal (se distribuye fácilmente entre varios servidores). |


## 4. Ventajas y Limitaciones de MongoDB

### Ventajas:
1. **Flexibilidad de datos:** Se pueden agregar campos nuevos a un documento sin modificar la estructura de toda la base de datos ni afectar los datos existentes.
2. **Excelente velocidad de lectura:** Al tener la información relacionada dentro del mismo documento, evita realizar uniones complejas (`JOIN`), acelerando la respuesta del sistema.

### Limitaciones:
1. **Consistencia transaccional más compleja:** No maneja las reglas ACID de forma tan estricta como PostgreSQL por defecto.
2. **Mayor uso de memoria:** Como la información suele duplicarse para evitar consultas complejas, el almacenamiento en disco puede ser más alto.


## 5. ¿Cuándo conviene usar PostgreSQL y cuándo MongoDB?
* **PostgreSQL:** Conviene en sistemas transaccionales donde la integridad de los datos es crítica, como inventarios, finanzas, cobros y sistemas contables donde cada centavo debe cuadrar.
* **MongoDB:** Conviene en sistemas de alto rendimiento con datos que cambian constantemente o no tienen una estructura fija, como redes sociales, carritos de compra, blogs y sistemas de recomendación.


## 6. Aplicación al Proyecto GameZone
Dentro del sistema de nuestra tienda de videojuegos **GameZone**, MongoDB convendría para almacenar el **Catálogo extendido de productos y las Reseñas de los usuarios**.

* **¿Por qué?:** Un juego de PC requiere campos específicos (procesador, tarjeta de video, RAM), mientras que una tarjeta de regalo digital o una consola requieren campos totalmente diferentes. MongoDB permite guardar todas estas variables en la misma colección sin crear columnas vacías (`NULL`).


## 7. Ejemplo de un Registro del Proyecto en formato JSON

A continuación se muestra cómo se representaría un videojuego dentro de MongoDB:

```json
{
  "_id": "00012",
  "titulo": "The Legend of Zelda: Tears of the Kingdom",
  "precio": 69.99,
  "stock": 15,
  "categoria": "Aventura",
  "plataformas": ["Nintendo Switch"],
  "especificaciones": {
    "tamano_gb": 16.3,
    "jugadores": 1
  },
  "resenas": [
    {
      "usuario": "Carlos_Mtz",
      "calificacion": 5,
      "comentario": "Excelente juego, llego a tiempo."
    }
  ]
}