import os
from modules.skill.models import TBL_SKILL
from icb.core.db_session import get_db
from main import website
from fastapi import Depends, Query
from sqlalchemy.orm import Session
import math

@website.get("/skills", tags=["Skill"])
async def get_skill(
    page: int     = Query(default=1, ge=1),
    size: int     = Query(default=10, ge=1),
    db  : Session = Depends(get_db)
):
    base_query = db.query(TBL_SKILL).filter(TBL_SKILL.active == True)

    total   = base_query.count()
    results = base_query.order_by(TBL_SKILL.name\
                        .asc())\
                        .offset((page - 1) * size)\
                        .limit(size)\
                        .all()
    total_pages = math.ceil(total / size) if size else 1

    data_list = [{
        'id'         : s.id,
        'name'       : s.name,
        'score'      : s.score,
        'description': s.description,
        'active'     : s.active
    } for s in results]

    return {
        'ok'     : True,
        'status' : 200,
        'title'  : 'Skill',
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
