from utils.db import get_db_connection


DEFAULT_UNITS = {
    "Hemoglobin (Hb)": "g/dL",
    "Blood Glucose (fasting)": "mg/dL",
    "Blood Glucose (pp)": "mg/dL",
    "RBC Count": "million/µL",
    "WBC Count": "cells/µL",
    "Platelet Count": "lakh/µL",
    "TSH" : "µIU/mL",
    "T3" : "mg/dL",
    "T4" : "µg/dL",
    "Bilirubin Total": "mg/dL",
    "Creatine": "mg/dL",
    "Urea": "mg/dL"
}

class TestController:

    @staticmethod
    def add_test(lab_id, test_name, price, required_quantity, unit, reference_range):

        if not unit:
            unit = DEFAULT_UNITS.get(test_name, None)

        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute("""
            INSERT INTO tests (lab_id, test_name, price, required_quantity, unit, reference_range, status)
            VALUES (%s, %s, %s, %s, %s, %s, %s)
            RETURNING id
        """ (lab_id, test_name, price, required_quantity, unit, reference_range, status))


        test_id = cur.fetchone()[0]
        conn.commit()
        cur.close()
        conn.close()

        return {"message": "Test added successfully", "test_id": test_id}