from flask import Flask, request, jsonify
from conexion import conectar
import json
from datetime import datetime

app = Flask(__name__)


@app.route("/")
def inicio():
    return "API Firma de Abogados funcionando"


@app.route("/login", methods=["POST"])
def login():
    datos = request.get_json()
    usuario = datos["usuario"]
    clave = datos["contrasena"]
    con = conectar()
    cur = con.cursor()
    cur.execute("SELECT id_usuario, usuario, nombre FROM usuarios WHERE usuario = %s AND contrasena = %s", (usuario, clave))
    res = cur.fetchall()
    cur.close()
    con.close()
    if len(res) == 0:
        return jsonify({"mensaje": "usuario o contrasena incorecta"}), 401
    return jsonify({"mensaje": "login correcto", "id_usuario": res[0][0], "nombre": res[0][2]})


@app.route("/aseguradoras", methods=["GET"])
def ver_aseguradoras():
    con = conectar()
    cur = con.cursor(dictionary=True)
    cur.execute("SELECT * FROM aseguradoras")
    lista = cur.fetchall()
    cur.close()
    con.close()
    return jsonify(lista)


@app.route("/aseguradoras", methods=["POST"])
def crear_aseguradora():
    datos = request.get_json()
    con = conectar()
    cur = con.cursor()
    cur.execute("INSERT INTO aseguradoras (nombre, telefono) VALUES (%s, %s)", (datos["nombre"], datos["telefono"]))
    con.commit()
    nuevo = cur.lastrowid
    cur.close()
    con.close()
    return jsonify({"mensaje": "Aseguradora creada", "id": nuevo}), 201


@app.route("/tipos_caso", methods=["GET"])
def ver_tipos():
    conn = conectar()
    cursor = conn.cursor()
    cursor.execute("SELECT * FROM tipos_caso")
    filas = cursor.fetchall()
    tipos = []
    for f in filas:
        t = {}
        t["id_tipo"] = f[0]
        t["nombre"] = f[1]
        tipos.append(t)
    cursor.close()
    conn.close()
    return jsonify(tipos)


@app.route("/tipos_caso", methods=["POST"])
def crear_tipo():
    datos = request.get_json()
    conn = conectar()
    cursor = conn.cursor()
    cursor.execute("INSERT INTO tipos_caso (nombre) VALUES (%s)", (datos["nombre"],))
    conn.commit()
    cursor.close()
    conn.close()
    return jsonify({"msg": "tipo de caso creado"})


@app.route("/abogados", methods=["GET"])
def ver_abogados():
    conn = conectar()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT * FROM abogados")
    abogados = cursor.fetchall()
    cursor.close()
    conn.close()
    return jsonify(abogados)


@app.route("/abogados", methods=["POST"])
def crear_abogado():
    d = request.get_json()
    conn = conectar()
    cursor = conn.cursor()
    sql = "INSERT INTO abogados (nombre, apellido, correo) VALUES (%s, %s, %s)"
    cursor.execute(sql, (d["nombre"], d["apellido"], d["correo"]))
    conn.commit()
    id_nuevo = cursor.lastrowid
    cursor.close()
    conn.close()
    return jsonify({"mensaje": "abogado creado", "id": id_nuevo})


@app.route("/juzgados", methods=["GET", "POST"])
def juzgados():
    con = conectar()
    if request.method == "POST":
        datos = request.get_json()
        cur = con.cursor()
        cur.execute("INSERT INTO juzgados (nombre) VALUES (%s)", (datos["nombre"],))
        con.commit()
        cur.close()
        con.close()
        return jsonify({"mensaje": "juzgado creado"}), 201
    cur = con.cursor(dictionary=True)
    cur.execute("SELECT * FROM juzgados")
    lista = cur.fetchall()
    cur.close()
    con.close()
    return jsonify(lista)


