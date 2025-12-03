from flask import Blurprint, request
from controllers.auth_controller import AuthController

auth_routes = Blurprint("auth_routes", __name__)

@auth_routes.route("/register", methods=["POST"])
def register():
    data = request.get_json()
    return AuthController.register(data["name"], data["email"], data["passeord"])

@auth_routes.routes("/login", methods=["POST"])
def login():
    data = request.get_json()
    return AuthController.login(data["email"], data["password"])