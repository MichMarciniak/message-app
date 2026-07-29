import os

os.environ.setdefault("DATABASE_URL", "sqlite:///:memory:")
os.environ.setdefault("SESSION_SECRET_KEY", "a" * 64)
os.environ.setdefault("TOTP_SECRET_KEY", "b" * 64)