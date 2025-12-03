from database import db
from datetime import datetime

class Test(db.Model):
    __tablename__ = "tests"

    test_id = db.Column(db.Integer, primary_key=True)
    lab_id = db.Column(db.Integer, nullable=False)

    test_name = db.Column(db.String(120), nullable=False)
    price = db.Column(db.Float, nullable=False)
    required_quantity = db.Column(db.Integer, nullable=True)

    created_at = db.Column(db.DateTime, default=datetime.utcnow)

    