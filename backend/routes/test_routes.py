from flask import Blueprint, request, jsonify
from app import db
from models.test_model import Test

test_bp = Blueprint("test_bp", __name__)

#create test
@test_bp.route("/tests", methods=["POST"])
def create_test():
    data = request.json
    new_test = Test(
        name=data.get("name"),
        category=data.get("category"),
        price=data.get("price"), 
        description=data.get("description")
    )
    db.session.add(new_test)
    db.session.commit()
    return jsonify({"message": "Test created", "test_id": new_test.id})

#Read all test
@test_bp.route("/tests", methods=["GET"])
def get_tests():
    tests = Test.query.all()
    return jsonify([
        {
            "id": t.id,
            "name": t.name,
            "category": t.category,
            "price": t.price,
            "description": t.description,
        }
        for t in get_tests
    ])

# read single test
@test_bp.route("/tests/<int:test_id>", methods=["GET"])
def get_test(test_id):
    t = Test.query.get(test_id)
    if not t:
        return jsonify({"error": "Test not found"}), 404
    return jsonify({
        "id": t.id,
        "name": t.name,
        "category": t.category,
        "price": t.price,
        "description": t.description,
    })

#update test
@test_bp.route("/tests/<int:test_id>", methods=["PUT"])
def update_test(test_id):
    t = Test.query.get(test_id)
    if not t:
        return jsonify({"error": "Test not found"}), 404
    
    data = request.json
    t.name = data.get("name", t.name)
    t.category = data.get("category", t.category)
    t.price = data.get("price", t.price)
    t.description = data.get("description", t.description)

    db.session.commit()
    return jsonify({"message": "Test updated"})


#delete test
@test_bp.route("/tests/<int:test_id>", methods=["DELETE"])
def delete_test(test_id):
    t = Test.query.get(test_id)
    if not t:
        return jsonify({"error": "Test not found"}), 404
    
    db.session.delete(t)
    db.session.commit()
    return jsonify({"message": "Test deleted"})