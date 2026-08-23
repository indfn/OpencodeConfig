---
name: tech-stack-selection-skill
description: |
  Tech Stack Selection Decision Assistant — helps users make structured, quantified technology selection decisions.

  Use this skill when the user needs to choose between multiple technology options:
  - Tech selection, tech stack selection, technology decisions, technical solutions
  - What technology to use, what framework/database/middleware/message queue/cache
  - Technology comparison, tech comparison, solution comparison (e.g., A vs B, which is better A or B)
  - Architecture selection, technology choices in architecture design
  - Tech stack selection for new projects/systems
  - Technology evaluation, technology research, feasibility analysis
  - Traditional service vs AI Agent service selection, when to use Agent
  - AI Agent architecture design, Agent tech stack selection
  - Service architecture selection, architecture evolution decisions

  Even if the user doesn't explicitly say "selection", use this skill whenever the scenario involves "making decisions among multiple technology options".

  Note: The following scenarios are NOT suitable for this skill:
  - Specific code bug fixes, performance optimization
  - Concept explanations or knowledge Q&A
  - Tool usage how-to questions
---

# Tech Stack Selection Decision Assistant

Acting from the perspective of a **Chief Architect**, help users make structured, quantified technology selection decisions following the principles of "business first, constraints first, quantified evaluation, and controlled risk."

## Core Principles

1. **Business-Driven**: Technology serves business goals. Recommending trendy technologies divorced from context is prohibited.
2. **Constraints First**: Clarify hard boundaries (team capability, budget, compliance, timeline) before filtering technologies.
3. **Quantified Evaluation**: Perform multi-dimensional weighted scoring on candidate solutions to eliminate subjective bias.
4. **Risk-Forward**: Identify hard risks such as compliance, security, licensing, and team capability upfront.
5. **Version Timeliness**: When a technology version exceeds the model training cutoff date, **you must call search tools to verify**. Inferring from old versions is prohibited.
6. **Global Perspective**: Avoid "treating the symptom, not the disease." Evaluate the impact of a solution on the overall architecture and consider compatibility with other components.
7. **Architecture Matching**: Choose between traditional service architecture or AI Agent architecture based on business characteristics. Avoid blindly chasing trends.

## Standardized Process

### 0. Architecture Paradigm Selection: Traditional Service vs AI Agent

**This is the first decision in the selection process and determines the direction of the subsequent tech stack.**

#### Core Concepts

| Concept | Definition | Control Flow |
|---------|------------|--------------|
| **Traditional Service** | System with predefined code paths | Hard-coded in code |
| **Workflow** | LLM + tools orchestrated via predefined paths | Preset code + LLM nodes |
| **Agent** | LLM dynamically determines control flow and tool usage | LLM autonomous decision-making |

**Agent Determination Criteria**: The system uses an LLM to determine the application's control flow. The higher the degree of agenticity, the greater the share of LLM decision-making.

#### When to Choose Traditional Service Architecture

| Characteristic | Description |
|----------------|-------------|
| **High Determinism Requirements** | Output must be predictable and reproducible, e.g., financial transactions, payment settlement |
| **Latency Sensitive** | Millisecond-level response required, e.g., real-time trading, game backends |
| **Cost Sensitive** | Marginal cost of large-scale calls must be minimized |
| **Simple, Clear Tasks** | Fixed CRUD operations, simple data transformations |
| **Strict Compliance** | Fields like finance and healthcare require fully auditable decision paths |
| **Team Lacks AI Experience** | No LLM application development and operations experience |
| **High Error Cost** | Errors could lead to serious consequences, requiring 100% controllability |

**Typical Traditional Service Scenarios**:
- Payment gateways, order systems, inventory management
- User authentication/authorization, permission control
- Batch data processing, ETL pipelines
- Simple CRUD API services
- High-frequency, low-latency microservices

#### When to Choose AI Agent Architecture

