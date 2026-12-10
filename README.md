# 🐦 bolbol-tools — مجموعة أدوات بلبل

كل المستودعات اللي بتساعدنا في شغلنا، في مكان واحد.
كل لينك هنا مستودع مفتوح المصدر جرّبناه أو هنستخدمه.

## 🚀 الاستيراد بأمر واحد

```bash
./clone-all.sh
```

السكربت بينزّل كل المستودعات اللي تحت في مجلدات منظمة،
ولو المجلد موجود أصلًا بيعمل `git pull` لتحديثه.

---

## 🤖 سيرفرات MCP (8)

| الأداة | اللينك | بتعمل إيه |
|---|---|---|
| **Tavily MCP** | https://github.com/tavily-ai/tavily-mcp | بحث لحظي من الويب + استخراج صفحات + زحف وبحث عميق |
| **Memory MCP** | https://github.com/modelcontextprotocol/servers | ذاكرة طويلة المدى (Knowledge Graph) — السيرفر `server-memory` جوّه المستودع |
| **AntV Chart MCP** | https://github.com/antvis/mcp-server-chart | رسوم بيانية وتقارير وجداول من البيانات |
| **Draw.io MCP** | https://github.com/jgraph/drawio-mcp | خرائط تدفق ومخططات Draw.io من XML أو CSV أو Mermaid |
| **Figma MCP** | https://github.com/figma/mcp-server-guide | دليل سيرفر Figma الرسمي — من التصميم للكود |
| **Supabase MCP** | https://github.com/supabase/mcp | قواعد بيانات و Backend على Supabase |
| **MarkItDown MCP** | https://github.com/microsoft/markitdown | تحويل ملفات مايكروسوفت (Word / Excel / PowerPoint / PDF) لـ Markdown |
| **GitHub MCP** | https://github.com/github/github-mcp-server | إدارة الكود والمستودعات والـ Issues والـ Pull Requests |

## 📺 يوتيوب (1)

| الأداة | اللينك | بتعمل إيه |
|---|---|---|
| **youtube-agent-skill** | https://github.com/Jakeschincariol/youtube-agent-skill | 11 أداة لقناة يوتيوب: سكربتات، عناوين، صور مصغرة، مونتاج، Shorts، تحليل احتفاظ المشاهدين |

## 🎬 موشن ومونتاج (2)

| الأداة | اللينك | بتعمل إيه |
|---|---|---|
| **Remotion** | https://github.com/remotion-dev/remotion | فيديوهات بالموشن جرافيكس بالكود (React) — انتقالات وحركات متزامنة مع الصوت |
| **Motion Canvas** | https://github.com/motion-canvas/motion-canvas | أنيميشن وموشن جرافيكس متزامن مع التعليق الصوتي |

---

## 📁 بنية المجلدات بعد الاستيراد

```
bolbol-tools/
├── mcp/
│   ├── tavily-mcp/
│   ├── modelcontextprotocol-servers/   # فيه server-memory
│   ├── mcp-server-chart/
│   ├── drawio-mcp/
│   ├── mcp-server-guide/              # دليل Figma
│   ├── supabase-mcp/
│   ├── markitdown/
│   └── github-mcp-server/
├── youtube/
│   └── youtube-agent-skill/
└── motion/
    ├── remotion/
    └── motion-canvas/
```

## ⚠️ ملاحظات

- السيرفرات اللي محتاجة مفاتيح (Tavily و Supabase) مفاتيحها **مش** موجودة هنا أبدًا — المفاتيح بتتخزن في مكان آمن منفصل.
- دي نسخة مرجعية من المستودعات الأصلية؛ التحديثات بتيجي من المصدر بـ `git pull` أو بإعادة تشغيل `clone-all.sh`.
