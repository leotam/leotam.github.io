---
layout: post
title: "Generative AI Gold"
subtitle: "The Cost and Value of Data As Reddit Turns On Fees"
date: 2023-09-12 18:25:19 +0000
permalink: /p/generative-ai-gold/
description: "The Cost and Value of Data As Reddit Turns On Fees"
image: "/assets/substack/images/930ae154-c2c1-4461-9854-e7292842-7925011ea01c.png"
series: ai-investing
categories: [ai-investing]
original_url: "https://amicusai.substack.com/p/generative-ai-gold"
---

<p>Reddit has kicked off the data wars. In an announcement that got their user community frothing, they announced access pricing at ~$20M killing their third party often indie developers.<sup>1</sup> Estimates suggest Reddit is monetizing at $2.40 per user per year, above their current $1.40 average.<sup>2</sup> Why would they kick off such a momentous change? The answer of course has to do with AI and ChatGPT. Let’s pick up the scent and in AI forensics we follow the data trail– how surprisingly, it’s revived the fortunes of another Silicon Valley unicorn.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/4b9a44f1-f804-4d82-8a01-d6383a70-ed60ea1d4b0a.png" alt="" loading="lazy" decoding="async">
</figure>

<p>An early version of ChatGPT used purely Reddit data. Figure credit<sup>4</sup> </p>

<p>Conversational labeled data, the kind found on Reddit, is the enriched ore mined by OpenAI for generative AI gold. OpenAI writes about GPT-2 and ChatGPT:</p>

<p>“we scraped all outbound links from Reddit, a social media platform, which received at least 3 karma. The resulting dataset, WebText, contains the text subset of these 45 million links.”</p>

<p>“~3 million posts from reddit.com across a variety of topics (subreddits), as well summaries of the posts written by the original poster (TL;DRs)… We then re-parse the [Reddit data] carefully using a set of heuristics…”</p>

<p>           -- Open AI<sup>3,4</sup>                                   </p>

<p>The subsequent hand labeling of vast quantities of Reddit data has been a boon to Scale AI, crowd-sources labor for data clean-up. In OpenAI’s words, “Our labelers consist of contractors hired either through Upwork, or sourced from Scale AI.”<sup>5</sup> Scale and OpenAI have an existing relationship dating to Y Combinator days. Rumors suggest Scale has locked down the data contract from Google’s generative AI competitor, Bard. Scale, which engaged in layoffs of 20% of its workforce in 2023<sup>10</sup>, is allegedly rehiring fired workers having the hard-earned experience working with OpenAI. Now, OpenAI no longer discusses its dataset practices. In fact, ChatGPT systems have been anxiously hardened against questioning, even when probing on the open source dataset, The Pile, collected by Eleuther AI.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/00d11699-9a79-46a6-b66d-91294d8f-e1d539f0d50e.png" alt="" loading="lazy" decoding="async">
</figure>

<p>OpenAI has hardened ChatGPT to dataset queries, even for open source competitors.</p>

<p>The Pile follows and enhances the OpenAI data curation.<sup>6</sup> The Pile includes raw Reddit data of  “uncompressed text across 69,547,149 documents”, or the equivalent of a human writer writing for 44,000 years or about 733 lifetimes (or realistically accounting for sleep and rest, 36000x The Complete Works of Shakespeare). Considering that OpenAI was already at 45M documents in 2019 and The Pile reached 69M in 2020, OpenAI has likely scaled up to maximum coverage. Reddit reported about 430M daily active users in 2019, which by some estimates, implies about 7.85 billion posts per year.<sup>7</sup> This leaves significant headroom for OpenAI to scale up their API usage.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/930ae154-c2c1-4461-9854-e7292842-7925011ea01c.png" alt="" loading="lazy" decoding="async">
</figure>

<p>The Pile is an open source dataset from Eleuther AI</p>

<p>Data is the new currency in the world of AI. From Reddit's data monetization strategies to OpenAI's massive data collection efforts, we see the direct financial implications of leveraging quality data. Companies like Scale AI further demonstrate this by offering specialized services in data cleaning, which is crucial for building more efficient AI models. The future of this sector hinges on how organizations manage their data—whether they keep it closed or make it open-source. The open source dataset The Pile includes PubMed Central, ArXiv, GitHub, FreeLaw, Stack Exchange, USPTO, Ubuntu IRC, Wikipedia, HackerNews, YouTube subtitles to give a jump start on nearly ever knowledge work domain. With an estimated billions of posts generated yearly on platforms like Reddit alone, the potential for scaling up AI's data requirements is immense. As data collection and management become increasingly sophisticated, its financial impact on the AI industry is bound to grow.</p>

<p><strong>References</strong></p>

<p>1.     <a href="https://www.reddit.com/r/apolloapp/comments/144f6xm/apollo_will_close_down_on_june_30th_reddits/" target="_blank" rel="noopener noreferrer">https://www.reddit.com/r/apolloapp/comments/144f6xm/apollo_will_close_down_on_june_30th_reddits/</a></p>

<p>2.     <a href="https://www.reddit.com/r/apolloapp/comments/13ws4w3/had_a_call_with_reddit_to_discuss_pricing_bad/" target="_blank" rel="noopener noreferrer">https://www.reddit.com/r/apolloapp/comments/13ws4w3/had_a_call_with_reddit_to_discuss_pricing_bad/</a></p>

<p>3.     Radford, Alec, et al. "Language models are unsupervised multitask learners." OpenAI blog 1.8 (2019): 9.</p>

<p>4.     Stiennon, Nisan, et al. "Learning to summarize with human feedback." Advances in Neural Information Processing Systems 33 (2020): 3008-3021.</p>

<p>5.     Ouyang, Long, et al. "Training language models to follow instructions with human feedback." Advances in Neural Information Processing Systems 35 (2022): 27730-27744.</p>

<p>6.     Gao, Leo, et al. "The pile: An 800gb dataset of diverse text for language modeling." arXiv preprint arXiv:2101.00027 (2020).</p>

<p>7.     <a href="https://www.redditinc.com/blog/reddits-2019-year-in-review/" target="_blank" rel="noopener noreferrer">https://www.redditinc.com/blog/reddits-2019-year-in-review/</a></p>

<p>8.     <a href="https://chat.openai.com/share/d50f51f1-fd65-4b12-bf9e-e4ecec04f246" target="_blank" rel="noopener noreferrer">https://chat.openai.com/share/d50f51f1-fd65-4b12-bf9e-e4ecec04f246</a></p>

<p>9.     <a href="https://chat.openai.com/share/28a4d01a-b4df-4bdc-b161-3c36963cebde" target="_blank" rel="noopener noreferrer">https://chat.openai.com/share/28a4d01a-b4df-4bdc-b161-3c36963cebde</a></p>

<p>10.   <a href="https://techcrunch.com/2023/01/10/scale-ai-cuts-20-of-its-workforce/" target="_blank" rel="noopener noreferrer">https://techcrunch.com/2023/01/10/scale-ai-cuts-20-of-its-workforce/</a></p>

<p>DISCLAIMER: This Paper is not intended to provide any investment, financial, legal, regulatory, accounting, tax or similar advice, and nothing on this Paper should be construed as a recommendation, by Amicus AI, its affiliates or any third party, to acquire or dispose of any investment or security, or to engage in any investment strategy or transaction. You should consult your own investment, legal, tax and/or similar professionals regarding your specific situation and any specific decisions.</p>
