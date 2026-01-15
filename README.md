# Custom Skills

This repository contains reusable custom skills for AI agents. Each skill describes its purpose, workflow, and template/reference paths in `SKILL.md`.

A skill is a bundle of guidance, templates, and references that enables consistent execution of a specific task by an agent. For the open standard behind this concept, see [Agent Skills](https://github.com/agentskills/agentskills).

## Included skills

1. `backend-design-guide`
   - Provides backend design guidance from a DDD/hexagonal perspective.
   - Covers domain modeling, aggregate boundaries, state/concurrency decisions, and documentation flow.
2. `springboot-jpa-crud-core`
   - Provides scaffolding for a Spring Boot + Spring Data JPA CRUD API.
   - Includes Entity/Repository/Service/Controller/error handling/basic test templates.

## How to use skills

### Install skills

Copy or symlink `skills/<skill-name>` into your agent’s skills directory.

Claude Code example:
```bash
git clone https://github.com/saera-yook/custom-skills /tmp/custom-skills
cp -r /tmp/custom-skills/skills/backend-design-guide .claude/skills/
rm -rf /tmp/custom-skills
```

For Codex, installation may be performed with `skill-installer` by providing the GitHub directory URL:
```bash
skill-installer install https://github.com/saera-yook/custom-skills/tree/main/skills/backend-design-guide
```
After installing a skill, restart the agent to detect newly installed skills.

### Invoke skills

You may explicitly name a skill or describe the task in natural language.
For example, a request such as “Design a domain model” can automatically select `backend-design-guide`.

Examples:
- `Use backend-design-guide to outline the order system design.`
- `Create a User CRUD API.`

### Use templates and references

Each skill’s `SKILL.md` includes:

- Workflow steps
- Template paths (`assets/templates`)
- Reference materials (`references`)
- File layout rules and placeholders

Generate code and documentation based on those templates as needed.

## License

See the `LICENSE` in each skill directory.
