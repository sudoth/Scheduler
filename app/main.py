from fastapi import FastAPI

from app.db import Base, SessionLocal, engine
from app.models import Task
from app.schemas import TaskCreate, TaskRead

app = FastAPI()

Base.metadata.create_all(bind=engine)


@app.get("/")
def read_root():
    return {"message": "Hello from scheduler!"}


@app.get("/health")
def check_health():
    return {"status": "ok"}


@app.get("/tasks", response_model=list[TaskRead])
def get_tasks():
    db = SessionLocal()
    try:
        tasks = db.query(Task).all()
        return tasks
    finally:
        db.close()


@app.post("/tasks", response_model=TaskRead)
def create_task(new_task: TaskCreate):
    db = SessionLocal()
    try:
        task = Task(title=new_task.title, is_done=False)
        db.add(task)
        db.commit()
        db.refresh(task)
        return task
    finally:
        db.close()