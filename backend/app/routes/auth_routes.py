from flask import Blueprint, request
from controllers.auth_controller import AuthController

auth_routes = Blueprint("auth_routes", __name__)

@auth_routes.route("/register", methods=["POST"])
def register():
    data = request.get_json()

    return AuthController.register(
        lab_name=data["lab_name"],
        email=data["email"],
        password=data["password"]
    )

@auth_routes.route("/login", methods=["POST"])
def login():
    data = request.get_json()

    return AuthController.login(
    email=data["email"],
    password=data["password"]
)