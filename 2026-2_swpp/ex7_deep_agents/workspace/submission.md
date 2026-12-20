# What is LangGraph?

LangGraph is a low-level framework and runtime for building stateful agent workflows. It provides a structured way to manage multi-step AI agent processes beyond simple sequential chains.

**Nodes, edges, and state:**
- **Nodes** represent units of work or actions within a workflow (e.g., an LLM call, function execution, thought step)
- **Edges** control routing of execution between nodes (forward paths, conditional branches, loops)
- **State** is the shared context object that carries data across nodes, enabling communication between steps. This separation lets workflows branch, loop, and retain intermediate results without external persistence layers.

**Key capabilities:**
- Supports workflows with branching and looping patterns, including model/tool loops where a system loops over reasoning tools until convergence
- With persistence enabled, checkpoints provide durable execution so interrupted workflows can be resumed later
- Human-in-the-loop workflows can pause at nodes for human review and approval before proceeding
- Designed as a low-level primitive, it integrates broadly with other LangChain tools and custom builders

**Practical use case:**
A research assistant workflow that retrieves background facts, drafts a report based on those facts, and pauses at an approval node so a human can review before final output — illustrating branching, looping state updates, and human-in-the-loop gating.

## Sources

- research-agent subagent
- Its local mock_search tool (mock lookup)
- LangGraph documentation reference: https://docs.langchain.com/oss/python/langgraph/overview