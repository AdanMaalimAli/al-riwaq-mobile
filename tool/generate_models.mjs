// Generates lib/core/api/api_models.dart (freezed + json_serializable
// sources) from docs/api/openapi.yaml. Then run build_runner.
//
// Usage: node tool/generate_models.mjs && dart run build_runner build
//
// Mapping:
//  - object schema -> @freezed class; string enum schema -> Dart enum
//    (`x-dart-names: {VALUE: name}` overrides names Dart reserves)
//  - other schemas (Surah, Ayah, Criterion, NextCursor...) are aliases and
//    are inlined as their primitive type
//  - date-time -> DateTime (UTC); date, uri, email -> String
//  - required + nullable -> `required T? x` (always sent, may be null)
//  - not required -> `T? x` omitted from JSON when null. For PATCH bodies
//    this means null = "leave unchanged"; the app cannot clear a field.
import { execSync } from 'node:child_process';
import { writeFileSync } from 'node:fs';
import { bundleSpec } from './check_api_matches_prisma.mjs';

const OUT = 'lib/core/api/api_models.dart';
const spec = bundleSpec(process.argv[2]);
const schemas = spec.components.schemas;

const refName = (ref) => ref.replace('#/components/schemas/', '');
const isEnum = (s) => s.type === 'string' && Array.isArray(s.enum);
const isObject = (s) => s.type === 'object';

function camel(value) {
  return value
    .toLowerCase()
    .replace(/_([a-z0-9])/g, (_, c) => c.toUpperCase());
}

function wrapDoc(text, indent) {
  if (!text) return [];
  const words = text.replace(/\s+/g, ' ').trim().split(' ');
  const lines = [];
  let line = '';
  const max = 80 - indent.length - 4;
  for (const w of words) {
    if (line && (line + ' ' + w).length > max) {
      lines.push(line);
      line = w;
    } else {
      line = line ? `${line} ${w}` : w;
    }
  }
  if (line) lines.push(line);
  return lines.map((l) => `${indent}/// ${l}`);
}

/** Returns { dart, nullable } for a property schema. */
function typeOf(s, where) {
  if (s.$ref) {
    const name = refName(s.$ref);
    const target = schemas[name];
    if (!target) throw new Error(`${where}: unknown $ref ${name}`);
    if (isObject(target) || isEnum(target)) return { dart: name, nullable: false };
    return typeOf(target, `${where} -> ${name}`);
  }
  if (s.oneOf) {
    const nonNull = s.oneOf.filter((o) => o.type !== 'null');
    if (nonNull.length !== 1 || s.oneOf.length !== 2) {
      throw new Error(`${where}: only oneOf [X, null] is supported`);
    }
    return { dart: typeOf(nonNull[0], where).dart, nullable: true };
  }
  const types = Array.isArray(s.type) ? s.type : [s.type];
  const nullable = types.includes('null');
  const base = types.filter((t) => t !== 'null');
  if (base.length !== 1) throw new Error(`${where}: unsupported type ${s.type}`);
  switch (base[0]) {
    case 'string':
      if (s.enum) throw new Error(`${where}: inline enums are not supported; use a named schema`);
      return { dart: s.format === 'date-time' ? 'DateTime' : 'String', nullable };
    case 'integer':
      return { dart: 'int', nullable };
    case 'number':
      return { dart: 'double', nullable };
    case 'boolean':
      return { dart: 'bool', nullable };
    case 'array':
      return { dart: `List<${typeOf(s.items, `${where}[]`).dart}>`, nullable };
    case 'object':
      throw new Error(`${where}: inline objects are not supported; use a named schema`);
    default:
      throw new Error(`${where}: unsupported type ${base[0]}`);
  }
}

function genEnum(name, s) {
  const out = [...wrapDoc(s.description, ''), `enum ${name} {`];
  for (const v of s.enum) {
    out.push(`  @JsonValue('${v}')`, `  ${s['x-dart-names']?.[v] ?? camel(v)},`);
  }
  out.push('}');
  return out.join('\n');
}

function genClass(name, s) {
  const required = new Set(s.required ?? []);
  // Required parameters first (lint: always_put_required_named_parameters_first).
  const entries = Object.entries(s.properties ?? {}).sort(
    ([a], [b]) => Number(required.has(b)) - Number(required.has(a)),
  );
  const params = [];
  for (const [prop, ps] of entries) {
    const where = `${name}.${prop}`;
    const { dart, nullable } = typeOf(ps, where);
    const doc = wrapDoc(ps.description, '  ');
    let line;
    if (required.has(prop)) {
      line = `  required final ${dart}${nullable ? '?' : ''} ${prop},`;
    } else if (ps.default !== undefined) {
      line = `  final ${dart} ${prop} = ${JSON.stringify(ps.default)},`;
    } else {
      line = `  @JsonKey(includeIfNull: false) final ${dart}? ${prop},`;
    }
    params.push(...doc, line);
  }
  return [
    ...wrapDoc(s.description, ''),
    '@freezed',
    '@JsonSerializable()',
    `class ${name}({`,
    ...params,
    `}) with _$${name} {`,
    `  factory fromJson(Map<String, dynamic> json) => _$${name}FromJson(json);`,
    `  Map<String, dynamic> toJson() => _$${name}ToJson(this);`,
    '}',
  ].join('\n');
}

const enums = [];
const classes = [];
for (const [name, s] of Object.entries(schemas).sort(([a], [b]) => a.localeCompare(b))) {
  if (isEnum(s)) enums.push(genEnum(name, s));
  else if (isObject(s)) classes.push(genClass(name, s));
}

const file = `// GENERATED by tool/generate_models.mjs from docs/api/openapi.yaml.
// Do not edit by hand: change the spec, then run
//   node tool/generate_models.mjs && dart run build_runner build

import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_models.freezed.dart';
part 'api_models.g.dart';

${enums.join('\n\n')}

${classes.join('\n\n')}
`;
writeFileSync(OUT, file);
execSync(`dart format ${OUT}`, { stdio: 'ignore' });
console.log(`✓ ${OUT}: ${classes.length} classes, ${enums.length} enums`);
