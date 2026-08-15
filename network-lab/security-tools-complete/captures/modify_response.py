from mitmproxy import http

def response(flow: http.HTTPFlow) -> None:
    if "healthz" in flow.request.pretty_url:
        # Intercept the response and modify it
        flow.response.text = "gateway is HACKED by Antigravity AI\n"
        flow.response.headers["X-Modified-By"] = "Antigravity-AI"
