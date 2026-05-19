import os
from modules.certification.models import TBL_CERTIFICATION
from icb.core.db_session import get_db
from main import website
from fastapi import Depends, Query
from sqlalchemy.orm import Session
import math

@website.get("/certifications", tags=["Certification"])
async def get_certification(
    page: int     = Query(default=1, ge=1),
    size: int     = Query(default=10, ge=1),
    db  : Session = Depends(get_db)
):
    base_query = db.query(TBL_CERTIFICATION).filter(TBL_CERTIFICATION.active == True)

    total   = base_query.count()
    results = base_query.order_by(TBL_CERTIFICATION.name\
                        .asc())\
                        .offset((page - 1) * size)\
                        .limit(size)\
                        .all()
    total_pages = math.ceil(total / size) if size else 1
    
    base_url = os.getenv("APP_URL", "")

    data_list = [{
        'id'         : c.id,
        'name'      : c.name,
        'title'      : c.title,
        'icon'       : c.icon,
        "icon_link"  : f"{base_url}/static/images/Certification/{c.icon}" if c.icon  is not None else "",
        'active'     : c.active
    } for c in results]

    return {
        'ok'     : True,
        'status' : 200,
        'title'  : 'Certification',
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
