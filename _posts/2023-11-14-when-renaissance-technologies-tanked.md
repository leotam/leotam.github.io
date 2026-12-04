---
layout: post
title: "When Renaissance Technologies Tanked Their Fund"
subtitle: "Described in \"Truth Engine: Applying AI to Investing\", tribulations rocked the premier machine learning firm."
date: 2023-11-14 02:30:36 +0000
permalink: /p/when-renaissance-technologies-tanked/
description: "In an exclusive excerpt from the new book \"Truth Engine: Applying AI to Investing\", tribulations rocked the premier machine learning firm."
image: "/assets/substack/images/f9c1d4a2-8810-49e6-bc01-e697af82-454061d7c8e7.png"
series: ai-investing
categories: [ai-investing]
original_url: "https://amicusai.substack.com/p/when-renaissance-technologies-tanked"
---

<p>It was a sunny day on Wall Street, and the machine was learning. In nearby Long Island, a small group of mathematicians led by an erstwhile Stony Brook department chair implemented what would be wildly successful learning algorithms on market data. While strategies such as mean regression, that a company usually returned to the average of its peers, were widely analyzed, for the first time the strategy could adjust its own parameters. Such automation removed the slow reaction times of human input. Yet in terms of broader impact, Renaissance Technologies’ methods fell short. Firms like Citadel torpedoed market liquidity benefits via algorithmic front-running.<sup><a class="footnote-ref" id="fnref-1" href="#fn-1">1</a></sup> When Renaissance launched their value fund, the Institutional Equities Fund, it failed to deliver on their expectation. Shortly after creation, the fund dropped 8.7% in the single month of August 2007 and worse, lagged the market by 10%.<sup><a class="footnote-ref" id="fnref-2" href="#fn-2">2</a></sup> Their ambition of a large capacity value-based fund in the vein of Benjamin Graham and Warren Buffett outran the technology available. Two subsequent breakthroughs in AI would realize the methods for intrinsic value discovery as practiced by the greats, and in the course, empower the individual value investor to conquer markets.</p>

<p>Famed investors Howard Marks, Buffett, and Charlie Munger outline a view of intrinsic value investing that supersedes value investing taught in neat bundles. Their method of investing, even while rooted in valuation methods that hark back to hard and fast rules like Graham’s requirements on price to book, goes a step beyond. Buffett has been quoted “Read 500 pages every day”.<sup><a class="footnote-ref" id="fnref-3" href="#fn-3">3</a></sup> In “The Most Important Thing”, Marks writes:</p>

<blockquote><p>In fact, one of the things I most want to emphasize is how essential it is that one's investment approach be intuitive and adaptive rather than be fixed and mechanistic.</p><p>  - Chapter 1, Second Level Thinking</p></blockquote>

<p>Marks provides the on-ramp for our emphasis – if we’re to use quantitative tools in an investing approach, they should be adaptive, generally intelligent methods.</p>

<p>There are many AI doomsayers that say the machine will replace humans. Currently, we know of no machine learning (ML) systems acting on the market that are not intermediated by the designers at some level. Gregory Zuckerman writes that founder Jim Simons pulled the plug on the Renaissance system when drawdown exceeded 20% in a month.<sup><a class="footnote-ref" id="fnref-4" href="#fn-4">4</a></sup> When questioned by his lieutenants, Simons gruffly replied, “I would do it again”. Simons had built a world-class quantitative team. In balance, we have access to LLMs and generative AI tools that the Renaissance team could only have imagined (fig. 1). Yet access to tools is not enough. Equally important is the understanding and experience that elevates the apprentice to artisan.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/8b8b7042-71ba-416c-9afd-fed993ef-c6f1e6c4f9f5.png" alt="" loading="lazy" decoding="async">
</figure>

<p>Figure 1: Data-driven techniques to improve return, reduces investment doubling time. The techniques require critical thinking and provide a framework for an investor to improve. Like diet and exercise, expected gains vary by diligence and effort.</p>

<p>The Roman philosopher Seneca relates the parable of seeking wisdom from Socrates. In the story, a young man approaches Socrates, then a famed philosopher and leader of the Athens School of Philosophy. “Socrates, I thirst for wisdom. Please give it to me”. Socrates makes an appointment with the young man to meet at the River Eridanos at dawn. When they met, Socrates, a burly man, plunged the young man under water and held him there. Finally the young man surfacing and gasping, half assaulted Socrates. Again holding him, Socrates delivered the message, “when you want wisdom as much as you wanted to breathe, you’ll attain it.” Typically, knowledge isn’t equated with wisdom. Socrates had wisdom, for which knowledge is a precursor. Socrates led a school of professionals, which through his dialectic, shaped his teachings. At Nvidia where I worked, the CEO employed the World Wide Field Operations division, essentially a global real-time knowledge collection apparatus. As individual or even professional investors, we likely don’t have the resources to build an organization rivaling a Fortune 10 company, yet we have an equal thirst for knowledge as any executive. The argument that investors don’t need a world class information apparatus is defeated by Buffett's inspiration to be 15% Philip Fischer . Fischer, active from the early half of the century, made the case for the “scuttlebutt” approach, the practical gumshoe methods of collecting information ahead of broad market discovery.<sup><a class="footnote-ref" id="fnref-5" href="#fn-5">5</a></sup> Knowledge and information are the hallmarks of good investment. The promise of new ML tools is that some alchemy of knowledge to wisdom can be shouldered by good systems.</p>

