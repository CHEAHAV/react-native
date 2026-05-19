import os
from modules.filter.models import TBL_FILTER
from icb.core.db_session import get_db
from main import website
from fastapi import Depends, Query
from sqlalchemy.orm import Session
import math

@website.get("/filters", tags=["Filter"])
async def get_filter(
    page: int     = Query(default=1, ge=1),
    size: int     = Query(default=10, ge=1),
    db  : Session = Depends(get_db)
):
    base_query = db.query(TBL_FILTER).filter(TBL_FILTER.active == True)

    total   = base_query.count()
    results = base_query.order_by(TBL_FILTER.name\
                        .asc())\
                        .offset((page - 1) * size)\
                        .limit(size)\
                        .all()
    total_pages = math.ceil(total / size) if size else 1

    data_list = [{
        'id'    : f.id,
        'name'  : f.name,
        'active': f.active
    } for f in results]

    return {
        'ok'     : True,
        'status' : 200,
        'title'  : 'Filter',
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
