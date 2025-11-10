from db_control.db_connect import SessionLocal
from sqlalchemy import select
from sqlalchemy.orm import Session
from db_control.model import File, RaceTelematry
from base_response import succes_response, error_response
from datetime import datetime, date
import uuid

db : Session = SessionLocal()

def serialize_model(obj):
    result = {}
    for col in obj.__table__.columns:
        val = getattr(obj, col.name)
        if isinstance(val, (datetime, date)):
            result[col.name] = val.isoformat()
        elif isinstance(val, uuid.UUID):
            result[col.name] = str(val)
        else:
            result[col.name] = val
    return result

def get_docs_ser():
    rows = db.execute(select(File)).scalars().all()
    data = [serialize_model(r) for r in rows]
    return succes_response(message='ok', data=data)

def get_veh_id(doc_id):
    statement = select(RaceTelematry.vehicle_id).where(RaceTelematry.id_name_file == doc_id).distinct()
    rows = db.execute(statement).scalars().all()
    return succes_response(message='ok', data=rows)

# def get_tele_data(doc_id, veh_id):
#     statement = select(RaceTelematry.timestamp,
#                        RaceTelematry.speed,
#                        RaceTelematry.gear,
#                        RaceTelematry.nmot
#                        RaceTelematry.ath)
