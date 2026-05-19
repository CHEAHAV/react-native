import os
from modules.story.models import TBL_STORY
from icb.core.db_session import get_db
from main import website
from fastapi import Depends, Query
from sqlalchemy.orm import Session
import math

@website.get("/storys", tags=["Story"])
async def get_story(
    page: int     = Query(default=1, ge=1),
    size: int     = Query(default=10, ge=1),
    db  : Session = Depends(get_db)
):
    base_query = db.query(TBL_STORY).filter(TBL_STORY.active == True)

    total   = base_query.count()
    results = base_query.order_by(TBL_STORY.title\
                        .asc())\
                        .offset((page - 1) * size)\
                        .limit(size)\
                        .all()
    total_pages = math.ceil(total / size) if size else 1
    
    base_url = os.getenv("APP_URL", "")

    data_list = [{
        'id'         : s.id,
        'title'      : s.title,
        'description': s.description,
        'icon_name'  : s.icon_name,
        'icon'       : s.icon,
        "icon_link"  : f"{base_url}/static/images/Story/{s.icon}" if s.icon  is not None else "",
        'active'     : s.active
    } for s in results]

    return {
        'ok'     : True,
        'status' : 200,
        'title'  : 'Story',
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
