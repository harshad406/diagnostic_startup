from flask import Blueprint, request
from flask_jwt_extended import jwt_required
from controllers.report_controller import ReportController

report_routes = Blueprint("report_routes", __name__)

@report_routes.route("/create", methods=["POST"])
@jwt_required()
def create_report():
    data = request.get_json()
    return ReportController.create_report(data["patient_id"])

@report_routes.route("/add_test", method=["POST"])
@jwt_required
def add_test_result():
    data = request.get_json()
    return ReportController.add_test_result(
        data["report_id"],
        data["test_id"],
        data["result_value"]
    )

@report_routes.route("/finalize/<int:report_id>", methods=["POST"])
@jwt_required()
def finalize(report_id):
    return ReportController.finalize_report(report_id)

@report_routes.route("/send", methods=["POST"])
@jwt_required()
def send_report():
    data = request.get_json()
    return ReportController.send_report(
        data["report_id"],
        data["phone"]
    )