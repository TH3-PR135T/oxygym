$root = "C:\Users\malun\Desktop\O2Oxygym"

# --------- FRONTEND FILE TEMPLATES ---------

# index.html
@"
<!DOCTYPE html>
<html lang='en'>
<head>
    <meta charset='UTF-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <title>O2 Oxygym</title>
    <link rel='stylesheet' href='style.css'>
</head>
<body>
    <!-- Navigation Bar -->
    <div id='navbar'></div>

    <!-- Main Content -->
    <div id='content'>
        <h1>Welcome to O2 Oxygym</h1>
    </div>

    <script src='app.js'></script>
</body>
</html>
"@ | Set-Content "$root\frontend\index.html"

# style.css
@"
body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    margin: 0;
    padding: 0;
}
"@ | Set-Content "$root\frontend\style.css"

# app.js
@"
console.log('O2 Oxygym frontend loaded');
"@ | Set-Content "$root\frontend\app.js"

# Components: navbar.html
@"
<nav>
    <ul>
        <li><a href='index.html'>Home</a></li>
        <li><a href='pages/workouts.html'>Workouts</a></li>
        <li><a href='pages/classes.html'>Classes</a></li>
        <li><a href='pages/payments.html'>Payments</a></li>
        <li><a href='pages/profile.html'>Profile</a></li>
    </ul>
</nav>
"@ | Set-Content "$root\frontend\components\navbar.html"

# Components: footer.html
@"
<footer>
    <p>&copy; 2025 O2 Oxygym. All rights reserved.</p>
</footer>
"@ | Set-Content "$root\frontend\components\footer.html"

# Components: userDashboard.html
@"
<div>
    <h2>User Dashboard</h2>
    <p>Welcome, [User Name]</p>
</div>
"@ | Set-Content "$root\frontend\components\userDashboard.html"

# Components: adminDashboard.html
@"
<div>
    <h2>Admin Dashboard</h2>
    <p>Welcome, Admin</p>
</div>
"@ | Set-Content "$root\frontend\components\adminDashboard.html"

# Components: login.html
@"
<form id='loginForm'>
    <h2>Login</h2>
    <input type='email' placeholder='Email' required><br>
    <input type='password' placeholder='Password' required><br>
    <button type='submit'>Login</button>
</form>
"@ | Set-Content "$root\frontend\components\login.html"

# Components: signup.html
@"
<form id='signupForm'>
    <h2>Sign Up</h2>
    <input type='text' placeholder='Full Name' required><br>
    <input type='email' placeholder='Email' required><br>
    <input type='password' placeholder='Password' required><br>
    <button type='submit'>Sign Up</button>
</form>
"@ | Set-Content "$root\frontend\components\signup.html"

# Pages: workouts.html
@"
<div>
    <h2>Workout Tracking</h2>
    <p>Track your workouts here.</p>
</div>
"@ | Set-Content "$root\frontend\pages\workouts.html"

# Pages: classes.html
@"
<div>
    <h2>Class Booking</h2>
    <p>Book your classes here.</p>
</div>
"@ | Set-Content "$root\frontend\pages\classes.html"

# Pages: payments.html
@"
<div>
    <h2>Payments</h2>
    <p>Pay your subscriptions and classes here.</p>
</div>
"@ | Set-Content "$root\frontend\pages\payments.html"

# Pages: profile.html
@"
<div>
    <h2>User Profile</h2>
    <p>Manage your profile here.</p>
</div>
"@ | Set-Content "$root\frontend\pages\profile.html"

# --------- BACKEND FILE TEMPLATES ---------

# main.py
@"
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
"@ | Set-Content "$root\backend\app\main.py"

# __init__.py (empty)
"" | Set-Content "$root\backend\app\__init__.py"

# models.py
@"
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
"@ | Set-Content "$root\backend\app\models.py"

# auth.py
@"
from fastapi import APIRouter

router = APIRouter(prefix='/auth')

@router.post('/login')
def login():
    return {'message': 'Login endpoint'}

@router.post('/signup')
def signup():
    return {'message': 'Signup endpoint'}
"@ | Set-Content "$root\backend\app\routes\auth.py"

# users.py
@"
from fastapi import APIRouter

router = APIRouter(prefix='/users')

@router.get('/')
def get_users():
    return {'message': 'List of users'}
"@ | Set-Content "$root\backend\app\routes\users.py"

# classes.py
@"
from fastapi import APIRouter

router = APIRouter(prefix='/classes')

@router.get('/')
def get_classes():
    return {'message': 'List of classes'}
"@ | Set-Content "$root\backend\app\routes\classes.py"

# payments.py
@"
from fastapi import APIRouter

router = APIRouter(prefix='/payments')

@router.get('/')
def get_payments():
    return {'message': 'List of payments'}
"@ | Set-Content "$root\backend\app\routes\payments.py"

# reports.py
@"
from fastapi import APIRouter

router = APIRouter(prefix='/reports')

@router.get('/')
def get_reports():
    return {'message': 'Reports endpoint'}
"@ | Set-Content "$root\backend\app\routes\reports.py"

# helpers.py
@"
def hash_password(password: str) -> str:
    # Dummy hash function
    return 'hashed_' + password
"@ | Set-Content "$root\backend\app\utils\helpers.py"

# database.py
@"
# Placeholder for database connection
def get_db():
    return None
"@ | Set-Content "$root\backend\app\utils\database.py"

# requirements.txt
@"
fastapi
uvicorn
pydantic
"@ | Set-Content "$root\backend\requirements.txt"

# .env
@"
# Example environment variables
DATABASE_URL=sqlite:///oxygym.db
SECRET_KEY=your_secret_key
"@ | Set-Content "$root\backend\.env"

Write-Host "All frontend and backend files have been filled with starter code."
