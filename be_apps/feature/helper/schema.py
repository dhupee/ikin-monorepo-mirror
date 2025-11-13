from pydantic import BaseModel
from typing import Optional
from uuid import UUID

class get_data(BaseModel):
    id_document : UUID
    id_veh  : str

class get_veh_data(BaseModel):
    vehicle_id : str
