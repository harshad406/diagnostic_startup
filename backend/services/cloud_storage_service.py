from supabase import create_client
import os

class CloudStorageService:
    def __init__(self):
        self.url = "https://rjxddryccipercnjgxkl.supabase.co" #supabase proj url
        self.key = "sb_publishable_OSJ00HEjWtkKOKJV-uAdQw_YQD0Q3Sa"
        self.bucket = "reports"
        self.client = create_client(self.url, self.key)

    
    def upload_pdf(self, file_path, file_name):
        with open(file_path, 'rb') as f:
            #uplod dirctly to bucket
            res = self.client.storage.from_(self.bucket).upload(
                path =file_name, 
                file=f,
                file_options={"content-type": "application/pdf", "upsert": True}
            )

        #public url
        return f"{self.url}/storage/v1/object/public/{self.bucket}/{file_name}"
    