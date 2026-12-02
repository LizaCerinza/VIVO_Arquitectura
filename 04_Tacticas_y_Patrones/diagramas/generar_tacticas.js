// Genera los diagramas de tácticas y patrones por escenario (Punto 4).
// Cada diagrama muestra el flujo de VIVO y, sobre cada elemento, las tácticas (T) y patrones (P) que se aplican allí,
// con los mismos IDs y categorías de las tablas Tacticas_*.md.
// Uso: node generar_tacticas.js
const fs = require('fs');
const path = require('path');

const FONT = "font-family='Segoe UI, Arial, Helvetica, sans-serif'";
const INK = '#1E2A36';
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
function wrap(text, max) {
  const out = []; let cur = '';
  for (const w of text.split(' ')) { if ((cur + ' ' + w).trim().length > max) { out.push(cur.trim()); cur = w; } else cur += ' ' + w; }
  if (cur.trim()) out.push(cur.trim());
  return out;
}
const KIND = {
  person: { fill: '#2F3E4F', stroke: '#1E2A36', text: '#FFFFFF', sub: '#C9D3DD' },
  ext: { fill: '#8C96A0', stroke: '#6B7580', text: '#FFFFFF', sub: '#EEF1F4' },
  vivo: { fill: '#1F6FB8', stroke: '#16568F', text: '#FFFFFF', sub: '#DCEBFA' },
  store: { fill: '#5B9BD5', stroke: '#3F7DB5', text: '#FFFFFF', sub: '#EAF3FC' },
};

function node(n) {
  const k = KIND[n.kind]; let s = '';
  if (n.shape === 'db') {
    s += `<path d='M${n.x},${n.y + 12} a${n.w / 2},12 0 0,0 ${n.w},0 v${n.h - 24} a${n.w / 2},12 0 0,1 ${-n.w},0 z' fill='${k.fill}' stroke='${k.stroke}' stroke-width='2'/>`;
    s += `<ellipse cx='${n.x + n.w / 2}' cy='${n.y + 12}' rx='${n.w / 2}' ry='12' fill='${k.fill}' stroke='${k.stroke}' stroke-width='2'/>`;
  } else if (n.shape === 'queue') {
    s += `<rect x='${n.x}' y='${n.y}' width='${n.w}' height='${n.h}' rx='${n.h / 2.4}' fill='${k.fill}' stroke='${k.stroke}' stroke-width='2'/>`;
    for (let i = 1; i <= 3; i++) s += `<line x1='${n.x + n.w - 18 - i * 12}' y1='${n.y + n.h - 26}' x2='${n.x + n.w - 18 - i * 12}' y2='${n.y + n.h - 12}' stroke='${k.sub}' stroke-width='3'/>`;
  } else {
    s += `<rect x='${n.x}' y='${n.y}' width='${n.w}' height='${n.h}' rx='${n.kind === 'person' ? 26 : 10}' fill='${k.fill}' stroke='${k.stroke}' stroke-width='2'/>`;
  }
  const cx = n.x + n.w / 2; const top = n.y + (n.shape === 'db' ? 42 : 32);
  const tl = wrap(n.title, Math.floor(n.w / 10.5));
  tl.forEach((l, i) => { s += `<text x='${cx}' y='${top + i * 21}' text-anchor='middle' ${FONT} font-size='17' font-weight='700' fill='${k.text}'>${esc(l)}</text>`; });
  wrap(n.sub || '', Math.floor(n.w / 7.6)).forEach((l, i) => { s += `<text x='${cx}' y='${top + tl.length * 21 + 2 + i * 17}' text-anchor='middle' ${FONT} font-size='13.5' fill='${k.sub}'>${esc(l)}</text>`; });
  return s;
}
function edge(e, N) {
  const a = N[e.from], b = N[e.to];
  let pts = e.pts;
  if (!pts) {
    if (Math.abs((a.y + a.h / 2) - (b.y + b.h / 2)) < 15) pts = [[a.x + a.w, a.y + a.h / 2], [b.x, a.y + a.h / 2]];
    else if (b.y > a.y) pts = [[a.x + a.w / 2, a.y + a.h], [b.x + b.w / 2, b.y]];
    else pts = [[a.x + a.w / 2, a.y], [b.x + b.w / 2, b.y + b.h]];
  }
  const d = 'M' + pts.map(p => p.join(',')).join(' L');
  const color = e.color || '#5A6B7D';
  let s = `<path d='${d}' fill='none' stroke='${color}' stroke-width='2.4' ${e.dash ? "stroke-dasharray='7 5'" : ''} marker-end='url(#arr)'/>`;
  if (e.label) {
    const [p, q] = [pts[pts.length - 2], pts[pts.length - 1]];
    const [lx, ly] = e.at || [(p[0] + q[0]) / 2, (p[1] + q[1]) / 2 - 10];
    const w = e.label.length * 7.2 + 12;
    s += `<rect x='${lx - w / 2}' y='${ly - 14}' width='${w}' height='20' rx='4' fill='#FFFFFF' fill-opacity='0.92'/>`;
    s += `<text x='${lx}' y='${ly + 1}' text-anchor='middle' ${FONT} font-size='13' font-style='italic' fill='#44546A'>${esc(e.label)}</text>`;
  }
  return s;
}
function chip(x, y, w, cat, id, text) {
  const lines = wrap(text, Math.floor((w - 50) / 7.1));
  const h = 12 + lines.length * 17;
  let s = `<rect x='${x}' y='${y}' width='${w}' height='${h}' rx='8' fill='${cat.soft}' stroke='${cat.color}' stroke-width='1.6'/>`;
  s += `<rect x='${x}' y='${y}' width='38' height='${h}' rx='8' fill='${cat.color}'/><rect x='${x + 30}' y='${y}' width='8' height='${h}' fill='${cat.color}'/>`;
  s += `<text x='${x + 19}' y='${y + h / 2 + 5}' text-anchor='middle' ${FONT} font-size='13.5' font-weight='700' fill='#FFFFFF'>${id}</text>`;
  lines.forEach((l, i) => { s += `<text x='${x + 46}' y='${y + 20 + i * 17}' ${FONT} font-size='13.5' fill='${INK}'>${esc(l)}</text>`; });
  return { s, h };
}