@app.route("/expedientes", methods=["GET"])
def ver_expedientes():
    con = conectar()
    cur = con.cursor(dictionary=True)
    cur.execute("SELECT * FROM expedientes")
    lista = cur.fetchall()
    for e in lista:
        e["fecha_inicio"] = str(e["fecha_inicio"])
        if e["fecha_fin"] != None:
            e["fecha_fin"] = str(e["fecha_fin"])
    cur.close()
    con.close()
    return jsonify(lista)


@app.route("/expedientes/<int:id>", methods=["GET"])
def ver_expediente(id):
    con = conectar()
    cur = con.cursor(dictionary=True)
    cur.execute("SELECT * FROM vista_expedientes WHERE id_expediente = " + str(id))
    exp = cur.fetchall()
    cur.close()
    con.close()
    if len(exp) == 0:
        return jsonify({"mensaje": "no existe el expediente"}), 404
    exp = exp[0]
    exp["fecha_inicio"] = str(exp["fecha_inicio"])
    if exp["fecha_fin"] != None:
        exp["fecha_fin"] = str(exp["fecha_fin"])
    return jsonify(exp)


@app.route("/expedientes", methods=["POST"])
def crear_expediente():
    datos = request.get_json()
    print(datos)
    try:
        con = conectar()
        cur = con.cursor()
        cur.execute("SELECT * FROM aseguradoras WHERE id_aseguradora = %s", (datos["id_aseguradora"],))
        if len(cur.fetchall()) == 0:
            return jsonify({"error": "la aseguradora no existe"}), 400
        cur.execute("SELECT * FROM abogados WHERE id_abogado = %s", (datos["id_abogado"],))
        if len(cur.fetchall()) == 0:
            return jsonify({"error": "el abogado no existe"}), 400
        cur.execute("SELECT * FROM tipos_caso WHERE id_tipo = %s", (datos["id_tipo"],))
        tipo = cur.fetchall()
        if len(tipo) == 0:
            return jsonify({"error": "el tipo de caso no existe"})
        cur.execute("SELECT * FROM juzgados WHERE id_juzgado = %s", (datos["id_juzgado"],))
        if len(cur.fetchall()) == 0:
            return jsonify({"error": "el juzgado no existe"})
        sql = """INSERT INTO expedientes
                 (conductor, numero_caso, id_aseguradora, id_tipo, id_abogado, id_juzgado, fecha_inicio, fecha_fin, formato)
                 VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)"""
        valores = (
            datos["conductor"],
            datos["numero_caso"],
            datos["id_aseguradora"],
            datos["id_tipo"],
            datos["id_abogado"],
            datos["id_juzgado"],
            datos["fecha_inicio"],
            datos.get("fecha_fin"),
            datos.get("formato")
        )
        cur.execute(sql, valores)
        con.commit()
        nuevo = cur.lastrowid
        cur.close()
        con.close()
        return jsonify({"mensaje": "expediente creado", "id_expediente": nuevo}), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 400


def fecha_texto(f):
    if f == None:
        return None
    return str(f)


@app.route("/vistas/expedientes", methods=["GET"])
def vista1():
    con = conectar()
    cur = con.cursor(dictionary=True)
    cur.execute("SELECT * FROM vista_expedientes")
    datos = cur.fetchall()
    for e in datos:
        e["fecha_inicio"] = fecha_texto(e["fecha_inicio"])
        e["fecha_fin"] = fecha_texto(e["fecha_fin"])
    cur.close()
    con.close()
    return jsonify(datos)


@app.route("/vistas/aseguradoras", methods=["GET"])
def vista2():
    con = conectar()
    cur = con.cursor(dictionary=True)
    cur.execute("SELECT * FROM vista_total_aseguradora")
    datos = cur.fetchall()
    cur.close()
    return jsonify(datos)


@app.route("/vistas/estados", methods=["GET"])
def vista3():
    con = conectar()
    cur = con.cursor(dictionary=True)
    cur.execute("SELECT * FROM vista_total_estado")
    datos = cur.fetchall()
    cur.close()
    con.close()
    return jsonify(datos)


if __name__ == "__main__":
    app.run(debug=True, port=5000)
