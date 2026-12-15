import Link from "next/link";
import { services } from "@/lib/services";

export default function Home() {
  return <>
    <header className="top"><div className="container"><div className="brand">Belazzoug Education & Services</div><div>التعليم • الاختبارات الدولية • الدراسة بالخارج • الخدمات الرقمية</div></div></header>
    <main className="container">
      <section className="hero">
        <span className="tag">منصة خدمات تعليمية وإدارية</span>
        <h1>خطوتك القادمة تبدأ مع<br/>Belazzoug Education & Services</h1>
        <p>من التحضير للاختبارات الدولية إلى الدراسة بالخارج والتكوين المهني والخدمات الرقمية؛ اكتشف خدماتنا وأرسل طلبك إلكترونياً من أي ولاية في الجزائر.</p>
        <div className="actions"><Link className="btn" href="/request">اطلب خدمة الآن</Link><a className="btn secondary" href="#services">اكتشف خدماتنا</a></div>
      </section>
      <section id="services" className="section"><h2>خدماتنا</h2><div className="grid">{services.map(s=><article className="card" key={s.id}><div style={{fontSize:30}}>{s.icon}</div><h3>{s.title.ar}</h3><p className="muted">{s.description.ar}</p><Link className="tag" href={`/request?service=${s.id}`}>اطلب هذه الخدمة ←</Link></article>)}</div></section>
      <section className="section notice"><b>كيف تعمل المنصة؟</b><p>اختر الخدمة، أرسل معلوماتك الأساسية، وسيتواصل معك فريقنا عبر WhatsApp أو البريد الإلكتروني لتأكيد التفاصيل والسعر والخطوات التالية.</p><small>ملاحظة: خدمات التأشيرات تقتصر على المرافقة الإدارية ومراجعة الوثائق. لا نضمن قرار السلطات المختصة.</small></section>
    </main>
    <footer className="footer"><div className="container">Belazzoug Education & Services · الجزائر · العربية | Français | English | Русский</div></footer>
  </>;
}
