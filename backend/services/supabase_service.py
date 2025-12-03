from supabase import create_client
import uuid

SUPABASE_URL = "https://rjxddryccipercnjgxkl.supabase.co"
SUPABASE_KEY = "sb_publishable_OSJ00HEjWtkKOKJV-uAdQw_YQD0Q3Sa"

supabase = create_client(SUPABASE_URL, SUPABASE_KEY)


def upload_report(file):
    file_ext = file.filename.split(".")[-1]
    file_name = f"{uuid.uuid4()}.{file_ext}"
    file_bytes = file.read()

    supabase.storage.from_("reports").upload(
        file_name, file_bytes, file_options={"content-type": file.mimetype}
    )

    public_url = supabase.storage.from_("reports").get_public_url(file_name)
    return public_url