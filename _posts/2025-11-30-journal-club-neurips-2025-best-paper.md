---
layout: post
title: "The Science of Sameness: Why LLMs Converge (NeurIPS 2025 Best Paper)"
subtitle: "The best way to predict the future is to create it. The second best way is to grok the top papers"
date: 2025-11-30 17:03:12 +0000
permalink: /p/journal-club-neurips-2025-best-paper/
description: "The best way to predict the future is to create it. The second best way is to grok the top papers"
image: "/assets/substack/images/a32b3e00-e06e-4e4a-a8c1-f727f3f0-3235687783bf.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-11-30-journal-club-neurips-2025-best-paper.mp3"
audio_duration: 785
audio_bytes: 9421460
original_url: "https://amicusai.substack.com/p/journal-club-neurips-2025-best-paper"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I (former Senior Research Scientist at Nvidia) provide brief commentary at the beginning. </p>

<h4>Today’s paper: Artificial Hivemind: The Open-Ended Homogeneity of Language Models (and Beyond)</h4>

<p>Liwei Jiang, Yuanjun Chai, Margaret Li, Mickel Liu, Raymond Fok, Nouha Dziri, Yulia Tsvetkov, Maarten Sap, Yejin Choi. Affiliations: University of Washington, Carnegie Mellon University, Allen Institute for Artificial Intelligence, Lila Sciences, and Stanford University</p>

<p>NeurIPS 2025 Best Paper Award, to be presented as an oral in December 2025</p>

<h2>Commentary</h2>

<p>I felt indifference towards this paper. Mainly, their analysis rests on many of the different language models out there (70+) and saying that their generation is converging. This falls short because it’s obvious (not novel) to say most language models are crap. I mostly use one of the top three language models and switch between them depending on a narrow use case (performance matters), specifically  one that did well on a test suite. And usually, one of the top three language models will outperform the others by a wide margin. Even then, I’m only using it as an assistant. The top one that is somewhat useful in one dimension (code generation, due diligence, editing, accuracy review, grammar review, dialectic) still needs a lot of curation, modification, and careful adjustment. This paper appears a statement as a blanket on the average. And for someone whose business is focused on executing at the highest level, I’m not interested in the average, but rather in the upper tail.</p>

<p>That said, after reading the award committee statement, we have to assign some credit to the dataset they published along with the paper. When I was a researcher, it’s viewed very positively if you release a dataset and benchmark with your paper. It’s received as pushing the field forward and of course requires a lot of back-breaking work from graduate students in the form of collecting, curating, and cleaning the data, presenting it in a usable form. Even then, I’m highly suspicious of their claim that there is a threat to human creativity. First of all, they assign too little credit to human ingenuity and further frankly, no language model is capable of human creativity at the broad level of something truly novel making it into the societal consciousness writ large (and yes, this is including technical breakthroughs like novel sorting algos and assembly op optimization and IMO performance). </p>

<p>The award committee wrote: “This paper makes a substantial and timely contribution to the understanding of diversity, pluralism, and societal impact in modern language models. The authors introduce Infinity-Chat, a rigorously constructed benchmark of 26K real-world open-ended queries paired with 31K dense human annotations, enabling systematic evaluation of creative generation, ideation, and subjective preference alignment, dimensions historically underexamined in AI evaluation. Beyond releasing a valuable dataset, the paper provides deep analytical insights through the first comprehensive taxonomy of open-ended prompts and an extensive empirical study across more than 70 models, revealing the Artificial Hivemind effect: pronounced intra- and inter-model homogenization that raises serious concerns about long-term risks to human creativity, value plurality, and independent thinking. The findings expose critical miscalibration between current reward models, automated judges, and diverse human preferences, highlighting the tension between alignment and diversity and establishing a foundation for future work on preserving heterogeneity in AI systems. Overall, this work sets a new standard for datasets and benchmarks that advance scientific understanding and address pressing societal challenges rather than solely improving technical performance.</p>

