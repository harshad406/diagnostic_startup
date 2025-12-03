from flask import Blueprint, request, jsonify
from services.supabase_service import upload_report

upload_bp = Blueprint("upload_bp", __name__)

@upload_bp.post("/upload-report")
def upload_report_route():
    if "report" not in request.files:
        return jsonify({"error": "No file uploaded"}), 400
    
    file = request.files["report"]
    url = upload_report(file)

    return jsonify({"message": "Uploaded", "url":url})