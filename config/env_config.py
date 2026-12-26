"""Environment configuration module for OrangeHRM Robot Framework project.

Provides access to environment variables and configuration settings
loaded from .env files or system environment.
"""

import os
from pathlib import Path

from dotenv import load_dotenv

load_dotenv(Path(__file__).resolve().parents[1] / ".env")

APP_ENV = os.getenv("APP_ENV") or "development"
APP_URL = os.getenv("BASE_URL") or "https://opensource-demo.orangehrmlive.com"
ADMIN_USERNAME = os.getenv("ADMIN_USERNAME", "")
ADMIN_PASSWORD = os.getenv("ADMIN_PASSWORD", "")
HEADLESS = os.getenv("HEADLESS", "").strip().lower() in {"1", "true", "yes", "on"}
