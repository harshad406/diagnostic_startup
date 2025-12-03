from reportlab.pdfgen import canvas
from reportlab.lib.pagesizes import letter

import os

class PDFService:

    @staticmethod
    def generate_report_pdf(report_id, patient, test_results):
        file_name = f"report_{report_id}.pdf"
        file_path = f"temp/reports/{file_name}"

        c = canvas.Canvas(file_path, pagesize=letter)
        c.setFont("Helvetica", 14)

        c.drawString(50, 760, f"Diagnostic Report (ID: {report_id})")
        c.drawString(50, 740, f"Patient: {patient['name']} (ID: {patient['id']})")
        c.drawString(50, 720, f"Age: {patient['age']} Gender: {patient['gender']}")

        c.setFont("Helvetica", 12)
        y = 680
        c.drawString(50, y, "Test Name        Result      Unit        Ref Range")


        y -= 20

        for t in test_results:
            c.drawString(50, y, t["test_name"])
            c.drawString(200, y, t["result_value"])
            c.drawString(300, y, t["unit"])
            c.drawString(400, y, t["reference_range"])
            y -= 20

        c.save()
        return file_path