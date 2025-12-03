from flask import Blueprint, request
from controllers.test_controller import TestController
from flask_jwt_extended import jwt_required, get_jwt_identity

test_routes = Blueprint("test_routes", __name__)

@test_routes.route("/add", methods=["POST"])
@jwt_required()
def add_test():
    lab_id = get_jwt_identity()
    data = request.get_json()

    return TestController.add_test(
        lab_id=lab_id,
        test_name=data["test_name"],
        price=data["price"],
        required_quantity=data.get("required_quantity")
    )

@test_routes.route("/all", methods=["GET"])
@jwt_required()
def get_all_tests():
    lab_id = get_jwt_identity()
    return TestController.get_all_tests(lab_id)


@test_routes.route("/<int:test_id>", methods=["PUT"])
@jwt_required()
def update_test(test_id):
    lab_id = get_jwt_identity()
    data = request.get_json()
    return TestController.update_test(lab_id, test_id, data)



@test_routes.route("/delete/<int:test_id>", methods=["DELETE"])
@jwt_required()
def delete_test(test_id):
    lab_id = get_jwt_identity()
    return TestController.delete_test(lab_id, test_id)