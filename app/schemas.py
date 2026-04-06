from pydantic import BaseModel


class TaskCreate(BaseModel):
    title: str

class TaskRead(BaseModel):
    id: int
    title: str
    is_done: bool
