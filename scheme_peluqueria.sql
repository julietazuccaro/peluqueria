CREATE TABLE clientes(
    cliente_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    apellido VARCHAR(20) NOT NULL,
    dni INTEGER NOT NULL,
    celular INTEGER NOT NULL
);

CREATE TABLE razas(
    raza_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL
);

CREATE TABLE tamanos(
    tamano_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    descripcion VARCHAR(200)
);

CREATE TABLE mantos(
    manto_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    descripcion VARCHAR(200)
);

CREATE TABLE perros(
    perro_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    peso REAL NOT NULL,
    edad INTEGER NOT NULL,
    fecha_registro DATE NOT NULL DEFAULT CURRENT_DATE,
    comentario VARCHAR(500),
    cliente_id INTEGER NOT NULL REFERENCES clientes(cliente_id),
    raza_id INTEGER NOT NULL REFERENCES razas(raza_id),
    tamano_id INTEGER NOT NULL REFERENCES tamanos(tamano_id),
    manto_id INTEGER NOT NULL REFERENCES mantos(manto_id)
);

CREATE TABLE servicios(
    servicio_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    descripcion VARCHAR(200)
);

CREATE TABLE shampoos(
    shampoo_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    descripcion VARCHAR(200)
);

CREATE TABLE turnos(
    turno_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fecha DATE NOT NULL DEFAULT CURRENT_DATE,
    monto_total REAL NOT NULL,
    servicio_id INTEGER NOT NULL REFERENCES servicios(servicio_id),
    perro_id INTEGER NOT NULL REFERENCES perros(perro_id)
);


CREATE TABLE detalles_shampoo(
    detalles_shampoo_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shampoo_id INTEGER NOT NULL REFERENCES shampoos(shampoo_id),
    turno_id INTEGER NOT NULL REFERENCES turnos(turno_id)
);