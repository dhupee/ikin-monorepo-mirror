from route import serve
from feature.serve import get_docs_ser, get_veh_id
import uuid
@serve.get('/docs')
async def get_docs_r():
    return get_docs_ser()

@serve.get('/veh_id_data/{file_id}')
async def get_veh_id_r(file_id : uuid.UUID):
    return get_veh_id(file_id)