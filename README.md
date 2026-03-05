# 🏺 API Comunitaria Dolores Hidalgo

¡Bienvenido al proyecto **API Comunitaria Dolores Hidalgo**! 

Esta es una API RESTful profesional construida con **Python** y **Flask**, diseñada siguiendo el estándar de Backend as a Service (BaaS) y Arquitectura de Capas. El propósito principal de este sistema es gestionar y exponer un catálogo de los valiosos artesanos locales, permitiendo listar, buscar, crear, modificar y eliminar perfiles.

---

## 🌟 Características Principales

- **Arquitectura N-Capas:** Rutas (Controladores), Servicios (Lógica de Negocios) y Repositorios (Acceso a Datos) completamente separados.
- **Entorno Virtual (`venv`):** Aislamiento seguro de dependencias de Python.
- **Validación de Datos (Schemas):** "Aduanas" estrictas que rechazan peticiones con formato incorrecto antes de procesarlas.
- **Manejo Centralizado de Errores:** Respuestas JSON limpias para errores `404`, `400` y `500`. No más páginas rojas de error de Flask.
- **Pruebas Automatizadas:** Scripts para evaluar la integridad y funcionamiento de todos los endpoints.
- **Configuración Profesional (`.env`):** Diferentes entornos de ejecución (`development`, `production`, `test`).
- **Preparado para Docker y Base de Datos (SQL):** Archivos `docker-compose` listos para levantar PostgreSQL localmente.

---

## 🚀 Cómo Iniciar el Proyecto (Desarrollo Local)

Sigue estos pasos para arrancar el servidor en tu computadora de desarrollo:

### 1. Instalación Rápida (Solo la primera vez)
Simplemente entra a la carpeta desde PowerShell y ejecuta nuestro instalador automático. Este script validará tu instalación de Python, creará el entorno virtual y descargará todo lo necesario:

```powershell
.\scripts\bootstrap.ps1
```

### 2. ¡Encender el Servidor! 🟢
Para encender la API, abre tu terminal y usa nuestro script de desarrollo. 

```powershell
.\scripts\dev.ps1
```
> El servidor se iniciará en `http://localhost:5000/`. Mientras la consola esté ocupada, el servidor estará escuchando.

### 3. Apagar el Servidor 🔴
Ve a la terminal donde está corriendo el servidor y presiona las teclas:
**`Ctrl` + `C`**
> Esto detendrá la aplicación y te liberará la línea de comandos para que puedas seguir trabajando.

---

## 🧪 Cómo Probar la API

Para probar si todo está funcionando correctamente, puedes ejecutar nuestro script automatizado que simulará ser un cliente web haciendo peticiones HTTP:

**(Asegúrate de tener el servidor encendido en OTRA terminal usando el Paso 2)**
```powershell
.\venv\Scripts\python.exe scripts\test_client.py
```

O bien, puedes consultar directamente la API en tu navegador web:
- **Salud del Sistema:** [http://localhost:5000/api/health/](http://localhost:5000/api/health/)
- **Lista de Artesanos:** [http://localhost:5000/api/artesanos/](http://localhost:5000/api/artesanos/)

---

## 📁 Estructura del Código

```text
api_comunitaria_dolores/
├── app/                        # Corazón de la Aplicación
│   ├── config.py               # Variables de entorno y configuraciones
│   ├── docs/                   # Documentación de Endpoints
│   ├── exceptions/             # Errores API personalizados
│   ├── middleware/             # Middlewares (ej. Logs de peticiones)
│   ├── models/                 # Modelos de base de datos e interfaces
│   ├── repositories/           # Implementación de conexión a DB (RAM actual)
│   ├── routes/                 # Blueprints (Controladores URL)
│   ├── schemas/                # Validadores de datos de Entrada/Salida
│   └── services/               # Lógica del negocio
├── docker/                     # Scripts SQL listos para la próxima fase
├── logs/                       # Historial de eventos guardados
├── requirements/               # Dependencias de Python divididas
├── scripts/                    # Scripts de Powershell (Automatización)
├── .env.example                # Plantilla de variables seguras
├── docker-compose.yml          # Estructura de contenedores para DB
└── run.py                      # Llave maestra que arranca el entorno
```

---

> **Nota para la próxima etapa:** Actualmente el repositorio de artesanos opera en **modo simulado en memoria** (`app/models/dummy_data.py`). La arquitectura está lista para que en la próxima fase escolar solo se configure SQLAlchemy y el código empiece a conectarse a PostgreSQL mediante Docker, **¡sin tener que reescribir ni rutas ni servicios!**
