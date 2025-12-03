from flask import Blueprint, request
from flask_jwt_extended import jwt_required, get_jwt_identity
from controllers.patient_controller import PatientController

patient_routes = Blueprint("patient_routes", __name__)

@patient_routes.route("/add", methods=["POST"])
@jwt_required()
def add_patient():
    data = request.get_json()
    lab_id = get_jwt_identity() #logged in lab ownerid

    return PatientController.add_patient(
        lab_id = lab_id,
        name = data["name"],
        age = data["age"],
        gender = data["gender"],
        contact= data["contact"],
        address = data.get["address"]
    )

@patient_routes.route("/all", methods=["GET"])
@jwt_required()
def get_patient(patient_id):
    return PatientController.get_patient_by_id(patient_id)    
