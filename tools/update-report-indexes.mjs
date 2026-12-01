import {execFileSync} from 'node:child_process';
import {readFileSync, writeFileSync} from 'node:fs';
import path from 'node:path';

const [directory, base, reportPath] = process.argv.slice(2);
const journal = reportPath.startsWith('journals/');
const dataPath = journal ? 'journals/index.json' : 'reports/tracker-data.json';
const report = readFileSync(path.join(directory, reportPath), 'utf8').replace(/^\uFEFF/u, '');
const header = /^---\r?\n([\s\S]+?)\r?\n---(?:\r?\n|$)/u.exec(report)?.[1];
const title = /^title:[ \t]*(.+)$/mu.exec(header ?? '')?.[1].trim();
const date = /^date:[ \t]*(.+)$/mu.exec(header ?? '')?.[1].trim();
if (!title || !date || !/T.*(?:Z|[+-]\d{2}:\d{2})$/u.test(date) || !Number.isFinite(Date.parse(date))) {
  throw new Error('Report front matter must contain a title and an ISO 8601 date with a timezone.');
}

const raw = execFileSync('git', ['show', `${base}:${dataPath}`], {
  cwd: directory,
  encoding: 'utf8',
  maxBuffer: 32 * 1024 * 1024,
});
const existing = JSON.parse(raw);
const source = journal ? path.posix.basename(reportPath) : reportPath.slice('reports/'.length);
const recordPath = row => typeof row === 'string' ? row : row.path;
const record = {path: source, title, date};
if (journal) {
  const project = /^project:[ \t]*([a-z0-9-]+)[ \t]*\r?$/mu.exec(header)?.[1];
  const registered = project && execFileSync('git', ['ls-tree', base, '--', `reports/projects/${project}`], {
    cwd: directory, encoding: 'utf8',
  }).trim();
  if (!registered) throw new Error('Journal front matter must specify an existing report project.');
  record.project = project;
}
const prior = existing.find(row => recordPath(row) === source);
const rows = prior
  ? existing.map(row => recordPath(row) === source ? record : row)
  : [record, ...existing];
if (journal) {
  writeFileSync(path.join(directory, dataPath), JSON.stringify(rows, null, 2) + '\n');
} else {
  const datedRows = rows.filter(row => typeof row === 'object');
  const projectOf = row => /^projects\/([a-z0-9-]+)\/posts\//u.exec(row.path)?.[1];
  const summary = [];
  const activity = {all: {}, projects: Object.create(null)};
  const counts = new Map();

  for (const row of datedRows.toSorted((a, b) => Date.parse(b.date) - Date.parse(a.date))) {
    const project = projectOf(row);
    const timestamp = Date.parse(row.date);
    if (!project || !Number.isFinite(timestamp)) continue;

    const count = (counts.get(project) ?? 0) + 1;
    counts.set(project, count);
    if (count <= 20) summary.push(row);
  }

  for (const row of datedRows) {
    const project = projectOf(row);
    const timestamp = Date.parse(row.date);
    if (!project || !Number.isFinite(timestamp)) continue;

    const day = new Date(timestamp + 9 * 60 * 60 * 1000).toISOString().slice(0, 10);
    const projectDays = activity.projects[project] ??= {};
    projectDays[day] = (projectDays[day] ?? 0) + 1;
    activity.all[day] = (activity.all[day] ?? 0) + 1;
  }

  for (const [file, contents] of [
    [dataPath, rows],
    ['reports/tracker-summary.json', summary],
    ['reports/tracker-activity.json', activity],
  ]) {
    writeFileSync(path.join(directory, file), JSON.stringify(contents, null, 2) + '\n');
  }
}
