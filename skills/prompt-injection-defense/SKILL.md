---
name: prompt-injection-defense
description: >-
  Audit and harden LLM-powered web apps, chatbots, RAG pipelines, and AI agents
  against Direct and Indirect Prompt Injection, tool-use abuse, system-prompt
  secret leaks, and output exfiltration. Use when building or reviewing AI
  features, system prompts, RAG ingestion, or LLM tool calling.
---

# Prompt Injection & AI Feature Defense

Use this skill whenever a web application passes user input, retrieved documents (RAG), web scrapes, emails, or third-party data to an LLM—or lets an LLM invoke tools/APIs or render output back to users.

## Core Security Invariant

> **Untrusted text in context must never become trusted control flow.** Treat user prompts, RAG chunks, fetched web pages, and LLM outputs as untrusted data enforced by deterministic server-side code—never rely on prompt wording alone as a security boundary.

## Quick Audit Checklist

1. **System vs. Data Isolation (Direct & Indirect Injection)**
   - Keep instructions strictly in `system`/`developer` roles; never interpolate untrusted user input or retrieved documents into the system prompt.
   - Wrap untrusted content (user messages, RAG chunks, emails, HTML scrapes) in explicit data delimiters and strip hidden/obfuscated text (`display: none`, HTML comments, zero-width chars) during ingestion.
   - Read [Context & RAG Isolation](./references/context-and-rag-isolation.md).

2. **Tool-Calling Least Privilege & Server Authorization**
   - Restrict LLM tools to the minimum required read/write scope and validate every tool argument with strict server-side schemas and allowlists.
   - Enforce user/tenant authorization (`session.user.id`) inside tool backends—never let the model pass arbitrary `userId`, `tenantId`, file paths, or internal URLs (SSRF).
   - Require explicit human confirmation before high-impact actions (deletes, payments, permission changes, external emails/webhooks).
   - Read [Tool & Output Guardrails](./references/tool-and-output-guardrails.md).

3. **Output Handling, Secret Isolation & Exfiltration Prevention**
   - Never embed API keys, private tokens, or secrets inside system prompts.
   - Sanitize LLM output before rendering (prevent XSS and Markdown image/link exfiltration like `![](https://...)`) and never pass LLM output into `eval()`, raw SQL, or shell commands.
   - Read [Tool & Output Guardrails](./references/tool-and-output-guardrails.md).