function diagram(cfg) {
  const { W, H } = cfg; const N = {}; cfg.nodes.forEach(n => N[n.id] = n);
  let s = `<svg xmlns='http://www.w3.org/2000/svg' width='${W}' height='${H}' viewBox='0 0 ${W} ${H}'>
<defs><marker id='arr' viewBox='0 0 10 10' refX='9' refY='5' markerWidth='8' markerHeight='8' orient='auto-start-reverse'><path d='M0,0 L10,5 L0,10 z' fill='#5A6B7D'/></marker></defs>
<rect width='100%' height='100%' fill='#FFFFFF'/>`;
  s += `<rect x='0' y='0' width='${W}' height='92' fill='#0F2A44'/><rect x='0' y='92' width='${W}' height='5' fill='#E0A526'/>`;
  s += `<rect x='30' y='24' width='96' height='44' rx='22' fill='#E0A526'/><text x='78' y='53' text-anchor='middle' ${FONT} font-size='20' font-weight='700' fill='#FFFFFF'>${cfg.id}</text>`;
  s += `<text x='146' y='48' ${FONT} font-size='24' font-weight='700' fill='#FFFFFF'>${esc(cfg.titulo)}</text>`;
  s += `<text x='146' y='76' ${FONT} font-size='15' fill='#B9C7D6'>${esc(cfg.subtitulo)}</text>`;
  if (cfg.zone) s += `<rect x='${cfg.zone.x}' y='${cfg.zone.y}' width='${cfg.zone.w}' height='${cfg.zone.h}' rx='14' fill='#F5F9FD' stroke='#8FB3D9' stroke-width='1.8' stroke-dasharray='9 6'/><text x='${cfg.zone.x + 14}' y='${cfg.zone.y + 22}' ${FONT} font-size='14' font-weight='700' fill='#4F7BA8'>VIVO</text>`;
  cfg.edges.forEach(e => { s += edge(e, N); });
  cfg.nodes.forEach(n => { s += node(n); });
  for (const g of cfg.chips) {
    const n = N[g.node]; let y = g.y !== undefined ? g.y : n.y + n.h + 14; const x = g.x !== undefined ? g.x : n.x + (n.w - g.w) / 2;
    for (const [cat, id, text] of g.items) { const c = chip(x, y, g.w, cfg.cats[cat], id, text); s += c.s; y += c.h + 8; }
  }
  let lx = 30; const ly = H - 34;
  s += `<text x='${lx}' y='${ly + 13}' ${FONT} font-size='14' font-weight='700' fill='#44546A'>Leyenda:</text>`; lx += 80;
  for (const c of Object.values(cfg.cats)) {
    s += `<rect x='${lx}' y='${ly}' width='18' height='18' rx='4' fill='${c.color}'/><text x='${lx + 25}' y='${ly + 14}' ${FONT} font-size='14' fill='#44546A'>${esc(c.label)}</text>`;
    lx += 40 + c.label.length * 7.4;
  }
  s += `<text x='${W - 30}' y='${ly + 14}' text-anchor='end' ${FONT} font-size='13' fill='#7A8794'>${esc(cfg.pie)}</text>`;
  return s + '</svg>';
}

