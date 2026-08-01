import json

from urirun_connector_human.connector import local_dispatch
from urirun_connector_human.urirun_bridge import urirun_bindings


def test_bindings_are_serializable_and_cover_human_workflow():
    document = urirun_bindings()
    routes = set(document["bindings"])
    assert {
        "human://{node}/task/create",
        "human://{node}/task/poll",
        "human://{node}/task/claim",
        "human://{node}/task/resolve",
        "human://{node}/task/cancel",
        "human://{node}/grant/satisfy",
    } == routes
    json.dumps(document)


def test_unknown_route_fails_closed():
    result = local_dispatch("human://operator/unknown/query/value", {})
    assert result["ok"] is False
    assert result["error"]["type"] == "RouteNotFound"
