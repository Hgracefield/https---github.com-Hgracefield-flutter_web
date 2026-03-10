from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles


# FastAPI 애플리케이션 생성
app = FastAPI()

# Flutter 빌드된 파일 제공
app.mount("/", StaticFiles(directory="./build/web", html = True), name = 'web')

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host = '127.0.0.1', port= 8000)
    