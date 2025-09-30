from flask import Flask, render_template, request
import os
import platform
from datetime import datetime
import getpass

app = Flask(__name__)

@app.route('/')
def index():
    try:
        usuario = getpass.getuser()
    except Exception:
        usuario = 'Usuario Desconocido'
    
    try:
        sistema_operativo = f"{platform.system()} {platform.release()}"
    except Exception:
        sistema_operativo = 'Sistema Desconocido'
        
    ip_cliente = request.remote_addr
    
    fecha_hora = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    ruta = os.getcwd()
    
    return render_template(
        'index.html',
        so=sistema_operativo,
        fecha_hora=fecha_hora,
        ruta=ruta,
        usuario=usuario,
        ip_cliente=ip_cliente
    )

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
