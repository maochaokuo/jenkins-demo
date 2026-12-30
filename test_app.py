from app import app

client = app.test_client()


def test_health():
    res = client.get("/health")
    assert res.status_code == 200
    assert res.get_json()["status"] == "ok"


def test_add():
    assert client.get("/add/2/3").get_json()["result"] == 5
