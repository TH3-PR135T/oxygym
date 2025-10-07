from pydantic import BaseModel

class User(BaseModel):
    id: int
    name: str
    email: str
    password: str

class Class(BaseModel):
    id: int
    name: str
    schedule: str

class Payment(BaseModel):
    id: int
    user_id: int
    amount: float
    status: str
