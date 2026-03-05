"""
Extensiones de Flask centralizadas.
Patrón: Inicialización diferida para evitar dependencias circulares.
"""
from flask import Flask
from typing import Optional

# Aquí importaremos extensiones futuras (SQLAlchemy, etc.)
# db = SQLAlchemy()
# jwt = JWTManager()
# migrate = Migrate()

def configure_extensions(app: Flask) -> None:
    """
    Configura todas las extensiones de Flask.
    
    Args:
        app: Instancia de la aplicación Flask
    """
    # Ejemplo de configuración futura:
    # db.init_app(app)
    # jwt.init_app(app)
    # migrate.init_app(app, db)
    
    # Por ahora, solo log que las extensiones están listas
    app.logger.debug("Extensiones configuradas correctamente")
