from flask import Flask
from flask_jwt_extended import JWTManager
from flask_cors import CORS
from config import Config
from routes.uploads import upload_bp

#ROutes
from routes.auth_routes import auth_routes
from routes.patient_routes import patient_routes
from routes.test_routes import test_routes
from routes.report_routes import report_routes

app = Flask(__name__)
app.config["JWT_SECRET_KEY"] = Config.JWT_SECRET_KEY

CORS(app)
JWTManager(app)

#Register routes
app.register_blueprint(auth_routes, url_prefix="/auth")
app.register_blueprint(patient_routes, url_prefix= "/patient")
app.register_blueprint(test_routes, url_prefix= "/test")
app.register_blueprint(report_routes, url_prefix= "/report")
app.register_blueprint(upload_bp)
@app.route("/")
def home():
    return {"message": "Diagnostic Backend Running"}

if __name__ == "__main__":
    app.run(debug=True)