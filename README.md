# PARCIAL_02

Parcial 2 de Base de Datos II - Opción 2

Eduardo Fernandes y Alexis Luo

Para correrlo:

    docker run -d --name mariadb_parcial2 -e MARIADB_ROOT_PASSWORD=root1234 -p 3306:3306 mariadb:11
    docker exec -i mariadb_parcial2 mariadb -uroot -proot1234 < script_bd.sql
    pip install flask mysql-connector-python
    python app.py

La documentación está en el PDF.
