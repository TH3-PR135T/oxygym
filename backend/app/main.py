from fastapi import FastAPI
from app.routes import auth, users, classes, payments, reports

app = FastAPI(title='O2 Oxygym API')

# Include routers
app.include_router(auth.router)
app.include_router(users.router)
app.include_router(classes.router)
app.include_router(payments.router)
app.include_router(reports.router)

@app.get('/')
def root():
    return {'message': 'O2 Oxygym API is running'}
