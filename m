Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849077;
	b=0m8BZXQeO/yu16RiJRp9a4CWcCJtGfffLLUJYiJJBcK67Z0cGtGwv0g+5DBDmNM4Sb+H
	 zfw0Udhh1401kuXXSwQlrY/orkUb0sz3ZEHE3LCeAv9hhyXCoK1yqUY/bA6Oh1tLpWZyw
	 SbvGZ2pEtCSZZXkj91n5nWVnhAFhLwcDWk8dWDKJd4RoiHZly6+w662arAanzEvxKUHO+
	 03P4mYGs0GQTTLCw9XqTmSZavc1xZI7MU5fQq1Z2LxMGrzozODUNDmokRUycEAfEwJRXP
	 iTmt2WLSnrZszb8v5UzXn475pBiKJt82grFVVcgpFmF6BiqoHHLC80/wGdTFGiS1QYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849077;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=0j/2YjR7rLoviCUsXNeq62AIhuwR8g87H0CANhAjJCs=;
	b=h28vmvSsNwfpfeWVbQ5xBAfO8u2212SWbgvOweZDxlgRpPtDrki6LQkFUD98UvECFxxp
	 358jfQEgLMfGH7XQ3t0Xe17HV9h3HQZRYO2jo0XRwRmvFep7IwNzCZEUyTL7JfOgn7juI
	 pqUfKPDsVdtZgfG3eJQdBzcr9/wppFXotrbCyIOf2SInDdz8gdFNJ/4suaORaqwtTiyFX
	 UDX3RWsA+clOViEithmDNzG4gcFYLbgq7H57X4lFm7Wrw4VcCs3QeC9pbugU82lpclImL
	 qrps+ukpuQQjrd6AmXtovdiMqxj+MtrHOR2/2X2d9FQRZlLlpR3RkYUK+gf38Wibpqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwrCjUYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3E6606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 20:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwrCjUYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64BA1F00A04;
	Wed,  9 Dec 2026 20:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849076;
	bh=0j/2YjR7rLoviCUsXNeq62AIhuwR8g87H0CANhAjJCs=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=LwrCjUYFOBSlUpNEA1NwHR+UwYHg2RXQEC5ACD4xgShwZqM5S3DCUJ6iSvDvB80f0
	 bOx2D8AlBxJsv/T7sDDnFPRsrWhGSPJY4Pe+2WoozoWHe8P9HmfgvHI1eXcJP3yl8K
	 DPlJXKrE43oPoShX8+ey9dZXkVoA/tglt2NyRRp9qOIXbS6Q/vwT9l6mgJ/hflFgdv
	 O6b6SMjPX2tjPF/wF9/AShQgrAxkpFyIXJsMFxA5wQ7HgF3O4nizxW/OXLGYh49mnv
	 +Ab4kmBqqiVa8XZRHOs7ufM/QhGe3Qx1zFDZKstQUboB1I4ngUZBLBcSYofgS3VeON
	 Ymdh4cQ5T9IqA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 0AA8EF40066;
	Wed,  9 Dec 2026 15:44:36 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 15:44:36 -0500
X-ME-Sender: <xms:s70Za_HaJaK4GAEP-p9cUJFT3gX5MpRoicR6Rr24YTdbJ2eED8wjCg>
    <xme:s70Za3KSjbw6VSKrro-nIcRCEKo1Aj4edJud3qoKfzM5btHU0i2SoyWM4xXu5BkkS
    VL-TLYC4SDHPcbF7eQAlxRPP4rBTtXFQtYv54iRfKps4s057gZrm00R>
X-ME-Proxy-Cause: dmFkZTE3Ko2+1od6S8a6n4Txx5lVW8AfxZuCDkn8bEpQspTDouFV6Tx3mZPNfuYki0/fqD
    iNZpUoaL/8YeCZ1subRJjaSnKcCJ1mIvso5FAJBadPes+vEmAjcZLbShu4g9bZY+R81wnY
    8X+ixbd0aiCKdeG/7A/1zwUAkTZLkGkErpMlniXoi4iVFZmg5zBZ0MHbjM8ljrMmxQnyzx
    oA3cvlJXgQBmqL/kRU8NCET8sZi1IHnSBBA67UungOXA+3p8D0tDg0DwIzsBDhxCYn/mjN
    NzB728qpkkCDjoSuYmbptxkwsosJu2C7lGB0ZcMlxCZkid6zjTYjJj4vfx3cFslDMZ3hVl
    EE6dFz0qA0pTa7SWQEVKfaSTfq6aqlLOASWdGBKCPmoru3oJUBAGZIEHG1A/CER8TCK2h9
    dl+018MhqIavJOLoyvBuU3PsPdcgzdN4GXN6OwLmeIWP0QRxNfuNfJrFUy3fjWoB/E6+Qj
    Fqzv3mOLuQtaATtDCjicSWdD0gPXXYOacO+1s1Xqrmn7yOLcizzxJ/5NRV3OSeq4TOBcUl
    h8dVGDA1qGeo7tRrlY/dEy3xf0LW66rixpzrwXkbUjWjKyMWhbAFZxA0Ilbk6caaYrZlEu
    z/8eAVyqNxK7ZsB7WWZu0YE+8fsF6ott+4GYHUovgZNbSPdr0GLsAJW2GrVw
