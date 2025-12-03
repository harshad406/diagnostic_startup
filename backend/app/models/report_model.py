from database import db
from datetime import datetime

class Report(db.Model):
    __tableame__ = "reports"

    report_id = db.Column(db.Integer, primary_key=True)
    patient_id = db.Column(db.Integer, db.ForeignKey("patients.patient_id"), nullable=False)
    test_id = db.Column(db.Integer, db.ForeignKey("tests.test_id"), nullable=False)
    lab_id = db.Column(db.Integer, nullable=False)

    booking_id = db.Column(db.Integer, db.ForeignKey("bookings.booking_id"), nullable=True)

    file_url = db.Column(db.String, nullable=False)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)

    