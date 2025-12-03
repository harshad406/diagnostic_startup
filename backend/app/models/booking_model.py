from database import db
from datetime import datetime

class Booking(db.Model):
    __tablename__ = "bookings"

    booking_id = db.Column(db.Integer, primary_key=True)
    patient_id = db.Column(db.Integer, db.ForeignKey("patients.patient_id"), nullable=False)
    test_id = db.Column(db.Integer, db.ForeignKey("tests.test_id"), nullable=False)
    lab_id = db.Column(db.Integer, nullable=False)

    scheduled_date = db.Column(db.DateTime, nullable=False)
    status = db.Column(db.String(20), default="pending")

    created_at = db.Column(db.DateTime, default=datetime.utcnow)