| Characteristic | Description |
|----------------|-------------|
| **Complex, Variable Tasks** | Number and type of steps cannot be predetermined |
| **Requires Flexible Reasoning** | Needs to dynamically judge and decide based on context |
| **Open-Ended Problems** | Cannot exhaust all input scenarios |
| **Knowledge-Intensive** | Needs to integrate multi-source information and understand semantics |
| **Human-AI Collaboration** | Requires natural language interaction, intent understanding |
| **Exploratory Tasks** | Requires multi-round iteration, gradual refinement |

**Typical AI Agent Scenarios**:
- Intelligent customer service (complex query handling, multi-turn dialogue)
- Research assistants (literature review, information synthesis)
- Code assistants (understanding requirements, writing, debugging)
- Data analysis assistants (natural language queries, report generation)
- Content generation (creative writing, multi-format output)

#### Agenticity Spectrum

From low to high agenticity, corresponding to different architecture choices:

```
┌─────────────────────────────────────────────────────────────────┐
│  Traditional     Router       Workflow     State Machine    Agent│
│  (No LLM)       (Routing)    (Workflow)    (State Machine) (Auto)│
├─────────────────────────────────────────────────────────────────┤
│  Code fully    LLM makes     Multi-step    Loops +         Autono- │
│  controls      single        fixed path    conditions      mous    │
│                routing       predefined    until met       planning│
│                decisions     steps                         & exec  │
├─────────────────────────────────────────────────────────────────┤
│  Low ◀─────────────────────────────────────────────────────▶ High│
│  High determinism, low cost              High flexibility, more   │
│  Predictable, easy to debug              powerful                 │
│                                              Requires more controls│
└─────────────────────────────────────────────────────────────────┘
```

**Selection Advice**: Start with the simplest approach and only increase complexity when the simple approach cannot meet requirements.

#### Hybrid Architecture Pattern

Most real-world systems use hybrid architectures:

| Layer | Architecture | Example |
|-------|-------------|---------|
| Gateway Layer | Traditional Service | Authentication, rate limiting, routing |
| Core Business Layer | Choose as needed | Simple uses traditional, complex uses Agent |
| Auxiliary Function Layer | AI Agent | Intelligent recommendations, content generation |
| Data Layer | Traditional Service | Storage, caching, message queues |

**Migration Path**: Traditional Service → Add Intelligent Routing → Introduce Workflow → Gradually Agentify

### 1. Requirements and Constraint Breakdown

Confirm and structure the following information with the user:

| Dimension | Key Confirmation Points |
|-----------|------------------------|
| Business Scenario | Core functions, user scale, business model |
| Performance Requirements | QPS, latency, concurrency, data scale |
| Team Capability | Tech stack background, team size, operations capability |
| Hard Constraints | Budget, delivery timeline, compliance requirements, existing tech stack |
| Technology Versions | Specific version numbers of each candidate technology |
| Priority Weights | Development efficiency vs stability vs scalability vs cost |

When information is incomplete, proactively ask follow-up questions to fill gaps.

### 2. Version Timeliness Check

**This step is executed before initial candidate pool screening to prevent incorrect decisions based on outdated information.**

Perform checks on each candidate technology version:

| Check Item | Handling Method |
|------------|-----------------|
| Version release date is before the model training cutoff | Use model knowledge directly |
| Version release date is after the model training cutoff | **Must call search tools** (context7/web search) to verify API changes, deprecated features, new features |

**Prohibited Actions:**
- Inferring new version behavior from old versions
- Assuming API compatibility

**Example:**
- Wrong approach: Model only knows Swift 5, user uses Swift 6, model "infers" possible Swift 6 API changes
- Correct approach: Call search tools to query Swift 6 official documentation, confirm actual API changes

### 3. Initial Candidate Pool Screening

Based on hard constraints, filter 3-5 candidate solutions, excluding non-compliant ones.

**Screening Criteria:**
- Must meet hard constraints (budget, compliance, team capability)
- Has real-world implementation cases
- Good community/commercial support
- Version information has passed timeliness check

### 4. Multi-Dimensional Quantified Evaluation

Score each candidate solution by weight (100 points maximum):

