const prefix = 'https://github.com/MDJ0126/agent-archive-reports/blob/main/';
const format = prefix + 'reports/projects/<프로젝트>/posts/<파일명>.md';

export function validateJournalLinks(markdown, filename, listFiles) {
  const errors = [];
  const links = new Map();
  let fence;
  for (const [index, line] of markdown.split(/\r?\n/u).entries()) {
    const text = line.trim();
    if (fence) {
      if (text.length >= fence.length && [...text].every(c => c === fence[0])) fence = undefined;
      continue;
    }
    fence = /^(?:`{3,}|~{3,})/u.exec(text)?.[0];
    if (fence || !/\[\s*관련\s*보고서\s*\]/u.test(text)) continue;
    const url = /^\[관련 보고서\]\(([^\s()?#]+)\)$/u.exec(text)?.[1];
    const location = filename + ':' + (index + 1);
    let file;
    try {
      if (url?.startsWith(prefix)) file = decodeURIComponent(url.slice(prefix.length));
    } catch { /* Invalid percent encoding is reported with the other malformed links. */ }
    if (!file || !/^reports\/projects\/[a-z0-9-]+\/posts\/[^/\\?#\x00-\x1f]+\.md$/u.test(file)) {
      errors.push(location + ' 관련 보고서 링크를 한 줄에 하나씩 [관련 보고서](' + format + ') 형식으로 작성하세요.');
      continue;
    }
    if (!links.has(file)) links.set(file, []);
    links.get(file).push(location);
  }
  if (links.size) {
    const entries = listFiles([...links.keys()]).split('\0');
    for (const entry of entries) {
      if (/^100(?:644|755) blob /u.test(entry)) links.delete(entry.slice(entry.indexOf('\t') + 1));
    }
    for (const [file, locations] of links) {
      errors.push(locations.join(', ') + ' 원격 main에 보고서 파일이 없습니다. ' + file);
    }
  }
  if (errors.length) throw new Error(errors.join('\n'));
}
