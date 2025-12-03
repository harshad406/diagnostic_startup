import re
from datetime import datetime
from utils.response import error

def validate_email(email):
    pattern = r'^[\w\.-]+@[\w\.-]+\.\w+$'
    if not re.match(pattern, email):
        return error("Invalid email format", 404)
    return None

def validate_phone(phone):
    if not phone.isdigit() or len(phone) not in (10, 11, 12):
        return error("Invalid phone number", 404)
    return None

def validate_age(age):
    if not isinstance(age, int) or age < 0 or age > 120:
        return error("Invalid age", 404)
    return None

def validate_required_fields(data, required_fields):
    missing = [field for field in required_fields if field not in data]
    if missing:
        return error(f"Missing fields: {','.join(missing)}", 404)
    return None

def validate_price(price):
    try:
        if float(price) < 0:
            return error("Price cannot be negative", 404)
    except:
        return error("Invalid price format", 404)
    return None

def validate_booking_date(date_str):
    try:
        datetime.strptime(date_str, "%Y-%m-%d %H:%M")
    except:
        return error("Invalid date format. Use YYYY-MM-DD HH:MM", 404)
    return None