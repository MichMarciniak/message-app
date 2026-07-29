
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    DATABASE_URL: str
    SESSION_SECRET_KEY: str
    TOTP_SECRET_KEY: str
    DEV_MODE: bool = False

    model_config = SettingsConfigDict(env_file=".env")

settings = Settings()