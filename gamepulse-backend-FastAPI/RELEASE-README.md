# GamePulse FastAPI release

This package contains the FastAPI application and IIS reverse-proxy setup.
It does not include credentials, a Python runtime, or the SQL Server ODBC
driver.

## Install

1. Install Python 3.10 or newer, Microsoft ODBC Driver 18 for SQL Server, and
   IIS with URL Rewrite 2.1 and Application Request Routing (ARR) 3.0.
2. Extract the package to its permanent deployment directory.
3. From an ordinary PowerShell window in the extracted directory, configure
   the API environment:

   ```powershell
   py -m venv .venv
   .\.venv\Scripts\python.exe -m pip install -r requirements.txt
   ```

   Copy `.env` file from working project. The Windows account running
   the API must have database access; keep `.env` and its credentials private.
4. In an elevated PowerShell window in the extracted directory, configure IIS:

   ```powershell
   .\setup-iis.ps1
   ```

5. Start the API with `.\run-api.ps1` under the service account or service
   manager selected for deployment. This script runs Uvicorn in the foreground;
   it does not install or start a Windows service.
6. Confirm `http://fastapi.local:8080/health/db` responds. The IIS site forwards
   to Uvicorn on `127.0.0.1:8000`; the `fastapi.local` Hosts entry should
   resolve to `127.0.0.1`.

The API allows browser origins from `http://gamepulse.local` and
`https://gamepulse.local`, plus the localhost Expo development origins.
Configure HTTPS in IIS before exposing the API outside the local machine.

For detailed IIS prerequisites and configuration, see `IIS_DEPLOYMENT.md`.
