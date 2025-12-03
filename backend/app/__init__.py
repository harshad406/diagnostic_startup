from flask import Flask
from flask_sqlalchemy import SQLAlchemy
from flask_jwt_extended import JWTManager
from database import db
from config import Config

def create_app():
    app = Flask(__name__)
    app.config.from_object(Config)

    db.init_app(app)
    JWTManager(app)


    #Register routes
    from routes.patient_routes import patient_routes
    from routes.test_routes import test_routes
    from routes.booking_routes import booking_routes
    from routes.report_routes import report_routes
    from routes.auth_routes import auth_routes
    from routes.analytics_routes import analytics_routes


    app.register_blueprint(patient_routes, url_prefix="/patients")
    app.register_blueprint(test_routes, url_prefix="/tests")
    app.register_blueprint(booking_routes, url_prefix="booking")
    app.register_blueprint(report_routes, url_prefix="/report")
    app.register_blueprint(auth_routes, url_prefix="/auth")
    app.register_blueprint(analytics_routes, url_prefix="/analytics")

    return app
