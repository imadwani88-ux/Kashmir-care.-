import React, { useMemo, useState } from 'react';
import { Activity, CalendarDays, ClipboardList, FileText, Home, Users, UserRound, Plus, ArrowUpRight, Clock3, MapPin, ShieldCheck, Droplet, Menu, X } from 'lucide-react';

const initialMembers = [
  { id: 1, name: 'You', relation: 'Account holder', used: 1 },
  { id: 2, name: 'Family member 2', relation: 'Family member', used: 0 },
  { id: 3, name: 'Family member 3', relation: 'Family member', used: 2 },
];
const tests = [
  { name: 'Complete Blood Count (CBC)', detail: 'A common blood-count test', price: 350, tag: 'Popular' },
  { name: 'Blood Glucose', detail: 'Glucose measurement', price: 150, tag: 'Routine' },
  { name: 'Lipid Profile', detail: 'Cholesterol and triglycerides', price: 650, tag: 'Routine' },
  { name: 'Thyroid Profile', detail: 'Thyroid function markers', price: 550, tag: 'Routine' },
];
export default function App() {
  const [tab, setTab] = useState('Home');
  const [members, setMembers] = useState(initialMembers);
  const [showAdd, setShowAdd] = useState(false);
  const [newName, setNewName] = useState('');
  const [notice, setNotice] = useState('Demo mode · no real patient data is stored');
  const [selectedMember, setSelectedMember] = useState('You');
  const [bookings, setBookings] = useState([]);
  const [mobileMenu, setMobileMenu] = useState(false);
  const totalRemaining = useMemo(() => members.reduce((sum,m)=>sum+(4-m.used),0), [members]);
  const notify = (msg) => { setNotice(msg); window.setTimeout(()=>setNotice('Demo mode · no real patient data is stored'), 3200); };
  function addMember(e) {
    e.preventDefault();
    if (!newName.trim()) return;
    setMembers([...members, {id: Date.now(), name:newName.trim(), relation:'Family member', used:0}]);
    setNewName(''); setShowAdd(false); notify('Demo family member added.');
  }
  function bookCheckup() {
    const member = members.find(m=>m.name===selectedMember);
    if (!member || member.used >= 4) return notify('No demo checkups remaining for this member.');
    setMembers(members.map(m=>m.id===member.id?{...m,used:m.used+1}:m));
    setBookings([{id:Date.now(), member:member.name, service:'Annual full-body checkup', status:'Requested', date:'Demo appointment · date to be selected'}, ...bookings]);
    setTab('Bookings'); notify('Demo booking request created.');
  }
  const nav = [{name:'Home',icon:Home},{name:'Tests',icon:Droplet},{name:'Family',icon:Users},{name:'Bookings',icon:CalendarDays},{name:'Records',icon:FileText},{name:'Profile',icon:UserRound}];
  return <div className="app-shell">
    <aside className="sidebar">
      <div className="brand"><div className="brand-mark"><Activity size={23}/></div><div><b>Kashmir Care</b><small>Family health, together.</small></div></div>
      <div className="side-label">MENU</div>
      {nav.map(n=><button key={n.name} className={'nav-item '+(tab===n.name?'active':'')} onClick={()=>setTab(n.name)}><n.icon size={18}/>{n.name}</button>)}
      <div className="sidebar-note"><ShieldCheck size={18}/><span>Private by design<br/><small>Demo environment</small></span></div>
    </aside>
    <main className="main">
      <header className="topbar">
        <button className="mobile-toggle" onClick={()=>setMobileMenu(!mobileMenu)} aria-label="Toggle menu">{mobileMenu?<X/>:<Menu/>}</button>
        <div><div className="eyebrow">YOUR FAMILY HEALTH SPACE</div><h1>{tab==='Home'?'Good morning':tab}</h1></div>
        <div className="top-actions"><span className="demo-pill">DEMO ACCOUNT</span><div className="avatar">K</div></div>
      </header>
      {mobileMenu && <div className="mobile-nav">{nav.map(n=><button key={n.name} onClick={()=>{setTab(n.name);setMobileMenu(false)}}>{n.name}</button>)}</div>}
      <div className="content">
        {tab==='Home' && <>
          <section className="welcome-card"><div><span className="overline">YOUR HEALTH MEMBERSHIP</span><h2>Care for your whole family.</h2><p>Keep checkups, bookings and health records organised in one place.</p><button className="primary" onClick={()=>setTab('Bookings')}>Explore checkups <ArrowUpRight size={16}/></button></div><div className="orb"><Activity size={54}/></div></section>
          <div className="section-heading"><div><h3>Membership overview</h3><p>Your demo subscription summary</p></div><span className="status">ACTIVE DEMO</span></div>
          <div className="stats-grid">
            <div className="stat-card"><span>Family members</span><strong>{members.length}</strong><small>Including account holder</small></div>
            <div className="stat-card"><span>Checkups remaining</span><strong>{totalRemaining}</strong><small>4 allocated per member / year</small></div>
            <div className="stat-card"><span>Bookings</span><strong>{bookings.length}</strong><small>Demo requests</small></div>
          </div>
          <div className="two-col">
            <section className="panel"><div className="panel-head"><div><h3>Family checkup balance</h3><p>Each person has a separate allowance.</p></div><Users size={19}/></div>
              {members.map(m=><div className="member-line" key={m.id}><div className="member-avatar">{m.name[0].toUpperCase()}</div><div className="member-info"><b>{m.name}</b><small>{m.relation}</small><div className="meter"><i style={{width:(m.used/4*100)+'%'}}/></div></div><strong>{4-m.used}/4</strong></div>)}
              <button className="text-button" onClick={()=>setTab('Family')}>Manage family <ArrowUpRight size={15}/></button>
            </section>
            <section className="panel appointment"><div className="panel-head"><div><h3>Quick booking</h3><p>Request a demo annual checkup.</p></div><CalendarDays size={19}/></div>
              <label>Choose family member</label><select value={selectedMember} onChange={e=>setSelectedMember(e.target.value)}>{members.map(m=><option key={m.id}>{m.name}</option>)}</select>
              <button className="primary full" onClick={bookCheckup}>Request checkup <ArrowUpRight size={16}/></button>
              <div className="hint"><Clock3 size={15}/> Appointment dates are not connected yet.</div>
            </section>
          </div>
          <section className="panel"><div className="panel-head"><div><h3>Popular individual tests</h3><p>Illustrative demo prices, not live offers.</p></div><button className="text-button" onClick={()=>setTab('Tests')}>View all <ArrowUpRight size={15}/></button></div><div className="test-grid">{tests.slice(0,3).map(t=><div className="test-tile" key={t.name}><span>{t.tag}</span><b>{t.name}</b><small>{t.detail}</small><strong>₹{t.price}</strong></div>)}</div></section>
        </>}
        {tab==='Tests' && <><div className="page-intro"><h2>Individual blood tests</h2><p>These are separate from your four annual full-body checkups.</p></div><div className="test-list">{tests.map(t=><div className="test-row" key={t.name}><div className="test-icon"><Droplet/></div><div className="test-copy"><b>{t.name}</b><small>{t.detail}</small></div><strong>₹{t.price}</strong><button className="outline" onClick={()=>notify('Demo only: test booking is not connected.')}>Details</button></div>)}</div></>}
        {tab==='Family' && <><div className="page-intro split"><div><h2>Your family</h2><p>Each enrolled member receives four checkups per subscription year.</p></div><button className="primary" onClick={()=>setShowAdd(true)}><Plus size={16}/> Add member</button></div><div className="family-grid">{members.map(m=><div className="family-card" key={m.id}><div className="member-avatar large">{m.name[0].toUpperCase()}</div><b>{m.name}</b><small>{m.relation}</small><div className="balance"><strong>{4-m.used}</strong><span>of 4 checkups remaining</span></div><div className="meter"><i style={{width:(m.used/4*100)+'%'}}/></div><small>{m.used} used · {4-m.used} remaining</small></div>)}</div>
          {showAdd && <div className="modal-backdrop"><form className="modal" onSubmit={addMember}><button type="button" className="close" onClick={()=>setShowAdd(false)}>×</button><h3>Add family member</h3><p>Demo data only. No real profile is created.</p><label>Member name</label><input value={newName} onChange={e=>setNewName(e.target.value)} placeholder="Enter a name" required/><div className="modal-actions"><button type="button" className="outline" onClick={()=>setShowAdd(false)}>Cancel</button><button className="primary">Add member</button></div></form></div>}
        </>}
        {tab==='Bookings' && <><div className="page-intro"><h2>Bookings</h2><p>Track your demo appointment requests.</p></div>{bookings.length===0?<div className="empty"><CalendarDays size={30}/><b>No bookings yet</b><span>Your demo booking requests will appear here.</span><button className="primary" onClick={()=>setTab('Home')}>Request a checkup</button></div>:<div className="booking-list">{bookings.map(b=><div className="booking-row" key={b.id}><div className="test-icon"><CalendarDays/></div><div className="test-copy"><b>{b.service}</b><small>For {b.member} · {b.date}</small></div><span className="status">{b.status}</span></div>)}</div>}</>}
        {tab==='Records' && <><div className="page-intro"><h2>Health records</h2><p>Reports and documents will appear here once secure lab integration is implemented.</p></div><div className="empty"><FileText size={30}/><b>No demo reports</b><span>No real medical files are stored in this prototype.</span></div></>}
        {tab==='Profile' && <><div className="page-intro"><h2>Profile & settings</h2><p>Demo account settings.</p></div><div className="panel profile-panel"><div className="profile-avatar">K</div><div><h3>Kashmir Care Demo User</h3><p>demo.user@example.test</p><span className="status">DEMO ONLY</span></div></div><div className="panel settings-list"><div><ShieldCheck/><span><b>Privacy & consent</b><small>Consent controls are not yet connected.</small></span></div><div><ClipboardList/><span><b>Subscription</b><small>Demo membership · 12-month model preview</small></span></div><div><MapPin/><span><b>Home collection address</b><small>No address saved.</small></span></div></div></>}
      </div>
      <footer><span>Kashmir Care</span><span>{notice}</span><span>Prototype v0.1</span></footer>
    </main>
    <nav className="bottom-nav">{nav.map(n=><button key={n.name} className={tab===n.name?'active':''} onClick={()=>setTab(n.name)}><n.icon size={18}/><small>{n.name}</small></button>)}</nav>
  </div>;
}
