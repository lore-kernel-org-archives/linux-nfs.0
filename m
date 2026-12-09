Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848244;
	b=k6PK0YhHhhiqoFE9V1qCqYxfLOn+3QXKho2sbZoO+rXgYBm4UNPtiG4oVcSOkfJ3o1uz
	 GUZWGQc92zRdT7jCcX1Cw756WuaJXVJA7sW8dN4FpHD7N5sNIQ59b4MVZ69F+lf6sX3rd
	 gfT/anYz7IWCN7Qfj7GyAJrA8qARDysTLbLP/nlLSlTmUeBZwHuS/HKtlcsbyP6NnuTYn
	 OOhGiJavF15AOunGXjA2BkveaL5qx0YbBR06KLshSh++qEp83fzSufhkFyfSo7LZWj6Kk
	 C05kjLEJcCSpss63Wv67Ljt/hrV+kT2avIRrXnDq6hCTRd2igYS6bOAiK7cvpLJW8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=ikzYU+tu6GwWSU8oQrFvudLQgifQP8E4YOzfI1OlC3Q=;
	b=X3L8HYLG8NHmEq/tFazVURH88A6dXylAawWlc3WL/KclzQ3OpZknzfw3tc1o89tXv8YB
	 cBTBorPSZh0taCtx1q6cvKZNJ9UOJ1/uZz91vXiw+DT7yIYzxQHxmkGcs4QfYaM3pwRYA
	 kHDPKEodSgks4qxYGoAmOvjBdqALTX50ok+Lsm9c6gg5yNkadR8NKEuyrwbfYnh7c88f1
	 0Uom+14N6cz9snzX1UQN5TjZf33Ai57pv4fiYyyXYjb7YIu87xc8WszZbQwXom0zQXiJg
	 fn8KfwQF6WjzZ8aHacDqIxCYMO8UYOLDIbdwYdkIFD/8EV/z972MXjfu7YCFbsLPT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=i2KGKSfI;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03A8606A686
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 20:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03A8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=i2KGKSfI
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-864199c81d2so683711a34.0
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 12:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796848243; x=1797453043; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikzYU+tu6GwWSU8oQrFvudLQgifQP8E4YOzfI1OlC3Q=;
        b=i2KGKSfIQMuLcpgDBLtaA1ZkCWTnn+8hBQMv6ABImnXidnDNk3T1qODR9qwmP8eKSs
         Yzx1xTL1FJYdMrZNZtk6OMyqF/DBR8fg6kkU7XWr+cU7NqDIMGOjJ7WALSfCfLCLnfBF
         53Yl7tBKAI7vBl35f639c/QpiCqSTWIhKqDowNtcYRpHuw6yBl4jslffiLPqkOo6v9A1
         zeQ9PZw9mKxCWCBFwsikUHVhePk7vXI3DBLvYqsXLTBJb+luSH7zAc6Z71yMx/4QZAVZ
         5dUSaPYQBf9Vq8r+l8uHYoNdsean/e4YY7vUnljvR/eTVxiJQWTMVfbySNXLhI7WZNhf
         702A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848243; x=1797453043;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ikzYU+tu6GwWSU8oQrFvudLQgifQP8E4YOzfI1OlC3Q=;
        b=L4jfEIlnajJE0cG24Ui0Qqlfz/dMnaa6ZKAKxRAqEfjLG2EUbe7aDM4o5mH8NAvi9U
         HUYoS9uQk6+xvxAytAGqO0MnlCkaoKt5G1bkm10DQh66Cifft84mRHgti5tOvcQ+LMDc
         /o/K6ySQjvBVxV3RwuOSXVoRUKSCdTvin3dvqK3APIrarMJypYGDnontIXQAjBxlzMsS
         dKHgc6mT2grzzWS/v/+AAAv+L1r3UXANT8Zto42k4KdBxPLW/SXXsB92SetbhfR1NOO7
         jQujI5iWbawnGUxUhz/va5RaqgQQYglzw11xrPOSwHM+njV1t7f5uLQ1Rgepc2nxqwUc
         r5eA==
