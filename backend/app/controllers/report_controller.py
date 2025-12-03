from database import db
from models.report_model import Report
from models.booking_model import Booking
from utils.response import success, error

class ReportController:

    @staticmethod
    def upload_report(lab_id, patient_id, test_id, booking_id, file_url):

        report = Report(
            patient_id=patient_id,
            test_id=test_id,
            lab_id=lab_id,
            booking_id=booking_id,
            file_url=file_url
        )

        db.session.add(report)

        if booking_id:
            booking = Booking.query.filter_by(
                booking_id=booking_id,
                lab_id=lab_id
            ).first()
            if booking:
                booking.status = "completed"

        db.session.commit()

        return success("Report uploaded", {"report_id": report.report_id}, 201)
