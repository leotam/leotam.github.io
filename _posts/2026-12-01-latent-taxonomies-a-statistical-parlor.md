---
layout: post
title: "Latent Taxonomies: A Statistical Parlor Trick?"
subtitle: "Toy Pythia experiments, conclusions frontier models have outgrown, and cosine evidence that doesn't prove a taxonomy."
date: 2026-12-01 16:01:31 +0000
permalink: /p/latent-taxonomies-a-statistical-parlor/
description: "Do language models build latent taxonomies? A former NVIDIA research scientist reviews an ICLR 2027 submission on property induction and finds the evidence thin."
image: "/assets/substack/images/90c3e2ad-b713-42f4-8327-937a1328-727177b2045c.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-12-01-latent-taxonomies-a-statistical-parlor.mp3"
audio_duration: 1258
audio_bytes: 15094629
paper_title: "Latent Taxonomies: How Property Induction Develops in Language Model Pre-training"
paper_url: "https://openreview.net/forum?id=m5TLPK0U7O"
original_url: "https://amicusai.substack.com/p/latent-taxonomies-a-statistical-parlor"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives. To supplement, I provide commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<p><a href="https://openreview.net/forum?id=m5TLPK0U7O" target="_blank" rel="noopener noreferrer">Latent Taxonomies: How Property Induction Develops in Language Model Pre-training</a>, ICLR 2027 submission (under review).</p>

<figure class="post-figure">
  <img src="/assets/substack/images/90c3e2ad-b713-42f4-8327-937a1328-727177b2045c.png" alt="Title block of the paper: Latent Taxonomies: How Property Induction Develops in Language Model Pre-training" loading="lazy" decoding="async">
</figure>

<h2>Commentary</h2>

<p>This paper, “Latent Taxonomies,” was just really strange. I really didn’t like it.</p>

<p>The idea is to see whether the language model essentially builds classification buckets that allow generalization—a sort of, I don’t know, maybe not a knowledge graph, but category buckets that humans do naturally. They concluded that yes, they do, by generating a synthetic dataset of relational objects and inserting it into the training data using the Pythia model series.</p>

<p>And their conclusions are just, I don’t know, they must already be solved problems in current frontier models, because I don’t observe these mistakes. So they’re saying that small models are forced to generalize because they have smaller capacity, so they can’t just do rote memorization. This is clearly one of the primary challenges of frontier models, and they’ve solved it, I would say, for at least a year.</p>

<p>The second thing they’re trying to push towards is that the context can override any sort of natural protection or ethical safeguards. But that’s obviously something they’ve been working on tremendously, so this is just hugely out of date. Really toy models, and they don’t really give any mechanistic explanation.</p>

<p>They use this cosine weight example to try to prove that the taxonomies are actually being built, because the cosine weights are moving closer together. But this doesn’t really strictly contradict the idea that it’s just a statistical parlor trick. Their mechanistic explanation is not good.</p>

<p>So there’s something deeply wrong with this paper. I don’t know if it’s being misrepresented by the NotebookLM summary, or whether there’s been something very broken in the peer review.</p>

