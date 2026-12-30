"""Web tasks on pages made with the drag libraries that sites use, which are fetched from a CDN. See web.py."""

from web import Task
from web_work_forms import site

CDN = "https://cdn.jsdelivr.net/npm/"
STYLE = """<style>.b{display:flex;gap:14px;align-items:flex-start}.col{background:#eef0f2;padding:8px;width:190px;min-height:120px}.col h3{margin:0}.list{min-height:70px}
.card{background:#fff;border:1px solid #ccc;margin:8px 0;padding:8px;list-style:none;user-select:none}.g{display:grid;grid-template-columns:repeat(4,120px);gap:10px}.g .card{height:60px;margin:0}</style>"""
REACT = """<div id=app></div><script type=module>import React, {useState, useEffect, useRef} from "https://esm.sh/react@18.3.1"; import {createRoot} from "https://esm.sh/react-dom@18.3.1/client"; const h = React.createElement, D = "?deps=react@18.3.1,react-dom@18.3.1";
const move = (l, a, b) => { l = [...l]; l.splice(b, 0, ...l.splice(a, 1)); return l };"""


def scripts(*names):
  return "".join(f"<link rel=stylesheet href='{CDN}{n}'>" if n.endswith(".css") else f"<script src='{CDN}{n}'></script>" for n in names)


def cards(names, tag="div"):
  return "".join(f"<{tag} class=card data-id='{n}'>{n}</{tag}>" for n in names)


def board(lists, tag="div"):
  return "<div class=b>" + "".join(f"<div class=col><h3>{n}</h3><{'ul style=padding:0' if tag == 'li' else 'div'} class=list data-n='{n}'>{cards(c, tag)}</{'ul' if tag == 'li' else 'div'}></div>" for n, c in lists.items()) + "</div>"


SEND = "const lists = () => send({board: Object.fromEntries($$('.list').map(l => [l.dataset.n, $$('.card', l).filter(c => !c.matches('.gu-mirror,.draggable-mirror,.sortable-fallback')).map(c => c.dataset.id)]))}), order = (q = '.card') => send({order: $$(q).map(c => c.dataset.id)});"
JOBS = {"To do": ["Fix the gutter", "Paint the shed", "Order gravel"], "Doing": ["Prune the hedge"], "Done": ["Mow the lawn"]}
STOPS = ["Harbour", "Museum", "Old Town", "Lighthouse", "Market hall", "Botanical garden"]


def after(lists, one, to, at=None):
  now = {n: [c for c in l if c != one] for n, l in lists.items()}
  now[to].insert(len(now[to]) if at is None else at, one)
  return now


def moved(names, one, at):
  rest = [n for n in names if n != one]
  return rest[:at] + [one] + rest[at:]


def same(lists, one, to):  # wherever in the list it came to lie
  return lambda e: {n: sorted(l) for n, l in e.state.get("board", {}).items()} == {n: sorted(l) for n, l in after(lists, one, to).items()}


SORTABLE = site("Gardenly", "Jobs", STYLE + board(JOBS) + scripts("sortablejs@1.15.6/Sortable.min.js") + f"<script>{SEND} $$('.list').forEach(l => new Sortable(l, {{group: 'x', animation: 150, onEnd: lists}}))</script>", nav="Jobs,Plants,Weather")
FALLBACK = site("Gardenly", "Jobs", STYLE + board(JOBS) + scripts("sortablejs@1.15.6/Sortable.min.js") + f"<script>{SEND} $$('.list').forEach(l => new Sortable(l, {{group: 'x', animation: 200, forceFallback: true, fallbackTolerance: 5, delay: 150, onEnd: lists}}))</script>", nav="Jobs,Plants,Weather")
NESTED = site("Docspace", "Pages", STYLE + "<div class=list data-n=root>" + "".join(f"<div class=card data-id='{n}'>{n}<div class=kids style='min-height:14px;margin-left:24px'>{cards(k)}</div></div>" for n, k in {"Handbook": ["Holidays", "Expenses"], "Projects": ["Website", "New office"], "Archive": ["Old handbook"]}.items()) + "</div>" + scripts("sortablejs@1.15.6/Sortable.min.js")
              + "<script>$$('.list, .kids').forEach(l => new Sortable(l, {group: 'n', animation: 150, fallbackOnBody: true, swapThreshold: .65, onEnd: () => send({tree: Object.fromEntries($$('.list > .card').map(c => [c.dataset.id, $$('.card', c).map(k => k.dataset.id)]))})}))</script>", nav="Pages,Members")
