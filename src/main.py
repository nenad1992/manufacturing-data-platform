import sys
import os

import psycopg
import requests

def main():
    print("Manufacturing Data Platform")
    print("Pipeline environment initialized successfully")

    print(f"Python: {sys.version}")
    print(f"Psycopg: {psycopg.__version__}")
    print(f"Requests: {requests.__version__}")
    print(f"User ID: {os.getuid()}")



if __name__ == "__main__":
    main()