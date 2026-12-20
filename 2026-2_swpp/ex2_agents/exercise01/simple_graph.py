"""Exercise 1 (slides 33-41): weather bot with LangGraph, no LLM.

Fill in the TODOs below, following the slides.
"""

from typing import Literal, Optional, TypedDict
from langgraph.graph import StateGraph, END, START


class State(TypedDict):
    message: str
    location: Optional[str]
    forecast: Optional[str]
    response: str


def extract_location(message: str) -> Optional[str]:
    words = message.split()
    if "in" in words:
        index = words.index("in")
        if index + 1 < len(words):
            return words[index + 1]
    return None


def is_ambiguous(location: str) -> bool:
    return len(location) < 3


def fetch_weather_data(location: str) -> str:
    weather_data = {
        "new york": "Sunny, 25°C",
        "london": "Rainy, 15°C",
        "seoul": "Cloudy, 20°C",
        "tokyo": "Snowy, 5°C",
        "paris": "Windy, 10°C",
    }
    return weather_data.get(location, "Weather data not available")


def generate_location_clarification(location: str) -> str:
    return f"Could you please provide more details about the location '{location}'?"


def format_weather_response(location: str, forecast: str) -> str:
    return f"The weather in {location} is: {forecast}"


def parse_message(state: State):
    location = extract_location(state["message"])
    return {"location": location, "forecast": state.get("forecast")}


def get_forecast(state: State):
    forecast = fetch_weather_data(state["location"])
    return {"location": state["location"], "forecast": forecast}


def clarify_location(state: State):
    clarification = generate_location_clarification(state["location"])
    return {
        "message": clarification,
        "location": state["location"],
        "forecast": state.get("forecast"),
    }


def generate_response(state: State):
    response = format_weather_response(state["location"], state["forecast"])
    return {
        "response": response,
        "location": state["location"],
        "forecast": state["forecast"],
    }


def check_location(state: State) -> Literal["valid", "invalid", "ambiguous"]:
    if not state["location"]:
        return "invalid"
    if is_ambiguous(state["location"]):
        return "ambiguous"
    return "valid"


graph_builder = StateGraph(State)
graph_builder.add_node("parse_message", parse_message)
graph_builder.add_node("get_forecast", get_forecast)
graph_builder.add_node("clarify_location", clarify_location)
graph_builder.add_node("generate_response", generate_response)

graph_builder.add_edge(START, "parse_message")
graph_builder.add_conditional_edges(
    "parse_message",
    check_location,
    {
        "valid": "get_forecast",
        "ambiguous": "clarify_location",
        "invalid": END,
    },
)
graph_builder.add_edge("get_forecast", "generate_response")
graph_builder.add_edge("generate_response", END)
app = graph_builder.compile()


if __name__ == "__main__":
    with open("graph.png", "wb") as f:
        f.write(app.get_graph(xray=True).draw_mermaid_png())

    result = app.invoke({"message": "What is the weather in seoul"})
    print(result["response"])
