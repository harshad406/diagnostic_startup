from flask import Blueprint, request
from controllers.report_controller import ReportController
from services.report_service import ReportService
from flask_jwt_extended import jwt_required, get_jwt_identity

report_routes = Blueprint("report_routes", __name__)

@report_routes.route("/upload", methods=["POST"])
@jwt_required()
def upload_report():
    lab_id = get_jwt_identity()
    data = request.form

    patient_id = data["patient_id"]
    test_id = data["test_id"]
    booking_id = data.get("booking_id")

    file = request.files["file"]
    file_url = ReportService.upload_report(
        lab_id=lab_id,
        patient_id=patient_id,
        test_id=test_id,
        booking_id=booking_id,
        file_url=file_url
    )


@report_routes.route("/by-booking/<int:booking_id>", methods=["GET"])
@jwt_required()
def get_report_by_booking(booking_id):
    lab_id = get_jwt_identity()

    report = Report.query.filter_by(
        booking_id=booking_id,
        lab_id=lab_id
    ).first()

    if not report:
        return {"error": "No report found"}, 404
    
    return {
        "report_id": report.report_id,
        "file_url": report.file_url
    }