const CAT = {
  detectar: { color: '#D9731A', soft: '#FDF1E5', label: 'Táctica · Detectar' },
  resistir: { color: '#1F6FB8', soft: '#E8F1FB', label: 'Táctica · Resistir' },
  prevenir: { color: '#1F6FB8', soft: '#E8F1FB', label: 'Táctica · Prevenir' },
  reaccionar: { color: '#C0392B', soft: '#FBEAE8', label: 'Táctica · Reaccionar' },
  recuperar: { color: '#2E8B57', soft: '#E9F6EE', label: 'Táctica · Recuperar' },
  patron: { color: '#7A4FB0', soft: '#F2ECF9', label: 'Patrón' },
};
const pick = (...k) => Object.fromEntries(k.map(x => [x, CAT[x]]));

// ---------------- EC-01 Integridad de los datos ----------------
const ec01 = {
  archivo: 'T_EC-01_Integridad_de_los_Datos.svg', id: 'EC-01', W: 1800, H: 720,
  titulo: 'Tácticas y patrones · Integridad ante resultado incierto de expedición',
  subtitulo: 'Tácticas de prevenir/detectar/recuperar de Bass (clase) + patrones de integración (Hohpe & Woolf, Richardson, Microsoft)',
  cats: pick('prevenir', 'detectar', 'recuperar', 'patron'),
  zone: { x: 190, y: 128, w: 1370, h: 512 },
  nodes: [
    { id: 'wa', kind: 'ext', x: 20, y: 170, w: 150, h: 110, title: 'WhatsApp', sub: 'Puede repetir eventos' },
    { id: 'api', kind: 'vivo', x: 215, y: 170, w: 200, h: 110, title: 'API de recepción', sub: 'Asigna identidad estable' },
    { id: 'bd', kind: 'store', shape: 'db', x: 450, y: 165, w: 210, h: 120, title: 'Base de datos', sub: 'Estado, trabajos y bitácora' },
    { id: 'trab', kind: 'store', shape: 'queue', x: 695, y: 170, w: 170, h: 110, title: 'Tabla de trabajos', sub: 'En la misma BD' },
    { id: 'orq', kind: 'vivo', x: 900, y: 170, w: 210, h: 110, title: 'Orquestador', sub: 'Máquina de estados' },
    { id: 'ad', kind: 'vivo', x: 1145, y: 170, w: 200, h: 110, title: 'Adaptador RNDC', sub: 'Envía con la misma llave' },
    { id: 'rndc', kind: 'ext', x: 1590, y: 170, w: 190, h: 110, title: 'RNDC', sub: 'Respuesta perdida' },
    { id: 'con', kind: 'vivo', x: 1145, y: 520, w: 200, h: 100, title: 'Conciliador', sub: 'Resuelve estados inciertos' },
    { id: 'op', kind: 'person', x: 1590, y: 520, w: 190, h: 100, title: 'Operador VIVO', sub: 'Revisión manual' },
  ],
  edges: [
    { from: 'wa', to: 'api' }, { from: 'api', to: 'bd' }, { from: 'bd', to: 'trab' }, { from: 'trab', to: 'orq' },
    { from: 'orq', to: 'ad' }, { from: 'ad', to: 'rndc', color: '#C0392B', dash: true, label: '¿registrado?', at: [1468, 160] },
    { from: 'ad', to: 'con', dash: true, pts: [[1245, 280], [1245, 520]], label: 'resultado incierto', at: [1310, 500] },
    { from: 'con', to: 'rndc', pts: [[1345, 545], [1685, 380], [1685, 280]], label: 'verifica antes de recrear', at: [1590, 380] },
    { from: 'con', to: 'op', label: 'no resuelto', at: [1468, 590] },
  ],
  chips: [
    { node: 'api', w: 220, items: [['patron', 'P1', 'Idempotent Receiver: descarta repetidos']] },
    { node: 'bd', w: 230, items: [['prevenir', 'T1', 'Transacciones'], ['patron', 'P2', 'Tabla de trabajos transaccional (ADR-002)'], ['recuperar', 'T5', 'Auditoría: bitácora de solo agregado']] },
    { node: 'trab', w: 190, items: [['patron', 'P1', 'Consumidor idempotente']] },
    { node: 'orq', w: 220, items: [['detectar', 'T2', 'Sanity checking: transiciones válidas'], ['detectar', 'T3', 'Timestamp: respuestas fuera de orden']] },
    { node: 'ad', w: 210, items: [['patron', 'P1', 'Llave de idempotencia en cada intento']] },
    { node: 'con', x: 850, y: 512, w: 280, items: [['recuperar', 'T4', 'Resincronización de estados: verificar antes de recrear'], ['patron', 'P3', 'Scheduler Agent Supervisor']] },
  ],
  pie: 'VIVO · Punto 4 · IDs iguales a la tabla',
};

