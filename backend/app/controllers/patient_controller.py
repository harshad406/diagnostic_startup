from database import db
from models.patient_model import Patient
from utils.response import success, error
from utils.validator import validate_age, validate_phone, validate_required_fields

class PatientController:

    @staticmethod
    def add_patient(lab_id, name, age, gender, phone):

        #validate fields
        error_resp = validate_age(age)
        if error_resp: return error_resp

        error_resp = validate_phone(phone)
        if error_resp: return error_resp

        #add patient
        p = Patient(
            lab_id=lab_id,
            name=name,
            age=age,
            gender=gender,
            phone=phone
        )
        db.session.add(p)
        db.session.commit()

        return success(
            message="Patient added",
            data={"patient_id": p.patient_id},
            status=201
        )
    

    @staticmethod 
    def get_all_patients(lab_id):
        patients = Patient.query.filter_by(lab_id=lab_id).all()

        result = [{
            "patient_id": p.patient_id,
            "name": p.name,
            "age": p.age,
            "gender": p.gender,
            "phone": p.phone,
            "created_at": p.created_at.isoformat()
        } for p in patients]

        return success(data=result)
    
    @staticmethod
    def get_patient_by_id(lab_id, patient_id):
        p = Patient.query.filter_by(patient_id=patient_id, lab_id=lab_id).first()


        if not p:
            return error("Patient not found", 404)
        
        return success(data={
            "patient_id": p.patient_id,
            "name": p.name,
            "age": p.age,
            "gender": p.gender,
            "phone": p.phone,
            "created_at": p.created_at.isoformat()
        })