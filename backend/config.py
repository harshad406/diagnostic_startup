import os

class Config:
    JWT_SECRET_KEY = os.getenv("JWT_SECRET_KEY", "default-secret")
    DATABASE_URL = os.getenv("DATABASE_URL")
    SUPABASE_URL = os.getenv("SUPABASE_URL")
    SUPABASE_KEY = os.getenv("SUPABASE_KEY")