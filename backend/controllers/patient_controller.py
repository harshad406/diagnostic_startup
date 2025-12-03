from utils.db import get_db_connection

class PatientController:

    @staticmethod
    def add_patient(lab_id, name, age, gender, contact, address):
        conn =get_db_connection()
        cur = conn.cursor()

        cur.execute("""
            INSERT INTO patients (lab_id, name, age, gender, contact, address)
            VALUES (%s, %s, %s, %s, %s, %s)
            """, (lab_id, name, age, gender, contact, address))
        
        patient_id = cur.fetchone()[0]
        conn.commit()

        cur.close()
        conn.close()

        return {"message": "Patient added successfully", "patient_id": patient_id}
    
    @staticmethod
    def get_all_patients(lab_id):
        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute("""
            SELECT id, name, age, gender, contact, address, creared_at
            FROM patients
            WHERE lab_id= %s
            ORDER BY id DESC
        """, (lab_id))

        data = cur.fetchall()
        cur.close()
        conn.close()

        patients = []
        for row in data:
            patients.append({
                "id": row[0],
                "name": row[1],
                "age": row[2],
                "gender": row[3],
                "contact": row[4],
                "address": row[5],
                "created_at": str(row[6])
            })

        return {"patients": patients}
    
    @staticmethod
    def get_patient_by_id(patient_id):
        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute("""
                    SELECT id, name, age, gender, contact, address, created_at
                    FROM patients
                    WHERE id = %s
                    """, (patient_id,))
        
        row = cur.fetchone()
        cur.close()
        conn.close()

        if not row:
            return {"error": "Patient not found"}, 404
        
        return {
            "id": row[0],
            "name": row[1],
            "age": row[2],
            "gender": row[3],
            "contact": row[4],
            "address": row[5],
            "created_at": str(row[6])
        }