<p>However beneficial, Socrates and his philosophy can be removed from daily professional life. To understand generative AI tools, imagine instead you're a mid-career working professional in software development, who's recently welcomed a junior developer, Earnest. Earnest is good, that's why you hired him, but you know he's green. Further, you're at the peak of your skills– you're pretty sure that you know more than the new guy. But he has such new ideas maybe picked up with recent coursework distilled from the latest studies. The new guy never seems to get the task exactly right, but he really gives it a good effort and sometimes his effort launches a project to the next level. You'll keep him around. Besides, our increasingly multi-disciplinary workplace requires flexible brain power to accelerate time to solution. The power of generative AI is that it applies to the vast majority of knowledge work all at once.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/46045dee-2788-4c6e-b61c-f4dbc2d3-362b25b61fff.jpeg" alt="" loading="lazy" decoding="async">
</figure>

<p>Figure 2: Hierarchy of AI technology</p>

<p>To understand the origin of generative AI (fig. 2), we trace ML methods that have already achieved results eluding teams of elite programmers. The first breakthrough occurred with convolutional neural networks (CNNs) that stacked neural network (NN) layers for deep learning (DL) models. Such models are effective for analyzing visual imagery. CNNs improved the accuracy of image classification tasks, reaching renown in the global ImageNet competition. There is a joke in the pre-DL era that a sophisticated geolocation photo application could be prototyped in a week whereas determining the species of birds in a photo would require a team of world-class computer scientists.<sup><a class="footnote-ref" id="fnref-6" href="#fn-6">6</a></sup> During my graduate work, teaching computers to see meant using complex visual flow mathematics, tracking the vector fields between pixel values. Alex Krizhevsky, a researcher at the University of Toronto, ushered a Galilean-scale breakthrough by mastering new computational hardware to implement NNs.<sup><a class="footnote-ref" id="fnref-7" href="#fn-7">7</a></sup></p>

<p>In particular, generative AI uses natural language (NL) as an interface. In mid 2023, the Writer's Guild embroiled the entertainment industry in a strike with generative AI as a core issue. Yet the strikers haven't demanded a complete ban. Since using generative AI is as easy as speaking, there are no wrong ways to use generative AI, only more or less optimal patterns (Chapter 10). Second, NL models have reached par or exceeded human level performance for narrow tasks as measured by the Stanford General Language Understanding Evaluation (GLUE) benchmark.<sup><a class="footnote-ref" id="fnref-8" href="#fn-8">8</a></sup> The SuperGLUE benchmark is the second-generation understanding benchmark covering ten tasks including sentiment analysis, entailment (does one phrase imply another), co-reference resolution (was a reference to an earlier mention identified correctly), reading comprehension with common sense reasoning, etc. As most investing texts emphasize a comprehensive and common sense approach, the stage is set for NL and generative AI approaches to create impact in intrinsic value investing.</p>

<p><em>“Truth Engine: Applying AI to Investing” now available everywhere books are sold: https://www.amazon.com/Truth-Engine-Applying-AI-Investing-ebook/dp/B0CMQ1K6QX</em></p>

<div class="footnote-item" id="fn-1">
  <a class="footnote-num" href="#fnref-1" title="Back to text">1.</a>
  <div class="footnote-text"><p>Michael Lewis. Flash boys: a Wall Street revolt. WW Norton &amp; Company, 2014</p></div>
</div>

<div class="footnote-item" id="fn-2">
  <a class="footnote-num" href="#fnref-2" title="Back to text">2.</a>
  <div class="footnote-text"><p>https://archive.ph/yarhu</p></div>
</div>

<div class="footnote-item" id="fn-3">
  <a class="footnote-num" href="#fnref-3" title="Back to text">3.</a>
  <div class="footnote-text"><p>https://archive.ph/x762p</p></div>
</div>

<div class="footnote-item" id="fn-4">
  <a class="footnote-num" href="#fnref-4" title="Back to text">4.</a>
  <div class="footnote-text"><p>Gregory Zuckerman. The man who solved the market: How Jim Simons launched the quant revolution. Penguin, 2019</p></div>
</div>

<div class="footnote-item" id="fn-5">
  <a class="footnote-num" href="#fnref-5" title="Back to text">5.</a>
  <div class="footnote-text"><p>Philip A Fisher. Common stocks and uncommon profits and other writings, volume 40. John Wiley &amp; Sons, 2003</p></div>
</div>

<div class="footnote-item" id="fn-6">
  <a class="footnote-num" href="#fnref-6" title="Back to text">6.</a>
  <div class="footnote-text"><p>https://xkcd.com/1425/</p></div>
</div>

<div class="footnote-item" id="fn-7">
  <a class="footnote-num" href="#fnref-7" title="Back to text">7.</a>
  <div class="footnote-text"><p>Alex Krizhevsky, Ilya Sutskever, and Geoffrey E Hinton. Imagenet classification with deep convolutional neural net- works. Communications of the ACM, 60(6):84–90, 2017</p></div>
</div>

<div class="footnote-item" id="fn-8">
  <a class="footnote-num" href="#fnref-8" title="Back to text">8.</a>
  <div class="footnote-text"><p>https://super.gluebenchmark.com/</p></div>
</div>