X-Forwarded-Encrypted: i=1; AL+hErFMl3wqjz3mXpE28EgbBXleJjfGiGOWUjLNTyS/eH+RZjzKO646fEXixbpdI1ZkMikdka4Nyqk4GDU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jr2ydf1uLk3sC/q3SQ9FQa2lVYmc01BkC7UdMEupvn0HfUFgz
	Yrk95Fxkw5KjdCGJFXPaxth4uebXyeZiPui7CQ2C84Vsdp4OygX4jtn+UE8ju2lgUU0=
X-Gm-Gg: AZFdTZemTFqQ+bUpmdIfaHAhK990rS2zIC1Au1qY/pnGsv2kVqdtdrGgVf6NBzgPdTI
	DUyEhYve/kv0G/mOUU+n++Ce8SAiKloAGug4yn8EKk7T2PQS0cCciYvnqmO3kL0feAgFTHwsl0v
	5gvZdRjk23heouRU+Crq1IiR/nGPkjWppC1qkxdrO+Bvn1RYh3GbgMtmWwcbybvdlPnFDgw5fWP
	ga9xUo5HWYDu2yoQmkGitHCAV+uMywfXORZv4UwrBOWcGT/RUjM6y+HMfMpN0somARCbET6hdZE
	j4+zzwOqWjIxtt08AMOV1ID16hbF6o6TRM/a/VIMwASyBaEAYNJOPeM8tPhPbQbbZS+3Q1xPPAN
	XpHBdvKB8vgMqqTfhLYWzEAmfbwgQTT9ti1qnbNye120XoK/9eSZPOHpPMgswHkxztFqKu5TXsX
	sr756Sj4QFVoVBVyQSMHVMs09iOZdOoPoP7JzmHFAe1cZm87PpCzsJSxiavsljfE35SuvOT6W7Y
	tkoS8sOTsr9n+e6n1uBI0pvlq78DqEf/Yk1A14Hbzuu/41DhdxIUhTJtd/X4x4+02KFhaPiP1Xt
	0LbMf+rucx2IJ4lzIadDGPfEqBwWSivC3xN2RTrelv3ppswe
X-Received: by 2002:a05:6830:71a6:b0:863:3bec:2cdc with SMTP id 46e09a7af769-8643c4acf68mr3294606a34.27.1796848242522;
        Wed, 09 Dec 2026 12:30:42 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d951cf8sm3072147a34.12.2026.12.09.12.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:30:41 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Chuck Lever <cel@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH RFC 2/2] SUNRPC: Keep GSS requests inside the sequence
 window
Date: Wed, 09 Dec 2026 15:30:39 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <6BBC03A2-00F8-4148-A4C5-5CA9A6B60A43@hammerspace.com>
In-Reply-To: <20261208-gss-seq-span-v1-2-9bf00a000368@kernel.org>
References: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
 <20261208-gss-seq-span-v1-2-9bf00a000368@kernel.org>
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

On 8 Dec 2026, at 15:31, Chuck Lever wrote:

> +	spin_lock(&ctx->gc_seq_lock);
> +	/* An evicted entry is already off the list */
> +	if (!list_empty(&req->rq_seq_entry)) {
> +		oldest = list_is_first(&req->rq_seq_entry,
> +				       &ctx->gc_seq_unreplied);
> +		list_del_init(&req->rq_seq_entry);
> +		/* Only the oldest entry limits the next sequence number */
> +		if (oldest)
> +			rpc_wake_up(&ctx->gc_seq_waitq);
> +	}

This wakes every waiter each time the oldest entry goes. Usually that
frees one number, so the rest take gc_seq_lock, find the window still
full, and sleep again with a new timer. With a full slot table on each
of four transports that's a lot of churn per reply, and the 4.2 million
window checks in 240 seconds may be partly that. Could this wake only as
many tasks as there are free numbers, (new oldest + gc_win) - gc_seq,
with rpc_wake_up_next()? gss_evict_seqno() has the same rpc_wake_up().

> +		req->rq_seq_expires = jiffies + req->rq_timeout;

The eviction deadline is the same interval as the retransmit timer, so a
stalled oldest request becomes evictable right as its retransmission
goes out. Is that intended, or would a multiple of rq_timeout be better?

> +static void gss_restore_seqno(struct rpc_task *task)
[...]
> +	list_add_tail(&req->rq_seq_entry, &pos->rq_seq_entry);
> +	req->rq_seq_ctx = gss_get_ctx(ctx);

The restored entry keeps its old rq_seq_expires, so it can be evicted
at once. Intended?

Ben
