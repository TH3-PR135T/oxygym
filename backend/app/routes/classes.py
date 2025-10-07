from fastapi import APIRouter

router = APIRouter(prefix='/classes')

@router.get('/')
def get_classes():
    return {'message': 'List of classes'}