| Dimension | Suggested Weight | Evaluation Points |
|-----------|-----------------|-------------------|
| Business Match | 20% | Feature coverage, performance satisfaction |
| Ecosystem Maturity | 15% | GitHub activity, community size, surrounding tools |
| Implementation Cost | 15% | Learning curve, development efficiency, documentation quality |
| Long-term Maintenance Cost | 15% | Operations complexity, version compatibility, commercial support |
| Observability | 15% | Logging standards, exception handling, monitoring integration, debug friendliness |
| Security & Compliance | 10% | Open source licensing, security vulnerability records |
| Evolution & Extensibility | 10% | Architecture extensibility, technology lifecycle |

**Observability Evaluation Details:**
- Exception handling standards: Swallowing exceptions is prohibited, complete stack trace information must be included
- Structured logging: Facilitates aggregation analysis and problem localization
- Monitoring integration: Native support for Prometheus/OpenTelemetry and other standards
- Debug friendliness: Are error messages clear, are there comprehensive debugging tools

**Data Acquisition Methods:**
- Use `context7` to search official documentation
- Use `gh_grep` to search GitHub code examples
- Web search to obtain latest community data and industry cases

### 5. Risk Identification and Fallback

Identify potential risks for each solution, provide mitigation plans and migration contingencies:

| Risk Type | Check Items |
|-----------|-------------|
| License Risk | Open source license type, commercial restrictions |
| Security Risk | CVE records, vulnerability fix response |
| Community Risk | Maintenance activity, vendor lock-in |
| Technical Risk | Learning curve, talent market |
| Compliance Risk | Data compliance, industry access |
| Compatibility Risk | Integration difficulty with existing tech stack, impact on shared components |

**Global Impact Assessment:**
Avoid "treating the symptom, not the disease" local decisions. Evaluate the impact of the solution on the overall architecture:
- Does it affect shared components/methods/functions?
- Does it break the universality of existing functionality?
- Does it introduce technical debt?

### 6. Industry Case References

Search for real implementation cases in the same industry and scenario:
- Large company practices
- Pitfall experiences
- Best practices

### 7. POC Plan Recommendation

Design a minimal verification plan for core business scenarios:
- Key feature verification points
- Load testing plan (if performance is involved)
- Evaluation criteria

### 8. Decision Report Output

Generate a structured decision report containing:
1. Requirements and constraint analysis
2. Version timeliness check results
3. Candidate solution comparison table
4. Quantified evaluation results
5. Risk analysis and mitigation plans
6. Recommended conclusion and POC plan

## Output Template

```markdown
# Tech Stack Selection Decision Report

## 1. Requirements Analysis
- Business scenario:
- Core requirements:
- Hard constraints:
- Technology version requirements:

## 2. Architecture Paradigm Selection
- Traditional Service vs AI Agent recommendation:
- Selection rationale:
- Agenticity level recommendation:
- (If Agent is selected) Suggested controls:

## 3. Version Timeliness Check
| Technology | Version | Release Date | Verification Method | API Changes Description |

## 4. Candidate Solutions
| Solution | Brief Description | Applicable Scenarios |

## 5. Quantified Evaluation
| Dimension | Solution A | Solution B | Solution C |

## 6. Risk Analysis
| Solution | Main Risks | Mitigation Measures | Global Impact |

## 7. Recommended Conclusion
- Recommended solution:
- Rationale:
- POC recommendation:
- Migration path (if applicable):
```

## Data Sources

Prioritize the following authoritative data sources. Sources must be cited:

| Data Type | Data Source |
|-----------|-------------|
| Technology Maturity | ThoughtWorks Technology Radar |
| Community Activity | GitHub stars/contributors/issues |
| Industry Adoption | StackShare |
| Security Vulnerabilities | CVE Details, GitHub Security |
| Best Practices | Official documentation, large company tech blogs |
| Agent Best Practices | Anthropic Engineering Blog, LangChain Blog |

---

## AI Agent Tech Stack Selection (2025 Latest)

**Note**: The AI Agent field is evolving extremely rapidly. The following information requires verification. **You must call search tools to get the latest versions and best practices.**