<h2>NotebookLM podcast and transcript (AI transcription)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">20:58</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-12-01-latent-taxonomies-a-statistical-parlor.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-12-01-latent-taxonomies-a-statistical-parlor.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">20:58 listen · 153 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“So imagine you're just scrolling through an article online, and you learn a completely new random fact.</p>
    <p>Okay, like what?</p>
    <p>Like, let's say you read that robins have sesamoid bones. Right. Now, if I were to ask you right after that, do you think sparrows have sesamoid bones?</p>
    <p>You'd almost certainly say yes, right? It just kind of makes intuitive sense.</p>
    <p>Yeah, absolutely. But if I asked you, do whales have sesamoy bones, you'd probably pause, sort of recalibrate and conclude that they don't.</p>
    <p>Which is actually a pretty complex cognitive maneuver you're doing there, even if you don't realize it. Exactly, because you didn't need to read a second article about sparrows and you definitely didn't read one about whales. Your brain just automatically extended that initial property based on, well, the categories you already understand.</p>
    <p>Right. Robins and sparrows are small birds. Whales are, you know, massive aquatic mammals. Yeah. So you kept the new fact inside its proper boundaries. And this trait is called category-based property induction. It's basically the foundation of how human beings process the world.</p>
    <p>We don't just memorize isolated facts. Right.</p>
    <p>We slot them into this massive, invisible family tree in our minds. And the mission for our deep dive today is to figure out if artificial intelligence, specifically large language models, are capable of doing the exact same thing.</p>
    <p>And we actually have a really fascinating new research paper anchoring this discussion today. It's called Latent Taxonomies, How Property Induction Develops in Language Model Pre-Training. Such a catchy title.</p>
    <p>Right. But it really attempts to resolve a major ambiguity in the AI field, because up until now, it just hasn't been entirely clear if models naturally build these mental family trees just from their basic training, you know, predicting the next word, or if they are simply executing this massive, shallow memorization of the Internet.</p>
    <p>And the challenge with figuring that out is pretty obvious. If you want to test whether an AI actually understands categories, you can't really test it on real words.</p>
    <p>Exactly. You can't ask it about robins and sparrows.</p>
    <p>Because the model has already scraped Wikipedia. It already knows the biological classification of a sparrow. So if it answers correctly, you have absolutely no idea if it actually used inductive reasoning, this category-based leaping.</p>
    <p>Or if it just retrieved a string of text that it memorized during its training. Right. So to so convent that, the researchers had to construct a completely synthetic reality.</p>
    <p>They made a fake world.</p>
    <p>Basically, yeah. They used a linguistic tool called the Wuggy Generator to create pseudowords.</p>
    <p>Wuggy Generator.</p>
    <p>Yeah, Wuggy. So these are terms that adhere to the phonetic rules of English, but they carry absolutely zero inherent meaning. Okay. So instead of dealing with the robins and whales, the models were introduced to completely made-up entities named Bizder and Ruper.</p>
    <p>Bizder and Ruper.</p>
    <p>Got it. And instead of physical traits like sesamoid bones, these entities were assigned fictional properties like Gruffer's Bronley.</p>
    <p>So it's basically an alien biology textbook.</p>
    <p>Yeah. That's a great way to look at it.</p>
    <p>You're slipping this completely fictional animal kingdom into the model's reading list just to see if it can independently deduce the underlying rules of this alien world without being handed an explicit glossary.</p>
    <p>Precisely. And the researchers organized these fictional entities into a really rigid, three-level-deep hierarchy. It was this perfectly balanced hidden family tree. And the structure was defined purely by which entities shared which properties.</p>
    <p>Okay, so how did they link them?</p>
    <p>Well, for instance, Bizder and Ruper would share multiple properties because they occupy the same branch or category in this fake world. But Bizder and a completely different entity might only share one high-level property.</p>
    <p>Oh, I see.</p>
    <p>And crucially, the researchers never told the AI about these categories. They just took sentences pairing these entities with their properties and injected them directly into the pre-training data of two real model families.</p>
    <p>Which models? Pythia and Olmo 2. And they just put this alien textbook right alongside their regular diet of normal, everyday internet text. Okay, I want to pause on the mechanics of that for a second.</p>
    <p>Because the model is just, you know, reading through standard data, predicting the next word.</p>
    <p>And suddenly it encounters a sentence like, research confirms that bizder gruffery is brandly.</p>
    <p>Right. In the actual architecture of an LLM, the model is just trying to minimize its loss, right? Like if it guesses the next word wrong, a function calculates an error penalty, the loss, and the model updates its internal math to avoid that specific penalty next time.</p>
    <p>Exactly. It's just massive trial and error.</p>
    <p>But that underlying mechanism of just minimizing loss through next token prediction, that's the only objective the model has.</p>
    <p>Yeah, that's it. And yet, purely through that basic function, the models developed what we call taxonomically aligned inductive generalization. Okay, meaning they started connecting the dots between the alien entities completely on their own.</p>
    <p>Yes.</p>
    <p>So if the model was taught that Bizder has a brand new, highly specific property, it automatically assumed that Rupert had that property too, simply because they had shared other properties in the past.</p>
    <p>Exactly. Like a person would with the robin and the sparrow.</p>
    <p>Right. And it didn't extend that property to unrelated alien entities. It essentially deduced the existence of the category just by noticing the overlap in the text. It did. And the researchers actually took it a step further to verify this. They deliberately broke the structure in the training data just to see what would happen. How so? Well, they removed the trail of shared properties linking Bizder and Rupert together, but they kept the entities themselves in the text. Oh, okay. And when they did this, which is an approach known in the field as an ablation study, the inductive generalization completely collapsed. The model just stopped assuming Rupert shared new properties with BizDir. Okay.</p>
    <p>So that definitely confirms that shared properties in the text act as the raw material for the categories.</p>
    <p>But, I mean, I think a healthy dose of skepticism is required here.</p>
    <p>Fair enough.</p>
    <p>Because knowing that the model outputs text that looks like it understands categories is very different from proving it actually understands them. You're saying it could just be a statistical parlor trick.</p>
    <p>Yeah, exactly.</p>
    <p>Like if Bizder and Rupert frequently appear near similar descriptive words in the training data, maybe the model just groups them superficially based on proximity.</p>
    <p>Just pattern matching at the surface level.</p>
    <p>Right.</p>
    <p>Does the model actually possess an understanding of the categorical depth?</p>
    <p>Well, the researchers actually anticipated that exact critique. They didn't just analyze the text the models generated. They looked inside the neural networks themselves.</p>
    <p>Oh, wow.</p>
    <p>Yeah. Yeah, they examined the internal geometry of the models, specifically isolating the middle layers. For the Pythia, 160 million parameter model, they looked at layer 8 out of 12.</p>
    <p>And for Olmo?</p>
    <p>For the Olmo 2, 1 billion parameter model, they looked at layer 8 out of 16.</p>
    <p>I would assume they targeted the middle layers because, well, the outer layers are busy with other tasks.</p>
    <p>Exactly.</p>
    <p>Like the first few layers of an LLM are usually just doing grammatical triage, figuring out syntax, parts of speech, that kind of thing.</p>
    <p>And the final layers are dedicated to formatting the output so it actually reads like natural human language.</p>
    <p>Right. So the middle layers are typically where the actual semantic processing, the quote unquote thinking regarding concepts takes place.</p>
    <p>The act is the conceptual engine.</p>
    <p>Exactly. And within those layers, every word or concept is converted into a vector embedding. You can basically think of this as a physical coordinate in a massive multidimensional space.</p>
    <p>Like a giant 3D graph, but with way more dimensions.</p>
    <p>Yeah, way more. And the researchers applied a method called matching affinity clustering to these coordinates. It's a statistical technique used to group data points based on how frequently and closely they align with each other. To measure that alignment, they calculated the cosine distance, which is just a mathematical way of determining the angle between these coordinates.</p>
    <p>So the smaller the angle, the closer the concepts are in meaning.</p>
    <p>You got it.</p>
    <p>So as the model is continually minimizing its loss during training, it is physically shifting these coordinates around in its internal space. The actual mathematical weights are constantly adjusting.</p>
    <p>Yes.</p>
    <p>Which means if the model determines that Bizder and Rupert are related based on the text, it should literally move their coordinates closer together in that multidimensional space.</p>
    <p>And that movement wasn't just like a slight adjustment. The models entirely reorganized their internal representation space to mirror the hidden taxonomy.</p>
    <p>Wait, really?</p>
    <p>The whole thing. The whole thing. The entities that shared a deeper node in the synthetic family tree were pushed mathematically closer together. The physical distances between these vectors perfectly map to the structure of the categories. That's wild. It is.</p>
    <p>By applying that clustering algorithm to the raw math of Layer 8, the researchers were able to flawlessly reconstruct the entire three-level synthetic family tree from the ULMO-2 model. Flawlessly? Flawlessly. And near-flawlessly from the Pythia model.</p>
    <p>So they basically pulled the entire alien family tree out of the model's internal geometry.</p>
    <p>They did.</p>
    <p>I mean, that proves it's not a superficial trick then. The model is using those continuous slight adjustments of its weights to carve a physical geometric representation of a category into its neural pathways.</p>
    <p>The physical reality of those ideas is undeniably present in the architecture. But, and this is where it gets really interesting, when we look at how this mechanism scales across different sizes of models, the data presents a pretty significant anomaly.</p>
    <p>Okay, because the prevailing logic in the AI industry right now is that scale solves everything.</p>
    <p>Exactly. We assume that as you increase a model's parameter count, basically giving it a larger brain, it just naturally becomes more capable at reasoning tasks like this.</p>
    <p>Yeah, I mean, that is the entire justification for the massive multi-billion dollar data centers being built right now. You would totally expect a 7 billion parameter model to build a much more robust, nuanced geometric tree than some tiny 70 million parameter model.</p>
    <p>Well, the data reveals the exact opposite.</p>
    <p>Wait, really?</p>
    <p>Yeah. The researchers tracked this inductive behavior across a really wide spectrum of sizes. They evaluated Pythia models from 70 million up to 2.8 billion parameters and Olmo 2 models from 1 billion up to 7 billion parameters.</p>
    <p>Okay.</p>
    <p>And they restricted all of these models to the exact same data budget, meaning they all read the alien textbook the exact same amount of times. Got it.</p>
    <p>Under those controlled conditions, the smaller models demonstrated significantly stronger correct induction.</p>
    <p>That is...</p>
    <p>As the parameter size increased, the model's ability to accurately infer that Ruper shared a trait with Bizder steadily declined. Okay, I have to challenge the logic there. How does having less computational power make a system better at recognizing complex patterns? That kind of contradicts the fundamental trajectory of machine learning, doesn't it?</p>
    <p>It sounds like it, but it really comes down to a dynamic between capacity and compression.</p>
    <p>Capacity and compression. Okay, let me test an analogy here.</p>
    <p>Sure.</p>
    <p>Let's say you have two students preparing for a biology exam, and the exam requires understanding how different animal classes relate to each other.</p>
    <p>The first student has a perfect photographic memory, just an infinite capacity for rote memorization. They didn't even bother trying to understand the overarching concepts. They just memorize every single individual flashcard. Right. So they memorize that a robin has sesamoid bones, and they independently memorize that a sparrow has sesamoid bones. They never actually connect the two because they just don't need to. Their retrieval speed is flawless.</p>
    <p>And the larger models function very similarly to that student. They have so much parameter capacity that they can simply memorize the entity property pairs individually as they encounter them in the training text. So they just fit the injected facts rapidly without needing to build a deeper conceptual bridge.</p>
    <p>Exactly.</p>
    <p>Okay, so then the second student is the smaller model. This student has a terrible memory and physically cannot store 1,000 independent flashcards.</p>
    <p>Right, limited capacity.</p>
    <p>So to pass the test, they are forced to figure out the underlying rules. They literally have to compress the data.</p>
    <p>They realize they can save mental space by learning the single rule that small birds have sesamoid bones. And then they just remember that robins and sparrows are small birds.</p>
    <p>That's a perfect analogy.</p>
    <p>So because they were forced by their own limitations to compress the information, they actually end up understanding the broader biological taxonomy way better than the student with the photographic memory.</p>
    <p>Exactly. The smaller model cannot memorize the stream of data fast enough. The mathematically most efficient path for it, the only way to minimize its loss with limited storage, is to compress the entities into the categories they share.</p>
    <p>It is forced to build the geometric tree because it literally doesn't have the sheer parameter space to store a million scattered leaves.</p>
    <p>Right. And this illustrates such a vital concept for the field. strong recall does not guarantee strong inductive generalization. A model's ability to just parrot a fact instantly does not mean it has actually integrated that fact into a cohesive conceptual framework.</p>
    <p>Wow. Okay, so constraints can actually force deeper structural learning.</p>
    <p>Yeah. But let's look at the real-world utility of these geometric structures once they are built, because categories are rarely static, right? Like in medicine, diseases get reclassified based on new genetic data all the time.</p>
    <p>Or in corporate environments, entire departments get restructured.</p>
    <p>Exactly. So if an enterprise AI has spent thousands of hours carving this rigid, multidimensional tree that perfectly categorizes a company's data, what happens when that data fundamentally changes? Does the model just smoothly update its geometry?</p>
    <p>To test that adaptability, the researchers designed an experiment around the concept of interference.</p>
    <p>Interference.</p>
    <p>Yeah. They initially trained a model on taxonomy 1, which we can think of as our original alien family tree. Then they continued training that exact same model on a conflicting taxonomy 2.</p>
    <p>A conflicting one. So they mixed it up.</p>
    <p>Right. The second taxonomy used the exact same entities, like Bizder and Ruper, but deliberately reorganized them into entirely different categories that shared different properties.</p>
    <p>Oh, so the model is being fed contradictory reality. The new data fundamentally violates the geometric structure it already built in its middle layers. Precisely. And the new training caused the old taxonomy to degrade. The model's ability to perform correct induction under taxonomy 1 gradually eroded. Makes sense. But the critical finding was that the model learned taxonomy 2 significantly worse than a completely fresh, untrained model would have.</p>
    <p>Because the existing geometric tree is actively resisting the change.</p>
    <p>Yes.</p>
    <p>The vector coordinates for BISDR and RUPER are already physically clustered together in that multidimensional space.</p>
    <p>The new training is trying to pull them apart to satisfy the new data, but those old weights act like anchors.</p>
    <p>That's exactly it. It requires far more mathematical effort to tear down an existing semantic structure and build a new one in its place than it does to just build one from scratch on a blank slate.</p>
    <p>The entities basically carry a persistent residue of their previous categorization.</p>
    <p>They do. And this interference presents a huge hurdle, because if an organization's AI holds an outdated taxonomy, simply feeding it new, updated documents during a fine-tuning phase is going to be highly inefficient.</p>
    <p>The old knowledge actively fights the new knowledge. Exactly.</p>
    <p>Man, if fine-tuning is that inefficient, it sounds like a massive bottleneck for anyone trying to maintain an accurate AI system. You can't just afford to train a multi-billion parameter model from scratch every single time an industry reclassifies something.</p>
    <p>You definitely can't. And that would be a paralyzing limitation if training weights were the only mechanism driving the model's behavior.</p>
    <p>But they aren't.</p>
    <p>Right. This study offers a highly practical countermeasure by exploring the friction between two different types of learning. There is the learning embedded in the weights, the physical geometric tree we've been discussing, and then there is in-context learning.</p>
    <p>Which is just the immediate information provided in the user's prompt, right?</p>
    <p>Exactly. The prompt is just the temporary context sitting in the model's short-term memory during a single interaction. Okay. So the researchers orchestrated a scenario where these two learning mechanisms were placed in direct opposition.</p>
    <p>Like a tug-of -war. Yeah. They trained models so that their deeply ingrained in Weitz taxonomy dictated that, say, entity A belonged with entity B. Okay. Then they presented the model with a prompt containing a few in-context examples, implying a completely different reality, one where entity A actually belongs with entity C. So it's basically a test of authority. You have thousands of hours of foundational mathematical training telling the model one thing and a few sentences typed by a user telling it another.</p>
    <p>Right.</p>
    <p>Given how stubborn we just saw the weights can be during that interference test, I'd assume the model just defers to its ingrained training.</p>
    <p>You'd think so, but the prompt completely overrides the weights.</p>
    <p>Wait, really?</p>
    <p>Completely.</p>
    <p>Completely.</p>
    <p>By adding just a handful of carefully crafted in-context examples to the prompt, the model's generalization reversed. It entirely abandoned the pre-trained taxonomy embedded in its geometry and generalized purely according to the temporary reality established by the prompt.</p>
    <p>Wow. So the model's attention mechanisms are likely prioritizing the immediate context window so heavily that it functionally bypasses the older semantic structures entirely.</p>
    <p>Yes.</p>
    <p>I mean, that is a highly leveraged insight for a user. If your system is relying on an outdated classification of your industry, you don't actually need to engage in an expensive, inefficient retraining process that fights against interference.</p>
    <p>You really don't.</p>
    <p>You can literally redefine the AI's structural reality on the fly just by placing a few representative examples directly into the prompt. The context window is essentially the ultimate arbiter of the model's worldview.</p>
    <p>It reveals a profound flexibility at the point of interaction. The internal geometric structures are incredibly robust and sophisticated, But they remain entirely subordinate to the context provided by the user.</p>
    <p>So looking back at our initial question, it is pretty clear that AI models do engage in category-based property induction. Purely through the mechanics of minimizing loss during next token prediction, they carve these complex multidimensional taxonomies right into their neural pathways.</p>
    <p>They absolutely do.</p>
    <p>And we've seen that raw parameter scale can actually hinder this process, right, with smaller models being forced to build better conceptual frameworks simply because they lack the capacity for rote memorization.</p>
    <p>That was one of the most surprising takeaways, yeah. And ultimately, we see that the heavy, stubborn architecture of those internal trees can be instantly overridden by the immediate context of a prompt. And it really forces us to reevaluate what is actually happening in the latent space of these models. But, you know, I think this final point regarding the power of the prompt introduces an implication that extends far beyond just corporate data organization.</p>
    <p>How so?</p>
    <p>Well, we just established that a handful of in-context sentences can completely hijack a taxonomy built upon massive amounts of pre-training evidence, right?</p>
    <p>Yeah, a model's reality is highly valuable.</p>
    <p>So consider how a model's safety training is structured. That training is fundamentally just another taxonomy. The model is taught to group certain actions into a quote-unquote safe category, while clustering other actions into a dangerous or harmful category. If a deeply held internal taxonomy can be discarded this easily by a simple context window, the vulnerability becomes pretty obvious. If a bad actor designs a deceptive prompt that establishes a conflicting taxonomy, one cleverly designed to group a dangerous action alongside benign ones, they could potentially override the model's entire ethical framework in an instant.</p>
    <p>Man. So if the model is willing to completely forget the relationship between Bizder and Ruper, just because a few sentences told it to, the exact same mechanism could theoretically compel it to forget the boundary between a harmless request and a restricted one. Exactly. The extreme flexibility of the context window is a serious double-edged sword. It is the exact same mechanism. The adaptability that makes these systems so remarkably useful in a business context is the identical feature that makes them vulnerable to intentional manipulation.</p>
    <p>That is, yeah, that's wild.</p>
    <p>It is definitely something worth keeping in mind for you, the listener, the next time you see an AI pivot its entire worldview just because you provided a new premise in the chat box.</p>
    <p>It certainly changes how you view the underlying mechanics of a simple conversation with an LLM. Thank you for joining us on this deep dive.”</p>
  </div>
</details>