// ---------------- EC-02 Seguridad ----------------
const ec02 = {
  archivo: 'T_EC-02_Seguridad.svg', id: 'EC-02', W: 1800, H: 740,
  titulo: 'Tácticas y patrones · Seguridad ante operación no autorizada',
  subtitulo: 'Tácticas de seguridad de Bass (detectar, resistir, reaccionar, recuperar) y patrones de las diapositivas de clase',
  cats: pick('detectar', 'resistir', 'reaccionar', 'recuperar', 'patron'),
  zone: { x: 400, y: 128, w: 1125, h: 532 },
  nodes: [
    { id: 'us', kind: 'person', x: 20, y: 170, w: 160, h: 110, title: 'Usuario de otra operación', sub: 'Pide un recurso ajeno' },
    { id: 'wa', kind: 'ext', x: 215, y: 170, w: 160, h: 110, title: 'WhatsApp', sub: 'Webhook firmado' },
    { id: 'gw', kind: 'vivo', x: 425, y: 170, w: 230, h: 110, title: 'Security Gateway', sub: 'Único punto de entrada' },
    { id: 'id', kind: 'vivo', x: 700, y: 170, w: 250, h: 110, title: 'Identidad y autorización', sub: 'En cada acción' },
    { id: 'rep', kind: 'vivo', x: 995, y: 170, w: 230, h: 110, title: 'Consultas', sub: 'Filtra por titular' },
    { id: 'bd', kind: 'store', shape: 'db', x: 1270, y: 165, w: 200, h: 120, title: 'Base de datos', sub: 'Datos personales' },
    { id: 'aud', kind: 'vivo', x: 995, y: 540, w: 230, h: 100, title: 'Auditoría', sub: 'Registro de intentos' },
    { id: 'mon', kind: 'vivo', x: 1270, y: 540, w: 200, h: 100, title: 'Monitor', sub: 'Abuso y alertas' },
    { id: 'op', kind: 'person', x: 1570, y: 540, w: 200, h: 100, title: 'Operador y cumplimiento', sub: 'Reciben alertas' },
  ],
  edges: [
    { from: 'us', to: 'wa' }, { from: 'wa', to: 'gw' }, { from: 'gw', to: 'id' },
    { from: 'id', to: 'rep', color: '#C0392B', dash: true, label: 'denegado', at: [972, 160] },
    { from: 'rep', to: 'bd' },
    { from: 'id', to: 'aud', pts: [[700, 255], [680, 255], [680, 590], [995, 590]], label: 'registra el intento', at: [840, 578] },
    { from: 'aud', to: 'mon' },
    { from: 'mon', to: 'op', label: 'alerta', at: [1520, 578] },
  ],
  chips: [
    { node: 'gw', w: 240, items: [['patron', 'P1', 'Security Gateway'], ['patron', 'P2', 'Intercepting Validator: firma y formato']] },
    { node: 'id', w: 250, items: [['resistir', 'T1', 'Identificar actores'], ['resistir', 'T2', 'Autenticar actores'], ['resistir', 'T3', 'Autorizar actores por recurso y acción'], ['resistir', 'T5', 'Limitar la exposición: respuesta genérica'], ['reaccionar', 'T8', 'Restringir inicio de sesión y revocar']] },
    { node: 'rep', w: 240, items: [['resistir', 'T4', 'Separar entidades: filtro por titular']] },
    { node: 'bd', w: 220, items: [['resistir', 'T6', 'Cifrar datos']] },
    { node: 'aud', x: 995, y: 455, w: 230, items: [['recuperar', 'T10', 'Auditoría']] },
    { node: 'mon', x: 1250, y: 400, w: 260, items: [['detectar', 'T7', 'Detectar intrusión'], ['reaccionar', 'T9', 'Informar a los actores']] },
  ],
  pie: 'VIVO · Punto 4 · IDs iguales a la tabla',
};

