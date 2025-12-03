from database import db
from models.patient_model import Patient
from models.booking_model import Booking
from models.test_model import Test
from sqlalchemy import func
from datetime import datetime, timedelta

class AnalyticsController:

    @staticmethod
    def get_overview(lab_id):

        total_patients = Patient.query.filter_by(lab_id=lab_id).count()
        total_tests = Test.query.filter_by(lab_id=lab_id).count()
        total_bookings = Booking.query.filter_by(lab_id=lab_id).count()

        completed = Booking.query.filter_by(lab_id=lab_id, status="completed").count()
        pending = Booking.query.filter_by(lab_id=lab_id, status="pending").count()


        #revenue calculation using total completed booking's price
        revenue = (
            db.session.query(func.sum(Test.price))
            .join(Booking, Booking.test_id == Test.test_id)
            .filter(Booking.lab_id == lab_id, Booking.status == "completed")
            .scalar()
        ) or 0

        return {
            "total_patients": total_patients,
            "total_tests": total_tests,
            "total_bookings": total_bookings,
            "completed_bookings": completed,
            "pending_bookings": pending,
            "revenue": float(revenue)
        }, 200
    
    @staticmethod
    def bookings_last_7_days(lab_id):

        today = datetime.utcnow()
        last_week = today - timedelta(days=7)

        data = (
            db.session.query(
                func.date(Booking.created_at).label("date"),
                func.count(Booking.booking_id).label("count")
            )
            .filter(
                Booking.lab_id == lab_id,
                Booking.created_at >= last_week
            )
            .group_by(func.date(Booking.created_at))
            .all()
        )

        result = [{"date": str(row.date), "count": row.count} for row in data]

        return {"last_7_days": result}, 200