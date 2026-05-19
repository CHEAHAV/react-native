from pydantic import BaseModel

class CertificationSchema(BaseModel):
    id    : str | None = None
    name  : str | None = None
    title : str | None = None
    icon  : str | None = None
    active: bool