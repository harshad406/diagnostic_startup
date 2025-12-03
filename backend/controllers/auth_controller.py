from utils.db import get_db_connection
from utils.auth import hsah_password, verify_password
from flask_jwt_extended import create_access_token

class AuthController:

    @staticmethod
    def register(name, email, password):
        conn = get_db_connection()
        cur = conn.cursor()

        hashed = hsah_password(password)

        cur.execute("""
            INSERT INTO users (name, email, password)
            VALUES (%s, %s, %s)
        """, (name, email, hashed))
        
        conn.commit()
        cur.close()
        conn.close()

        return{"message": "User registered successfully"}
    
    @staticmethod
    def login(email, password):
        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute("SELECT id, name, email, password FROM users WHERE email=%s", (email))
        user = cur.fetchone()

        if not user:
            return{"error": "User not found"}, 404
        
        if not verify_password(user[3], password):
            return{"error": "Incorrect password"}, 404
        
        token = create_access_token(identity=user[0])

        return {"messge": "Login successful", "token": token}