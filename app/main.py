from fastapi import FastAPI

from app.schemas import TaskCreate, TaskRead

app = FastAPI()

tasks: list[TaskRead] = []


@app.get("/")
def read_root():
    return {"message": "Hello from scheduler!"}


@app.get("/health")
def check_health():
    return {"status": "ok"}


@app.get("/tasks", response_model=list[TaskRead])
def get_tasks():
    return tasks


@app.post("/tasks", response_model=TaskRead)
def create_task(new_task: TaskCreate):
    task = TaskRead(id=len(tasks), title=new_task.title, is_done=False)
    tasks.append(task)
    return task
