from database import db
from models.test_model import Test
from utils.response import success, error
from utils.validator import validate_price, validate_required_fields


class TestController:

    @staticmethod
    def add_test(lab_id, test_name, price, required_quantity=None):

        #validate test
        error_resp = validate_price(price)
        if error_resp: return error_resp

        #add test
        t = Test(
            lab_id=lab_id,
            test_name=test_name,
            price=price,
            required_quantity=required_quantity
        )
        db.session.add(t)
        db.session.commit()

        return success("Test added", {"test_id": t.test_id}, 201)
    
    @staticmethod 
    def get_all_tests(lab_id):
        tests = Test.query.filter_by(lab_id=lab_id).all()

        result = [{
            "test_id": t.test_id,
            "test_name": t.test_name,
            "price": t.price,
            "required_quantity": t.required_quantity,
            "created_at": t.created_at.isoformat()
        } for t in tests]

        return success(data=result)
    

    @staticmethod
    def get_test_by_id(lab_id, test_id):
        t = Test.query.filter_by(test_id=test_id, lab_id=lab_id).first()

        if not t:
            return error("Test not found", 404)
        
        return {
            "test_id": t.test_id,
            "test_name": t.test_name,
            "price": t.price,
            "required_quantity": t.required_quantity,
            "created_at": t.required_quantity.isoformat()
        }, 200
    
    @staticmethod
    def update_test(lab_id, test_id, data):

        #validate update
        if "price" in data:
            error_resp = validate_price(data["price"])
            if error_resp: return error_resp
        
        #update
        t = Test.query.filter_by(test_id=test_id, lab_id=lab_id).first()

        if not t:
            return error ("Test not found", 404)
        
        t.test_name = data.get("test_name", t.test_name)
        t.price = data.get("price", t.price)
        t.required_quantity = data.get("required_quantity", t.required_quantity)

        db.session.commit()

        return success("Test updated")
    

    @staticmethod
    def delete_test(lab_id, test_id):
        t = Test.query.filter_by(test_id=test_id, lab_id=lab_id).first()

        if not t:
            return error("Test not found", 404)
        
        db.session.delete(t)
        db.session.commit()

        return success("Test deleted")