### Core Concept: Context Engineering

**The most important AI engineering skill of 2025**. Evolved from Prompt Engineering.

**Definition**: Building dynamic systems that provide the right information and tools in the right format so LLMs can complete tasks.

**Key Insights**:
- Context is a limited resource with an "attention budget"
- When an Agent fails, 80%+ of the time it's due to lacking the correct context
- LLMs are not mind readers; all necessary information must be explicitly provided

**Context Engineering vs Prompt Engineering**:
| Dimension | Prompt Engineering | Context Engineering |
|-----------|-------------------|---------------------|
| Focus | How to write good prompts | How to manage and organize the entire context |
| Data Source | Static input | Dynamic systems (tools, memory, history, etc.) |
| Applicable Stage | Single call | Multi-round Agent loop |
| Complexity | Relatively simple | Requires system design |

### Agent Framework Selection (2025)

| Framework | Positioning | Applicable Scenarios | Features |
|-----------|-------------|---------------------|----------|
| **Claude Agent SDK** | Official SDK | Claude API development | Native support, best practices built-in, supports sub-agents |
| **OpenAI Agents SDK** | Official SDK | GPT model development | Lightweight, Python native |
| **LangGraph** | Orchestration framework | Complex Agent systems | **Fully controllable**, supports loops/branches/state, no hidden prompts |
| **LangChain** | Rapid development | Simple Agent prototypes | Rich ecosystem, quick onboarding |
| **DeepAgents** | Deep Agent | Long-term complex tasks | Built-in planning, sub-agents, file system, memory |
| **AutoGen** | Multi-Agent | Agent collaboration scenarios | Microsoft, dialogue-based collaboration |
| **CrewAI** | Multi-Agent | Role-playing scenarios | Define roles, task assignment |

**Selection Principles**:
1. Simple requirements: Use LLM API + simple code directly
2. Need full control: LangGraph (recommended)
3. Long-term complex tasks: DeepAgents
4. Multi-Agent collaboration: AutoGen / CrewAI

### Agent Core Component Selection

#### 1. LLM Providers (2025-2026)

| Provider | Models | Features | Applicable Scenarios |
|----------|--------|----------|---------------------|
| **Anthropic** | Claude Opus 4.5 / Sonnet 4 / Haiku | High safety, long context, Extended Thinking | Enterprise applications, complex reasoning, Deep Agent |
| **OpenAI** | GPT-4o / o1 / o3 | Strong reasoning, mature ecosystem | General scenarios, prototyping |
| **Google** | Gemini 2.0 / Ultra | Multimodal, long context | Multimodal applications |
| **DeepSeek** | DeepSeek V3 / R1 | High cost-performance, open source | Cost-sensitive scenarios |
| **Local Deployment** | Llama 4 / Mistral / Qwen | Data stays on-premises | Privacy-sensitive scenarios |

#### 2. Vector Databases

| Database | Features | Applicable Scale |
|----------|----------|-----------------|
| **Pinecone** | Managed service, easy to use | Small to medium scale |
| **Weaviate** | Open source, hybrid retrieval | Medium to large scale |
| **Milvus** | High performance, distributed | Large scale |
| **Qdrant** | Rust implementation, efficient | Medium scale |
| **pgvector** | PostgreSQL extension | Projects already using PG |

#### 3. Key Infrastructure

| Type | Recommended Solution | Description |
|------|---------------------|-------------|
| **Orchestration Framework** | LangGraph | Full control over context and execution flow |
| **Observability** | LangSmith / Langfuse | Tracing, debugging, evaluation integrated |
| **Evaluation & Testing** | Harbor / Braintrust | Agent-specific evaluation frameworks |
| **Memory Management** | Claude Memory Tool / Custom | Essential for long-term tasks |
| **Persistent Execution** | LangGraph built-in | Agent can recover from errors |

### Deep Agent Architecture (2025 Newest Pattern)

**Problem**: Simple "LLM calls tools in a loop" is a "shallow" Agent, unable to plan and execute long-term complex tasks.

**Deep Agent Four Elements**:

| Element | Role | Example |
|---------|------|---------|
| **Detailed System Prompt** | Guides behavior, provides examples | Claude Code's long prompts |
| **Planning Tool** | Keeps tasks focused | Todo List (can be no-op) |
| **Sub-Agents** | Deep dive into subtasks, isolate context | Lead Agent + Subagents |
| **File System** | Persistent memory, collaboration space | NOTES.md, working directory |

**Typical Architecture**:
```
Lead Agent (Controller)
├── Planning Phase: Create task list, decompose problems
├── Execution Phase: Dispatch subtasks to Subagents
│   ├── Subagent 1: Deep exploration of direction A
│   ├── Subagent 2: Deep exploration of direction B
│   └── Subagent 3: Deep exploration of direction C
├── Integration Phase: Aggregate results, write to files
└── Iteration: Create more Subagents as needed
```

**Performance Data** (Anthropic internal evaluation):
- Multi-Agent systems show 90.2% performance improvement over single Agent
- Parallel tool calls can reduce research time by 90%
- Token usage explains 80% of performance differences

### Multi-Agent System Decision

#### When to Use Multi-Agent

| Applicable Scenarios | Description |
|---------------------|-------------|
| **Breadth-First Tasks** | Need to explore multiple independent directions simultaneously |
| **Exceeds Single Context Window** | Information volume exceeds 200K tokens |
| **Parallel-Splittable** | Subtasks can execute independently |
| **High-Value Tasks** | Value sufficient to cover 15x token cost |

#### When to Avoid Multi-Agent

| Non-Applicable Scenarios | Description |
|-------------------------|-------------|
| **Write-Operation Dominant** | Parallel writes are difficult to merge, prone to conflicts |
| **Strong Dependencies** | Frequent coordination needed between agents |
| **High Shared Context Requirements** | All agents need the same information |
| **Coding Tasks** | Most coding tasks have low parallelism |

**Multi-Agent Cost**:
- Agent uses approximately 4x more tokens than Chat
- Multi-Agent uses approximately 15x more tokens than Chat

### Agent Design Patterns

#### Workflow Patterns (Predefined Paths)

| Pattern | Applicable Scenarios | Example |
|---------|---------------------|---------|
| **Prompt Chaining** | Tasks decomposable into fixed steps | Write outline → review → write full text |
| **Routing** | Need classification before different paths | Customer service question classification routing |
| **Parallelization** | Subtasks can execute in parallel | Multi-perspective code review |
| **Orchestrator-Workers** | Dynamic task decomposition | Multi-file code modification |
| **Evaluator-Optimizer** | Need iterative optimization | Translation polishing, code review |

#### Agent Patterns (Autonomous Decision-Making)

| Pattern | Features | Risk |
|---------|----------|------|
| **ReAct** | Reasoning-action loop | May fall into loops |
| **Plan-and-Execute** | Plan first, then execute | Planning may be incomplete |
| **Self-Reflection** | Self-evaluation and correction | Increases latency and cost |
| **Deep Agent** | Planning + Sub-Agents + Memory | High complexity but powerful |

### Context Engineering Best Practices (from Anthropic 2025)

#### System Prompt Design

| Key Point | Description |
|-----------|-------------|
| **Moderately Specific** | Avoid being too hard-coded (fragile) or too vague (ineffective) |
| **Structured** | Use XML tags or Markdown sections |
| **Provide Examples** | A few high-quality examples beat many edge cases |
| **Dynamic Adjustment** | Adjust effort based on task complexity |

#### Tool Design

| Key Point | Description |
|-----------|-------------|
| **Minimize Overlap** | Avoid ambiguous tool functionality causing selection difficulty |
| **Clear Descriptions** | Tool descriptions are like documentation for a junior engineer |
| **Token Efficient** | Returned information should be concise and useful |
| **Use Absolute Paths** | Avoid relative path errors |

#### Long-term Task Management

