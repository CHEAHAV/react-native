import os
from modules.project.models import TBL_PROJECT
from icb.core.db_session import get_db
from main import website
from fastapi import Depends, Query
from sqlalchemy.orm import Session
import math

@website.get("/projects", tags=["Project"])
async def get_project(
    page: int     = Query(default=1, ge=1),
    size: int     = Query(default=10, ge=1),
    db  : Session = Depends(get_db)
):
    base_query = db.query(TBL_PROJECT).filter(TBL_PROJECT.active == True)

    total   = base_query.count()
    results = base_query.order_by(TBL_PROJECT.name\
                        .asc())\
                        .offset((page - 1) * size)\
                        .limit(size)\
                        .all()
    total_pages = math.ceil(total / size) if size else 1
    
    base_url = os.getenv("APP_URL", "")

    data_list = [{
        'id'         : p.id,
        'name'       : p.name,
        'description': p.description,
        'image'      : p.image,
        "image_link" : f"{base_url}/static/images/Project/{p.image}" if p.image  is not None else "",
        'active'     : p.active
    } for p in results]

    return {
        'ok'     : True,
        'status' : 200,
        'title'  : 'Project',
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
