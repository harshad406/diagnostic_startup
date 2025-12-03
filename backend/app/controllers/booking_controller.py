from database import db
from models.booking_model import Booking
from models.patient_model import Patient
from models.test_model import Test
from datetime import datetime
from utils.response import success, error
from utils.validator import validate_booking_date


class BookingController:

    @staticmethod
    def create_booking(lab_id, patient_id, test_id, scheduled_date):
        
        #va;idate
        error_resp = validate_booking_date(scheduled_date)
        if error_resp: return error_resp

        #create
        test = Test.query.filter_by(test_id=test_id, lab_id=lab_id).first()
        if not test:
            return error("Invalid test", 404)

        patient = Patient.query.filter_by(patient_id=patient_id, lab_id=lab_id).first()
        if not patient:
            return error("Invalid patient", 404)

        

        booking = Booking(
            patient_id=patient_id,
            test_id=test_id,
            lab_id=lab_id,
            scheduled_date=scheduled
        )

        db.session.add(booking)
        db.session.commit()

        return success("Booking created", {"booking_id": booking.booking_id}, 201)

    @staticmethod
    def get_all_bookings(lab_id):
        bookings = Booking.query.filter_by(lab_id=lab_id).all()

        result = []
        for b in bookings:
            result.append({
                "booking_id": b.booking_id,
                "patient_id": b.patient_id,
                "test_id": b.test_id,
                "scheduled_date": b.scheduled_date.isoformat(),
                "status": b.status
            })

        return success(data=result)

    @staticmethod
    def get_booking_by_id(lab_id, booking_id):
        b = Booking.query.filter_by(lab_id=lab_id, booking_id=booking_id).first()

        if not b:
            return error("Booking not found", 404)

        return success(data={
            "booking_id": b.booking_id,
            "patient_id": b.patient_id,
            "test_id": b.test_id,
            "scheduled_date": b.scheduled_date.isoformat(),
            "status": b.status
        })

    @staticmethod
    def get_bookings_by_status(lab_id, status):
        bookings = Booking.query.filter_by(lab_id=lab_id, status=status).all()

        result = [{
            "booking_id": b.booking_id,
            "patient_id": b.patient_id,
            "test_id": b.test_id,
            "scheduled_date": b.scheduled_date.isoformat(),
            "status": b.status
        } for b in bookings]

        return success(data=result)