X-ME-Proxy: <xmx:s70ZawvY8NdkA2hPhA4GsKfU9OO23WyxKz30OYA3ae8tJ98EnJmcOw>
    <xmx:s70Za7Ts6eDBLbGLF9dpUEeCSUgvZtoNAYoTNWTnsz2KYPL3vuyNTQ>
    <xmx:s70Za2O2dOnVaXekqVKZnkCP8JH_jCR6vbEF3CkeZG7NAIgHknffIQ>
    <xmx:s70ZawboaI5WGIrj0uaBCs03QwzMZufelGuhmc2jSFaGIth7xG0r7A>
    <xmx:s70ZawxCk4QFuDrRs72M4Nkz8V5lcEutbVS5fJ7Uvq9Gh-7LaRtfalNu>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id DF422780070; Wed,  9 Dec 2026 15:44:35 -0500 (EST)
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
X-ThreadId: AANLVIANfCzk
Date: Wed, 09 Dec 2026 15:44:15 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Benjamin Coddington" <ben.coddington@hammerspace.com>
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, linux-nfs@vger.kernel.org
Message-Id: <bcae1c2b-ca9a-48c1-864e-b1812007f593@app.fastmail.com>
In-Reply-To: <6BBC03A2-00F8-4148-A4C5-5CA9A6B60A43@hammerspace.com>
References: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
 <20261208-gss-seq-span-v1-2-9bf00a000368@kernel.org>
 <6BBC03A2-00F8-4148-A4C5-5CA9A6B60A43@hammerspace.com>
Subject: Re: [PATCH RFC 2/2] SUNRPC: Keep GSS requests inside the sequence window
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, Dec 9, 2026, at 3:30 PM, Benjamin Coddington wrote:
> On 8 Dec 2026, at 15:31, Chuck Lever wrote:
>
>> +	spin_lock(&ctx->gc_seq_lock);
>> +	/* An evicted entry is already off the list */
>> +	if (!list_empty(&req->rq_seq_entry)) {
>> +		oldest = list_is_first(&req->rq_seq_entry,
>> +				       &ctx->gc_seq_unreplied);
>> +		list_del_init(&req->rq_seq_entry);
>> +		/* Only the oldest entry limits the next sequence number */
>> +		if (oldest)
>> +			rpc_wake_up(&ctx->gc_seq_waitq);
>> +	}
>
> This wakes every waiter each time the oldest entry goes. Usually that
> frees one number, so the rest take gc_seq_lock, find the window still
> full, and sleep again with a new timer. With a full slot table on each
> of four transports that's a lot of churn per reply, and the 4.2 million
> window checks in 240 seconds may be partly that. Could this wake only as
> many tasks as there are free numbers, (new oldest + gc_win) - gc_seq,
> with rpc_wake_up_next()? gss_evict_seqno() has the same rpc_wake_up().

I've experimented with a number of mechanisms to reduce the thundering
herd. Unfortunately they all had flaws. Is there a "wake this many"
API in the RPC scheduler?


>> +		req->rq_seq_expires = jiffies + req->rq_timeout;
>
> The eviction deadline is the same interval as the retransmit timer, so a
> stalled oldest request becomes evictable right as its retransmission
> goes out. Is that intended, or would a multiple of rq_timeout be better?

I'm not seeing the problem here.


>> +static void gss_restore_seqno(struct rpc_task *task)
> [...]
>> +	list_add_tail(&req->rq_seq_entry, &pos->rq_seq_entry);
>> +	req->rq_seq_ctx = gss_get_ctx(ctx);
>
> The restored entry keeps its old rq_seq_expires, so it can be evicted
> at once. Intended?

Same.


-- 
Chuck Lever