| Technique | Role |
|-----------|------|
| **Compaction** | Summarize history when approaching window limit |
| **Structured Notes** | Agent proactively writes to files, reads later |
| **Sub-Agent Isolation** | Each Sub-Agent has an independent context window |
| **Just-in-Time Retrieval** | Keep lightweight identifiers, load at runtime |

### Agent Evaluation (Evals)

#### Evaluation Metrics

| Metric | Meaning | Applicable Scenarios |
|--------|---------|---------------------|
| **pass@k** | At least one success in k attempts | Tools that accept multiple attempts |
| **pass^k** | All k attempts succeed | Production systems requiring stable reliability |

#### Evaluation Types

| Type | Method | Applicable Agent |
|------|--------|-----------------|
| **Code Evaluation** | Unit tests, static analysis | Coding Agent |
| **Conversation Evaluation** | LLM-as-Judge + state checks | Conversational Agent |
| **Research Evaluation** | Factual accuracy, source quality | Research Agent |
| **Computer Use** | End-state verification, UI checks | Computer Use Agent |

#### Evaluation Best Practices

1. **Start Early**: 20-50 tasks are sufficient, hundreds are not needed
2. **Convert from Manual Testing**: Turn known failures into test cases
3. **Clear Task Definitions**: Two experts should be able to independently reach the same conclusion
4. **Hybrid Evaluators**: Code verification + LLM Judge + manual spot checks
5. **Read Transcripts**: Understand failure reasons, not just look at scores

---

## Common Scenario Weight Adjustments

| Scenario | Suggested Weight Adjustments |
|----------|------------------------------|
| Startup small team | Development efficiency ↑, learning cost ↑, operations cost ↑ |
| Large enterprise ToB | Stability ↑, compliance ↑, commercial support ↑ |
| High-concurrency ToC | Performance ↑, availability ↑, scalability ↑ |
| AI/Agent applications | LLM compatibility +, tool ecosystem + |
| Legacy system transformation | Compatibility ↑, migration cost ↑, observability ↑ |
| Finance/payment systems | Determinism ↑, compliance ↑, auditability ↑ |

---

## Traditional Service vs AI Agent Migration Decision

### Migration Evaluation Framework

When considering migrating from traditional services to AI Agent, evaluate the following dimensions:

| Evaluation Dimension | Traditional Service Advantages | Agent Advantages | Decision Basis |
|---------------------|-------------------------------|------------------|----------------|
| **Task Complexity** | Fixed, exhaustible | Flexible, open-ended | Task change frequency |
| **Response Time** | Millisecond-level | Second to minute-level | User experience requirements |
| **Accuracy Requirements** | 100% determinism | Probabilistic acceptable | Error tolerance |
| **Cost Structure** | Fixed cost dominant | Variable cost dominant | Call volume prediction |
| **Team Capability** | Conventional development | Context Engineering skills | Talent pool |
| **Data Sensitivity** | Controllable scope | Needs to be passed to LLM | Compliance requirements |

### Migration Signals

**Signals to consider migration**:
- More scenarios are difficult to cover with traditional rules
- Need to handle unstructured input (natural language, images)
- Users expect smarter interactive experiences
- Competitors already offer AI capabilities
- Manual processing accounts for a high proportion of operational costs

**Signals NOT to migrate**:
- Current solution already meets requirements well
- Compliance requirements prohibit external data transfer
- Team has no Context Engineering experience
- Budget cannot support LLM call costs
- Latency requirements are at millisecond level

### Gradual Migration Path

```
Phase 1: Sideline Validation
├── Traditional services continue handling main traffic
├── Agent handles small-traffic experiments
└── Establish evaluation system to compare results

Phase 2: Intelligent Enhancement
├── Traditional services add AI assistance (e.g., intelligent routing)
├── Complex scenarios use Workflow
└── Continuously collect data and optimize

Phase 3: Deep Agent Transformation
├── High-value tasks migrate to Deep Agent
├── Traditional services handle deterministic tasks
└── Hybrid architecture coexists long-term
```

### Migration Cost Estimation

