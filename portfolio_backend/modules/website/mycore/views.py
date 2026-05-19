import os
from modules.mycore.models import TBL_MY_CORE
from icb.core.db_session import get_db
from main import website
from fastapi import Depends, Query
from sqlalchemy.orm import Session
import math

@website.get("/my-cores", tags=["MyCore"])
async def get_my_core(
    page: int     = Query(default=1, ge=1),
    size: int     = Query(default=10, ge=1),
    db  : Session = Depends(get_db)
):
    base_query = db.query(TBL_MY_CORE).filter(TBL_MY_CORE.active == True)

    total   = base_query.count()
    results = base_query.order_by(TBL_MY_CORE.name\
                        .asc())\
                        .offset((page - 1) * size)\
                        .limit(size)\
                        .all()
    total_pages = math.ceil(total / size) if size else 1
    
    base_url = os.getenv("APP_URL", "")

    data_list = [{
        'id'        : m.id,
        'name'      : m.name,
        'image'     : m.image,
        "image_link": f"{base_url}/static/images/MyCore/{m.image}" if m.image  is not None else "",
        'active'    : m.active
    } for m in results]

    return {
        'ok'     : True,
        'status' : 200,
        'title'  : 'MyCore',
        'message': 'Data retrieved successfully',
        'data'   : {
            'lists'    : data_list,
            'meta_data': {
                'total'       : total,
                'total_page'  : total_pages,
                'current_page': page,
                'size'        : size,
            }
        },
        'error': {}
    }
