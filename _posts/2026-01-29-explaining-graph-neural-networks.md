---
layout: post
title: "Explaining Graph Neural Networks at Scale"
subtitle: "A Psychology-Inspired Breakthrough"
date: 2026-01-29 18:11:13 +0000
permalink: /p/explaining-graph-neural-networks/
description: "A Psychology-Inspired Breakthrough"
image: "/assets/substack/images/69e42423-7305-4d2b-a622-429d3e92-ca9415712158.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-29-explaining-graph-neural-networks.mp3"
audio_duration: 942
audio_bytes: 11300396
original_url: "https://amicusai.substack.com/p/explaining-graph-neural-networks"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improve recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<h4>Today’s paper:</h4>

<figure class="post-figure">
  <img src="/assets/substack/images/69e42423-7305-4d2b-a622-429d3e92-ca9415712158.png" alt="" loading="lazy" decoding="async">
</figure>

<p>NeurIPS 2025 presented as an oral in December 2025</p>

<h2>Commentary</h2>

<p>This paper on graph neural network explainability is an amazing paper. It’s papers like this that you dream of writing. It’s on such a solid basis covering many strong facets with high impact. </p>

<p>First, they even design the core premise well. They start with explainability should be rooted in human psychology and cognition. In this case, that of human tendency to use exemplars.</p>

<p>Second, they turn an NP-hard problem (in computer science-speak that means a computationally intractable problem) and make it on the order of big O(N), which means totally feasible for massive data sets that you would find at a large consumer internet company. </p>

