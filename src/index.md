@def title = "lixianzhu826 · 个人主页"

<!--
  自定义指南：
  - 修改本页的自我介绍、研究/培训/教学条目与兴趣标签
  - 修改 config.md 中的站点标题与描述
  - 修改 _layout/page_foot_zh.html 与 page_foot_en.html 中的联系信息
  - 修改 _css/main.css 调整配色与版式
  本地预览：cd src && julia --project=. -e 'using Franklin; serve()'
-->

~~~
<div class="container main-content">
  <section id="about" class="section">
    <div class="section-head"><h2>关于</h2><span class="rule"></span><span class="sec-num">01</span></div>
    <div class="lead">
~~~

你好，我是 **lixianzhu826**。这里是我用 **Julia + Franklin** 搭建的个人主页，用来整理学习笔记、分享可复现的代码示例，以及记录教学与工程实践中的想法。

网站上的 Julia 代码块会在**站点构建时真实执行**，页面中展示的输出就是运行后的结果；点击顶部「Julia 笔记」可以阅读这些短笔记。

~~~
    </div>
    <div id="interests" class="tag-list" aria-label="兴趣与技术栈">
      <span class="tag">Julia</span>
      <span class="tag">数值计算</span>
      <span class="tag">数据清洗</span>
      <span class="tag">会计与金融数据</span>
      <span class="tag">开源工具</span>
      <span class="tag">教学课件</span>
    </div>
  </section>

  <section id="research" class="section">
    <div class="section-head"><h2>研究</h2><span class="rule"></span><span class="sec-num">02</span></div>
    <div class="info-grid">
      <div class="info-card"><h3>语言与类型系统</h3><p>关注多重分派、类型稳定性以及它们如何让科学计算代码既简洁又高效。</p></div>
      <div class="info-card"><h3>数据质量与缺失值</h3><p>研究会计与业务数据中的缺失值语义，以及三值逻辑在清洗流程中的边界情况。</p></div>
      <div class="info-card"><h3>可复现文档</h3><p>把讲解、代码与真实运行结果放在同一篇文档里，让笔记本身成为可验证的示例。</p></div>
    </div>
  </section>

  <section id="training" class="section">
    <div class="section-head"><h2>培训</h2><span class="rule"></span><span class="sec-num">03</span></div>
    <div class="info-grid">
      <div class="info-card"><h3>Julia 入门工作坊</h3><p>面向有一定编程基础的同学，从类型、函数与数组出发，快速上手 Julia 的核心语法。</p></div>
      <div class="info-card"><h3>面向业务场景的脚本实践</h3><p>结合真实表格与统计口径，演示如何写出清晰、可复用、可复算的数据处理脚本。</p></div>
    </div>
  </section>

  <section id="teaching" class="section">
    <div class="section-head"><h2>教学</h2><span class="rule"></span><span class="sec-num">04</span></div>
    <div class="lead">
~~~

我倾向于用「小例子 + 真实输出」的方式讲语法：少讲抽象规则，多看代码在具体场景下发生了什么。[Julia 笔记](/blog/) 里的每篇短文都遵循这个思路，欢迎直接跳转阅读或提出修改建议。

~~~
    </div>
  </section>
</div>
~~~
