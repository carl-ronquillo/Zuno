import crypto from "node:crypto";
import fs from "node:fs";
import path from "node:path";

const root = process.cwd();
const URL_NS = Buffer.from("6ba7b8119dad11d180b400c04fd430c8", "hex");

function uuidv5(name) {
  const hash = crypto
    .createHash("sha1")
    .update(URL_NS)
    .update(Buffer.from(name, "utf8"))
    .digest();
  hash[6] = (hash[6] & 0x0f) | 0x50;
  hash[8] = (hash[8] & 0x3f) | 0x80;
  const h = hash.subarray(0, 16).toString("hex");
  return `${h.slice(0, 8)}-${h.slice(8, 12)}-${h.slice(12, 16)}-${h.slice(16, 20)}-${h.slice(20, 32)}`;
}

function sqlStr(val) {
  return `'${String(val ?? "").replace(/'/g, "''")}'`;
}

function sqlTextArray(arr) {
  const items = Array.isArray(arr) ? arr : [];
  if (items.length === 0) return "'{}'::text[]";
  return `array[${items.map(sqlStr).join(", ")}]::text[]`;
}

function sqlJsonb(val) {
  return `${sqlStr(JSON.stringify(val ?? []))}::jsonb`;
}

const exercises = JSON.parse(
  fs.readFileSync(path.join(root, "assets/seed/exercises.json"), "utf8"),
);
const foods = JSON.parse(
  fs.readFileSync(path.join(root, "assets/seed/filipino_foods.json"), "utf8"),
);
const termsMd = fs.readFileSync(path.join(root, "assets/legal/terms.md"), "utf8");
const privacyMd = fs.readFileSync(path.join(root, "assets/legal/privacy.md"), "utf8");

const exValues = exercises.map((ex) => {
  const id = uuidv5(`zuno.ex.${ex.slug}`);
  return `(${[
    sqlStr(id),
    sqlStr(ex.slug),
    sqlStr(ex.name),
    sqlStr(ex.primary_muscle),
    sqlTextArray(ex.secondary_muscles),
    sqlStr(ex.equipment),
    sqlStr(ex.movement_type),
    Number(ex.default_rep_min ?? 8),
    Number(ex.default_rep_max ?? 12),
    Number(ex.load_increment_kg ?? 2.5),
    sqlTextArray(ex.cues),
    sqlTextArray(ex.common_mistakes),
    Boolean(ex.is_most_known),
    Boolean(ex.is_best_pick),
    sqlStr(ex.evidence_note ?? ""),
    sqlStr(ex.traditional_note ?? ""),
    sqlTextArray(ex.swap_alternative_slugs),
  ].join(", ")})`;
});

const exSql = `-- Seed 150 exercises with deterministic UUIDv5 matching lib/data/repositories/seed_loader.dart
insert into public.exercises (
  id, slug, name, primary_muscle, secondary_muscles, equipment, movement_type,
  default_rep_min, default_rep_max, load_increment_kg, cues, common_mistakes,
  is_most_known, is_best_pick, evidence_note, traditional_note, swap_alternative_slugs
) values
${exValues.join(",\n")}
on conflict (slug) do update set
  name = excluded.name,
  primary_muscle = excluded.primary_muscle,
  secondary_muscles = excluded.secondary_muscles,
  equipment = excluded.equipment,
  movement_type = excluded.movement_type,
  default_rep_min = excluded.default_rep_min,
  default_rep_max = excluded.default_rep_max,
  load_increment_kg = excluded.load_increment_kg,
  cues = excluded.cues,
  common_mistakes = excluded.common_mistakes,
  is_most_known = excluded.is_most_known,
  is_best_pick = excluded.is_best_pick,
  evidence_note = excluded.evidence_note,
  traditional_note = excluded.traditional_note,
  swap_alternative_slugs = excluded.swap_alternative_slugs;
`;

const foodValues = foods.map((f) => {
  const id = uuidv5(`zuno.food.${f.external_id}`);
  return `(${[
    sqlStr(id),
    sqlStr(f.source ?? "filipino_seed"),
    sqlStr(f.external_id),
    sqlStr(f.name),
    sqlStr(f.cooking_method ?? "plain"),
    Number(f.kcal_per_100g ?? 0),
    Number(f.protein_per_100g ?? 0),
    Number(f.carbs_per_100g ?? 0),
    Number(f.fat_per_100g ?? 0),
    Number(f.fiber_per_100g ?? 0),
    Number(f.sodium_mg_per_100g ?? 0),
    sqlJsonb(f.household_measures ?? []),
  ].join(", ")})`;
});

const foodSql = `-- Seed 52 Filipino & gym foods with deterministic UUIDv5 matching lib/data/repositories/seed_loader.dart
insert into public.foods (
  id, source, external_id, name, cooking_method,
  kcal_per_100g, protein_per_100g, carbs_per_100g, fat_per_100g,
  fiber_per_100g, sodium_mg_per_100g, household_measures
) values
${foodValues.join(",\n")}
on conflict (source, external_id) where external_id is not null do update set
  name = excluded.name,
  cooking_method = excluded.cooking_method,
  kcal_per_100g = excluded.kcal_per_100g,
  protein_per_100g = excluded.protein_per_100g,
  carbs_per_100g = excluded.carbs_per_100g,
  fat_per_100g = excluded.fat_per_100g,
  fiber_per_100g = excluded.fiber_per_100g,
  sodium_mg_per_100g = excluded.sodium_mg_per_100g,
  household_measures = excluded.household_measures;
`;

const legalSql = `-- Seed active v1.0.0 Terms of Service and Privacy Policy
insert into public.legal_versions (doc_type, version, content_md, is_active)
values
  ('terms', '1.0.0', ${sqlStr(termsMd)}, true),
  ('privacy', '1.0.0', ${sqlStr(privacyMd)}, true)
on conflict (doc_type, version) do update set
  content_md = excluded.content_md,
  is_active = excluded.is_active;
`;

fs.mkdirSync(path.join(root, "supabase/seed"), { recursive: true });
fs.writeFileSync(path.join(root, "supabase/seed/01_exercises.sql"), exSql, "utf8");
fs.writeFileSync(path.join(root, "supabase/seed/02_foods.sql"), foodSql, "utf8");
fs.writeFileSync(path.join(root, "supabase/seed/03_legal.sql"), legalSql, "utf8");
console.log(
  `Generated SQL seeds: ${exercises.length} exercises (${exSql.length} B), ${foods.length} foods (${foodSql.length} B), 2 legal docs (${legalSql.length} B)`,
);
