/**
 * 轻量、安全（防 XSS）的 Markdown 渲染器：
 * 支持标题、代码块（带语言标签）、引用/提示框、表格、无序列表、加粗与行内代码
 */
function escapeHtml(str) {
  return String(str || '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
}

function renderInline(line) {
  let s = escapeHtml(line)
  // 行内代码
  s = s.replace(/`([^`]+)`/g, '<code class="md-inline-code">$1</code>')
  // 加粗（非贪婪匹配，兼容文本内部含 jakarta.* 等单个星号）
  s = s.replace(/\*\*([\s\S]+?)\*\*/g, '<strong>$1</strong>')
  return s
}

export function renderMarkdown(md) {
  if (!md) return '<p class="md-empty">暂无正文内容</p>'
  const lines = String(md).replace(/\r\n/g, '\n').split('\n')
  const out = []
  let i = 0

  while (i < lines.length) {
    const line = lines[i]

    // 1. 围栏代码块 ```lang
    if (line.trim().startsWith('```')) {
      const lang = line.trim().slice(3).trim() || 'code'
      const codeLines = []
      i++
      while (i < lines.length && !lines[i].trim().startsWith('```')) {
        codeLines.push(lines[i])
        i++
      }
      i++ // skip closing ```
      const rawCode = codeLines.join('\n')
      out.push(
        `<div class="md-code-block">` +
          `<div class="md-code-head"><span>${escapeHtml(lang.toUpperCase())}</span>` +
          `<button type="button" class="md-copy-btn" data-code="${encodeURIComponent(rawCode)}">复制代码</button></div>` +
          `<pre><code>${escapeHtml(rawCode)}</code></pre>` +
        `</div>`
      )
      continue
    }

    // 2. 空行
    if (!line.trim()) {
      i++
      continue
    }

    // 3. 标题 # / ## / ###
    const hMatch = line.match(/^(#{1,3})\s+(.*)$/)
    if (hMatch) {
      const level = hMatch[1].length
      out.push(`<h${level} class="md-h${level}">${renderInline(hMatch[2])}</h${level}>`)
      i++
      continue
    }

    // 4. 引用块 / 提示框 >
    if (line.trim().startsWith('>')) {
      const quoteLines = []
      while (i < lines.length && lines[i].trim().startsWith('>')) {
        quoteLines.push(lines[i].trim().replace(/^>\s?/, ''))
        i++
      }
      const joined = quoteLines.map((q) => renderInline(q)).join('<br/>')
      const isDanger = joined.includes('🚨')
      const isWarn = joined.includes('⚠️')
      const cls = isDanger ? 'md-quote md-quote-danger' : isWarn ? 'md-quote md-quote-warn' : 'md-quote'
      out.push(`<blockquote class="${cls}">${joined}</blockquote>`)
      continue
    }

    // 5. Markdown 表格
    if (line.trim().startsWith('|') && i + 1 < lines.length && /^\|\s*[-:]+/.test(lines[i + 1].trim())) {
      const parseRow = (r) =>
        r
          .trim()
          .replace(/^\|/, '')
          .replace(/\|$/, '')
          .split('|')
          .map((c) => renderInline(c.trim()))
      const headers = parseRow(line)
      i += 2 // skip header + separator
      const bodyRows = []
      while (i < lines.length && lines[i].trim().startsWith('|')) {
        bodyRows.push(parseRow(lines[i]))
        i++
      }
      const thead = `<thead><tr>${headers.map((h) => `<th>${h}</th>`).join('')}</tr></thead>`
      const tbody = `<tbody>${bodyRows.map((r) => `<tr>${r.map((c) => `<td>${c}</td>`).join('')}</tr>`).join('')}</tbody>`
      out.push(`<div class="md-table-wrap"><table class="md-table">${thead}${tbody}</table></div>`)
      continue
    }

    // 6. 无序列表 -
    if (/^\s*[-*]\s+/.test(line)) {
      const items = []
      while (i < lines.length && /^\s*[-*]\s+/.test(lines[i])) {
        items.push(`<li>${renderInline(lines[i].replace(/^\s*[-*]\s+/, ''))}</li>`)
        i++
      }
      out.push(`<ul class="md-ul">${items.join('')}</ul>`)
      continue
    }

    // 7. 普通段落
    const para = []
    while (
      i < lines.length &&
      lines[i].trim() &&
      !lines[i].trim().startsWith('```') &&
      !lines[i].trim().startsWith('>') &&
      !/^#{1,3}\s+/.test(lines[i]) &&
      !/^\s*[-*]\s+/.test(lines[i]) &&
      !lines[i].trim().startsWith('|')
    ) {
      para.push(renderInline(lines[i]))
      i++
    }
    out.push(`<p class="md-p">${para.join('<br/>')}</p>`)
  }

  return out.join('\n')
}
