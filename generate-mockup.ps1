function Add-HtmlPart {
    param([string]$Path, [string]$Content)
    Add-Content -Path $Path -Value $Content -Encoding UTF8
}

$path = "c:/Users/姜涵/Desktop/keban/keban/design-mockup.html"

# ===== HTML HEAD + CSS =====
@"
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1.0">
<title>课班 - 7页核心设计展示</title>
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{font-family:-apple-system,BlinkMacSystemFont,'SF Pro Display','PingFang SC','Noto Sans SC',system-ui,sans-serif;background:#1a1a2e;line-height:1.5}
:root{--p:#2563EB;--pl:#3B82F6;--pll:#DBEAFE;--s:#10B981;--sll:#D1FAE5;--w:#F59E0B;--bg:#F8FAFC;--bc:#fff;--bh:#F1F5F9;--bd:#E2E8F0;--bdl:#F1F5F9;--t1:#0F172A;--t2:#475569;--t3:#94A3B8;--sm:0 1px 2px rgba(0,0,0,0.05);--smd:0 4px 12px rgba(0,0,0,0.06);--r:8px;--rm:12px;--rl:16px;--rf:9999px}
.wrap{max-width:1600px;margin:0 auto;padding:40px 24px 60px}
.hdr{text-align:center;margin-bottom:48px}
.hdr h1{font-size:42px;font-weight:800;color:#fff;letter-spacing:-1px}
.hdr .sub{font-size:18px;color:rgba(255,255,255,0.6);margin-top:8px}
.hdr .spec{display:flex;justify-content:center;gap:20px;margin-top:24px;flex-wrap:wrap}
.hdr .sp{padding:6px 16px;border-radius:var(--rf);font-size:13px;font-weight:500;background:rgba(255,255,255,0.08);color:rgba(255,255,255,0.7);border:1px solid rgba(255,255,255,0.1)}
.hdr .sp.ac{background:rgba(37,99,235,0.2);color:#93C5FD;border-color:rgba(37,99,235,0.3)}
.hdr .sp.gr{background:rgba(16,185,129,0.2);color:#6EE7B7;border-color:rgba(16,185,129,0.3)}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(340px,1fr));gap:32px;justify-items:center}
.mi{display:flex;flex-direction:column;align-items:center;gap:12px}
.lb{font-size:16px;font-weight:700;color:#fff;padding:4px 16px;background:rgba(255,255,255,0.06);border-radius:var(--r);border:1px solid rgba(255,255,255,0.08)}
.lb .n{display:inline-block;width:22px;height:22px;line-height:22px;text-align:center;background:var(--p);border-radius:50%;font-size:12px;color:#fff;margin-right:8px}
.p{width:360px;height:760px;background:var(--bg);border-radius:40px;overflow:hidden;position:relative;box-shadow:0 0 0 6px #2d2d44,0 0 0 8px #1a1a2e,0 20px 60px rgba(0,0,0,0.5);display:flex;flex-direction:column}
.di{position:absolute;top:8px;left:50%;transform:translateX(-50%);width:112px;height:30px;background:#1a1a2e;border-radius:16px;z-index:100}
.sb{position:absolute;top:0;left:0;right:0;z-index:50;display:flex;justify-content:space-between;align-items:center;padding:12px 28px 4px;height:48px;color:var(--t1);font-size:14px;font-weight:700}
.sr{display:flex;align-items:center;gap:5px}
.ct{flex:1;overflow-y:auto;padding-top:48px}
.ct::-webkit-scrollbar{display:none}
.bn{flex-shrink:0;background:var(--bc);border-top:1px solid var(--bdl);padding-bottom:6px}
.bi{display:flex;justify-content:space-around;align-items:center;padding:4px 0 2px}
.bni{display:flex;flex-direction:column;align-items:center;gap:1px;background:none;border:none;padding:3px 14px;color:var(--t3);font-size:10px;font-weight:500}
.bni.a{color:var(--p)}
.bni.a .bl{font-weight:600}
.bl{font-size:10px}
.card{background:var(--bc);border-radius:var(--rm);padding:12px 16px;box-shadow:var(--smd);border:1px solid var(--bdl)}
.st{font-size:15px;font-weight:700;color:var(--t1);margin-bottom:12px}
.bdg{display:inline-flex;align-items:center;padding:2px 8px;border-radius:var(--rf);font-size:11px;font-weight:600}
.bdg-p{background:var(--pll);color:var(--p)}
.bdg-s{background:var(--sll);color:var(--s)}
.bdg-w{background:#FEF3C7;color:var(--w)}
.av{width:40px;height:40px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-weight:700;font-size:16px;flex-shrink:0;background:var(--pll);color:var(--p)}
.siw{flex:1;display:flex;align-items:center;gap:8px;background:#fff;border:1px solid var(--bd);border-radius:12px;padding:9px 14px;box-shadow:var(--sm)}
.siw input{flex:1;border:none;outline:none;background:transparent;font-size:14px;color:var(--t1)}
.siw input::placeholder{color:var(--t3)}
.ban{width:100%;height:130px;border-radius:12px;background:linear-gradient(135deg,var(--p),#7C3AED);margin-bottom:16px;position:relative;display:flex;align-items:center;padding:0 20px;color:#fff}
.ban h3{font-size:20px;font-weight:800;margin-bottom:4px;letter-spacing:-0.5px}
.ban p{font-size:13px;opacity:.85}
.bdots{position:absolute;bottom:10px;left:50%;transform:translateX(-50%);display:flex;gap:5px}
.bd{width:6px;height:6px;border-radius:50%;background:rgba(255,255,255,0.4)}
.bd.a{background:#fff;width:18px;border-radius:3px}
.en{display:flex;flex-direction:column;gap:12px}
.en-e{display:flex;align-items:center;gap:16px;padding:14px 16px;border-radius:12px;color:#fff}
.en-e:nth-child(1){background:linear-gradient(135deg,var(--p),var(--pl))}
.en-e:nth-child(2){background:linear-gradient(135deg,var(--w),#FBBF24)}
.en-e:nth-child(3){background:linear-gradient(135deg,var(--s),#34D399)}
.en-i{width:42px;height:42px;border-radius:var(--rm);background:rgba(255,255,255,0.2);display:flex;align-items:center;justify-content:center;flex-shrink:0}
.en-t{flex:1}.en-t h4{font-size:15px;font-weight:700;margin-bottom:2px}.en-t p{font-size:12px;opacity:.8}
.ft{display:flex;gap:6px;margin-bottom:16px;overflow-x:auto}.ft::-webkit-scrollbar{display:none}
.ftb{padding:5px 14px;border:1px solid var(--bd);border-radius:var(--rf);background:#fff;font-size:12px;font-weight:600;color:var(--t2);white-space:nowrap}
.ftb.a{background:var(--p);color:#fff;border-color:var(--p)}
.cgl{display:flex;flex-direction:column;gap:12px}
.cc{display:flex;gap:12px;padding:12px;border-radius:12px;background:#fff;box-shadow:var(--sm);border:1px solid var(--bdl)}
.ccv{width:80px;height:60px;border-radius:8px;flex-shrink:0;display:flex;align-items:center;justify-content:center;color:#fff;font-weight:700;font-size:13px}
.ccd{flex:1;min-width:0}
.ccd h4{font-size:13px;font-weight:700;color:var(--t1);margin-bottom:3px}
.ccd .cm{font-size:11px;color:var(--t3);margin-bottom:4px}
.ccd .cr{display:flex;justify-content:space-between;align-items:center}
.ccd .crt{color:var(--w);font-size:12px;font-weight:700}
.ccd .cpr{font-size:14px;font-weight:800;color:#EF4444}
.ccd .cpf{color:var(--s)}
.dcv{width:100%;height:160px;background:linear-gradient(135deg,#1E40AF,#7C3AED);display:flex;align-items:flex-end;padding:16px;position:relative;color:#fff}
.jbf{position:absolute;top:12px;right:12px;padding:8px 18px;background:var(--p);color:#fff;border:none;border-radius:var(--rf);font-size:13px;font-weight:700;font-family:inherit;box-shadow:0 4px 12px rgba(37,99,235,0.4)}
.ds{padding:0 16px 16px}
.oli{display:flex;align-items:center;gap:8px;padding:7px 0;font-size:12px;color:var(--t2);border-bottom:1px solid var(--bdl)}
.old{width:6px;height:6px;border-radius:50%;background:var(--p);flex-shrink:0}
.rvw{display:flex;gap:10px;padding:8px 0;border-bottom:1px solid var(--bdl)}
.ts{display:flex;background:var(--bh);border-radius:8px;padding:3px;margin-bottom:16px}
.tsi{flex:1;text-align:center;padding:7px;border-radius:6px;font-size:13px;font-weight:600;color:var(--t2)}
.tsi.a{background:#fff;color:var(--p);box-shadow:var(--sm)}
.nl{display:flex;flex-direction:column;gap:8px}
.nt{display:flex;gap:12px;padding:12px;background:#fff;border-radius:8px;border:1px solid var(--bdl)}
.nt .av{width:32px;height:32px;font-size:12px}
.nc{flex:1}.nc h4{font-size:13px;font-weight:700;color:var(--t1);margin-bottom:2px}
.nm{display:flex;align-items:center;gap:6px;font-size:11px;color:var(--t3)}
.fg{margin-bottom:16px}.fg label{font-size:13px;font-weight:700;color:var(--t1);margin-bottom:6px;display:block}
.fi,.fta,.fs{width:100%;padding:10px 14px;border:1px solid var(--bd);border-radius:8px;font-size:14px;font-family:inherit;color:var(--t1);background:#fff;outline:none}
.fi:focus,.fta:focus,.fs:focus{border-color:var(--p);box-shadow:0 0 0 3px rgba(37,99,235,0.1)}
.fta{min-height:80px;resize:none}
.ua{border:2px dashed var(--bd);border-radius:8px;padding:20px;text-align:center}
.ua p{font-size:12px;color:var(--t2)}.ua .uh{font-size:11px;color:var(--t3);margin-top:4px}
.sbb{width:100%;padding:14px;background:var(--p);color:#fff;border:none;border-radius:12px;font-size:16px;font-weight:700;font-family:inherit;box-shadow:0 4px 14px rgba(37,99,235,0.3)}
.tph{display:flex;justify-content:space-between;align-items:center;margin-bottom:16px}
.ptb{padding:7px 16px;background:var(--p);color:#fff;border:none;border-radius:var(--rf);font-size:12px;font-weight:700;font-family:inherit;white-space:nowrap}
.tl{display:flex;flex-direction:column;gap:12px}
.tc{padding:12px;border-radius:12px;background:#fff;border:1px solid var(--bdl);box-shadow:var(--sm)}
.tch{display:flex;justify-content:space-between;align-items:center;margin-bottom:6px}
.tn{font-size:14px;font-weight:700;color:var(--t1)}
.tml{font-size:11px;color:var(--t3);font-weight:500}.tml strong{color:var(--s)}
.tih{padding:16px;background:linear-gradient(135deg,#1E40AF,#3B82F6);color:#fff}
.tih h2{font-size:18px;font-weight:800;margin-bottom:4px}.tih p{font-size:12px;opacity:.8}
.tb{padding:16px}
.tsc{margin-bottom:16px}.tsc h4{font-size:14px;font-weight:700;color:var(--t1);margin-bottom:10px;display:flex;align-items:center;gap:6px}
.cdd{display:flex;gap:5px;margin-bottom:4px}
.cdd-d{width:30px;height:30px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:11px;font-weight:700;background:var(--bh);color:var(--t3)}
.cdd-d.dn{background:var(--sll);color:var(--s)}
.cdd-d.td{background:var(--p);color:#fff}
.ce{display:flex;align-items:center;gap:12px;padding:12px;background:var(--bh);border-radius:8px}
.ci{flex:1}.ci h5{font-size:13px;font-weight:700;color:var(--t1)}.ci p{font-size:11px;color:var(--t3)}
.cu{width:18px;height:18px;border-radius:50%;background:#EF4444;color:#fff;font-size:10px;font-weight:700;display:flex;align-items:center;justify-content:center}
.cbb{width:100%;padding:12px;background:linear-gradient(135deg,var(--p),#7C3AED);color:#fff;border:none;border-radius:8px;font-size:14px;font-weight:700;font-family:inherit;display:flex;align-items:center;justify-content:center;gap:8px}
</style>
</head>
<body>
"@ | Set-Content -Path $path -Encoding UTF8

Write-Host "Part 1 done"

# ===== PAGE WRAPPER START =====
@"
<div class="wrap">
<div class="hdr">
<h1>📘 课班 · 高校学习 App</h1>
<p class="sub">7 个核心页面 · 统一设计系统</p>
<div class="spec">
<span class="sp ac">主色 #2563EB</span><span class="sp gr">成功色 #10B981</span>
<span class="sp">背景 #F8FAFC</span><span class="sp">圆角 12-16px</span>
<span class="sp">SF Pro + PingFang SC</span>
</div>
</div>
<div class="grid">
"@ | Add-Content -Path $path -Encoding UTF8

# ===== PAGE 1: 首页 =====
@"
<div class="mi">
<div class="lb"><span class="n">1</span>首页</div>
<div class="p">
<div class="di"></div>
<div class="sb"><span>9:41</span><div class="sr"><svg width="14" height="10" viewBox="0 0 18 12"><rect x="0" y="6" width="3" height="4" rx="0.6" fill="currentColor"/><rect x="5" y="3" width="3" height="7" rx="0.6" fill="currentColor"/><rect x="10" y="1" width="3" height="9" rx="0.6" fill="currentColor"/><rect x="15" y="0" width="3" height="10" rx="0.6" fill="currentColor"/></svg><svg width="22" height="11" viewBox="0 0 28 13"><rect x="0.5" y="0.5" width="23" height="12" rx="2" stroke="currentColor" stroke-opacity="0.35" fill="currentColor" fill-opacity="0.95"/><rect x="2.5" y="2.5" width="19" height="8" rx="1" fill="currentColor"/><rect x="25" y="4" width="3" height="5" rx="0.8" fill="currentColor" fill-opacity="0.35"/><rect x="2.5" y="2.5" width="14" height="8" rx="1" fill="currentColor"/></svg></div></div>
<div class="ct">
<div style="padding:16px">
<div class="siw" style="margin-bottom:16px;display:flex;align-items:center;gap:12px">
<div style="flex:1;display:flex;align-items:center;gap:8px"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg><input placeholder="搜索课程、笔记、同学..."/></div>
<div class="av" style="width:40px;height:40px;font-size:15px">张</div>
</div>
<div class="ban"><div><h3>新学期 · 新起点</h3><p>加入课程，和同学们一起进步</p></div><div class="bdots"><span class="bd a"></span><span class="bd"></span><span class="bd"></span></div></div>
<div class="en">
<div class="en-e"><div class="en-i"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2"><path d="M22 10v6M2 10l10-5 10 5-10 5z"/><path d="M6 12v5c3 3 9 3 12 0v-5"/></svg></div><div class="en-t"><h4>加入课程</h4><p>输入课程码或搜索加入</p></div><span class="en-ar" style="opacity:.7">→</span></div>
<div class="en-e"><div class="en-i"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M12 16v-4M12 8h.01"/></svg></div><div class="en-t"><h4>发布求助</h4><p>学习难题，在线求助</p></div><span style="opacity:.7">→</span></div>
<div class="en-e"><div class="en-i"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg></div><div class="en-t"><h4>组队学习</h4><p>找到学习伙伴，一起进步</p></div><span style="opacity:.7">→</span></div>
</div>
</div>
</div>
<div class="bn"><div class="bi">
<svg width="44" height="28" viewBox="0 0 44 28"><rect x="8" y="4" width="28" height="20" rx="3" fill="none" stroke="#2563EB" stroke-width="1.5"/><polyline points="10,24 16,14 22,20 26,10 34,24" fill="none" stroke="#2563EB" stroke-width="1.5"/></svg>
</div></div>
</div>
</div>
"@ | Add-Content -Path $path -Encoding UTF8

# ===== PAGE 2: 课程广场 =====
@"
<div class="mi">
<div class="lb"><span class="n">2</span>课程广场</div>
<div class="p">
<div class="di"></div>
<div class="sb"><span>9:41</span><div class="sr"><svg width="14" height="10" viewBox="0 0 18 12"><rect x="0" y="6" width="3" height="4" rx="0.6" fill="currentColor"/><rect x="5" y="3" width="3" height="7" rx="0.6" fill="currentColor"/><rect x="10" y="1" width="3" height="9" rx="0.6" fill="currentColor"/><rect x="15" y="0" width="3" height="10" rx="0.6" fill="currentColor"/></svg><svg width="22" height="11" viewBox="0 0 28 13"><rect x="0.5" y="0.5" width="23" height="12" rx="2" stroke="currentColor" stroke-opacity="0.35" fill="currentColor" fill-opacity="0.95"/><rect x="2.5" y="2.5" width="19" height="8" rx="1" fill="currentColor"/><rect x="25" y="4" width="3" height="5" rx="0.8" fill="currentColor" fill-opacity="0.35"/><rect x="2.5" y="2.5" width="14" height="8" rx="1" fill="currentColor"/></svg></div></div>
<div class="ct">
<div style="padding:16px">
<div class="siw" style="margin-bottom:12px"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg><input placeholder="搜索课程..."/></div>
<div class="ft">
<span class="ftb a">全部</span><span class="ftb">编程开发</span><span class="ftb">数学</span><span class="ftb">外语</span><span class="ftb">人文</span><span class="ftb">考证</span>
</div>
<div class="cgl">
<div class="cc">
<div class="ccv" style="background:linear-gradient(135deg,#2563EB,#3B82F6)">高数</div>
<div class="ccd"><h4>高等数学 A（上）</h4><div class="cm">李教授 · 48课时</div><div class="cr"><span class="crt">★4.8</span><span class="cpr">免费</span></div></div>
</div>
<div class="cc">
<div class="ccv" style="background:linear-gradient(135deg,#8B5CF6,#A78BFA)">数据</div>
<div class="ccd"><h4>数据结构与算法</h4><div class="cm">王教授 · 64课时 · 2025春</div><div class="cr"><span class="crt">★4.9</span><span class="cpr" style="color:var(--s)">¥0</span></div></div>
</div>
<div class="cc">
<div class="ccv" style="background:linear-gradient(135deg,#10B981,#34D399)">英语</div>
<div class="ccd"><h4>大学英语 IV</h4><div class="cm">陈老师 · 32课时 · 2025春</div><div class="cr"><span class="crt">★4.7</span><span class="cpr">免费</span></div></div>
</div>
<div class="cc">
<div class="ccv" style="background:linear-gradient(135deg,#F59E0B,#FBBF24)">线代</div>
<div class="ccd"><h4>线性代数</h4><div class="cm">张教授 · 32课时 · 2025春</div><div class="cr"><span class="crt">★4.6</span><span class="cpr" style="color:var(--s)">¥0</span></div></div>
</div>
<div class="cc">
<div class="ccv" style="background:linear-gradient(135deg,#EF4444,#F87171)">Python</div>
<div class="ccd"><h4>Python 程序设计</h4><div class="cm">刘老师 · 48课时 · 2025春</div><div class="cr"><span class="crt">★4.9</span><span class="cpr">免费</span></div></div>
</div>
</div>
</div>
</div>
<div class="bn"><div class="bi">
<svg width="44" height="28" viewBox="0 0 44 28"><rect x="8" y="4" width="28" height="20" rx="3" fill="none" stroke="#2563EB" stroke-width="1.5"/><polyline points="10,24 16,14 22,20 26,10 34,24" fill="none" stroke="#2563EB" stroke-width="1.5"/></svg>
</div></div>
</div>
</div>
"@ | Add-Content -Path $path -Encoding UTF8

# ===== PAGE 3: 课程详情 =====
@"
<div class="mi">
<div class="lb"><span class="n">3</span>课程详情</div>
<div class="p">
<div class="di"></div>
<div class="sb"><span>9:41</span><div class="sr"><svg width="14" height="10" viewBox="0 0 18 12"><rect x="0" y="6" width="3" height="4" rx="0.6" fill="currentColor"/><rect x="5" y="3" width="3" height="7" rx="0.6" fill="currentColor"/><rect x="10" y="1" width="3" height="9" rx="0.6" fill="currentColor"/><rect x="15" y="0" width="3" height="10" rx="0.6" fill="currentColor"/></svg><svg width="22" height="11" viewBox="0 0 28 13"><rect x="0.5" y="0.5" width="23" height="12" rx="2" stroke="currentColor" stroke-opacity="0.35" fill="currentColor" fill-opacity="0.95"/><rect x="2.5" y="2.5" width="19" height="8" rx="1" fill="currentColor"/><rect x="25" y="4" width="3" height="5" rx="0.8" fill="currentColor" fill-opacity="0.35"/><rect x="2.5" y="2.5" width="14" height="8" rx="1" fill="currentColor"/></svg></div></div>
<div class="ct">
<div style="position:relative">
<div class="dcv"><div><h2 style="color:#fff;font-size:22px;font-weight:800">数据结构与算法</h2><p style="font-size:12px;opacity:.8;margin-top:4px">王教授 · 计算机学院</p></div></div>
<button class="jbf">+ 加入课程</button>
<div style="padding:16px">
<div style="display:flex;gap:16px;margin-bottom:16px" class="card">
<div style="text-align:center"><div style="font-size:20px;font-weight:800;color:var(--w)">4.9</div><div style="font-size:11px;color:var(--t3)">评分</div></div>
<div style="text-align:center"><div style="font-size:20px;font-weight:800;color:var(--t1)">2025春</div><div style="font-size:11px;color:var(--t3)">开课时间</div></div>
<div style="text-align:center"><div style="font-size:20px;font-weight:800;color:var(--t1)">128</div><div style="font-size:11px;color:var(--t3)">学员</div></div>
</div>
<div class="card" style="margin-bottom:16px">
<div class="st">课程大纲</div>
<div class="oli"><span class="old"></span><span>第1章：线性表与顺序存储</span></div>
<div class="oli"><span class="old"></span><span>第2章：栈与队列</span></div>
<div class="oli"><span class="old"></span><span>第3章：树与二叉树</span></div>
<div class="oli"><span class="old"></span><span>第4章：图论基础</span></div>
<div class="oli"><span class="old"></span><span>第5章：排序与查找算法</span></div>
</div>
<div class="card">
<div class="st">学员评价 (24条)</div>
<div class="rvw"><div class="av" style="width:28px;height:28px;font-size:11px">李</div><div><div style="font-size:12px;font-weight:600">李同学 <span style="color:var(--w)">★5.0</span></div><div style="font-size:12px;color:var(--t2);margin-top:2px">讲得非常清晰，尤其是图论部分，终于理解了DFS和BFS的区别！</div></div></div>
<div class="rvw"><div class="av" style="width:28px;height:28px;font-size:11px">王</div><div><div style="font-size:12px;font-weight:600">王同学 <span style="color:var(--w)">★4.5</span></div><div style="font-size:12px;color:var(--t2);margin-top:2px">作业有点难但很有收获，助教也很负责。</div></div></div>
</div>
</div>
</div>
</div>
<div class="bn"><div class="bi">
<svg width="44" height="28" viewBox="0 0 44 28"><rect x="8" y="4" width="28" height="20" rx="3" fill="none" stroke="#2563EB" stroke-width="1.5"/><polyline points="10,24 16,14 22,20 26,10 34,24" fill="none" stroke="#2563EB" stroke-width="1.5"/></svg>
</div></div>
</div>
</div>
"@ | Add-Content -Path $path -Encoding UTF8

Write-Host "Page 3 done"

# ===== PAGE 4: 我的课程 + 笔记列表 =====
@"
<div class="mi">
<div class="lb"><span class="n">4</span>我的课程 + 笔记</div>
<div class="p">
<div class="di"></div>
<div class="sb"><span>9:41</span><div class="sr"><svg width="14" height="10" viewBox="0 0 18 12"><rect x="0" y="6" width="3" height="4" rx="0.6" fill="currentColor"/><rect x="5" y="3" width="3" height="7" rx="0.6" fill="currentColor"/><rect x="10" y="1" width="3" height="9" rx="0.6" fill="currentColor"/><rect x="15" y="0" width="3" height="10" rx="0.6" fill="currentColor"/></svg><svg width="22" height="11" viewBox="0 0 28 13"><rect x="0.5" y="0.5" width="23" height="12" rx="2" stroke="currentColor" stroke-opacity="0.35" fill="currentColor" fill-opacity="0.95"/><rect x="2.5" y="2.5" width="19" height="8" rx="1" fill="currentColor"/><rect x="25" y="4" width="3" height="5" rx="0.8" fill="currentColor" fill-opacity="0.35"/><rect x="2.5" y="2.5" width="14" height="8" rx="1" fill="currentColor"/></svg></div></div>
<div class="ct">
<div style="padding:16px">
<div style="font-size:20px;font-weight:800;color:var(--t1);margin-bottom:16px">我的课程</div>
<div class="ts"><span class="tsi a">已加入课程</span><span class="tsi">收藏课程</span></div>
<div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px">
<span style="font-size:14px;font-weight:700;color:var(--t1)">笔记列表</span>
<span style="font-size:12px;color:var(--t3);display:flex;align-items:center;gap:4px">排序: 最新发布 ▼</span>
</div>
<div class="nl">
<div class="nt">
<div class="av" style="width:32px;height:32px;font-size:12px;background:#DBEAFE;color:#2563EB">张</div>
<div class="nc"><h4>二叉树遍历方法总结 <span style="display:inline-flex;align-items:center;gap:2px;color:var(--p);font-size:10px;font-weight:600">✓ 认证</span></h4><div class="nm"><span>数据结构</span><span>·</span><span>更新于 2小时前</span><span>·</span><span>❤ 48</span></div></div>
</div>
<div class="nt">
<div class="av" style="width:32px;height:32px;font-size:12px;background:#FEE2E2;color:#EF4444">李</div>
<div class="nc"><h4>微积分公式大全 <span style="display:inline-flex;align-items:center;gap:2px;color:var(--p);font-size:10px;font-weight:600">✓ 认证</span></h4><div class="nm"><span>高等数学</span><span>·</span><span>更新于 昨天</span><span>·</span><span>❤ 132</span></div></div>
</div>
<div class="nt">
<div class="av" style="width:32px;height:32px;font-size:12px;background:#D1FAE5;color:#10B981">陈</div>
<div class="nc"><h4>英语作文万能模板</h4><div class="nm"><span>大学英语</span><span>·</span><span>更新于 3天前</span><span>·</span><span>❤ 76</span></div></div>
</div>
<div class="nt">
<div class="av" style="width:32px;height:32px;font-size:12px;background:#FEF3C7;color:#F59E0B">王</div>
<div class="nc"><h4>排序算法对比与复杂度分析 <span style="display:inline-flex;align-items:center;gap:2px;color:var(--p);font-size:10px;font-weight:600">✓ 认证</span></h4><div class="nm"><span>数据结构</span><span>·</span><span>更新于 5天前</span><span>·</span><span>❤ 205</span></div></div>
</div>
</div>
</div>
</div>
<div class="bn"><div class="bi">
<svg width="44" height="28" viewBox="0 0 44 28"><rect x="8" y="4" width="28" height="20" rx="3" fill="none" stroke="#2563EB" stroke-width="1.5"/><polyline points="10,24 16,14 22,20 26,10 34,24" fill="none" stroke="#2563EB" stroke-width="1.5"/></svg>
</div></div>
</div>
</div>
"@ | Add-Content -Path $path -Encoding UTF8

# ===== PAGE 5: 发布求助 =====
@"
<div class="mi">
<div class="lb"><span class="n">5</span>发布求助</div>
<div class="p">
<div class="di"></div>
<div class="sb"><span>9:41</span><div class="sr"><svg width="14" height="10" viewBox="0 0 18 12"><rect x="0" y="6" width="3" height="4" rx="0.6" fill="currentColor"/><rect x="5" y="3" width="3" height="7" rx="0.6" fill="currentColor"/><rect x="10" y="1" width="3" height="9" rx="0.6" fill="currentColor"/><rect x="15" y="0" width="3" height="10" rx="0.6" fill="currentColor"/></svg><svg width="22" height="11" viewBox="0 0 28 13"><rect x="0.5" y="0.5" width="23" height="12" rx="2" stroke="currentColor" stroke-opacity="0.35" fill="currentColor" fill-opacity="0.95"/><rect x="2.5" y="2.5" width="19" height="8" rx="1" fill="currentColor"/><rect x="25" y="4" width="3" height="5" rx="0.8" fill="currentColor" fill-opacity="0.35"/><rect x="2.5" y="2.5" width="14" height="8" rx="1" fill="currentColor"/></svg></div></div>
<div class="ct">
<div style="padding:16px">
<div style="font-size:22px;font-weight:800;color:var(--t1);margin-bottom:20px;letter-spacing:-0.5px">发布求助</div>
<div class="fg"><label>所属课程 <span style="color:#EF4444">*</span></label>
<select class="fs"><option>请选择课程</option><option>高等数学 A</option><option selected>数据结构</option><option>大学英语 III</option></select></div>
<div class="fg"><label>问题标题 <span style="color:#EF4444">*</span></label>
<input class="fi" placeholder="用一句话概括你的问题..." style="width:100%"></div>
<div class="fg"><label>问题描述 <span style="color:#EF4444">*</span></label>
<textarea class="fta" placeholder="详细描述你遇到的问题，包括你已经尝试过的解决方法..." style="width:100%"></textarea></div>
<div class="fg"><label>附件上传</label>
<div class="ua">
<svg class="upload-icon" width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" style="margin:0 auto 6px;display:block;color:var(--t3)"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/></svg>
<p>点击上传文件（支持图片、PDF、代码文件）</p>
<p class="uh" style="font-size:11px;color:var(--t3);margin-top:4px">最大 20MB</p>
</div></div>
<button class="sbb" style="margin-top:8px">发布求助</button>
</div>
</div>
<div class="bn"><div class="bi">
<svg width="44" height="28" viewBox="0 0 44 28"><rect x="8" y="4" width="28" height="20" rx="3" fill="none" stroke="#2563EB" stroke-width="1.5"/><polyline points="10,24 16,14 22,20 26,10 34,24" fill="none" stroke="#2563EB" stroke-width="1.5"/></svg>
</div></div>
</div>
</div>
"@ | Add-Content -Path $path -Encoding UTF8

Write-Host "Page 5 done"

# ===== PAGE 6: 组队大厅 =====
@"
<div class="mi">
<div class="lb"><span class="n">6</span>组队大厅</div>
<div class="p">
<div class="di"></div>
<div class="sb"><span>9:41</span><div class="sr"><svg width="14" height="10" viewBox="0 0 18 12"><rect x="0" y="6" width="3" height="4" rx="0.6" fill="currentColor"/><rect x="5" y="3" width="3" height="7" rx="0.6" fill="currentColor"/><rect x="10" y="1" width="3" height="9" rx="0.6" fill="currentColor"/><rect x="15" y="0" width="3" height="10" rx="0.6" fill="currentColor"/></svg><svg width="22" height="11" viewBox="0 0 28 13"><rect x="0.5" y="0.5" width="23" height="12" rx="2" stroke="currentColor" stroke-opacity="0.35" fill="currentColor" fill-opacity="0.95"/><rect x="2.5" y="2.5" width="19" height="8" rx="1" fill="currentColor"/><rect x="25" y="4" width="3" height="5" rx="0.8" fill="currentColor" fill-opacity="0.35"/><rect x="2.5" y="2.5" width="14" height="8" rx="1" fill="currentColor"/></svg></div></div>
<div class="ct">
<div style="padding:16px">
<div class="tph">
<div style="font-size:20px;font-weight:800;letter-spacing:-0.5px">组队大厅</div>
<button class="ptb">+ 发布组队</button>
</div>
<div class="siw" style="margin-bottom:12px"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg><input placeholder="搜索小组..."/></div>
<div class="ft">
<span class="ftb a">全部</span><span class="ftb">编程</span><span class="ftb">数学</span><span class="ftb">考试</span><span class="ftb">项目</span>
</div>
<div class="tl">
<div class="tc">
<div class="tch"><span class="tn">数据结构学习小组</span><span class="tml" style="font-size:11px;color:var(--t3)"><strong style="color:var(--s)">3</strong>/5 人</span></div>
<div style="font-size:12px;color:var(--t2);margin-bottom:6px">🎯 数据结构与算法 · 期末冲刺</div>
<div style="display:flex;justify-content:space-between;align-items:center">
<div style="display:flex;align-items:center;gap:4px"><div class="av" style="width:20px;height:20px;font-size:9px;background:#DBEAFE;color:#2563EB">张</div><span style="font-size:11px;color:var(--t3)">张明 发起</span></div>
<span style="font-size:11px;color:var(--t3)">活跃于 10分钟前</span>
</div>
</div>
<div class="tc">
<div class="tch"><span class="tn">英语四六级打卡群</span><span class="tml"><strong style="color:var(--s)">6</strong>/10 人</span></div>
<div style="font-size:12px;color:var(--t2);margin-bottom:6px">🎯 大学英语 · 每日打卡</div>
<div style="display:flex;justify-content:space-between;align-items:center">
<div style="display:flex;align-items:center;gap:4px"><div class="av" style="width:20px;height:20px;font-size:9px;background:#D1FAE5;color:#10B981">陈</div><span style="font-size:11px;color:var(--t3)">陈雪 发起</span></div>
<span style="font-size:11px;color:var(--t3)">活跃于 30分钟前</span>
</div>
</div>
<div class="tc">
<div class="tch"><span class="tn">数学建模竞赛队</span><span class="tml"><strong style="color:var(--s)">2</strong>/4 人</span></div>
<div style="font-size:12px;color:var(--t2);margin-bottom:6px">🎯 数学建模 · 美赛备战</div>
<div style="display:flex;justify-content:space-between;align-items:center">
<div style="display:flex;align-items:center;gap:4px"><div class="av" style="width:20px;height:20px;font-size:9px;background:#FEE2E2;color:#EF4444">李</div><span style="font-size:11px;color:var(--t3)">李明 发起</span></div>
<span style="font-size:11px;color:var(--t3)">活跃于 1小时前</span>
</div>
</div>
</div>
</div>
</div>
<div class="bn"><div class="bi">
<svg width="44" height="28" viewBox="0 0 44 28"><rect x="8" y="4" width="28" height="20" rx="3" fill="none" stroke="#2563EB" stroke-width="1.5"/><polyline points="10,24 16,14 22,20 26,10 34,24" fill="none" stroke="#2563EB" stroke-width="1.5"/></svg>
</div></div>
</div>
</div>
"@ | Add-Content -Path $path -Encoding UTF8

# ===== PAGE 7: 小组内页面 =====
@"
<div class="mi">
<div class="lb"><span class="n">7</span>小组内页面</div>
<div class="p">
<div class="di"></div>
<div class="sb"><span>9:41</span><div class="sr"><svg width="14" height="10" viewBox="0 0 18 12"><rect x="0" y="6" width="3" height="4" rx="0.6" fill="currentColor"/><rect x="5" y="3" width="3" height="7" rx="0.6" fill="currentColor"/><rect x="10" y="1" width="3" height="9" rx="0.6" fill="currentColor"/><rect x="15" y="0" width="3" height="10" rx="0.6" fill="currentColor"/></svg><svg width="22" height="11" viewBox="0 0 28 13"><rect x="0.5" y="0.5" width="23" height="12" rx="2" stroke="currentColor" stroke-opacity="0.35" fill="currentColor" fill-opacity="0.95"/><rect x="2.5" y="2.5" width="19" height="8" rx="1" fill="currentColor"/><rect x="25" y="4" width="3" height="5" rx="0.8" fill="currentColor" fill-opacity="0.35"/><rect x="2.5" y="2.5" width="14" height="8" rx="1" fill="currentColor"/></svg></div></div>
<div class="ct">
<div class="tih">
<h2>数据结构学习小组</h2>
<p>👥 3/5 人 · 期末冲刺中</p>
</div>
<div class="tb">
<div class="tsc">
<h4><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg> 学习打卡</h4>
<div class="cdd">
<span class="cdd-d dn">一</span><span class="cdd-d dn">二</span><span class="cdd-d dn">三</span><span class="cdd-d dn">四</span><span class="cdd-d dn">五</span><span class="cdd-d">六</span><span class="cdd-d td">今</span>
</div>
<div style="font-size:12px;color:var(--t3)">🔥 连续打卡 <strong style="color:var(--w)">5</strong> 天 · 今日已打卡</div>
</div>
<div class="tsc">
<h4><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/><polyline points="14 2 14 8 20 8"/></svg> 文件共享区</h4>
<div class="card" style="padding:8px 12px">
<div class="oli" style="border:none;padding:6px 0"><span style="color:var(--t3);font-size:11px">📄</span><span style="flex:1">第3章复习笔记汇总.pdf</span><span style="color:var(--t3);font-size:11px">2.3MB</span></div>
<div class="oli" style="border:none;padding:6px 0"><span style="color:var(--t3);font-size:11px">📄</span><span style="flex:1">课后习题答案详解.docx</span><span style="color:var(--t3);font-size:11px">1.1MB</span></div>
<div class="oli" style="border:none;padding:6px 0"><span style="color:var(--t3);font-size:11px">📄</span><span style="flex:1">算法动画演示资源包.zip</span><span style="color:var(--t3);font-size:11px">5.7MB</span></div>
</div>
</div>
<div class="tsc">
<h4><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg> 群组聊天</h4>
<div class="ce">
<div style="display:flex">
<div class="av" style="width:28px;height:28px;font-size:10px;margin-right:-6px;border:2px solid var(--bh);background:#DBEAFE;color:#2563EB">张</div>
<div class="av" style="width:28px;height:28px;font-size:10px;margin-right:-6px;border:2px solid var(--bh);background:#D1FAE5;color:#10B981">陈</div>
<div class="av" style="width:28px;height:28px;font-size:10px;margin-right:-6px;border:2px solid var(--bh);background:#FEE2E2;color:#EF4444">李</div>
</div>
<div class="ci"><h5>群组聊天</h5><p>李同学：这道题我有个新思路...</p></div>
<div class="cu">3</div>
</div>
</div>
<div class="tsc">
<h4><svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg> 学习契约</h4>
<button class="cbb">
<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="20 6 9 17 4 12"/></svg>
签署学习契约 · 共同进步
</button>
</div>
</div>
</div>
<div class="bn"><div class="bi">
<svg width="44" height="28" viewBox="0 0 44 28"><rect x="8" y="4" width="28" height="20" rx="3" fill="none" stroke="#2563EB" stroke-width="1.5"/><polyline points="10,24 16,14 22,20 26,10 34,24" fill="none" stroke="#2563EB" stroke-width="1.5"/></svg>
</div></div>
</div>
</div>
"@ | Add-Content -Path $path -Encoding UTF8

Write-Host "Page 7 done"

# ===== CLOSING TAGS =====
@"
</div>
</div>
</body>
</html>
"@ | Add-Content -Path $path -Encoding UTF8

Write-Host "All done! File created at: $path"
