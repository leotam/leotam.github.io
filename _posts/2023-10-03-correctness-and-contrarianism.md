---
layout: post
title: "Correctness and Contrarianism"
subtitle: "Limits on the Wisdom of the Crowd"
date: 2023-10-03 17:47:13 +0000
permalink: /p/correctness-and-contrarianism/
description: "Limits on the Wisdom of the Crowd"
image: "/assets/substack/images/4acb48db-0a22-424f-80f4-285662ea-79471f4db95d.jpeg"
series: essays
categories: [essays]
original_url: "https://amicusai.substack.com/p/correctness-and-contrarianism"
---

<p>Of late, contrarianism is a prized marketing term, held as universally good, except that without correctness, it's useless. Researchers from the MIT Sloan School of Management, the School of Economics, and of Cognitive Sciences explained how contrarianism applies to market predictions– that surprisingly popular predictions could be correct over the wisdom of the crowds. What is a concrete example of a surprisingly popular vote? They honed in on cases where the wisdom of the crowd fails.</p>

<p>Their article presents an alternative to the traditional majority voting procedure, which is commonly used for gathering collective intelligence. The authors note that while the wisdom of the crowd is typically superior to individual judgement, the standard voting processes can be biased towards superficial or commonly held knowledge, overlooking niche or novel information. To counteract this, they propose an alternative method where the selected answer is more popular than people predict, essentially challenging the usual 'most popular' or 'most confident' principles. The most confident occurs when overly confident investors put more at risk, whether that belief is correct or not.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/29d9c564-ea5c-4610-9b0f-6e7ad811-d96a1c51977d.png" alt="" loading="lazy" decoding="async">
</figure>

<figure class="post-figure">
  <img src="/assets/substack/images/e76a43bc-2a89-400a-a5ff-5856e152-feb85ee450e1.png" alt="" loading="lazy" decoding="async">
</figure>

<p>Majority voting tends to underestimate true market values for artwork. The Surprisingly Popular method calibrates well with market values. (Figure: Prelec, Seung, McCoy)</p>

<p>The study proposes respondents cast votes based on a Bayesian model, which calculates a probability by taking into account their prior knowledge and new evidence. Their vote predictions fall between two possible worlds - the actual and the counterfactual world. The correct answer is identified as the one that is more popular in the actual world than predicted – the surprisingly popular (SP) answer. For example, the general public was polled on the capital of Pennsylvania. For the answer of Philadelphia, "no" is identified as the correct answer because "yes" is less popular than predicted.</p>

<p>The paper also covers a situation where respondents judge the market price of 20th century artworks. Here, the majority vote fails to recognize expensive artworks due to the inherent bias of redundant base rate information. In this context, the surprisingly popular calculation corrects the majority's bias by reducing the threshold of votes required for an artwork to be classified as expensive.</p>

<p>Further, empirical results from various studies show the effectiveness of the SP method. For instance, on capital city questions, SP reduced the number of incorrect decisions by 48% relative to majority vote. Simulations also show SP's superior performance, with almost infallible accuracy for large samples. However, the method is still dependent on the information available to respondents and their competence.</p>

<p>The SP method is robust to various deviations from ideal responding, and while it has many similarities with prediction markets, it stands apart in its ability to accept non-verifiable propositions. This, coupled with simple input requirements, greatly extends its potential applications. Nonetheless, the researchers acknowledge that the SP algorithm is theoretical and its practical success might be limited, depending on how closely actual respondents align with the Bayesian model. Nevertheless, the SP method reduces the bias seen in majority voting, producing more accurate results. It works especially well when there is a mix of common and unique knowledge among respondents.</p>

<p>Unavoidably, the effectiveness of SP is dependent on the competency and knowledge of the respondents. If the available evidence is incomplete or misleading, the answer that best fits the evidence may be incorrect. The researchers note that the SP algorithm remains robust even when faced with several deviations from ideal responding. If some respondents find the prediction task too difficult and default to a 50/50 split or random estimate, it would pull the SP result closer to the majority opinion but not compromise its correct directional influence. The default estimate is analogous to the increasing use of index funds, which will make markets self-reinforcing, but not remove the pull of value.</p>

<p>One critique is that capital markets are not subject to simple majority vote, dominated by a few large firms. Surprisingly, the US SEC published data June 2023 on investment firms managing over $100M showing this isn't completely true. First of all, there are over 15000 investment firms over $100M with an additional 5500 firms under $100M assets under management, not to mention proprietary firms, both foreign and domestic. A plot of the top 200 firms show a reasonable distribution, with the top four largest firms representing platforms that service other investment advisers. Regardless of the complaints on the concentration of capital (still significant compared to the overall population of above 600M), the number of asset managers is sufficient for a “wisdom of the crowd” scenario.</p>

<figure class="post-figure">
  <img src="/assets/substack/images/d64eeac4-f5b6-48c9-9919-9ebf7c1a-6275b24a8a7c.png" alt="" loading="lazy" decoding="async">
</figure>

<p>The top 200 investment managers with the top 25 labeled. The legend gives the assets under management for the top five firms. The top four firms are platforms that service smaller managers further diversifying capital management. Data: US SEC retrieved June 2023.</p>

<p>Finally, Bayesian updates require considering counterfactual worlds. In our experience, generative AI permits scenarios bounded only by the creativity of the questioner. The lone modeler can rapidly and intuitively hone a thesis through generative bootstrapping (counterfactual modeling).</p>

<p>Nevertheless, it's important to note that the method isn't a silver bullet solution. Since SP method is dependent on the knowledge and competence of the respondents, there must be a process (in our case, ML methods) to ensure that predictors are credible and well-informed. Even with the study's artificial settings, we find elements that match markets– partial information and participants of varying correctness. In face of uncertainty, we can forge ahead to find investments that are contrarian and correct.</p>

<p><em><strong>References</strong></em></p>

<p>Prelec, Dražen, Seung, H Sebastian, and McCoy, John, "A solution to the single-question crowd wisdom problem", <em>Nature</em> 541, 7638 (2017), pp. 532--535.</p>

<p>DISCLAIMER: This Paper is not intended to provide any investment, financial, legal, regulatory, accounting, tax or similar advice, and nothing on this Paper should be construed as a recommendation, by Amicus AI, its affiliates or any third party, to acquire or dispose of any investment or security, or to engage in any investment strategy or transaction. You should consult your own investment, legal, tax and/or similar professionals regarding your specific situation and any specific decisions.</p>
