// Checks docs/api/openapi.yaml against docs/schema.prisma:
//  - every property of a schema marked `x-prisma-model: X` is a field
//    (column or relation) of Prisma model X, unless marked `x-computed: true`
//  - every schema named like a Prisma enum has exactly the same values
//
// Usage: node tool/check_api_matches_prisma.mjs [spec.yaml] [schema.prisma]
// Needs network the first time (npx fetches the pinned Redocly CLI).
import { execSync } from 'node:child_process';
import { mkdtempSync, readFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';

const REDOCLY = '@redocly/cli@2.96.0';

export function bundleSpec(specPath = 'docs/api/openapi.yaml') {
  const out = join(mkdtempSync(join(tmpdir(), 'openapi-')), 'openapi.json');
  // Fixed arguments (no user input), so a shell string is safe here.
  execSync(`npx --yes ${REDOCLY} bundle "${specPath}" --ext json -o "${out}"`, {
    stdio: 'ignore',
  });
  return JSON.parse(readFileSync(out, 'utf8'));
}

export function parsePrisma(path = 'docs/schema.prisma') {
  const models = new Map();
  const enums = new Map();
  let current = null;
  for (const raw of readFileSync(path, 'utf8').split(/\r?\n/)) {
    const line = raw.replace(/\/\/.*$/, '').trim();
    const open = line.match(/^(model|enum)\s+(\w+)\s*\{$/);
    if (open) {
      current = { kind: open[1], name: open[2], items: [] };
      continue;
    }
    if (!current) continue;
    if (line === '}') {
      (current.kind === 'model' ? models : enums).set(current.name, current.items);
      current = null;
      continue;
    }
    if (!line || line.startsWith('@@')) continue;
    current.items.push(line.split(/\s+/)[0]);
  }
  return { models, enums };
}

function main() {
  const [specPath, prismaPath] = process.argv.slice(2);
  const spec = bundleSpec(specPath);
  const { models, enums } = parsePrisma(prismaPath);
  const schemas = spec.components.schemas;
  const errors = [];
  let checkedModels = 0;
  let checkedEnums = 0;

  for (const [name, schema] of Object.entries(schemas)) {
    const model = schema['x-prisma-model'];
    if (model) {
      checkedModels++;
      const fields = models.get(model);
      if (!fields) {
        errors.push(`${name}: x-prisma-model "${model}" is not a Prisma model`);
        continue;
      }
      for (const [prop, propSchema] of Object.entries(schema.properties ?? {})) {
        if (propSchema['x-computed']) continue;
        if (!fields.includes(prop)) {
          errors.push(`${name}.${prop}: not a field of Prisma model ${model}`);
        }
      }
    }
    if (enums.has(name)) {
      checkedEnums++;
      const want = [...enums.get(name)].sort().join(',');
      const got = [...(schema.enum ?? [])].sort().join(',');
      if (want !== got) errors.push(`${name}: enum [${got}] != Prisma [${want}]`);
    }
  }

  if (errors.length) {
    console.error(errors.map((e) => `✗ ${e}`).join('\n'));
    process.exit(1);
  }
  console.log(
    `✓ ${checkedModels} model schemas and ${checkedEnums} enums match docs/schema.prisma`,
  );
}

if (import.meta.url === `file:///${process.argv[1].replace(/\\/g, '/')}` ||
    import.meta.url === `file://${process.argv[1]}`) {
  main();
}
