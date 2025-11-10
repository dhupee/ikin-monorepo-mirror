from route import need
from fastapi import UploadFile, File, Form
from base_response import error_response
from feature.need import track_tel_handle

@need.post('/upload')
async def upload_r(
    telemetry_file: UploadFile = File(...),
    weather_file: UploadFile = File(...),
    file_name: str = Form(...)
):
    print('Debug: Upload')
    if not all([telemetry_file, weather_file, file_name]):
        return error_response(message='file or filename not found')
    return await track_tel_handle(telemetry_file, weather_file, file_name)