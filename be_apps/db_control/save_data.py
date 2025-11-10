from db_control.db_connect import SessionLocal
from db_control.model import RaceTelematry, File
import uuid 
from datetime import datetime, timezone
import pandas as pd
import numpy as np
db = SessionLocal()
def insert_race_telematry(df, id_name_file):
    print('Debug: Save data')
    data_list = df.to_dict(orient="records")
    allowed = {
        "timestamp","meta_session","original_vehicle_id","outing","vehicle_id","vehicle_number","lap",
        "Laptrigger_lapdist_dls","Steering_Angle","VBOX_Lat_Min","VBOX_Long_Minutes","accx_can","accy_can",
        "aps","gear","nmot","pbrake_f","pbrake_r","speed","timestamp_dt",
        "AIR_TEMP","TRACK_TEMP","HUMIDITY","PRESSURE","WIND_SPEED","WIND_DIRECTION","RAIN"
    }

    objects = []
    for row in data_list:
        filtered = {}
        for k, v in row.items():
            if k in allowed:
                if pd.isna(v):
                    filtered[k] = None
                elif hasattr(v, "to_pydatetime"):
                    filtered[k] = v.to_pydatetime()
                elif isinstance(v, (np.integer, np.floating, np.bool_)):
                    filtered[k] = v.item()
                else:
                    filtered[k] = v
        objects.append(RaceTelematry(id_name_file=id_name_file, **filtered))

    db.add_all(objects)
    db.commit()

def insert_file_name(file_name):
    id_file_name = str(uuid.uuid4())
    obj = File(id_name_file=id_file_name, name_file=file_name, created_at=datetime.now(timezone.utc))
    db.add(obj)
    db.commit()
    db.refresh(obj)
    return id_file_name