ROWS = site("Stocktake", "Order of the shelves", "<table border=1 cellpadding=8><thead><tr><th><th>Shelf<th>Items<tbody id=t>" + "".join(f"<tr class=card data-id='{n}'><td class=handle>☰<td>{n}<td>{i * 7 + 3}" for i, n in enumerate(["Teas", "Spices", "Tins", "Pasta", "Oils"])) + "</table>" + scripts("sortablejs@1.15.6/Sortable.min.js") + f"<script>{SEND} new Sortable(t, {{handle: '.handle', animation: 150, onEnd: () => order()}})</script>", nav="Shelves,Orders")
DRAGULA = site("Shipmate", "Parcels", STYLE + board(JOBS) + scripts("dragula@3.7.3/dist/dragula.min.css", "dragula@3.7.3/dist/dragula.min.js") + f"<script>{SEND} dragula($$('.list')).on('drop', () => setTimeout(lists))</script>", nav="Parcels,Routes")
SHOPIFY = site("Tourbook", "Your tour", STYLE + f"<div class='list' data-n=tour>{cards(STOPS)}</div>" + scripts("@shopify/draggable@1.1.3/build/umd/index.min.js") + f"<script>{SEND} new Draggable.Sortable($$('.list'), {{draggable: '.card', delay: 100, mirror: {{constrainDimensions: true}}}}).on('drag:stopped', () => order('.list > .card:not(.draggable-mirror)'))</script>", nav="Tours,Map")
MUURI = site("Tourbook", "Your sights", "<style>.grid{position:relative;width:460px}.item{position:absolute;width:140px;height:80px;margin:5px}.in{background:#dfe9f5;height:100%;padding:8px;box-sizing:border-box}</style><div class=grid>" + "".join(f"<div class=item data-id='{n}'><div class=in>{n}</div></div>" for n in STOPS) + "</div>" + scripts("muuri@0.9.5/dist/muuri.min.js") + "<script>const g = new Muuri('.grid', {dragEnabled: true}); g.on('dragReleaseEnd', () => send({order: g.getItems().map(i => i.getElement().dataset.id)}))</script>", nav="Tours,Map")
GRIDSTACK = site("Statboard", "My dashboard", "<style>.grid-stack-item-content{background:#e6eef7;padding:8px}</style><div class=grid-stack>" + "".join(f"<div class=grid-stack-item gs-id='{n}' gs-x={x} gs-y={y} gs-w=4 gs-h=2><div class=grid-stack-item-content><b>{n}</b><p>{v}</p></div></div>" for n, x, y, v in (("Sales", 0, 0, "€ 12,400"), ("Visitors", 4, 0, "3,210"), ("Returns", 8, 0, "14"), ("Weather", 0, 2, "Rain")))
                 + "</div>" + scripts("gridstack@10.3.1/dist/gridstack.min.css", "gridstack@10.3.1/dist/gridstack-all.js") + "<script>const g = GridStack.init({cellHeight: 60, float: true}); g.on('dragstop', () => setTimeout(() => send({at: Object.fromEntries(g.save(false).map(w => [w.id, [w.x || 0, w.y || 0]]))}), 100))</script>", nav="Dashboards,Reports")
