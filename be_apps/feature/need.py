import pandas as pd
import numpy as np
from feature.helper.cleaning import clean_df_tel, combine_data_tel_weather
from db_control.save_data import insert_race_telematry, insert_file_name
from base_response import succes_response
import io

async def track_tel_handle(telemetry_file, weather_file, file_name):
    # Read uploaded files
    telemetry_content = await telemetry_file.read()
    weather_content = await weather_file.read()
    
    # Convert to pandas dataframes
    df = pd.read_csv(io.BytesIO(telemetry_content))
    df2 = pd.read_csv(io.BytesIO(weather_content), sep=';')
    
    # Process dataframes
    df_tel = clean_df_tel(df)
    df_comb = combine_data_tel_weather(df_tel, df2)
    id_file_name = insert_file_name(file_name)
    insert_race_telematry(df_comb, id_file_name)
    
    # Cleanup
    del df, df2, df_comb, df_tel
    return succes_response(message='File Uploaded')





