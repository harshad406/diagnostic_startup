from services.report_service import ReportService
from models.booking_model import Booking
from app import db
from flask import jsonify

class BookingController:

    @staticmethod
    def create_booking(lab_id, patient_id, test_id, booking_date, sample_collection_time=None):

        booking = Booking(
            lab_id=lab_id,
            patient_id=patient_id,
            test_id=test_id,
            booking_date=booking_date,
            sample_collection_time=sample_collection_time,
            status="pending"
        )

        db.session.add(booking)
        db.session.commit()

        return jsonify({"message": "Booking created", "booking_id":booking.id})
    
    @staticmethod
    def get_all_bookings(lab_id):

        bookings = Booking.query.filter_by(lab_id=lab_id).all()

        result = []
        for b in bookings:
            result.append({
                "id": b.id,
                "patient id": b.patient_id,
                "test_id": b.test_id,
                "booking_date": b.booking_date,
                "sample_collection_time": b.sample_collection_time,
                "report_url": b.repport_url
            })

        return jsonify(result)
    
    @staticmethod
    def get_single_booking(lab_id, booking_id):

        booking = Booking.query.filter_by(id=booking_id, lab_id=lab_id).first()

        if not booking:
            return jsonify({"error": "Booking not found"}), 404
        
        return jsonify({
            "id": booking.id,
            "patient_id": booking.patient_id,
            "test_id": booking.test_id,
            "booking_date": booking.booking_date,
            "sample_collection_time": booking.sample_collection_time,
            "status": booking.status,
            "report_url": booking.report_url
        })

    
    @staticmethod
    def upload_report(lab_id, booking_id, file):

        booking = Booking.query.filter_by(id=booking_id, lab_id=lab_id).first()

        if not booking:
            return jsonify({"error": "Booking not found"}), 404
        

        #upload file to supabase
        report_url = ReportService.upload_report(file, booking_id)

        #save url in database
        booking.report_url = report_url
        booking.status = "completed"

        db.session.commit()

        return jsonify({
            "message": "Report uploaded successfully",
            "report_url":report_url
        })