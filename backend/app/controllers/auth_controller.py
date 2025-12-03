from database import db
from models.lab_model import Lab
from flask_jwt_extended import create_access_token
from utils.response import success, error
from utils.validator import validate_email, validate_required_fields

class AuthController:

    @staticmethod
    def register(lab_name, email, password):

        #validate
        error_resp = validate_email(email)
        if error_resp: return error_resp

        #register
        if Lab.query.filter_by(email=email).first():
            return error("Email already registered", 409)

        lab = Lab(lab_name=lab_name, email=email)
        lab.set_password(password)

        db.session.add(lab)
        db.session.commit()

        return success("Lab registered")

    @staticmethod
    def login(email, password):
        lab = Lab.query.filter_by(email=email).first()

        if not lab or not lab.check_password(password):
            return error("Invalid email or password", 401)

        token = create_access_token(identity=lab.lab_id)

        return success("Login successful", {
            "token": token,
            "lab_id": lab.lab_id
        })
