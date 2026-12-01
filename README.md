<div align="center">

# 🗂️ Del archivador al algoritmo

### Prototipo de Mesa de Partes Digital

Registrar · Validar · Derivar · Atender · Calificar · Dar seguimiento a expedientes

![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?logo=python&logoColor=white)
![Git](https://img.shields.io/badge/Control%20de%20versiones-Git%20%2B%20GitHub-F05032?logo=git&logoColor=white)
![Scrum](https://img.shields.io/badge/Gesti%C3%B3n-Scrum%20%2B%20Trello-0079BF?logo=trello&logoColor=white)
![Curso](https://img.shields.io/badge/Curso-CIIN1205P-0A66C2)
![Estado](https://img.shields.io/badge/Estado-En%20desarrollo-F5A623)

**Fundamentos de Programación (CIIN1205P) · Universidad Privada del Norte**

</div>

---

## 📑 Contenido

1. [Integrantes](#-integrantes)
2. [Contexto](#-contexto)
3. [Caso observado](#-caso-observado)
4. [Análisis: entradas, procesos y salidas](#-análisis-entradas-procesos-y-salidas)
5. [Funcionalidades](#-funcionalidades)
6. [Recorrido de un expediente](#-recorrido-de-un-expediente)
7. [Estructura del proyecto](#-estructura-del-proyecto)
8. [Cómo ejecutarlo](#-cómo-ejecutarlo)
9. [Gestión del proyecto con Scrum](#-gestión-del-proyecto-con-scrum)
10. [Trabajo con ramas en Git](#-trabajo-con-ramas-en-git)
11. [Protección de datos personales](#-protección-de-datos-personales)
12. [Referencias](#-referencias)

---

## 👥 Integrantes

| N.° | Nombre completo | Rama |
|:---:|---|---|
| 1 | Cesar Farid Cruz Cruces | `T1-Cruz-Cruces` |
| 2 | Josue David Mazuelos Valqui | `T1-Mazuelos-Valqui` |
| 3 | Kevin Hernan Astete Llancare | `T1-Astete-Llancare` |
| 4 | Andy Cristhofer Acosta Guillen | `T1-Acosta-Guillen` |
| 5 | Italo Angelo Olivares Martinez | `T1-Olivares-Martinez` |

> **Docente:** Percy Angel Pardo Zapata

---

## 🏛️ Contexto

La **Ley N.° 31170** obliga a las instituciones del Estado a implementar mesas de partes digitales con notificaciones electrónicas. Muchas entidades todavía registran sus trámites a mano.

| Alternativa | Obstáculo |
|---|---|
| Contratar un desarrollador | El 75 % de las empresas declara dificultades para cubrir vacantes tecnológicas (INEI, 2025) |
| Capacitar al personal | Un bootcamp intensivo cuesta cerca de S/ 19,000 por persona |
| Tercerizar el sistema | La oficina pierde el control del proyecto |

**Nuestra propuesta:** un prototipo propio que reemplace el registro manual por un sistema simple y funcional.

---

## 🔍 Caso observado

Observamos el recorrido real de una solicitud en la **Mesa de Partes Virtual de la Municipalidad Distrital de San Juan de Miraflores**.

```mermaid
flowchart LR
    A[Ciudadano llena<br/>el formulario] --> B[Envío confirmado<br/>estado Pendiente]
    B --> C[Se genera el N.° de<br/>expediente]
    C --> D[Administración<br/>Documentaria]
    D --> E[Gerencia<br/>competente]
    E --> F[Área responsable]
    F --> G[Hoja de ruta y<br/>reporte de derivación]
```

El prototipo reproduce este recorrido y agrega mejoras que el servicio observado no ofrecía: acceso con usuario y contraseña, prioridad y fecha límite, tiempos de trámite, calificación de la atención y hoja de ruta consultable por el ciudadano.

La bitácora fotográfica, la entrevista y los diagramas de flujo (AS-IS y TO-BE, en Bizagi) están en las carpetas de documentación del repositorio.

---

## 🧩 Análisis: entradas, procesos y salidas

| 📥 Entradas | ⚙️ Procesos | 📤 Salidas |
|---|---|---|
| Datos del ciudadano (DNI, nombre, correo, fecha de emisión del DNI) | Registrar y validar datos | Código de expediente (`E-1`, `E-2`, …) |
| Usuario y contraseña | Autenticar ciudadanos y trabajadores | Estado del trámite |
| Asunto, descripción y dirección | Generar código sin repetir | Hoja de ruta con fechas y áreas |
| Prioridad solicitada | Validar, derivar, atender y cerrar | Tiempo total del trámite |
| Acciones del personal (validar, derivar, devolver, atender) | Verificar urgencia y calcular fecha límite | Alertas de vencimiento |
| Calificación (1 a 10) y comentario | Buscar, ordenar y calificar | Listados ordenados y promedio de calificaciones |
| | Guardar y cargar en archivos JSON | Archivos con los registros |

---

## ✅ Funcionalidades

### Acceso y roles

- [x] Menú principal con estructuras de control: **Ciudadano**, **Trabajador municipal** y **Salir**
- [x] Registro de ciudadanos nuevos, con usuario y contraseña
- [x] Ingreso de ciudadanos registrados (3 intentos)
- [x] Ciudadanos antiguos pueden **crear su usuario y contraseña** verificando su DNI y su correo
- [x] Inicio de sesión de trabajadores por área: Mesa de Partes, gerencias y subgerencias

### Ciudadano

- [x] Registrar una solicitud (asunto, descripción, dirección y prioridad solicitada)
- [x] Consultar sus expedientes
- [x] **Editar** una solicitud mientras está pendiente de recepción
- [x] **Cancelar** una solicitud pendiente, con confirmación SI/NO
- [x] **Calificar la atención** (1 a 10) de un expediente cerrado y dejar un comentario de mejora
- [x] Ver la **hoja de ruta** de sus expedientes

### Mesa de Partes

- [x] Ver solicitudes pendientes y validarlas
- [x] Derivar expedientes a una gerencia
- [x] Buscar un expediente por código (con su hoja de ruta)
- [x] Ver expedientes devueltos por otras áreas
- [x] Ordenar expedientes por código o por prioridad
- [x] **Revisar la urgencia** de un expediente y asignar la prioridad oficial con justificación
- [x] Consultar vencimientos (próximos a vencer o vencidos)
- [x] Ver los tiempos de trámite

### Gerencias y subgerencias

- [x] Ver los expedientes del área
- [x] Recibir un expediente
- [x] Derivar a una subgerencia (gerencias que tienen subgerencias)
- [x] Iniciar la evaluación, registrar la atención y cerrar el expediente con una respuesta
- [x] Devolver un expediente por área incorrecta, indicando el motivo
- [x] Ver las calificaciones de los expedientes del área y su promedio

### Reglas y validaciones

| Dato | Regla |
|---|---|
| DNI | 8 dígitos numéricos |
| Correo | Formato válido (`usuario@dominio`) |
| Nombre y apellido | Solo letras |
| Usuario | De 4 a 20 caracteres, sin espacios |
| Contraseña | Mínimo 6 caracteres, con confirmación |
| Fecha de emisión del DNI | Formato válido y no futura (si no se registra, queda como "No registrada") |
| Código de expediente | Formato `E-número`, número positivo, sin repetirse |
| Calificación | Número entero entre 1 y 10 |
| Campos de texto | No pueden quedar vacíos |

### Prioridad y plazos

El ciudadano **solicita** una prioridad al registrar. Mesa de Partes la **verifica** y asigna la prioridad oficial, con una fecha límite:

| Prioridad | Plazo |
|---|:---:|
| Normal | 7 días |
| Urgente | 3 días |
| Muy urgente | 1 día |

### Persistencia y compatibilidad

- [x] Los datos se guardan en archivos JSON (`ciudadanos`, `expedientes`, `trabajadores`, `areas`) y se cargan al iniciar
- [x] Los expedientes antiguos, sin los campos nuevos, se siguen leyendo sin errores (valores por defecto)

---

## 🔄 Recorrido de un expediente

```mermaid
flowchart TD
    A([Pendiente de recepción]) -->|Ciudadano edita| A
    A -->|Ciudadano cancela| X([Cancelado])
    A -->|Mesa de Partes valida| B([Validado])
    B -->|Mesa de Partes deriva| C([Derivado a gerencia])
    C -->|Gerencia recibe| D([Recibido en gerencia])
    D -->|Deriva a subgerencia| E([Derivado a subgerencia])
    E -->|Subgerencia recibe| F([Recibido en subgerencia])
    D -->|Inicia evaluación| G([En evaluación])
    F -->|Inicia evaluación| G
    G -->|Registra atención| H([Atendido])
    H -->|Emite respuesta| I([Cerrado])
    I -->|Ciudadano califica| J([Calificado 1 a 10])
    C -->|Área incorrecta| R([Devuelto a Mesa de Partes])
    D -->|Área incorrecta| R
    F -->|Área incorrecta| R
    G -->|Área incorrecta| R
    R -->|Mesa de Partes deriva de nuevo| C
```

Cada cambio de estado agrega un **paso a la hoja de ruta** del expediente, con su número, fecha y hora, área responsable, estado y detalle. En una devolución, el detalle guarda el motivo.

---

## 📁 Estructura del proyecto

```
Fundamentos-de-Programacion-Grupo07-Desafio-EF/
├── Mesa_de_Partes/
│   ├── main.py               # menú principal, registro y acceso de ciudadanos
│   ├── acceso.py             # inicio de sesión de trabajadores y menú por área
│   ├── menu_ciudadano.py     # menú del ciudadano
│   ├── menu_mesa_partes.py   # menú de Mesa de Partes
│   ├── menu_gerencias.py     # menús de gerencias y subgerencias
│   ├── operaciones.py        # registrar, editar, cancelar, calificar, derivar, prioridad
│   ├── hoja_ruta.py          # pasos de la hoja de ruta y días transcurridos
│   ├── validaciones.py       # validación de datos
│   ├── almacenamiento.py     # lectura y escritura de archivos JSON
│   ├── estado.py             # listas y estados compartidos
│   ├── persona.py            # clase Persona
│   ├── ciudadano.py          # clase Ciudadano (hereda de Persona)
│   ├── trabajador.py         # clase Trabajador (hereda de Persona)
│   ├── expediente.py         # clase Expediente
│   ├── subgerencia.py        # clase Subgerencia
│   └── datos/                # archivos de datos (solo datos ficticios)
├── Diagrama de Flujo/        # AS-IS y TO-BE (Bizagi)
├── Doc/                      # documentación
├── evidencias/               # bitácora y capturas
└── README.md
```

### Diseño del programa

- **Programación orientada a objetos:** `Ciudadano` y `Trabajador` heredan de `Persona`. `Expediente` y `Subgerencia` son clases independientes.
- **Compatibilidad con datos antiguos:** los atributos nuevos tienen valores por defecto y se leen con `.get(...)`, así un archivo JSON anterior no genera errores.
- **Un archivo por responsabilidad:** menús, operaciones, validaciones y almacenamiento están separados.

---

## ▶️ Cómo ejecutarlo

**Requisitos:** Python 3.10 o superior.

```bash
git clone https://github.com/faridcr/Fundamentos-de-Programacion-Grupo07-Desafio-EF.git
cd Fundamentos-de-Programacion-Grupo07-Desafio-EF/Mesa_de_Partes
python main.py
```

### Cuentas de demostración

Los datos de prueba son **ficticios**. Para el personal municipal hay cuentas de ejemplo en `datos/trabajadores.json`:

| Área | Usuario | Contraseña |
|---|---|---|
| Mesa de Partes | `mesa` | `mesa123` |
| Gestión Ambiental | `g1` | `demo123` |
| Limpieza Pública (subgerencia) | `s1` | `demo123` |
| Seguridad Ciudadana y Vial | `g2` | `demo123` |

Un ciudadano nuevo se registra desde el menú **Ciudadano → Registrar nuevo ciudadano**.

### Prueba rápida

1. Registrar un ciudadano y una solicitud con prioridad.
2. Entrar como `mesa`: validar, revisar la urgencia y derivar a una gerencia.
3. Entrar como el trabajador del área: recibir, evaluar, atender y cerrar.
4. Volver como ciudadano: calificar la atención y ver la hoja de ruta.

---

## 📋 Gestión del proyecto con Scrum

Organizamos el trabajo en un tablero de **Trello**, con estas columnas:

`Product Backlog` → `Sprint Backlog` → `Doing` → `QA` → `UAT` → `Done` → `PRO`

### Cada historia de usuario (tarjeta) incluye

| Sección | Contenido |
|---|---|
| Título | Nombre de la historia con sus **puntos de historia** entre paréntesis, por ejemplo `(3)` (escala Fibonacci) |
| Rol | Quién usa la función (ciudadano, personal de Mesa de Partes, gerencia) |
| Descripción | "Como… quiero… para…" |
| Criterios de aceptación (P.O.) | Lo que el Product Owner debe ver cumplido |
| Escenarios de prueba (Q.A.) | Casos que se prueban antes de aprobar |
| Actividades de desarrollo | Pasos técnicos; se hace **un commit por actividad** |

### Cómo avanza una tarjeta

1. Quien la desarrolla trabaja en su rama y marca las actividades.
2. Otro integrante hace la revisión **QA** con los escenarios de prueba.
3. En **UAT** se comprueban los criterios de aceptación como usuario final.
4. Con la aprobación, se abre el *pull request* y se fusiona a `main`.
5. La tarjeta pasa a **Done**, con un comentario del resultado.

---

## 🌿 Trabajo con ramas en Git

Trabajamos con **una rama por integrante** (y ramas por tarjeta cuando conviene) y nadie hace commit directo a `main`. Así practicamos el flujo de equipo: crear ramas, hacer *pull requests*, fusionar (*merge*) y resolver conflictos.

### Ramas del repositorio

| Rama | Uso |
|---|---|
| `main` | Versión estable del proyecto. Solo recibe cambios por *pull request* |
| `T1-Apellido-Apellido` | Rama de trabajo de cada integrante (ver tabla de integrantes) |
| `T1-Apellido-Descripcion` | Rama de una tarjeta concreta, por ejemplo `T1-Cruz-Cruces-Editar-Solicitud` |

### Flujo de trabajo

```mermaid
flowchart LR
    A[git pull<br/>origin main] --> B[git checkout<br/>mi rama]
    B --> C[Trabajar y<br/>hacer commits]
    C --> D[git pull origin main<br/>resolver conflictos]
    D --> E[git push<br/>origin mi rama]
    E --> F[Pull Request<br/>hacia main]
    F --> G{¿QA y UAT<br/>aprobados?}
    G -- Sí --> H[Merge a main]
    G -- No --> C
    H --> A
```

### Paso a paso

```bash
# 1. Traer lo último de main
git checkout main
git pull origin main --no-edit

# 2. Ir a mi rama y ponerla al día con main
git checkout T1-Apellido-Apellido
git pull origin main --no-edit

# 3. Trabajar, guardar y subir
git add archivo.py
git commit -m "Agrega validación de DNI"
git push origin T1-Apellido-Apellido

# 4. Abrir un Pull Request en GitHub (mi rama → main)
```

> ⚠️ **Antes de cada commit o de cambiar de rama:** las pruebas modifican los archivos de `datos/`. Descártalos con `git restore Mesa_de_Partes/datos/` para no subir datos de prueba. Si estás en medio de un merge, hazlo **después** del commit.

### ⚔️ Cómo resolver un conflicto

Un conflicto aparece cuando dos personas editan **la misma línea** (o zonas vecinas) del mismo archivo. Git marca el archivo así:

```
<<<<<<< HEAD
Texto de mi rama
=======
Texto que viene de main
>>>>>>> main
```

1. Abrir el archivo y decidir qué versión se queda. Casi siempre conviene **conservar lo de ambos lados**: cada rama agrega funciones distintas.
2. Borrar las tres líneas de marcas: `<<<<<<<`, `=======` y `>>>>>>>`.
3. Comprobar que no quedaron marcas (buscar `<<<<<<<` en todo el proyecto) y que no hay claves ni funciones repetidas.
4. Probar que el programa compila y funciona:

```bash
cd Mesa_de_Partes
python -m py_compile *.py
python main.py
```

5. Marcar el archivo como resuelto y cerrar el merge:

```bash
git add archivo.py
git commit -m "Resuelve conflictos al fusionar main en T1-Apellido-Apellido"
git restore Mesa_de_Partes/datos/
git push origin T1-Apellido-Apellido
```

> 💡 Si el conflicto se complica, `git merge --abort` cancela el merge y vuelve al estado anterior sin perder nada. Si Git abre un editor (Vim) al hacer el merge, pulsa `Esc` y escribe `:wq`.

### Reglas del equipo

| ✔️ Hacer | ❌ Evitar |
|---|---|
| Traer `main` antes de empezar a trabajar | Hacer commit directo a `main` |
| Hacer commits pequeños con mensajes claros (uno por actividad) | Mensajes como `cambios` o `arreglo` |
| Revisar el Pull Request de otro integrante | Aprobar sin leer el código |
| Avisar al grupo antes de editar un archivo ajeno | Fusionar varios Pull Requests a la vez |
| Descartar los datos de prueba antes de subir | Subir `datos/*.json` modificados por pruebas o `__pycache__` |
| Fusionar `main` en tu rama y probar antes del PR | Pegar código de conflicto sin revisar que no se pierdan funciones |

### Comandos útiles

| Comando | Para qué sirve |
|---|---|
| `git status` | Ver qué archivos cambiaron |
| `git branch` | Ver en qué rama estoy |
| `git fetch --all` | Descargar las ramas del repositorio remoto |
| `git branch -r --merged origin/main` | Ver qué ramas ya están fusionadas en `main` |
| `git log --oneline --graph` | Ver el historial con las ramas |
| `git diff` | Ver los cambios sin guardar |
| `git checkout --merge archivo.py` | Volver a generar el conflicto de un archivo durante un merge |
| `git restore Mesa_de_Partes/datos/` | Descartar los datos de prueba |
| `git merge --abort` | Cancelar un merge con conflicto |

---

## 🔒 Protección de datos personales

El prototipo se prueba únicamente con **datos ficticios**. No se publican DNI, nombres ni cuentas reales tomados de la observación de campo. Las capturas de pantalla que se incluyen en la documentación tienen los datos personales cubiertos.

---

## 📚 Referencias

- Congreso de la República del Perú (2021). *Ley N.° 31170, Ley que dispone la implementación de mesas de partes digitales y notificaciones electrónicas*.
- Presidencia del Consejo de Ministros (2018). *Decreto Legislativo N.° 1412, Ley de Gobierno Digital*.
- Joyanes Aguilar, L. (2020). *Fundamentos de programación*. McGraw-Hill.

---

<div align="center">

Proyecto de **Fundamentos de Programación (CIIN1205P)** · Grupo 07

</div>
