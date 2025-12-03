from app import supabase
import uuid

class ReportService:

    @staticmethod
    def upload_report(file, booking_id):
        file_ext = file.filename.split(".")[-1]
        file_name = f"reports/{booking_id}_{uuid.uuid4()}.{file_ext}"

        #upload to supabase
        supabase.storage.from_("reports").upload(file_name, file)

        #generate public url
        public_url = supabase.storage.from_("reports").get_public_url(file_name)

        return public_url