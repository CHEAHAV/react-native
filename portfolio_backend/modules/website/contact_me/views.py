import os
from modules.contact_me.models import TBL_CONTACT_ME
from icb.core.db_session import get_db
from main import website
from fastapi import Depends, Query
from sqlalchemy.orm import Session
import math

@website.get("/contact-mes", tags=["ContactMe"])
async def get_ContactMe(
    page: int     = Query(default=1, ge=1),
    size: int     = Query(default=10, ge=1),
    db  : Session = Depends(get_db)
):
    base_query = db.query(TBL_CONTACT_ME).filter(TBL_CONTACT_ME.active == True)

    total   = base_query.count()
    results = base_query.order_by(TBL_CONTACT_ME.name\
                        .asc())\
                        .offset((page - 1) * size)\
                        .limit(size)\
                        .all()
    total_pages = math.ceil(total / size) if size else 1
    
    base_url = os.getenv("APP_URL", "")

    data_list = [{
        'id'         : c.id,
        'name'       : c.name,
        'description': c.description,
        'icon'       : c.icon,
        "icon_link"  : f"{base_url}/static/images/ContactMe/{c.icon}" if c.icon  is not None else "",
        'active'     : c.active
    } for c in results]

    return {
        'ok'     : True,
        'status' : 200,
        'title'  : 'ContactMe',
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
