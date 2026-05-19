import os
from modules.teach_stack.models import TBL_TEACH_STACK
from icb.core.db_session import get_db
from main import website
from fastapi import Depends, Query
from sqlalchemy.orm import Session
import math

@website.get("/teach-stacks", tags=["TeachStack"])
async def get_teach_stack(
    page: int     = Query(default=1, ge=1),
    size: int     = Query(default=10, ge=1),
    db  : Session = Depends(get_db)
):
    base_query = db.query(TBL_TEACH_STACK).filter(TBL_TEACH_STACK.active == True)

    total   = base_query.count()
    results = base_query.order_by(TBL_TEACH_STACK.id\
                        .asc())\
                        .offset((page - 1) * size)\
                        .limit(size)\
                        .all()
    total_pages = math.ceil(total / size) if size else 1
    
    base_url = os.getenv("APP_URL", "")

    data_list = [{
        'id'             : t.id,
        'name_left'      : t.name_left,
        'icon_left'      : t.icon_left,
        "icon_left_link" : f"{base_url}/static/images/TeachStack/{t.icon_left}" if t.icon_left  is not None else "",
        'name_right'     : t.name_right,
        'icon_right'     : t.icon_right,
        "icon_right_link": f"{base_url}/static/images/TeachStack/{t.icon_right}" if t.icon_right  is not None else "",
        'active'         : t.active
    } for t in results]

    return {
        'ok'     : True,
        'status' : 200,
        'title'  : 'TeachStack',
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