// ---------------- EC-03 Disponibilidad ----------------
const ec03 = {
  archivo: 'T_EC-03_Disponibilidad.svg', id: 'EC-03', W: 1800, H: 720,
  titulo: 'Tácticas y patrones · Disponibilidad ante caída del RNDC',
  subtitulo: 'Tácticas de detectar/recuperar/prevenir de Bass (clase) · Circuit Breaker y Repuesto redundante (clase) · Queue-Based Load Leveling (Microsoft)',
  cats: pick('detectar', 'recuperar', 'prevenir', 'patron'),
  zone: { x: 395, y: 128, w: 1165, h: 512 },
  nodes: [
    { id: 'us', kind: 'person', x: 20, y: 170, w: 150, h: 110, title: 'Conductor', sub: 'Envía solicitudes' },
    { id: 'wa', kind: 'ext', x: 205, y: 170, w: 160, h: 110, title: 'WhatsApp', sub: 'Canal externo' },
    { id: 'api', kind: 'vivo', x: 420, y: 170, w: 210, h: 110, title: 'Gateway y API', sub: 'Responde sin esperar al RNDC' },
    { id: 'bd', kind: 'store', shape: 'db', x: 665, y: 165, w: 190, h: 120, title: 'Base de datos', sub: 'Evento + trabajo' },
    { id: 'trab', kind: 'store', shape: 'queue', x: 890, y: 170, w: 180, h: 110, title: 'Trabajos', sub: 'Pendientes' },
    { id: 'proc', kind: 'vivo', x: 1105, y: 170, w: 190, h: 110, title: 'Procesador de fondo', sub: 'Trámite diferido' },
    { id: 'ad', kind: 'vivo', x: 1330, y: 170, w: 210, h: 110, title: 'Adaptador RNDC', sub: 'Control de llamadas' },
    { id: 'rndc', kind: 'ext', x: 1590, y: 170, w: 190, h: 110, title: 'RNDC', sub: 'Sin respuesta 30 min' },
    { id: 'mon', kind: 'vivo', x: 1330, y: 520, w: 210, h: 100, title: 'Monitor', sub: 'Salud del RNDC y pendientes' },
    { id: 'op', kind: 'person', x: 1590, y: 520, w: 190, h: 100, title: 'Operador VIVO', sub: 'Recibe alertas' },
  ],
  edges: [
    { from: 'us', to: 'wa' }, { from: 'wa', to: 'api' }, { from: 'api', to: 'bd' }, { from: 'bd', to: 'trab' },
    { from: 'trab', to: 'proc' }, { from: 'proc', to: 'ad' },
    { from: 'ad', to: 'rndc', color: '#C0392B', dash: true, label: 'sin respuesta', at: [1565, 160] },
    { from: 'ad', to: 'mon', dash: true, pts: [[1435, 280], [1435, 520]], label: 'métricas', at: [1478, 500] },
    { from: 'mon', to: 'op', label: 'alerta', at: [1565, 560] },
    { from: 'mon', to: 'rndc', dash: true, pts: [[1540, 545], [1685, 410], [1685, 280]], label: 'sonda', at: [1720, 400] },
  ],
  chips: [
    { node: 'api', w: 230, items: [['recuperar', 'T4', 'Degradación controlada: sigue recibiendo'], ['patron', 'P3', 'Repuesto redundante: instancias activas']] },
    { node: 'bd', w: 210, items: [['prevenir', 'T6', 'Transacciones: evento y trabajo juntos']] },
    { node: 'trab', w: 200, items: [['patron', 'P2', 'Queue-Based Load Leveling']] },
    { node: 'proc', w: 200, items: [['recuperar', 'T5', 'Reintento acotado con espera creciente']] },
    { node: 'ad', w: 220, items: [['detectar', 'T1', 'Detección de excepciones: tiempo límite'], ['patron', 'P1', 'Circuit Breaker: deja de llamar al RNDC']] },
    { node: 'mon', x: 1045, y: 512, w: 270, items: [['detectar', 'T2', 'Monitor de condiciones: errores y pendientes'], ['detectar', 'T3', 'Ping/eco: saber cuándo vuelve el RNDC']] },
  ],
  pie: 'VIVO · Punto 4 · IDs iguales a la tabla',
};

for (const d of [ec01, ec02, ec03]) fs.writeFileSync(path.join(__dirname, d.archivo), diagram(d), 'utf8');
console.log('Generados:', [ec01, ec02, ec03].map(d => d.archivo).join(', '));
