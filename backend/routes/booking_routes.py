from flask import Blueprint, request
from flask_jwt_extended import jwt_required, get_jwt_identity
from controllers.booking_controller import BookingController

booking_routes = Blueprint("booking_routes", __name__)

#create booking
@booking_routes.route("/create", methods=["POST"])
@jwt_required()
def create_booking():
    data = request.get_json()
    lab_id = get_jwt_identity()

    return BookingController.create_booking(
        lab_id=lab_id,
        patient_id=data["patient_id"],
        test_id=data["test_id"],
        booking_date=data["booking_date"],
        sample_collection_time=data.get("sample_collection_time")
    )


#get all bookings
@booking_routes.route("/all", methods=["GET"])
@jwt_required()
def get_all_bookings():
    lab_id = get_jwt_identity()
    return BookingController.get_all_bookings(lab_id)


#get sample booking
@booking_routes.route("/<int:booking_id>", methods=["GET"])
@jwt_required()
def get_single_booking(booking_id):
    lab_id = get_jwt_identity()
    return BookingController.get_single_booking(lab_id, booking_id)


@booking_routes.route("/upload-report/<int:booking_id>", methods=["POST"])
@jwt_required()
def upload_report(booking_id):
    lab_id = get_jwt_identity()

    if "file" not in request.files:
        return {"error": "File Missing"}, 400
    
    file = request.files["file"]

    return BookingController.upload_report(lab_id, booking_id, file)