from pydantic import BaseModel
from typing import Optional

class get_id_veh(BaseModel):
    id_document : str

class get_veh_data(BaseModel):
    vehicle_id : str
