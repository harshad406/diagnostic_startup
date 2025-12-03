from utils.db import get_db_connection
from services.pdf_service import PDFService
from services.cloud_storage_service import CloudStorageService

class ReportController:

    @staticmethod
    def create_report(patient_id):
        conn = get_db_connection()
        cur = conn.cursor()

        #step1: get patient id for the report
        cur.execute("""
            INSERT INTO reports (patient_id)
            VALUES (%s)
            RETURNING id
        """, (patient_id,))

        report_id = cur.fetchone()[0]
        conn.commit()
        cur.close()
        conn.close()

        return {"message": "Report created", "report_id": report_id}
    

    @staticmethod
    def add_test_result(report_id, test_id, result_value):
        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute("""
            INSERT INTO test_results (report_id, test_id, result_value)
            VALUES (%s, %s, %s)
            RETURNING id
        """, (report_id, test_id, result_value))

        tr_id = cur.fetchone()[0]
        conn.commit()
        cur.close()
        conn.close()

        return {"message": "Test result added", "test_result_id": tr_id}
    

    @staticmethod
    def finalize_report(report_id):
        conn = get_db_connection()
        cur = conn.cursor()

        #fetch patient
        cur.execute("""
            SELECT patient_id FROM reports WHERE id=%s
        """, (report_id))
        row = cur.fetchone()

        if not row:
            return {"error": "Report not found"}, 404
        
        patient_id = row[0]

        #fetch patient details
        cur.execute("SELECT id, name, age, gender FROM patients WHERE id=%s", (patient_id,))
        patient_row = cur.fetchone()

        patient = {
            "id": patient_row[0],
            "name": patient_row[1],
            "age": patient_row[2],
            "gender": patient_row[3]
        }


        #fetch test results
        cur.execute("""
            SELECT tr.result_value, t.test_name, t.unit, t.reference_range
            FROM test_results tr
            JOIN tests t ON tr.test_id = t.id
            WHERE tr.report_id = %s
        """, (report_id,))

        rows = cur.fetchall()

        test_results = []
        for r in rows:
            test_results.append({
                "result_value": r[0],
                "test_name": r[1],
                "unit": r[2],
                "reference_range": r[3]
            })

        #generate pdf
        pdf_path = PDFService.generate_report_pdf(report_id, patient, test_results)


        #save in database
        cur.execute("UPDATE reports SET report_pdf=%s WHERE id=%s", (pdf_path, report_id))
        conn.commit()

        cur.close()
        conn.close()

        return {"message": "Report finalized", "pdf":pdf_path}
    

    @staticmethod
    def send_report(report_id, phone):
        conn = get_db_connection()
        cur = conn.cursor()

        #fetch pdf path
        cur.execute("SELECT report_pdf FROM reports WHERE id=%s", (report_id,))
        row = cur.fetchone()

        if not row:
            return {"error": "report not Found"}, 404
        
        pdf_path = row[0]

        #send via Whp
        result = WhatsAppService.send_pdf(phone, pdf_path)

        return {
            "message": "Report sent successfully",
            "whatsapp_response": result
        }