INTERACT = site("Fairshare", "Who does what", STYLE + "<p><span class=card style='display:inline-block;touch-action:none' data-id=Cooking>Cooking</span> <span class=card style='display:inline-block;touch-action:none' data-id=Laundry>Laundry</span> <span class=card style='display:inline-block;touch-action:none' data-id=Shopping>Shopping</span></p><div class=b>" + "".join(f"<div class='col zone' data-n='{n}'>{n}</div>" for n in ("Freja", "Omar", "Lin")) + "</div>" + scripts("interactjs@1.10.27/dist/interact.min.js")
                + "<script>const who = {}; interact('.card').draggable({listeners: {move(e) { const t = e.target, x = (+t.dataset.x || 0) + e.dx, y = (+t.dataset.y || 0) + e.dy; t.style.transform = `translate(${x}px,${y}px)`; Object.assign(t.dataset, {x, y}) }}}); interact('.zone').dropzone({accept: '.card', overlap: .5, ondrop(e) { who[e.relatedTarget.dataset.id] = e.target.dataset.n; send({who}) }, ondragleave(e) { delete who[e.relatedTarget.dataset.id]; send({who}) }})</script>", nav="Chores,Calendar")
JQUERY = site("Gardenly", "Jobs", STYLE + board(JOBS, "li") + scripts("jquery@3.7.1/dist/jquery.min.js", "jquery-ui@1.14.1/dist/jquery-ui.min.js") + f"<script>{SEND} jQuery('.list').sortable({{connectWith: '.list', placeholder: 'card', forcePlaceholderSize: true, distance: 5, stop: lists}})</script>", nav="Jobs,Plants")
CALENDAR = site("Clinicdesk", "Week", "<div id=c style='width:860px'></div>" + scripts("fullcalendar@6.1.15/index.global.min.js") + """<script>new FullCalendar.Calendar(c, {initialView: 'dayGridMonth', initialDate: '2027-03-10', editable: true, height: 620, events: [{title: 'Dentist', start: '2027-03-09'}, {title: 'Eye test', start: '2027-03-11'}, {title: 'Physio', start: '2027-03-16'}], eventDrop: e => send({[e.event.title]: e.event.startStr})}).render()</script>""", nav="Week,Patients")
JSTREE = site("Filebox", "Folders", "<div id=tr></div>" + scripts("jquery@3.7.1/dist/jquery.min.js", "jstree@3.3.17/dist/themes/default/style.min.css", "jstree@3.3.17/dist/jstree.min.js") + """<script>jQuery(tr).jstree({plugins: ['dnd'], core: {check_callback: true, data: [{id: 'a', text: 'Invoices', state: {opened: true}, children: [{id: 'a1', text: '2025'}, {id: 'a2', text: '2026'}]}, {id: 'b', text: 'Contracts', state: {opened: true}, children: [{id: 'b1', text: 'Landlord'}]}, {id: 'd', text: 'Pictures'}]}}).on('move_node.jstree', (e, d) => send({node: d.node.text, into: d.parent == '#' ? '' : jQuery(tr).jstree(true).get_node(d.parent).text}))</script>""", nav="Folders,Shared")
AGGRID = site("Rosterly", "Batting order", "<div id=g class=ag-theme-quartz style='height:360px;width:420px'></div>" + scripts("ag-grid-community@32.3.3/dist/ag-grid-community.min.js") + """<script>agGrid.createGrid(g, {rowDragManaged: true, columnDefs: [{field: 'player', rowDrag: true}, {field: 'runs'}], rowData: [['Iris', 40], ['Jonas', 12], ['Kaya', 55], ['Leo', 31], ['Mina', 8]].map(([player, runs]) => ({player, runs})), onRowDragEnd: e => { const o = []; e.api.forEachNode(n => o.push(n.data.player)); send({order: o}) }})</script>""", nav="Team,Matches")
SWAPY = site("Statboard", "Panels", "<style>[data-swapy-slot]{width:200px;height:90px;border:1px dashed #aaa;display:inline-block;margin:8px;vertical-align:top}[data-swapy-item]{background:#e6eef7;height:100%}</style><div id=w>" + "".join(f"<div data-swapy-slot={i}><div data-swapy-item='{n}'>{n}</div></div>" for i, n in enumerate(["News", "Mail", "Stocks", "Music"])) + "</div>" + "<script type=module>import {createSwapy} from 'https://esm.sh/swapy@1.0.5'; createSwapy(w).onSwapEnd(e => send({slots: e.slotItemMap.asArray.sort((a, b) => a.slot - b.slot).map(s => s.item)}))</script>", nav="Panels,Settings")
DNDKIT = site("Playlister", "Queue", STYLE + REACT + """const {DndContext, useSensor, useSensors, PointerSensor, closestCenter} = await import("https://esm.sh/@dnd-kit/core@6.1.0" + D), {SortableContext, useSortable, verticalListSortingStrategy} = await import("https://esm.sh/@dnd-kit/sortable@8.0.0" + D + ",@dnd-kit/core@6.1.0");
const Row = ({id}) => { const s = useSortable({id}), t = s.transform; return h('div', {ref: s.setNodeRef, className: 'card', style: {width: 300, transform: t ? `translate3d(${t.x}px,${t.y}px,0)` : undefined, transition: s.transition}, ...s.attributes, ...s.listeners}, id) }
const App = () => { const [l, set] = useState(['Blue Monday', 'Heroes', 'Dreams', 'Hurt', 'Jolene', 'Africa']); useEffect(() => { send({order: l}) }, [l]); return h(DndContext, {sensors: useSensors(useSensor(PointerSensor, {activationConstraint: {delay: 200, tolerance: 6}})), collisionDetection: closestCenter, onDragEnd: ({active, over}) => over && active.id != over.id && set(l => move(l, l.indexOf(active.id), l.indexOf(over.id)))}, h(SortableContext, {items: l, strategy: verticalListSortingStrategy}, l.map(id => h(Row, {key: id, id})))) }
createRoot(app).render(h(App))</script>""", nav="Queue,Library")
DNDKIT_BOARD = site("Gardenly", "Jobs", STYLE + REACT + """const {DndContext, DragOverlay, useSensor, useSensors, PointerSensor, useDraggable, useDroppable} = await import("https://esm.sh/@dnd-kit/core@6.1.0" + D);
const Card = ({id}) => { const d = useDraggable({id}); return h('div', {ref: d.setNodeRef, className: 'card', style: {opacity: d.isDragging ? .4 : 1}, ...d.attributes, ...d.listeners}, id) }, Col = ({n, l}) => { const d = useDroppable({id: n}); return h('div', {className: 'col', ref: d.setNodeRef}, h('h3', null, n), l.map(id => h(Card, {key: id, id}))) }
const App = () => { const [b, set] = useState(""" + str(JOBS).replace("'", '"') + """), [a, on] = useState(null); useEffect(() => { send({board: b}) }, [b]); return h(DndContext, {sensors: useSensors(useSensor(PointerSensor, {activationConstraint: {distance: 8}})), onDragStart: e => on(e.active.id), onDragEnd: ({active, over}) => { on(null); over && set(b => Object.fromEntries(Object.entries(b).map(([n, l]) => [n, n == over.id ? [...l.filter(c => c != active.id), active.id] : l.filter(c => c != active.id)]))) }}, h('div', {className: 'b'}, Object.entries(b).map(([n, l]) => h(Col, {key: n, n, l}))), h(DragOverlay, null, a && h('div', {className: 'card'}, a))) }
createRoot(app).render(h(App))</script>""", nav="Jobs,Plants")
PANGEA = site("Gardenly", "Jobs", STYLE + REACT + """const {DragDropContext, Droppable, Draggable} = await import("https://esm.sh/@hello-pangea/dnd@16.6.0" + D);
const App = () => { const [b, set] = useState(""" + str(JOBS).replace("'", '"') + """); useEffect(() => { send({board: b}) }, [b]); return h(DragDropContext, {onDragEnd: ({source: s, destination: d}) => { if (!d) return; const n = structuredClone(b), [c] = n[s.droppableId].splice(s.index, 1); n[d.droppableId].splice(d.index, 0, c); set(n) }}, h('div', {className: 'b'}, Object.entries(b).map(([n, l]) => h('div', {className: 'col', key: n}, h('h3', null, n), h(Droppable, {droppableId: n}, p => h('div', {ref: p.innerRef, ...p.droppableProps, className: 'list'}, l.map((c, i) => h(Draggable, {key: c, draggableId: c, index: i}, p => h('div', {ref: p.innerRef, ...p.draggableProps, ...p.dragHandleProps, className: 'card'}, c))), p.placeholder)))))) }
createRoot(app).render(h(App))</script>""", nav="Jobs,Plants")
REACT_DND = site("Bakehouse", "Orders", STYLE + REACT + """const {DndProvider, useDrag, useDrop} = await import("https://esm.sh/react-dnd@16.0.1" + D), {HTML5Backend} = await import("https://esm.sh/react-dnd-html5-backend@16.0.1");
const Card = ({id}) => { const [, r] = useDrag(() => ({type: 'c', item: {id}})); return h('div', {ref: r, className: 'card'}, id) }, Col = ({n, l, put}) => { const [{o}, r] = useDrop(() => ({accept: 'c', drop: i => put(i.id, n), collect: m => ({o: m.isOver()})})); return h('div', {ref: r, className: 'col', style: {outline: o ? '2px solid teal' : ''}}, h('h3', null, n), l.map(id => h(Card, {key: id, id}))) }
const App = () => { const [b, set] = useState(""" + str(JOBS).replace("'", '"') + """); useEffect(() => { send({board: b}) }, [b]); const put = (c, to) => set(b => Object.fromEntries(Object.entries(b).map(([n, l]) => [n, n == to ? [...l.filter(x => x != c), c] : l.filter(x => x != c)]))); return h(DndProvider, {backend: HTML5Backend}, h('div', {className: 'b'}, Object.entries(b).map(([n, l]) => h(Col, {key: n, n, l, put})))) }
createRoot(app).render(h(App))</script>""", nav="Orders,Bakers")
PRAGMATIC = site("Issuely", "Sprint", STYLE + board(JOBS) + """<script type=module>import {draggable, dropTargetForElements, monitorForElements} from "https://esm.sh/@atlaskit/pragmatic-drag-and-drop@1.4.0/element/adapter";
""" + SEND + """ $$('.card').forEach(c => { draggable({element: c, getInitialData: () => ({id: c.dataset.id})}); dropTargetForElements({element: c, getData: ({input}) => { const r = c.getBoundingClientRect(); return {before: input.clientY < r.top + r.height / 2, id: c.dataset.id} }}) }); $$('.col').forEach(c => dropTargetForElements({element: c, getData: () => ({col: 1})}))
monitorForElements({onDrop({source, location}) { const [t, ...up] = location.current.dropTargets; if (!t) return; if (t.data.col) $('.list', t.element).append(source.element); else if (t.element != source.element) t.data.before ? t.element.before(source.element) : t.element.after(source.element); lists() }})</script>""", nav="Sprint,Backlog")
SLIDER = site("Fotolab", "Panorama", STYLE + "<div style='width:420px;overflow-x:auto'><div class=list data-n=p style='display:flex;gap:8px;width:1100px'>" + "".join(f"<div class=card data-id='Shot {i}' style='flex:0 0 100px;height:70px'>Shot {i}</div>" for i in range(1, 10)) + "</div></div>" + scripts("sortablejs@1.15.6/Sortable.min.js") + f"<script>{SEND} new Sortable($('.list'), {{animation: 150, onEnd: () => order()}})</script>", nav="Shots,Export")

