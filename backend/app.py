from flask import Flask
from flask_jwt_extended import JWTManager
from flask_cors import CORS
from config import Config

# ROUTES
from routes.auth_routes import auth_routes
from routes.patient_routes import patient_routes
from routes.test_routes import test_routes
from routes.report_routes import report_routes
from routes.uploads import upload_bp

app = Flask(__name__)

# ---------------------- CONFIG ----------------------
app.config["JWT_SECRET_KEY"] = Config.JWT_SECRET_KEY
app.config["DATABASE_URL"] = Config.DATABASE_URL
app.config["SUPABASE_URL"] = Config.SUPABASE_URL
app.config["SUPABASE_KEY"] = Config.SUPABASE_KEY

CORS(app)
JWTManager(app)

# ---------------------- REGISTER ROUTES ----------------------
app.register_blueprint(auth_routes, url_prefix="/auth")
app.register_blueprint(patient_routes, url_prefix="/patients")
app.register_blueprint(test_routes, url_prefix="/tests")
app.register_blueprint(report_routes, url_prefix="/reports")
app.register_blueprint(upload_bp, url_prefix="/upload")

@app.route("/")
def home():
    return {"message": "Diagnostic Backend Running"}

# ---------------------- LOCAL RUN ----------------------
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
