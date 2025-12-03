import requests

class WhatsAppService:
    @staticmethod
    def send_pdf(phone, pdf_path):
        instance_id = "instance152578"
        token = "kf0wp4fdaxprvem5"

        url = f"https://api.ultramsg.com/{instance152578}/message/document"

        payload = {
            "token": token,
            "to": phone,
            "filename": pdf_path.split("/")[-1],
            "document": f"http://yourserver.com/{pdf_path}"
        }

        response = requests.post(url, data=payload)

        return response.json()