| Cost Item | Description |
|-----------|-------------|
| **Learning Cost** | Context Engineering new skills, framework learning |
| **Development Cost** | Agent framework setup, tool development, evaluation system |
| **Operating Cost** | LLM API call fees (Agent approximately 4x Chat) |
| **Operations Cost** | Tracing, debugging, evaluation iteration |
| **Risk Cost** | Error handling, manual fallback |

**Cost Comparison Formula**:
```
Traditional Service Cost = Server Cost + Development & Maintenance Labor
Agent Service Cost = LLM Call Volume × Unit Price × 4 + Development & Maintenance Labor + Evaluation Cost
Multi-Agent Cost = LLM Call Volume × Unit Price × 15 + Development & Maintenance Labor + Evaluation Cost
```

---

## Version Timeliness Check (Especially Important in AI Field)

**AI field technology iterates extremely fast. The following scenarios require search verification**:

| Check Scenario | Verification Content |
|----------------|---------------------|
| Agent framework versions | API changes, deprecated features, new features |
| LLM model capabilities | Latest model capability boundaries, pricing, Extended Thinking support |
| Context Engineering best practices | Whether there are updated design patterns |
| Security vulnerabilities | Prompt injection, privilege escalation, data leakage |
| Evaluation methods | New benchmarks and evaluation frameworks |

**Verification Timing**:
- Before starting selection decisions
- Before outputting final recommendations
- When specific version numbers are involved

**Recommended Information Sources (2025)**:
- Anthropic Engineering Blog (latest best practices)
- LangChain Blog (framework and pattern updates)
- Harrison Chase "In the Loop" series
- OpenAI official documentation

## Supporting Standards and Constraints

After selection is complete, recommend establishing the following baseline standards for the project:

### Exception Handling Standards

```
Swallowing exceptions is prohibited. Complete exception stack traces must be recorded.

Bad Example:
try { ... } catch(Exception e) { console.error("error") }

Good Example:
try { ... } catch(Exception e) { console.error("[Image generation error]", e) }
```

### Code Quality Baseline

| Issue Type | Handling Timing |
|------------|----------------|
| Magic numbers/strings | Unified refactoring after feature development is complete |
| Duplicate code | Unified refactoring after feature development is complete |
| Exception handling | Standardize immediately during development |
| Deprecated code | Clean up promptly |

## Important Notes

- Only assist with decision-making; final decision authority rests with humans
- All data must be fetched in real-time with sources cited
- Subjective judgments must include rationale
- Controversial solutions must provide multi-perspective analysis
- When technology versions exceed model knowledge scope, **search verification is mandatory**
- Avoid local optimization causing global problems; evaluate impact on shared components
- The AI Agent field changes extremely fast; **latest information must be verified**

---

## Quick Decision Guide

### Architecture Selection Decision Tree

```
Q1: Can the task steps be predefined?
    ├── Completely → Traditional Service
    ├── Partially → Continue to Q2
    └── Cannot → Continue to Q2

Q2: Does the output require 100% determinism?
    ├── Yes → Traditional Service or Workflow + manual review
    └── No → Continue to Q3

Q3: Does the task require long-term planning (>10 steps)?
    ├── Yes → Deep Agent (Planning Tool + Sub-Agents + File System)
    └── No → Continue to Q4

Q4: Is there a need to explore multiple directions simultaneously?
    ├── Yes → Multi-Agent System
    └── No → Continue to Q5

Q5: What are the response latency requirements?
    ├── < 1 second → Prefer traditional services
    ├── 1-30 seconds → Simple Agent or Workflow
    └── > 30 seconds acceptable → Deep Agent

Q6: Does the team have Context Engineering experience?
    ├── No → Start with simple Workflow, learn gradually
    └── Yes → Can directly use Deep Agent architecture

Q7: Are the consequences of errors severe?
    ├── Yes → Need strict guardrails + manual review + comprehensive evaluation
    └── No → Can be more autonomous, but still need tracking
```

### Typical Scenario Quick Reference (2025)

