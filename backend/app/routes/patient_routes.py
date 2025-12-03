from flask import Blueprint, request
from controllers.patient_controller import PatientController
from flask_jwt_extended import jwt_required, get_jwt_identity

patient_routes = Blueprint("patient_routes", __name__)

@patient_routes.route("/add", methods=["POST"])
@jwt_required()
def add_patient():
    lab_id = get_jwt_identity()
    data = request.get_json()


    return PatientController.add_patient(
        lab_id=lab_id,
        name=data["name"],
        age=data["age"],
        gender=data["gender"],
        phone=data["phone"]
    )

@patient_routes.route("/all", methods=["GET"])
@jwt_required()
def get_all_patients():
    lab_id = get_jwt_identity()
    return PatientController.get_all_patients(lab_id)


@patient_routes.route("/<int:patient_id>", methods=["GET"])
@jwt_required()
def get_patient_by_id(patient_id):
    lab_id = get_jwt_identity()
    return PatientController.get_patient_by_id(lab_id, patient_id)