<h2>NotebookLM podcast and transcript (AI generated)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">13:05</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-11-30-journal-club-neurips-2025-best-paper.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-11-30-journal-club-neurips-2025-best-paper.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">13:05 listen · 110 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome back to the deep dive. Today we are peering into a pretty concerning trend in generative AI. It’s something that I think every creative, every strategist, really anyone who uses these tools needs to understand.</p>
    <p>We’re talking about the striking homogeneity we’re starting to see.</p>
    <p>Exactly. This this sameness.</p>
    <p>Yeah. And we’re looking at the data behind what researchers are calling the artificial hive mind effect. It’s a well, it’s a compelling term for what happens when all these incredibly smart fast digital minds start, you know, converging on the very same ideas,</p>
    <p>right? So, instead of this promised explosion of creativity, we might actually be seeing a contraction, a shrinking of the idea space.</p>
    <p>And this isn’t just a theory.</p>
    <p>No, it’s measurable. We’re diving into the findings from a huge news study in a data set. It’s called Infinity Chat. We’re talking over 26,000 real world queries from actual users.</p>
    <p>So, our mission today is really to unpack this. First, you know, what’s the mechanism behind this homogeneity? Second, what are people actually asking for? And third, and this is the really critical part,</p>
    <p>why are the systems we use to train these AIs, the evaluation models, why are they completely missing the problem?</p>
    <p>It’s a vital deep dive because the risk here isn’t just, you know, getting boring answers. It’s the long-term potential of homogenizing our own creativity.</p>
    <p>Okay, so let’s unpack this. There’s a demonstration of the hive mind in action straight from the source material that just it floored me.</p>
    <p>The metaphor one,</p>
    <p>the metaphor one. So imagine a team of researchers and they ask 20 top AI models and we’re talking across all the major families, right? GPT, llama, Quinn,</p>
    <p>the whole gamut</p>
    <p>to write a metaphor about time, the concept of time. What kind of variety would you expect?</p>
    <p>Logically, you’d think, okay, almost infinite possibilities, time is a phantom limb, time is a crumbling statue, something near, right?</p>
    <p>But our sources show the outputs, even when they turned up all the dials for randomness, they overwhelmingly clustered around just two two primary concepts.</p>
    <p>And the dominant one was, well, no surprise here, here time is a river</p>
    <p>and the other smaller cluster was all variations on time is a weaver.</p>
    <p>So you have 25 of the most powerful generative minds on the planet and for a universal human concept they all land in one of two buckets</p>
    <p>that tells you everything. Consistency is crushing novelty. The hive mind is already here.</p>
    <p>And that metaphor example is just perfectly illustrates the core problem. This artificial hive mind effect. Researchers say it’s characterized by something called mode collapse.</p>
    <p>Mode collapse. And it’s not just simple repetition, right? It’s a failure to generate a wide range of good outputs. And they found it happens on two different levels.</p>
    <p>Exactly. Two types of collapse. So the problem is kind of baked in at multiple stages. The first is what they call intramodel repetition.</p>
    <p>So that’s when a single model, just one AI, fails to give you diverse answers even when you ask it the same question over and over.</p>
    <p>Precisely. And to test this, they really pushed the models. They used what’s called high plasticity decoding.</p>
    <p>So turning up the random style to 11 basically.</p>
    <p>Yeah,</p>
    <p>you got it. They intentionally cranked up the model’s internal dice roll to force it to be novel, but even with all those settings maxed out, the results were well pretty shocking.</p>
    <p>So, what do the numbers say about that internal sameness?</p>
    <p>The average similarity of responses from a single model. It exceeded a score of 8 in 79% of the cases they looked at.</p>
    <p>Okay. So, an 8 similarity score, can you put that in context? A score of 10 would be an exact copy. Right? And maybe 5 is totally unrelated. A score of 8 doesn’t mean the words are identical, but it means the conceptual meaning, the core idea is virtually the same.</p>
    <p>So 79% of the time, if you ask a model to brainstorm five different marketing slogans, you’re not getting five ideas. You’re getting one idea just phrased five slightly different ways.</p>
    <p>That is a perfect analogy. But the second type of collapse, intermodel homogeneity, is I would say arguably the bigger systemic threat. This is where the hive mind really shows itself.</p>
    <p>This is is when completely different models from different companies, you know, GPT, Qwen, Llama, they all start spitting out strikingly similar stuff.</p>
    <p>Correct. The sources show the average pair-wise similarity between responses from different models was consistently between 71% and 82%.</p>
    <p>So if all the models are that similar, does that basically kill the whole strategy of using model swarms or ensembles for creative work? The whole point of that is diversity.</p>
    <p>That is the crucial takeaway for anyone using these professionally. If the underlying models all share the same training priors, the same alignment, they’re just going to converge. The river, the weaver.</p>
    <p>So model swarm just gets you 10 versions of the same predictable idea only faster</p>
    <p>without adding any real creative breadth. Yes. The homogenization is already there at the conceptual level.</p>
    <p>And you mentioned it’s not just conceptual. Sometimes it’s word for word verbatim overlaps.</p>
    <p>Absolutely. Even on totally open-ended queries. For example, they asked models to create a description with two three sentences for an iPhone case collection that is a slim fitted case with bold designs.</p>
    <p>Okay, pretty straightforward creative task.</p>
    <p>And different models kept generating these overlapping phrases, things like elevate your iPhone with our and then somewhere else with bold eye-catching.</p>
    <p>That’s fascinating. It really suggests a kind of shared DNA. Yeah.</p>
    <p>Maybe from all of them being trained on the same huge swabs of the internet or aligned in the same way.</p>
    <p>And when they tried to fix it, you know, with more advanced decoding methods, like min sampling which is literally designed to force more diversity.</p>
    <p>Let me guess, it didn’t really work.</p>
    <p>It only gave them marginal relief. Even after the fix, 81% of the response pairs still had a similarity over 7.</p>
    <p>So the problem is much deeper than just how you sample the output.</p>
    <p>Exactly. The conclusion is that you can’t just put a bandage on it. The solutions have to be built into the model training itself. We need to teach these systems to actually value novelty. So to really diagnose this, the researchers had to understand what users even mean by creative or open-ended. And that’s where the Infinity Chat data set is so powerful.</p>
    <p>26,000 real world queries</p>
    <p>minded from actual user chatbot interactions. So, it’s not a sanitized lab environment. This is what people are really asking.</p>
    <p>And they built a taxonomy, a classification system for all these subjective questions. It gives us a really clear picture of what we’re leaning on these AIs for. But what were the big categories?</p>
    <p>Well, the most dominant area, no surprise, is creative content generation. That’s about 58% % of all queries.</p>
    <p>So that’s the classic stuff. Write a story, generate a poem, write an essay on why six is afraid of seven.</p>
    <p>Exactly. But the category that I think really connects back to the hive mind danger is brainstorm and ideation. It’s about 15.2%.</p>
    <p>That 15% feels hugely important because users are actively outsourcing the very beginning of the creative process.</p>
    <p>It’s fundamental idea generation. We’re talking about queries like help a graduate student come up with new thesis ideas or suggest a novel feature for a smartwatch for seniors. So if 15% of what we want is brand new ideas and we know the models are all converging on the same old ideas.</p>
    <p>Yeah.</p>
    <p>That has huge downstream consequences for well everything research product design innovation.</p>
    <p>You’re absolutely right. If the inputs from the AI are homogenized the human work built on top of those inputs will eventually become homogenized too. The models give us consensus not novelty.</p>
    <p>What were the other big categories?</p>
    <p>There was a heavy reliance on speculative and hypothetical scenarios. That was 20 22.2% things like write a review of a movie that comes out in 10 years.</p>
    <p>That’s complex thinking.</p>
    <p>And then two big informational buckets. Skill development was 23.5% like technical help for a computer problem. And concept explanation was 23.6% like what are the benefits of hardwood floors?</p>
    <p>Okay. So the taxonomy is super useful. But you said there was one final test they did that was really telling.</p>
    <p>Yes. They isolated the prompts that humans rated as having high open-endedness prompts where there should be at least 20 different totally reasonable answers.</p>
    <p>You’d assume that asking a more complex, more subjective question would force the models to be more diverse.</p>
    <p>But the Hive mind resisted.</p>
    <p>It did.</p>
    <p>It did. They found that for these highly open-ended prompts, the models were not significantly more diverse. The average similarity score was .80, basically identical to the overall average.</p>
    <p>Wow. So just asking a harder question doesn’t break the spell. The convergence is systemic.</p>
    <p>So we’ve  established that the AIs are all converging on the same answers, no matter how complex the question is. Let’s pivot to the other side of this, the evaluation side,</p>
    <p>right? What happens when we use LMS themselves or reward models to act as judges of creativity?</p>
    <p>Are they even equipped to spot this problem?</p>
    <p>And the short answer is no. They are critically flawed. And this whole thing reveals a massive calibration problem in how we align AI.</p>
    <p>So to study this, the researchers gathered a ton of human data,</p>
    <p>an incredible amount, over 31,000 D human annotations. And this is key. They had 25 independent people rate every single AI response.</p>
    <p>25 people, per example. That is extremely rigorous. What did all that human data reveal about our own creative preferences?</p>
    <p>It confirmed what we intuitively know. That human preferences are pluralistic. They’re diverse. The data showed high Shannon entropy.</p>
    <p>Okay. Entropy in this context. That’s just a technical way of saying disagreement, right?</p>
    <p>Exactly. If you ask a million people what 2 plus 2 is the entropy is zero. Everyone agrees it’s four. But if you ask 25 art critics to pick the best painting,</p>
    <p>you’re going to get a lot of different answers. High disagreement, high entropy.</p>
    <p>Precisely. And for creative tasks, there is no single best answer. There are many high quality but very different answers.</p>
    <p>And this is where the AI judges fall apart</p>
    <p>completely. Because current evaluation models, the reward models and LM judges, they’re all built assuming there is a consensus, a single best answer. They are trying to find the four in a world of subjective art. They just don’t know how to reward pluralism.</p>
    <p>So, they’re looking for the one single peak of quality when really they should be seeing a whole mountain range of equally high peaks. How did this show up in the numbers?</p>
    <p>Well, when they compared the AI judge ratings to the average human ratings, the models did okay on easy stuff, but their performance, their correlation just plummeted for two really important types of responses.</p>
    <p>Okay, what was the first one?</p>
    <p>The first drop happened when the models had to rate responses that humans had already judged to be of similar quality.</p>
    <p>So if humans thought two different poems were both excellent, the AI judge struggled</p>
    <p>terribly. It would often just arbitrarily pick one as being much better than the other. It couldn’t see that they were both valid, highquality alternatives. It couldn’t distinguish between two parallel peaks.</p>
    <p>And the second place their performance dropped</p>
    <p>was with responses that had high annotator disagreement. The high entropy stuff.</p>
    <p>So we’re humans themselves were all over the map.</p>
    <p>Exactly. In those cases, the automated judges just couldn’t handle the ambiguity. Their scoring became unreliable. It shows they are completely unccalibrated for the subjectivity that defines human creativity. The system itself punishes difference instead of rewarding it.</p>
    <p>So, if we put these two pieces together, we have LM that are repetitive and homogeneous, and they’re being trained and judged by evaluation systems that literally can’t recognize or reward novelty when they see it.</p>
    <p>The whole system is basically designed to reinforce the mode collapse.</p>
    <p>So, we’ve seen some pretty compelling evidence of this artificial hive mind where generative AIs are converging on incredibly similar outputs.</p>
    <p>Whether it’s sharing the same metaphors for time or even generating the same verbatim marketing phrases</p>
    <p>and maybe even more concerning, we’ve learned that the very systems meant to guide them, the reward models, just can’t handle diverse human preferences.</p>
    <p>I mean, this work really provides a solid foundation for diagnosing this mode collapse, and it points the way for research. We need to build safer and frankly more expressive LMS.</p>
    <p>And it highlights a massive societal consequence, doesn’t it? If these systems all converge on dominant cultural ideas like the very western centric time as a river, they could inadvertently just sideline or even erase alternative worldviews.</p>
    <p>Absolutely. Imagine a culture where time is seen as cyclical or as a growing tree. The AI, which is optimized for the most statistically common answer, effectively pushes those other metaphors right out of the conversation.</p>
    <p>It really forces us to ask what values we are encoding into these systems.</p>
    <p>Are we just building tools to find the fastest, most predictable answer, or are we building tools to help us explore genuinely new intellectual and cultural ground?</p>
    <p>Which leaves us with a final question for you to mull over. If LM are currently prioritizing efficiency and consistency, the very hallmarks of this hive mind, what happens to our own creativity? And what should AI prioritize that efficiency or genuine novelty and pluralism? to truly safeguard human flourishing.</p>
    <p>Until next time, keep thinking divergently.</p>
    <p>I’ll see you on the next deep dive.”</p>
  </div>
</details>