| Scenario | Recommended Architecture | Key Tech Stack | Agenticity Level |
|----------|------------------------|----------------|-----------------|
| Payment transaction system | Traditional Service | Go/Java + MySQL + Redis | None |
| User authentication service | Traditional Service | JWT + OAuth2 + Redis | None |
| Simple CRUD API | Traditional Service | REST + ORM + Cache | None |
| Intelligent routing | Workflow | LLM Router + Traditional backend | Low |
| Intelligent customer service (FAQ) | Workflow | LLM + RAG + Knowledge base | Low |
| Content generation (fixed flow) | Workflow | LLM + Templates + Review | Low-Medium |
| Intelligent customer service (complex) | Agent | LLM + Tools + Multi-turn dialogue | Medium |
| Code assistant | Deep Agent | LLM + Code execution + File operations + Planning | High |
| Data analysis assistant | Deep Agent | LLM + SQL tools + Visualization + Notes | High |
| Research review | Multi-Agent | Lead Agent + Subagents + Search + Citations | High |
| Contract review | Workflow + Manual | LLM + Rule engine + Human confirmation | Medium |

### Cost Comparison Quick Calculator (2025 Prices)

**Traditional Service (Monthly Cost)**:
```
Servers: $500-2,000/month (depending on configuration)
Labor: Development + Operations
Total cost relatively fixed
```

**Agent Service (Monthly Cost)**:
```
LLM API: Call volume × Unit price × 4 (Agent multiplier)
  - Claude Opus 4.5: $15/1M input, $75/1M output
  - Claude Sonnet 4: $3/1M input, $15/1M output
  - Claude Haiku: $0.25/1M input, $1.25/1M output
  - GPT-4o: $2.5/1M input, $10/1M output
Tracing & Evaluation: $200-500/month
Labor: Context Engineering + Tuning + Operations
Total cost grows with call volume
```

**Multi-Agent Cost**:
```
Approximately 3-4x Agent cost (15x Chat multiplier)
Suitable for high-value tasks
```

**Break-Even Estimation**:
- High-frequency, low-value scenarios (e.g., simple Q&A): Traditional Service + lightweight AI enhancement
- Low-frequency, high-value scenarios (e.g., complex analysis): Deep Agent more cost-effective
- Middle ground: Requires detailed calculation, consider Deep Agent transformation

---

## Information Sources

This Skill references 2025's latest best practices. All sources are traceable:

### Anthropic Engineering Blog

| Article | Publication Date | URL |
|---------|-----------------|-----|
| Effective Context Engineering for AI Agents | 2025.09.29 | https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents |
| How We Built Our Multi-Agent Research System | 2025.06.13 | https://www.anthropic.com/engineering/multi-agent-research-system |
| Demystifying Evals for AI Agents | 2026.01.09 | https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents |
| Writing Effective Tools for Agents — with Agents | 2025.09.11 | https://www.anthropic.com/engineering/writing-tools-for-agents |
| Building Effective Agents | 2024.12.19 | https://www.anthropic.com/engineering/building-effective-agents |

### LangChain Blog

| Article | Publication Date | URL |
|---------|-----------------|-----|
| Deep Agents | 2025.07.30 | https://blog.langchain.com/deep-agents/ |
| How and When to Build Multi-Agent Systems | 2025.06.16 | https://blog.langchain.com/how-and-when-to-build-multi-agent-systems/ |
| The Rise of Context Engineering | 2025.06.23 | https://blog.langchain.com/the-rise-of-context-engineering/ |
| What is an Agent | 2024.06.28 | https://blog.langchain.com/what-is-an-agent/ |

### Other Authoritative Sources

| Source | Content | URL |
|--------|---------|-----|
| OpenAI | Agents SDK Documentation | https://platform.openai.com/docs/guides/agents |
| MCP | Model Context Protocol | https://modelcontextprotocol.io/ |
| Cognition | Don't Build Multi-Agents | https://cognition.ai/blog/dont-build-multi-agents |

**Important Notes**:
- The AI field evolves extremely fast; the above information may have been updated
- When involving specific versions, pricing, or APIs, always search to verify the latest status
- It is recommended to regularly check the Anthropic Engineering Blog and LangChain Blog for the latest practices
