Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850806;
	b=yyOrhsEkVNi24sOWRBvcK5HbFZOxs1wq5mzRAfcyxa3kkRnNcrLwTP14JpSLc4jZ6tEH
	 fREe4Ny+acU7V5OTBu0uvhBXZgsmk4rw6Y0LRbswZo6A7xrYhV61b5BJZ6WxJNYBaI+nn
	 EqgrATZHgNNpn7GzQ3VA3cNiYNCKjRbA1v5JIGDsg3r0Kv4Tv1oq/Svw1NCqWVD79XjTv
	 5qzF2tYCZNMdszT0hY+/l+8eW/EbpSVvdfZQsYmngM1WTVTmUeLCkyKO9melVrTtD0Ksf
	 4RTYhIRywerSrBxbpojBwMmsRTw9JPdGbkYgva1fmnht87yEGS3wU9TAwpBFrKQehQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=qskjUz9bNRzBYm8sy2PTOGsW+sSjXKb8oMuc/dUdJGc=;
	b=4EBr6/NH4SUHN8jzsWGHhnUGXW2XRWHLXhHOkk4yrGEzEQ0GoWkmiuP6Ek1vwIEhjE12
	 tCo58W/crWrSDIzbJYSczDmgC6cFA8Yc+McfJROn2Pw+TCcsd8bg/Id3QcGl1jvaz1mhE
	 5rN8lWSwl4+hhgP3UuNbrMptouAfkCWxX/OnXCFB6bWrUmFcDKwIkxI3mQ4dOVTUyIy7d
	 HBu/bqQG83Ca5Jj3ww/8s+WdQjg5TkTbAph3Xe5UdJb592ogxvbmYnK/6V4dwbE9/FfKa
	 AIOBd0/L1iN4HcVK4EcSDKGM02rmTZCo9Jzkr+6ef3QFMA48aYqzlkh8heu0TzT6VEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=DrNBQdpm;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8239606A31D
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 21:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8239606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=DrNBQdpm
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86103aaac12so176652a34.0
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 13:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796850804; x=1797455604; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qskjUz9bNRzBYm8sy2PTOGsW+sSjXKb8oMuc/dUdJGc=;
        b=DrNBQdpmzkRMv5CZewIurv88zrbirlT0+avP56ZvaBD4Gg0kC+1Y0cvbA8RNh4Xadb
         vPMSoPUDTA9NUQHkXPD7n/GApH3oDlbuukRZH0J/FnRjpUGgaqv79P2sMuOBvWqc28bF
         /VzH+DELfE1ncGtXiXDbQaURjBVaWTPewHfxL01Evtm39LSk4RRdkQ+Ao3ApCsZwAPjB
         MvcmqGwl4GVsFFw6LICF49cYUP7BFR5v9T5sxTIGPyA3pyMTBb+gWv2bXcCfhuOPclZM
         rbWXhEAwEwtUbHlGO6NT2SWGGZtm+yzRuXlzf3/C8WW8P/Wp6W5fSuL2AeKCzmx496ER
         CDOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850804; x=1797455604;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qskjUz9bNRzBYm8sy2PTOGsW+sSjXKb8oMuc/dUdJGc=;
        b=ttewpRNyfv78SOtXjw74SzGrqm++iGWsQEZbVca0c27fMOP9/paiN1j9HhnC/ZQcPa
         Tsd8yx5gfPtkllWU+PFAGvBwaUW4D6GDvZ+wwcbXgpfPVRN42mBxsDqYQvsU1fM+vk+O
         kMSvhGJpdzHUUcEUFLbB6F1wOxyVOMVP0Hfqu9hl8tF6yEuU2XaVc35716PBpuimPRXH
         SsDcnmDRCEaT2F33rRRT/2wEtLANI2abp2fFB5bmdatyECd534VGAemucFUL66cM5Vmd
         9GcJvjESw3RNZYMNQcojU26W/1Hjw69YAnqXp30YhQoM6VgDByifX2WbN2dAQ5deW1uj
         uLKA==
X-Forwarded-Encrypted: i=1; AL+hErENHddDqUny+Bdl+sMc6ycrsB4YSSJx2mycrwKkWi964XWmoORPUQDwJAnt9rTjhi0YctVGQ5HfkvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CLmdbRXteNlq59i5/sil6Hl/VbHNgYrGp4jyErCw8SHg7q2+R
	otU+mklF/MNYORl1ChQJg1YBH7PFt+1O2zLKLYUdTVWoEoMRgoAbneRA/OsTMvH4PwE=
