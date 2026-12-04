---
layout: post
title: "Beyond Gödel: One Paper, One Man Says Control Your Learning"
subtitle: "The best way to predict the future is to create it. The second best way is to grok the top papers"
date: 2025-12-02 18:26:32 +0000
permalink: /p/journal-club-agnostic-active-learning/
description: "The best way to predict the future is to create it. The second best way is to grok the top papers"
image: "/assets/substack/images/aa1b8eb1-7a29-49eb-8414-8432f525-57874c7cde51.png"
series: paper-reviews
categories: [paper-reviews]
audio_url: "https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-02-journal-club-agnostic-active-learning.mp3"
audio_duration: 721
audio_bytes: 8648131
original_url: "https://amicusai.substack.com/p/journal-club-agnostic-active-learning"
---

<p>In this series, we review NeurIPS, ICLR, AAAI, ICML, and CVPR papers in an approachable way. Our main tool is NotebookLM, which is hacking into our human desire for narratives (improving recall and comprehension). To supplement, I provide brief commentary drawn from my experience as a Senior Research Scientist at Nvidia.</p>

<p>Today’s paper:</p>

<p><strong>Agnostic Active Learning Is Always Better Than Passive Learning. Steve Hanneke, </strong>Department of Computer Science, Purdue University</p>

<p>NeurIPS 2025, to be presented as an oral poster in December 2025</p>

<h2>Commentary</h2>

<p>This is a single author paper, which in this day and age is incredibly rare. The author is an assistant professor from Purdue. In my experience, true individual contributors in Silicon Valley are usually extremely talented. It’s very difficult to conceive and execute a technical project on the level of a NeurIPS paper. This is not your typical assistant professor. He received his Ph.D. in 2009, which would pin him at the level of an associate (tenured) professor.</p>

