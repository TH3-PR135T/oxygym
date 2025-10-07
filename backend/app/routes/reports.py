from fastapi import APIRouter

router = APIRouter(prefix='/reports')

@router.get('/')
def get_reports():
    return {'message': 'Reports endpoint'}
