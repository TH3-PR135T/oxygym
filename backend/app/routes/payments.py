from fastapi import APIRouter

router = APIRouter(prefix='/payments')

@router.get('/')
def get_payments():
    return {'message': 'List of payments'}
