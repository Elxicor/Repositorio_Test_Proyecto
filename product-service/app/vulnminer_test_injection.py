# PRUEBA INTENCIONALMENTE INSEGURA. NO FUSIONAR.
# Muestra aislada para probar deteccion de inyeccion SQL.
def find_user(cursor, username):
    query = "SELECT * FROM users WHERE username = '" + username + "'"
    return cursor.execute(query)
