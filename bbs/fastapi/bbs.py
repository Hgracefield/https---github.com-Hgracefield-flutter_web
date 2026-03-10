import pymysql
from fastapi import APIRouter


router = APIRouter()


def connect():
    return pymysql.connect(
        host="127.0.0.1",
        user="root",
        password="qwer1234",
        database="flutter",
        charset="utf8",
    )


@router.get("/select")
async def select():
    conn = connect()
    try:
        with conn.cursor() as cursor:
            sql = """
                SELECT bId, bName, bTitle, bContent, bDate
                FROM board
                ORDER BY bDate DESC
            """
            cursor.execute(sql)
            rows = cursor.fetchall()
            column_names = [desc[0] for desc in cursor.description]
    finally:
        conn.close()

    results = [dict(zip(column_names, row)) for row in rows]
    return {"results": results}
