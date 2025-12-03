from app import db
from datetime import datetime

class Booking(db.Model):
    __tablename__ = "bookings"

    id = db.Column(db.Integer, primary_key=True)

    lab_id = db.Column(db.Integer, nullable=False)
    patient_id = db.Column(db.Integer, nullable=False)
    test_id = db.Column(db.Integer, nullable=False)

    booking_date = db.Column(db.String(20), nullable=False)
    sample_collection_time = db.Column(db.String(20), nullable=True)
    
    status = db.Column(db.String(20), default="pending")
    report_url = db.Column(db.String(500), nullable=True)

    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    