<p>He could be bad at academic politics. He’s at least savvy enough in his OpenReview responses to use the royal “we”. His OpenReview evaluations were positive (https://openreview.net/forum?id=XPe55Uffd7), and the technical view (many engineers reading would say), who cares who did the work? Let’s examine the technical diligence and impact of the work. We should note that personal realities matter. This paper, garnering an oral talk, was assigned a poster presentation. It’s presented during poster viewing hours on the floor with a limited audience (local and  interactive) than would an oral talk in a standard hall or the prestigious grand ballroom oral talks. Nevertheless, the work is solid and important.</p>

<p>Active learning is much closer to how expert humans learn, marked by the ability to determine what problems they view next. Agnostic (noisy input) active learning has a connection to Gödel’s Incompleteness Theorem. The Incompleteness Theorem says there are statements that cannot be proved in any self-consistent framework. Hanneke breaks the single framework setting using an “improper” model learner to partition the active learning data space. This improper model learner is an oracle, a source of ground truth that can be queried. These oracle-based methods undercut the practicality of the method (though appealing to an external arbiter, suggests a domain expert, or an uber expert). The contribution of this paper are the theoretical guarantees of active learning over offline learning (data and labels collected prior to training) performance, a long-standing unsolved problem. It seems an Incompleteness Theorem workaround, at which the podcast hints. This doesn’t belie it’s  philosophical contribution.</p>

<h2>NotebookLM podcast and transcript (AI generated, lightly edited)</h2>

<div class="podcast-player" role="region" aria-label="NotebookLM Audio Overview player">
  <div class="podcast-player-header">
    <span class="podcast-badge">NotebookLM Audio Overview</span>
    <span class="podcast-duration">12:01</span>
  </div>
  <audio controls preload="metadata">
    <source src="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-02-journal-club-agnostic-active-learning.mp3" type="audio/mpeg">
    Your browser does not support audio playback.
  </audio>
  <div class="podcast-player-footer">
    <a href="https://github.com/leotam/leotam.github.io/releases/download/media-v1/2025-12-02-journal-club-agnostic-active-learning.mp3" download>Download MP3</a>
    <span aria-hidden="true">·</span>
    <a href="/podcast.xml">Subscribe via Podcast RSS</a>
  </div>
</div>

<details class="transcript-box">
  <summary>
    <span class="transcript-title">Read full AI transcript</span>
    <span class="transcript-meta">12:01 listen · 98 turns</span>
  </summary>
  <div class="transcript-body">
    <p>“Today we’re doing a deep dive into one of those fundamental questions in machine learning theory that has just been sitting there unresolved for about 20 years. The field we’re talking about is active learning,</p>
    <p>right? Active learning. It’s basically supervised learning but with a bit of an attitude.</p>
    <p>An attitude. I like that.</p>
    <p>Instead of just passively taking a huge pre-labeled data set, the learning algorithm itself gets to be interactive. It gets to choose which examples it wants to see the labels for it. You know, query an oracle</p>
    <p>and that oracle is usually a human which is expensive.</p>
    <p>Exactly. And that’s the whole game. The goal is to minimize what we call the query complexity</p>
    <p>which is just the number of labels you had to ask for.</p>
    <p>Yes. The number of expensive labels. You want to need way fewer of them than you would in standard passive learning where you’re just given a big pile of random data.</p>
    <p>Okay. But we’re going to make it even harder. We’re focusing on agnostic active learning,</p>
    <p>right? And agnostic is key. It means we’re in the real world. The data is noisy. It’s not perfect. We call this nonrealizable.</p>
    <p>Meaning, you accept from the get-go that even the best possible answer your model can find is still going to have some error.</p>
    <p>Precisely. There’s an unavoidable, base</p>
    <p> error rate, and we call that beta or a beta. So, you’re not looking for perfection. You’re just looking for the best possible hypothesis you can find in a messy world</p>
    <p>and doing it with as few questions as possible. Yeah.</p>
    <p>So, what’s the mission for this deep dive?</p>
    <p>The mission is to look at a new study that Well, it seems to have finally cracked this. It sharply characterizes the optimal number of queries you need for any concept class in this tough agnostic setting.</p>
    <p>And this is where it gets really interesting for me. The big finding is that active learning is now proven to be always strictly better than passive learning.</p>
    <p>Yeah,</p>
    <p>even with all that noise.</p>
    <p>Yes. For a long time, the theory couldn’t actually guarantee that, which sounds a little crazy.</p>
    <p>So, we’re going to get into why the math made it seem like active learning might not always win and then explore the uh the new algorithm that finally proved it has to let’s set the baseline first passive learning you’ve got your random sample processor what does the math for that complexity actually look like</p>
    <p>okay so for passive learning the number of samples you need MP dollars it scales with a couple of things the main one is this term theta theta epsilon dudd</p>
    <p>right and let’s break that down PA is the VC dimension yeah basically a measure of how complex your model class is</p>
    <p>thought of yeah how expressive it is and beta delta again is that unavoidable noise floor</p>
    <p>so That ratio beta over epsilon squared. What does that tell you about the cost of labeling in the passive world?</p>
    <p>It tells you the cost grows linearly with the noise. If your data is twice as noisy, so beta doubles, you need roughly twice as many random examples to find that best-in-class model. It’s a 1 to1 relationship.</p>
    <p>Okay, simple enough. Cost is proportional to beta trole.</p>
    <p>But for active learning, the theory always dangled this promise that we could do much, much better.</p>
    <p>It did. The theoretical lower bound, the absolute best you could ever hope to do. suggested a query complexity qosa that’s scaled with beta squared on top. So omega ve</p>
    <p>squared not just beta</p>
    <p>exactly and that difference is the whole prize.</p>
    <p>Let’s make that concrete. If your noise level your beta is say 10% or 0.1 then beta squared is beta for one the potential savings are huge</p>
    <p>massive but for two decades actually proving you could achieve that for every kind of problem that was the elusive part. Every general proof fell short.</p>
    <p>Why? What was the theoretical roadblock that kept getting in the way.</p>
    <p>The problem was this uh this extra scaling factor that kept creeping into all the analyses. Every general upper bound included this context dependent measure usually called the disagreement coefficient or</p>
    <p>okay so instead of that clean betue term the math had this extra ugly multiplier hanging around.</p>
    <p>Exactly. The bound you could actually prove looked more like a better bet than a dilon epsilon.</p>
    <p>And this the disagreement coefficient what is it actually measuring?</p>
    <p>It’s essentially measuring how much the set of pretty good hypotheses can still disagree with each other on unlabeled points. If you have a lot of models that are all close to optimal, but they all make different predictions on some region of your data,</p>
    <p>then the algorithm has to ask for a lot of labels in that region to figure out which one is right</p>
    <p>precisely. It has to spend its budget resolving those disagreements and the cost just explodes.</p>
    <p>And here’s the kicker, right? For a lot of really common simple models, this disagreement coefficient could be huge. catastrophically large.</p>
    <p>Yeah.</p>
    <p>For things like linear classifiers, which we use everywhere, this beta factor could be as large as one over beta.</p>
    <p>Ah, and there’s the disaster. If beta is $1 beta, you plug that into the active learning bound.</p>
    <p>You get one over beta and epsilon.</p>
    <p>The one over beta cancels one of the betas on top and you’re left with data to epsilon 2,</p>
    <p>which is the exact same leading term as passive learning. So for decades, for most of the important practical problems, what they call classes with an infinite store number, the best theoretical guarantees we had showed zero improvement, no advantage over just taking random data.</p>
    <p>It’s just amazing that the prize was sitting there in the lower bound, but the tools everyone was using this disagreement coefficient.</p>
    <p>It was the villain of the story. It prevented any guarantee of success.</p>
    <p>So, let’s get to the resolution. This new work finally delivers that guarantee. It proves that for every concept class, agnostic active learning is more efficient.</p>
    <p>That’s right. The new optimal query complexity is now characterized as tilda o frack plus frack epsilon</p>
    <p>and the most important part of that expression is what’s missing</p>
    <p>what’s missing that beta factor is just gone from the leading term completely gone</p>
    <p>so now we can compare them directly passive learning scales with data dollar dollars the new active learning guarantee scales with beta 2 track</p>
    <p>and that quadratic relationship is everything it means that in the regime where you care most what they call the far from realizable regime</p>
    <p>where there’s some noise but not a total disaster</p>
    <p>right the labeling cost drops off quadratically as the data gets cleaner. If you can have your unavoidable noise, a better you don’t have and you don’t have your labeling cost, you quarter it.</p>
    <p>That’s a powerful incentive. It makes things like data cleaning or better feature engineering way more valuable because this kind of active learner can exploit that improvement quadratically.</p>
    <p>Exactly. Now, the paper is careful to point out the limits. This benefit is biggest when data is small but still bigger than your target accuracy epsilon. If the noise is overwhelming, saying, you know, beta is really large, then strategic querying doesn’t really help you. Everything just looks like noise.</p>
    <p>Okay. So, to get this result, they needed a totally new algorithm, a new strategy. It’s called Avid.</p>
    <p>Avid, yes. Which is short for agnostic active. And the core idea behind it is what they call the AVID principle.</p>
    <p>Adaptive localized variance isolation by disagreements. That’s a mouthful.</p>
    <p>It is, but it perfectly describes the strategy. Previous methods failed because they tried to shrink the set of possible answers. this version space uniformly all at once.</p>
    <p>And Avid says, “Don’t do that.”</p>
    <p>Avid says that’s a losing game in a noisy setting. Instead, it localizes the problem. It finds the parts of the data space where all the good models are fighting with each other.</p>
    <p>It identifies pairs of good functions, $5 that disagree a lot, and then it carves out that entire region of disagreement.</p>
    <p>It isolates it. It creates what it calls a challenging high variance region, which they label deli.</p>
    <p>That’s a great way to put it. It’s like finding the one one really loud argumentative room in a big house and putting all your attention there. The rest of the house is quiet, easy to deal with.</p>
    <p>That is a perfect analogy. The algorithm literally partitions the world into two places. The quiet area where all the good models basically agree and this loud difficult delta region where all the uncertainty and variance lives</p>
    <p>and then it spends its labeling budget accordingly</p>
    <p>disproportionately. It throws a few queries at the quiet region just to confirm things, but it focuses the main budget a much larger set of queries right inside that difficult delta region to figure out what’s really going on.</p>
    <p>Okay, but this is the critical question. This is where the old methods would fail.</p>
    <p>What stops this difficult region, this delta from just growing and growing until it’s the whole space and you save nothing?</p>
    <p>This is the absolute core of the breakthrough. The avid algorithm has a mechanism to guarantee that the size of that isolated region px delta work can never grow larger than something proportional to beta.</p>
    <p>How on earth does it do that?</p>
    <p>It does something really clever and a little counterintuitive. It uses what’s called an improper classifier as its benchmark.</p>
    <p>Improper meaning a model from outside its original simple class C dollars.</p>
    <p>Exactly. To decide what regions to isolate, it doesn’t just compare two candidate models $5 from its own class. It compares them against a temporary super complex hyperaccurate model that it builds using the unlabeled data.</p>
    <p>Wait, hold on. So, it builds a complex model that it’s not even allowed to use as its final answer,</p>
    <p>right?</p>
    <p>Just to act as a kind of perfect referee to identify where the real ambiguity is.</p>
    <p>That’s it. Because this improper benchmark, this hack is so good, the algorithm knows that any region where a simple model disagrees with it must be a region that contributes to the fundamental unavoidable error every better. It’s a way of forcing the isolated region to only contain the necessary noise.</p>
    <p>That is incredibly smart. It stops the algorithm from wasting queries on just random statistical fluctuations. It ensures the difficult region delta is proportional to the true problem difficulty beta.</p>
    <p>And if the size of that region is proportional to beta beta, then the number of queries you need there scales correctly to give you that final beta 2 in the complexity. The whole thing clicks into place</p>
    <p>and it does this without even needing to know what beta day is in advance. It just adapts.</p>
    <p>It adapts by using the unlabeled data pool to figure out where the real action is.</p>
    <p>This is huge, especially when you connect it back to those really common model classes, the ones with the infinite star number you mentioned.</p>
    <p>Yes. For all those workhorse models like high dimensional linear classifiers, the old theory gave you no reason to use active learning in a noisy setting. This theorem now guarantees you will get a fundamental efficiency game. It makes active learning a universally better choice.</p>
    <p>But this raises a fascinating question about the solution itself. The algorithm works. It’s optimal. But it had to use this this improper model, this complex thing from outside its own class. us to get there.</p>
    <p>And that leads right to the biggest open question that remains. Avid is an improper learner. Its final answer is that complex decision list. The question now is, can a proper active learner do this?</p>
    <p>A proper learner being one that is forced to return a final answer that is actually from its original simple class, rich dollars.</p>
    <p>Yes. Can a proper learner be just as clever? Can it achieve the same optimal query complexity for every single concept class? Or is stepping outside the bounds of your model and necessary trip to achieve true optimality.</p>
    <p>We don’t know the answer to that yet.</p>
    <p>That’s the new frontier. The current proof really leans on the flexibility of that improper model to define those tight delta regions. A proper learner would need a whole new mechanism.</p>
    <p>So, we’ve gone from a two decade long stalemate fighting this villainous disagreement coefficient to a definitive proof. Agnostic active learning, thanks to this Avid principle, is always a win.</p>
    <p>The takeaway really is clear. You use your unlabeled data intelligently to find and isolate just the parts of the problem that are fundamentally hard, the parts contributing to that unavoidable noise adore. And by focusing your expensive questions there, you can prove that smart querying is fundamentally better than random chance.</p>
    <p>So, I’ll leave you with a final provocative thought to consider since the Avid algorithms breakthrough came from temporarily using these complex improper classifiers to perfectly map out the problem. Does the optimal future of machine learning always lie just a little bit outside the tidy boundaries of the simple model?”</p>
  </div>
</details>
