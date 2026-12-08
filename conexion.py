import mysql.connector


def conectar():
    con = mysql.connector.connect(
        host="127.0.0.1",
        port=3306,
        user="root",
        password="root1234",
        database="firma_abogados"
    )
    return con
