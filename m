Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224352;
	b=P04pAQr5KoXZkwfjEeZ2A1qXxwmkcPx+N/t67xjVGIW+Z2VyLf6FCwXMCyy2tHOkQiw2
	 t6iN2AZ4Skoqq8mKgFVykKGIdyaHUCucjaqM6W6ii4Iu/35ZJH+zXYgKe4rltDabOlX14
	 wmksSb3W/GWyn6+eGCQZHej/WXH3coD0ulBvIaspWam2DcFcCgcWSs3pgZCqFZSOodAWp
	 2pfowoOdBudPEhv6IoCFHJbRNQ1kuaPUvxMjCtckDXmGcovdRmFq9711MD4kTYfFHKlf1
	 7B5dxhckX1LXdO3d8aVGhahiSDZoNBlSpB4l3Gs4QxqX2Y+5Ah8Kv66yWJfFfCo7QZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224352;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5/2fqq1maSEToR3ylMY39+iBiM4aLUvThsL4OVvtgps=;
	b=mSAuiV8rICLe/mymb0AhvAQFQiAgaegWnQgmhTdJKIM2Up8cp6PKUQry48TDHLYoForK
	 extDjhoFrc4Y6Jr5Xb0ggGL0ApJ6OZIIv05Qh0kOEjlIltWkxjARwifg1YGooYeT8N2dN
	 TpqUhipdfaWB5HgPNA9AF6ohl69IgGuEzUrxbQh5ahH1Sb/a890wwQKfQOqaHI1db/w/9
	 l312Q4X5l8GvG/0BHmbsE6YxRtBS5P1vtqjlcgFxC5/+KYrJBBa05kWnBjPMZYMBwuwqD
	 SKAUsCMv2RNRm0KT7LLniWgFOVkyKh42zWVRB4vlc8xcxiL5zenr1Kv5wpjw5UGe2XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d2L/BacR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC2A606A329;
	Wed,  2 Dec 2026 15:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2L/BacR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164861F00896;
	Wed,  2 Dec 2026 15:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224351;
	bh=5/2fqq1maSEToR3ylMY39+iBiM4aLUvThsL4OVvtgps=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=d2L/BacRua4ZEDc8Ze3sgNkOFoIf0fQmK2Lyc/I3eLBwwk+73QQgc9f0/e++YhQXu
	 vyFtJWJ6/yghyW+yVtoOku9qQH/JsRAelTS/PyUbxesYUIOM6EpYQW1w14f2ldH90n
	 AfiX2HmDFxMpwRrN/4AtwGv8q4cBSSf/fVU3ZRxKzhrQ2bfoyl2KPpP+uY3gcnRLWT
	 Cz5r2tZNdpa4rftePbLrVY5yKyZe3l54UHOVpC8gzTOaQaybkuFXK5Jdr69/TNtH9j
	 A1C4YIvtlSaNpT5mHz+ubJCsIFb36IkLRXAKiBljASeUcJmGQQYaguvvnj+zgUfOZh
	 3TzJgUNIQQOYQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 35DABF40066;
	Wed,  2 Dec 2026 10:12:30 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 10:12:30 -0500
X-ME-Sender: <xms:XjUQawC8URS1UTvvrAvdP1a6GtG0NWctXTigQ4m8I28ZY2_swjKADg>
    <xme:XjUQa9XfQ0EDIlvieaMtbZ3PZFNp2FhXz2knx5ASRmpsxDyMHmQPAFOlkSvGLRdX5
    Wc-osicGm9JVFgrEiBXPyrx6wSeJqLHRqR1S6FN9pKgmH2IUO57glnQ>
X-ME-Proxy-Cause: dmFkZTEVO4XEDZFSYKxYiQCW/41oLYRswHscm3KwG1ZDMj/C/0hpQPWrxJd95zYnPkUirK
    1WghAeHx34r5qJkfeRnhROa80kPZzNmPgKHhCZhf4QtWj0R0jSx0kr8NBdQ9hBfA5nyHE/
    7wcd4VXcUm5pyV2byy+YLvjzVaYUgzsf79hk8QN6oN7sxRevVFud0fo9MbTDXbuZTMJgve
    PS6wKJ710akaUZz0EXIw1R7ZavyUliKG4P90Z/I1z5EoeA+ZGxQeWJoiz77/x0pGcwhhNf
    /TiAlocBqMT3um825bR+hr0kIhxaL7tOx8rfzDgUBzrjxQpWCAbe9Xy8RcjCI9r1Lw6WDP
    w/E9mxrbiA1o3Jdt0LqMvSO1nt4wtSXB5EmZ+RmXMvRPTtcSaWBFtUsVPD5jEzfu98lAki
    BNlMcZPgn8LB2COt0ELvzr0+lEeB+HAVG2NYyR9XkwGrqyN3RqRkrJe2F1tv5HAebmjijC
    Icby0s9gWeQSV+mvXLU3KI1c1y6NLRQkWm+yI5KvU0TavjGM+zjHJ89610UXnKcmGtTX0S
    VhsJLO9rVwZeAgGREz/fG3msWQ50bB78bCOnXOnlbTwqfDZ0afSoE5UNLib6Wh6Fp7o2ad
    kdibOZu9QfU1V1IFp3V65d54q3hMH/Lnc6DUkiFNzr0LP7Htq1WuiAyysEAQ
