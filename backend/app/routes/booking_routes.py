from flask import Blueprint, request
from controllers.booking_controller import BookingController
from flask_jwt_extended import jwt_required, get_jwt_identity

booking_routes = Blueprint("/booking_routes", __name__)

@booking_routes.route("/create", methods=["POST"])
@jwt_required()
def create_booking():
    lab_id = get_jwt_identity()
    data = request.get_json()

    return BookingController.create_booking(
        lab_id=lab_id,
        patient_id=data["patient_id"],
        test_id=data["test_id"],
        scheduled_date=data["scheduled_data"]
    )


@booking_routes.route("/all", methods=["GET"])
@jwt_required()
def get_all_bookings():
    lab_id = get_jwt_identity()
    return BookingController.get_all_bookings(lab_id)


@booking_routes.route("<int:booking_id>", methods=["GET"])
@jwt_required()
def get_bookings_by_id(booking_id):
    lab_id = get_jwt_identity()
    return BookingController.get_booking_by_id(lab_id, booking_id)


@booking_routes.route("/status/<string:status>", methods=["GET"])
@jwt_required()
def get_bookings_by_status(status):
    lab_id = get_jwt_identity()
    return BookingController.get_bookings_by_status(lab_id, status)