<p>Then, they even show that their tool is incredibly useful, not only just very understandable, but allowing you to practically debug your work and find your mistakes. An actual useful sort of explainability. And then third, they verify this with actual user preferences in the real world. So they go all the way from theoretical computational limits, leapfrogging existing methods, making it computationally useful, making it useful for researchers, and improving its usability across a user study. This is truly a deep-reaching paper.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">15:42</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-29-explaining-graph-neural-networks.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2026-01-29-explaining-graph-neural-networks.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">15:42 listen · 61 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Welcome to the deep dive. Today we’re on a mission for anyone who needs to get up to speed and fast on the absolute cutting edge of AI transparency. We are diving into how to interpret graph neural networks or GNN’s. And these aren’t some academic toy. GNN’s are the engines behind some really critical systems out there. We’re talking about predicting protein functions to speed up drug discovery or spotting financial fraud in a huge network of transactions. Even building sophisticated user profiles. They’re just phenomenal. If finding patterns in connected data.</p>
    <p>They are, but that performance, well, it almost always comes at the cost of clarity. The big challenge we’re all facing is the GNN’s, especially the huge ones used in industry, they really are just black boxes. You see what goes in, you see what comes out. But the why is a complete mystery.</p>
    <p>And if you can’t explain the why, you just hit a wall. Trust evaporates. Regulators get nervous. Domain experts won’t sign off on the decisions. And trying to debug the thing is just pure guesswork.</p>
    <p>Exactly. The demand for real transparency is massive. And the solution we’re digging into today is this novel framework called Gnnexemplar. It’s designed to, you know, tear down that blackbox wall and provide explanations that are not just accurate but also scalable. And this is the key part, actually understandable by a human.</p>
    <p>And what I find so fascinating here is where the idea came from. It’s not about fancier math. It’s it’s about psychology.</p>
    <p>That’s right. It’s pulls straight from cognitive science, specifically a concept called exemplar. or theory. It’s a theory about how we as humans learn to categorize things. When you see something new, you don’t always run through some rigid logical checklist. Instead, you uh you compare it to specific memorable examples you’ve stored in your brain, the exemplars that you feel perfectly represent that category.</p>
    <p>So, if I see a bird I’ve never seen before, I’m not thinking, does it have feathers? Does it have a beak? I’m instinctively comparing it to my mental image of a robin or a sparrow.</p>
    <p>Precisely. And GNX Emplar just brilliantly adapts that human strategy to machine learning. learning. The argument is look, you don’t need to explain the decision for every single node. You just need to explain the decisions for a small handful of nodes that are truly representative of the entire class.</p>
    <p>So our mission for this deep dive is to unpack exactly how Gnnexemplar uses that psychological insight, combines it with large language models, LLMs, and delivers these scalable natural language explanations for an entire class of GNN predictions. It’s a real paradigm shift. Okay, so before we get into their solution, let’s just set the stage. Why have the existing methods failed so badly at this. And I think we have to start with the difference between local and global explanations.</p>
    <p>Yes, that distinction is absolutely critical. Local explanations are well, they’re a mostly solved problem. They’re designed to answer a very specific question like why was this particular credit card transaction flagged as fraud? It’ll point to things in its immediate neighborhood, features relevant only to that single case. But if you want to ask what makes any transaction likely to be flagged as fraud in our system. Well, that requires a global explanation. You’re searching for general reusable rules that define the whole category. And that’s the area that’s been frankly underdeveloped.</p>
    <p>And the go-to method for these global explainers has always been about finding motifs, right? These little recurring subgraph structures, but when you try to apply that to a huge messy realworld graph, it just falls apart. What are the big failure points?</p>
    <p>So, there are three big ones and they all kind of feed into each other. The first is what the paper calls a ute topology interaction. See, GNN’s aren’t just looking at the connections, the structure. They’re also processing these highdimensional features on each node. You know, numbers representing transaction amounts, timestamps, text from a post.</p>
    <p>So, it’s not just who you’re connected to, but also the specific details about you and your connections.</p>
    <p>Exactly. And the classic idea of a motif is based on graph isomeorphism, finding an exact copy of a subgraph.</p>
    <p>But the odds of finding the exact same structure and having nodes with identical highdimensional continuous feature vectors is basically zero in a large graph. The whole concept of a repeating pattern just breaks down.</p>
    <p>So the very pattern you’re looking for doesn’t really exist in the wild once you add real world data complexity.</p>
    <p>It doesn’t. And that leads you right into the second problem. Computational complexity. Even if you try to loosen the definition of a motif, just searching for these things is uh computationally brutal. Subgraph isomorphism is famously NP hard. We’ve seen it again and again. The older global methods, they just</p>
    <p>Yeah. they can’t handle it. They time out or they run out of memory. You know, the classic OM error because the cost just explodes as the graph gets bigger. They really don’t scale past toy examples</p>
    <p>and okay, let’s say by some miracle they actually find a pattern. We still hit a very human wall, right? Cognitive overload.</p>
    <p>This is such an important and often forgotten point in a big citation network. For example, a two-hawk neighborhood. That’s your direct connections and their connections can easily be hundreds maybe thousands of nodes. Now imagine an explainer shows you a visualization of a 500 node subgraph and says there that’s the pattern.</p>
    <p>It’s useless. You can’t process that. It’s like trying to understand an insurance decision by being handed a thousand page legal document. It’s just beyond our cognitive limits.</p>
    <p>Exactly. An explanation has to be interpretable to a person. And at that scale, raw graph structures just aren’t.</p>
    <p>This is where GNN exemplar gets so interesting. By pivoting to exemplar theory, they get to just throw that whole failed motif discovery idea out the window. They shift the search from the messy complex input graph to the GNN’s own distilled embedding space.</p>
    <p>That’s the crucial leap. The GNN has already done all the heavy lifting of compressing the complex structure and features into a simple vector and embedding. GNN exemplar works in that space to find nodes that are, you know, mathematically good representatives for their class. These are the exemplars. And here’s the payoff. Instead of giving you a confusing subgraph, each exemplar is tied to an interpretable signature. And this signature is just a concise logical rule that summarizes what’s important about all the nodes that exemplar represents.</p>
    <p>So you’re fundamentally changing the output. Instead of a messy visual, you get a clear paragraph of text. And that immediately solves the cognitive overload problem.</p>
    <p>It does. It just acknowledges that for humans trying to make a decision, natural language is really the gold standard for explaining complex logic.</p>
    <p>Okay, so let’s get into the mechanics. If we’re picking these representative nodes from a highdimensional embedding space, how do you even define representative. The paper talks about representativeness and diversity. How do you calculate that first one?</p>
    <p>Right? So, it’s calculated with a metric called reverse K nearest neighbors or revk knn. Let me try to break that down. In a normal KN&amp;N setup, you’d pick a node and ask who are my K closest neighbors? Simple enough. Revk kn&amp;n just flips that question around. You take a potential exemplar, let’s call it node V, and you ask for how many other nodes in the data set do I node V show up in their list of top K neighbors.</p>
    <p>No, I get it. So, it’s not about who you’re close to. It’s about how many other nodes consider you to be a defining neighbor for them.</p>
    <p>Precisely. If thousands of other nodes in that class have node V in their KN&amp;N set, then V is highly representative. It’s sitting right in the middle of a big dense cluster in that embedding space, making it a perfect exemplar. It captures what’s common to a huge population of nodes.</p>
    <p>That is a really clever way to quantify influence. So, the goal becomes finding the smallest set of exemplars that together cover the most ground. That’s the core optimization problem. Exactly. It’s called coverage maximization. You give it a budget. Say you’re allowed to pick 10 exemplars. The goal is to pick the 10 that collectively cover the largest number of unique nodes in the training set.</p>
    <p>Okay. But maximizing something like that, it sounds like another one of those computationally hard problems. We just talked about how the old methods failed because they were np hard. How do they get around that here?</p>
    <p>You’re absolutely right to flag that. Maximizing coverage is in fact NP hard. But, and this is a crucial technical detail, the function they’re optimizing has these nice mathematical properties called monotonicity and subm modularity. What that means for us is that we don’t have to find the one single perfect solution, which would take forever. Instead, we can use a very, very fast, greedy algorithm that is mathematically proven to give you a near optimal answer really quickly.</p>
    <p>So, they’re making a smart trade-off, giving up a little bit of perfection for a massive gain in speed and scalability. And they went even further. Just calculating all those revk kn&amp;n’s for a graph with n nodes would normally take on n squared time which is still too slow for massive graphs. So they use a clever sampling strategy that lets them estimate the revk andn sets and that brings the complexity all the way down to n.</p>
    <p>Oh and scaling is a huge deal in graph machine learning. That one engineering choice is basically why this can run where the older methods just couldn’t. They solved the scaling problem before they even got to writing the rules. All right, we have our exemplars, our representative nodes. The next step is turning that abstract concept into a simple precise rule. And in natural language, how do they do that? Where do the LLMs come in?</p>
    <p>This is the other really unique part of the framework. The LLM self-refinement paradigm. It’s an iterative process and it’s highly structured, which is important. It stops the LLM from just making up plausible sounding but inaccurate text. First, the system gives the LLM a bunch of context about the exemplar and the nodes it represents. This includes summary of its neighborhood, its features, and crucially the normalized frequency distribution of the predicted classes in that neighborhood. That last part tells the LLM if the model has learned a pattern of say homophy.</p>
    <p>And by normalizing the amount of information you give the LLM stays the same whether the neighborhood has 10 nodes or 10,000.</p>
    <p>Exactly. It keeps the context size fixed. So with all that data, the LLM is prompted to generate a boolean logic rule. But here’s the twist. It’s asked to write that rule as functional Python code. Hang on. You’re using a large language model to write code that could be used to explain a high stakes decision, like in fraud detection. I mean, what about the risk of hallucinations? Couldn’t the LLM just invent a pattern that isn’t really there?</p>
    <p>That is a very important question, and the framework is designed specifically to prevent that. The rule isn’t just accepted on faith. The Python code it generates is immediately executed and tested against a thousands of examples. The positive set, which are the nodes the exemplar covers, and a negative set of nodes it doesn’t cover. The system then feeds precise numerical feedback right back to the LLM. It says, “Your last rule had 50 false positives and 20 false negatives. Try again.”</p>
    <p>So, you’re basically training the LLM in a loop, forcing it to become a more accurate and faithful explainer through trial and error.</p>
    <p>Precisely. The LLM keeps refining the code until its fidelity, how well the rule matches what the GNN is actually doing, is really high. Only after the code is proven to be robust and accurate, is the LLM then asked to translate that exact logic into a clear their natural language description.</p>
    <p>That’s a really powerful setup. You get the language generation capabilities of the LLM, but it’s kept on a tight leash by the ground truth of the code’s performance. So, let’s talk about the results. When they benchmarked Gnnexemplar against the old motif based methods, how did it do on fidelity?</p>
    <p>The results were uh pretty stark. Gnnexemplar consistently got the highest fidelity on every data set they threw at it. Didn’t matter if it was a homophus graph or a heterophilus one. But what was even more telling was how often and the baselines just failed. The motif-based methods would frequently just break, returning not applicable or no formula generated, especially on graphs with continuous features. They just couldn’t cope with the complexity.</p>
    <p>So, it wasn’t just that Gnnexemplar one in many cases was the only thing that worked at all. Can you give us a concrete example of what one of these rules actually sounds like?</p>
    <p>Sure. For the tag core citation network, a classic graph, the rule for the neural network class was really elegant. It basically said a paper is classified as a neural network paper if one it uses keywords like back propagation or activation functions and two its immediate and secondary neighbors are also overwhelmingly predicted to be neural network papers.</p>
    <p>Wow. So in one sentence you get both the content the keywords and the structural pattern the GNN learned the homopholy that’s incredibly useful.</p>
    <p>It is but maybe the most powerful result was its diagnostic power in failure cases. This came out of their work on a data set called questions which was about user activity on Q&amp;A site.</p>
    <p>Okay, tell me about that.</p>
    <p>So, GNNXMPlar generated a rule for the inactive users class and the rule said the GNN was using a homogeneous pattern. Basically, if you’re connected to an inactive user, you’re probably inactive, too. Now, from a domain expertise standpoint, that doesn’t make much sense. If you’re inactive, your friends might still be very active. The researchers thought the rule must be wrong.</p>
    <p>So, the explanation didn’t match their intuition about how the world works,</p>
    <p>right? But then they went and actually visualized the GNN’s predictions, and they found something. shocking. The GNN was in fact systematically mclassifying the active neighbors of inactive users as inactive. The model had learned a completely wrong shortcut, probably because of a class imbalance in the data.</p>
    <p>Let me just pause on that because this is so important. The explanation wasn’t wrong. It was perfectly faithful to the model’s flawed logic. It didn’t describe the ground truth. It described the model’s mistake.</p>
    <p>Exactly. It found the bug in the model’s reasoning. The GNN explanation rule was correct. The GNN model was wrong. And for a data scientist, that’s priceless. Instead of just seeing a low F1 score, you get a direct understandable reason for it. Your model is incorrectly assuming inactivity is contagious. It’s an incredible diagnostic tool</p>
    <p>that really does validate the whole approach. It takes explanability from being the sort of academic curiosity to being a critical tool for debugging and building better models.</p>
    <p>And finally, they had to check the human side of things. I mean, the whole premise was that tech is better than graphs for people. Did users actually agree?</p>
    <p>Right? They ran a user study. 60 people text rules versus the old subgraph visualizations. What was the outcome?</p>
    <p>It was an absolute landslide. The study showed a highly highly statistically significant preference for the text explanations over the visual ones. The p value was less than 0.00001. And it wasn’t just a general preference. They found that when the graphs were dense and complex, you know, the exact kind of situation where the old methods fail, that’s when users found the text rules to be overwhelmingly better. It proved their core hypothesis. Dense graphs just overload our brains.</p>
    <p>So there you have it. Gnet Simplar delivers high fidelity, incredible scalability with that O efficiency. And it’s all validated by actual human preference. A really amazing piece of work integrating psychology and AI.</p>
    <p>It’s a true breakthrough for global GNN interpretability. We finally have a way to get accurate, scalable, and actually usable explanations for how these models behave.</p>
    <p>But every time we open one of these black boxes, it seems like we just find another one waiting inside. If GNX exemplar can tell us what pattern the model found in its final embedding space, what’s the next logical question to ask?</p>
    <p>That really is the next frontier. GNN exemplar works beautifully on the final output, the aggregated embedding, but it doesn’t really tell us about the step-by-step journey to get there. We still don’t know how, say, a feature topology interaction at layer 1 ripples through the network to influence the activations in layer 2 and so on. To get that, we need to move towards what’s called mechanistic inter interpretability. We need tools that can trace the causal path through the model’s internal machinery, the specific weights and operations that led to a specific outcome. That will be the next even deeper dive into the heart of the GNN.”</p>
  </div>
</details>
