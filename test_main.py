#!/usr/bin/env python3
"""
Test script to check main.py imports
"""

def test_imports():
    print("Testing imports...")
    
    try:
        from fastapi import FastAPI
        print("✓ FastAPI import successful")
    except Exception as e:
        print(f"✗ FastAPI import failed: {e}")
        return False
    
    try:
        from app.core.config import settings
        print("✓ Config import successful")
        print(f"  App name: {settings.APP_NAME}")
    except Exception as e:
        print(f"✗ Config import failed: {e}")
        return False
    
    try:
        from app.core.logging import setup_logging
        print("✓ Logging import successful")
    except Exception as e:
        print(f"✗ Logging import failed: {e}")
        return False
    
    try:
        from app.api import health, legal
        print("✓ API imports successful")
    except Exception as e:
        print(f"✗ API import failed: {e}")
        return False
    
    return True

def test_app_creation():
    print("\nTesting app creation...")
    
    try:
        from fastapi import FastAPI
        from app.core.config import settings
        
        # Create minimal app
        app = FastAPI(
            title=settings.APP_NAME,
            version=settings.APP_VERSION,
            description="Test app"
        )
        
        print("✓ FastAPI app created successfully")
        print(f"  Title: {app.title}")
        print(f"  Version: {app.version}")
        return True
        
    except Exception as e:
        print(f"✗ App creation failed: {e}")
        import traceback
        traceback.print_exc()
        return False

if __name__ == "__main__":
    if test_imports():
        test_app_creation()
    else:
        print("Import tests failed, skipping app creation test")