X-Gm-Gg: AZFdTZe7MpkKNZYfrkZq016Rv+g2CnFzdgaVo5m6aIcxgi+yHvxRhICjIrKhLFJlTow
	1RtfOZ/sKzAlYT/CWo496y1hca67KOnrVL9BdN1zjOZod8rbBBWslngg81pAjtsnCg1Bw7DMzsz
	tCWJ1YVG2JporqJCFGf8yQgjqK+eydaza6L1HS8PI1Sff4gMa+qJu8quD8nZr2gt0XMR3KIOe8/
	8wHnYpPqGcR1x4c1jGWchWuBr1e4S9GW5r1pw56ScVad45F474hbhIziG+nGYfugMlhFs5qsf/g
	Ry8rO2SrSUL1C96lZEukqjgE4DpxCghJaEwnk1MZ+qYYZw39UNyGV8IH3WNpFvgZT6O6A/cnwtJ
	6vsheuVrReUES7NlxpTdhCc33ZbGQSB0R6pd9Uu37S8fQZ2NYG6RWRSX5HvyesMX5KuhfguxnyB
	I8stxkgJP+lMBDYh7zJcoKggCBZnOKYhkKVnBmIIeUqmi7FVgXRQZFTGQNX0Z/AOHh9R7oMIKZb
	Ax/bnnFYmHqA6PiCcpFMTwJJ0pb9BDLZRQosO+RZK50SPjUyDhyV1qdRTqvXP8qjP4c3DXJSIFQ
	S6vpIK9Rva48TNQZIBOcCjtjedRdArjnuSBVHGx7gNwZtVye
X-Received: by 2002:a05:6830:310a:b0:81b:9104:5ad0 with SMTP id 46e09a7af769-8644bd6a3ecmr858078a34.0.1796850804477;
        Wed, 09 Dec 2026 13:13:24 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3397112a34.6.2026.12.09.13.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:13:24 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Chuck Lever <cel@kernel.org>
Cc: Benjamin Coddington <ben.coddington@hammerspace.com>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH RFC 2/2] SUNRPC: Keep GSS requests inside the sequence
 window
Date: Wed, 09 Dec 2026 16:13:22 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <A3213402-4F9D-4330-B28C-D3E4B5275A2E@hammerspace.com>
In-Reply-To: <bcae1c2b-ca9a-48c1-864e-b1812007f593@app.fastmail.com>
References: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
 <20261208-gss-seq-span-v1-2-9bf00a000368@kernel.org>
 <6BBC03A2-00F8-4148-A4C5-5CA9A6B60A43@hammerspace.com>
 <bcae1c2b-ca9a-48c1-864e-b1812007f593@app.fastmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 9 Dec 2026, at 15:44, Chuck Lever wrote:

> On Wed, Dec 9, 2026, at 3:30 PM, Benjamin Coddington wrote:
>> On 8 Dec 2026, at 15:31, Chuck Lever wrote:
>>
>>> +	spin_lock(&ctx->gc_seq_lock);
>>> +	/* An evicted entry is already off the list */
>>> +	if (!list_empty(&req->rq_seq_entry)) {
>>> +		oldest = list_is_first(&req->rq_seq_entry,
>>> +				       &ctx->gc_seq_unreplied);
>>> +		list_del_init(&req->rq_seq_entry);
>>> +		/* Only the oldest entry limits the next sequence number */
>>> +		if (oldest)
>>> +			rpc_wake_up(&ctx->gc_seq_waitq);
>>> +	}
>>
>> This wakes every waiter each time the oldest entry goes. Usually that
>> frees one number, so the rest take gc_seq_lock, find the window still
>> full, and sleep again with a new timer. With a full slot table on each
>> of four transports that's a lot of churn per reply, and the 4.2 million
>> window checks in 240 seconds may be partly that. Could this wake only as
>> many tasks as there are free numbers, (new oldest + gc_win) - gc_seq,
>> with rpc_wake_up_next()? gss_evict_seqno() has the same rpc_wake_up().
>
> I've experimented with a number of mechanisms to reduce the thundering
> herd. Unfortunately they all had flaws. Is there a "wake this many"
> API in the RPC scheduler?

No, there's only rpc_wake_up_next() and rpc_wake_up_first(), and both
wake one task. A count would have to be a loop around one of those, or
a new helper.

When the oldest goes, gc_seq_lock is held and the number of free numbers
is known, (new oldest + gc_win) - gc_seq, or the whole window if the
list is empty. Waking that many with rpc_wake_up_next() in a loop wakes
no more tasks than can get a number. A new Call that takes a number
first only sends one woken task back to sleep. The case it misses is a
woken task that exits without reserving (signalled): its number stays
free until the next oldest goes, or until the sleepers' timers fire, so
that's a delay, never a hang.

>>> +		req->rq_seq_expires = jiffies + req->rq_timeout;
>>
>> The eviction deadline is the same interval as the retransmit timer, so a
>> stalled oldest request becomes evictable right as its retransmission
>> goes out. Is that intended, or would a multiple of rq_timeout be better?
>
> I'm not seeing the problem here.

Fair enough. The deadline counts from assignment and the retransmit
timer from transmit, so eviction usually comes first and
gss_xmit_need_reencode() can give the retransmission a new number. What
remains is the evicted copy already in flight, which your changelog
covers.

> Same.

Yes, that's the rule your changelog states. Never mind.

Ben