T = lambda name, goal, page, judge, *script: Task(name, goal, "/", judge, list(script), pages={"/": page}, kind="libs")
TASKS = [
  T("b-sortable", "I have started painting the shed", SORTABLE, same(JOBS, "Paint the shed", "Doing"), 'drag "Paint the shed" to "Doing"'),
  T("b-sortable-first", "Order gravel is the most urgent of the jobs to do, so put it at the top of them", SORTABLE, lambda e: e.state.get("board") == after(JOBS, "Order gravel", "To do", 0), 'drag "Order gravel" before "Fix the gutter"'),
  T("b-fallback", "The hedge is pruned: move it on", FALLBACK, same(JOBS, "Prune the hedge", "Done"), 'drag "Prune the hedge" to "Done"'),
  T("b-nested", "Move the page Expenses in under Projects", NESTED, lambda e: {n: sorted(k) for n, k in e.state.get("tree", {}).items()} == {"Handbook": ["Holidays"], "Projects": ["Expenses", "New office", "Website"], "Archive": ["Old handbook"]}, 'drag "Expenses" after "Website"'),
  T("b-rows", "The oils should be counted first, before the teas", ROWS, lambda e: e.state.get("order") == ["Oils", "Teas", "Spices", "Tins", "Pasta"], 'drag "Oils" before "Teas"'),
  T("b-dragula", "Fix the gutter is done", DRAGULA, same(JOBS, "Fix the gutter", "Done"), 'drag "Fix the gutter" to "Done"'),
  T("b-shopify", "I want to see the lighthouse right after the harbour", SHOPIFY, lambda e: e.state.get("order") == moved(STOPS, "Lighthouse", 1), 'drag "Lighthouse" after "Harbour"'),
  T("b-muuri", "Make the market hall the first of my sights", MUURI, lambda e: e.state.get("order") == moved(STOPS, "Market hall", 0), 'drag "Market hall" before "Harbour"'),
  T("b-gridstack", "Put the weather right under the returns on my dashboard", GRIDSTACK, lambda e: e.state.get("at") == {"Sales": [0, 0], "Visitors": [4, 0], "Returns": [8, 0], "Weather": [8, 2]}, 'drag "Weather" below "Returns"'),
  T("b-interact", "Omar does the laundry and Lin the shopping", INTERACT, lambda e: e.state.get("who") == {"Laundry": "Omar", "Shopping": "Lin"}, 'drag "Laundry" to "Omar"\ndrag "Shopping" to "Lin"'),
  T("b-jquery", "Pruning the hedge has to wait, put it back with the jobs to do", JQUERY, same(JOBS, "Prune the hedge", "To do"), 'drag "Prune the hedge" to "To do"'),
  T("b-calendar", "Move the eye test to 18 March", CALENDAR, lambda e: e.state == {"Eye test": "2027-03-18"}, 'drag "Eye test" to "March 18, 2027"'),
  T("b-jstree", "The folder 2025 belongs under Pictures", JSTREE, lambda e: e.state == {"node": "2025", "into": "Pictures"}, 'drag "2025" to "Pictures"'),
  T("b-aggrid", "Let Kaya bat first", AGGRID, lambda e: e.state.get("order") == ["Kaya", "Iris", "Jonas", "Leo", "Mina"], 'drag "Kaya" before "Iris"'),
  T("b-swapy", "Let the music and the mail change places", SWAPY, lambda e: e.state.get("slots") == ["News", "Music", "Stocks", "Mail"], 'drag "Music" to "Mail"'),
  T("b-dndkit", "Play Jolene after Heroes", DNDKIT, lambda e: e.state.get("order") == ["Blue Monday", "Heroes", "Jolene", "Dreams", "Hurt", "Africa"], 'drag "Jolene" after "Heroes"'),
  T("b-dndkit-board", "Start on the gravel order", DNDKIT_BOARD, same(JOBS, "Order gravel", "Doing"), 'drag "Order gravel" to "Doing"'),
  T("b-pangea", "The shed is painted", PANGEA, same(JOBS, "Paint the shed", "Done"), 'drag "Paint the shed" to "Done"'),
  T("b-pangea-first", "Put ordering gravel first of the jobs to do", PANGEA, lambda e: e.state.get("board") == after(JOBS, "Order gravel", "To do", 0), 'drag "Order gravel" before "Fix the gutter"'),
  T("b-react-dnd", "The gutter is being fixed right now", REACT_DND, same(JOBS, "Fix the gutter", "Doing"), 'drag "Fix the gutter" to "Doing"'),
  T("b-pragmatic", "Put pruning the hedge right after painting the shed in the jobs to do", PRAGMATIC, lambda e: e.state.get("board") == after(JOBS, "Prune the hedge", "To do", 2), 'drag "Prune the hedge" after "Paint the shed"'),
  T("b-slider", "Shot 8 goes between shot 1 and shot 2", SLIDER, lambda e: e.state.get("order") == moved([f"Shot {i}" for i in range(1, 10)], "Shot 8", 1), 'drag "Shot 8" before "Shot 2"'),
]
