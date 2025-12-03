import uuid
from supabase import Client
from config import SUPABASE_BUCKET, supabase

class ReportService:

    @staticmethod
    def upload_file(file):
        filename = f"{uuid.uuid4}.pdf"
        supabase.storage.from_(SUPABASE_BUCKET).upload(filename, file)
        return supabase.storage.from_(SUPABASE_BUCKET).get_public_url(filename)