"""
Endpoint de salud para verificar si la API está arriba.
"""
from flask import Blueprint, jsonify

health_bp = Blueprint('health', __name__, url_prefix='/api/health')

@health_bp.route('/')
def check_health():
    """
    Endpoint base de salud
    """
    return jsonify({
        'success': True,
        'message': 'API Comunitaria Dolores Hidalgo funcionando correctamente',
        'status': 'OK'
    }), 200

@health_bp.route('/ping')
def ping():
    """
    Endpoint simple de ping
    """
    return jsonify({'message': 'pong'}), 200