X-ME-Proxy: <xmx:XjUQawoWaKh1ULvHyE5dzlOWxJ2JAe7vyP2qBvV2dhA8yUj1t2dh2g>
    <xmx:XjUQayfJh_LlkSaVZQCLbNF_EfbZvANOZSYaE1iv3VLT2MEYCaZGAA>
    <xmx:XjUQawnpzkwxYIumUtm7uzAIy4-nogtKrrQDNrYsNt5nb5CvKdyy5A>
    <xmx:XjUQaxaMcW4hpMhMcCB35mvCUozv-3hQh1Pyk2vraf5CjTLCp9kfHA>
    <xmx:XjUQa97_Bom_rEDX4aoakUM1UmEeKZ2nIuCruMuDJoor2CXRfUrKT4s9>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 05103780070; Wed,  2 Dec 2026 10:12:30 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AOvPYhUi3_WN
Date: Wed, 02 Dec 2026 10:12:09 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Ziheng Wei" <zihengw03@163.com>
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Message-Id: <25a33878-e383-4117-8c74-75218ab57e67@slotpi15m67>
In-Reply-To: <20261201030024.1523501-1-zihengw03@163.com>
References: <20261201030024.1523501-1-zihengw03@163.com>
Subject: Re: [PATCH v3] lockd: serialize server host->h_rpcclnt across rebind, async
 submit, and shutdown
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

> diff --git a/fs/lockd/host.c b/fs/lockd/host.c
> index d572cb27533f..911b3fb57b8b 100644
> --- a/fs/lockd/host.c
> +++ b/fs/lockd/host.c
> @@ -381,6 +381,9 @@ struct nlm_host *nlmsvc_lookup_host(const struct svc_rqst *rqstp,
>
>  	mutex_lock(&nlm_host_mutex);
>
> +	if (READ_ONCE(ln->nlmsvc_shutdown))
> +		goto out;
> +

Nit: the kernel-doc comment above nlmsvc_lookup_host() still describes it
as returning a matching host or creating a new one. Could that comment
mention the NULL returns? Something like:

 * Returns NULL if lockd is shutting down in this network namespace,
 * or if a new nlm_host cannot be allocated.


> @@ -453,15 +456,21 @@ void nlmsvc_release_host(struct nlm_host *host)
>   * Create the NLM RPC client for an NLM peer
>   */
>  struct rpc_clnt *
> -nlm_bind_host(struct nlm_host *host)
> +nlm_bind_host_locked(struct nlm_host *host)
>  {
>  	struct rpc_clnt	*clnt;
>
> +	lockdep_assert_held(&host->h_mutex);
> +
>  	dprintk("lockd: nlm_bind_host %s (%s)\n",
>  			host->h_name, host->h_addrbuf);
>
> -	/* Lock host handle */
> -	mutex_lock(&host->h_mutex);
> +	if (host->h_server) {
> +		struct lockd_net *ln = net_generic(host->net, lockd_net_id);
> +
> +		if (READ_ONCE(ln->nlmsvc_shutdown))
> +			return NULL;
> +	}

After the split, the "Create the NLM RPC client" comment sits on
nlm_bind_host_locked(), and the nlm_bind_host() wrapper has no comment at
all. Neither one records that the caller holds h_mutex across a bind that
can sleep in rpc_create(), or that a server host gets NULL once
nlm_shutdown_hosts_net() has started on its net. Can both functions get a
comment that covers the h_mutex requirement and the new NULL return?

nlm_rebind_host() picks up a similar unstated rule. For a server host it
now runs only under h_mutex, while the client-side callers still call it
without the lock. Would a Context: line in its kernel-doc, or a
lockdep_assert_held() conditioned on host->h_server, capture the rule?


> diff --git a/fs/lockd/svclock.c b/fs/lockd/svclock.c
> index 0a6540409ef8..5421e00d2b32 100644
> --- a/fs/lockd/svclock.c
> +++ b/fs/lockd/svclock.c
> @@ -835,7 +835,9 @@ nlmsvc_grant_blocked(struct nlm_block *block)
>  	 * Just retry the grant callback, possibly refreshing the RPC
>  	 * binding */
>  	if (block->b_granted) {
> +		mutex_lock(&block->b_host->h_mutex);
>  		nlm_rebind_host(block->b_host);
> +		mutex_unlock(&block->b_host->h_mutex);
>  		goto callback;
>  	}

Is this rebind still needed? The callback label leads to

  nlm_async_call()
    -> __nlm_async_call()
      -> nlm_bind_host_locked()

and nlm_bind_host_locked() calls nlm_rebind_host() under the same h_mutex
whenever h_rpcclnt is set. h_nextrebind turns whichever call runs second
into a no-op. Dropping the explicit call and its lock and unlock would
leave nlm_bind_host_locked() as the one place a server host rebinds. The
"possibly refreshing the RPC binding" comment could then point at the
bind path instead.

Please send a v4 with these nits addressed. Thanks!

-- 
Chuck Lever
