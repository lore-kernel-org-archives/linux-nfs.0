Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854461;
	b=VyA7qEHeqKxYgCs70/Pr+M9K39spLxpohonkMl0xvy+BamI5q4OQzlNSIgYF0FLlaQyI
	 velFbOptGSQIyuMi8RFaKK69JF3eSEFHqsg+B7fTlmw2OyBJQg/R7ws7lU27lnMcd7+sT
	 DFoaCCB1Ef/B4KpUizUs1Ua80Gvp9iA4kyu6ryryW8jPix9mTkSt2cCHtovlohTdrSX/f
	 q/R1AJQJwcQpE15+e2QmQ6SDFp6ac+oVDNamCBgH1CrtPnfphqfNhfskNjrRfl4Dyd0YB
	 CcFPe2s49HbJknmgqeQQAS1dci/dqEP5y4GcWApE/dER+8l38nbk/+/JBa0d4l5uUpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=Ca/+jpRjPnNd4dMfajETxz2E/GivcinsubbshU/0nZI=;
	b=IFhBepdOMd+0/i0D1KVq9Oox0vSUH408ZUiyanFAjLO8PwnVD0ljleuGF/frqYNj5Qbm
	 X2dtCxsn1YJSvgENb+hadmAzhLUX4qZv/G8E4BECo1X+2kArlJtQSgzbiN4VGzKJ8Rd+k
	 vstVFQKK2AFhHJR1FgrOlTAVWVibbzN1QJD6IE/sHba/t8vFxd1QvKiuCQaXIhrIgUL17
	 AAoENTeCxGd3m4JyZ288DA65P5ZwuAEI8PS1Nd5wpCR1nOZ/jBIz0O0bCXeCNxfflFwjo
	 /vVPVciA8IdRyklPpUs03K/hYACOPO5oSvvywZooO9qSgw/I1C3v9Qd0yUmjakuum0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=PJZDFv5m;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF73606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 22:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=PJZDFv5m
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8633b750a19so645642a34.2
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 14:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796854459; x=1797459259; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ca/+jpRjPnNd4dMfajETxz2E/GivcinsubbshU/0nZI=;
        b=PJZDFv5mvXeNflXRaa3maTIyu7FXA3fCZj9cdN7JgV8/YbqIVcLRhUMdXjx4NnikSr
         Br6c3KgrNimREdfMwSKU1O/Dif9Xz/l5YbA2zqnynggTHxpafX4XnpyUB+z2zpGIWgYw
         TZ6rsvuJLhQQUVDlvLhB9NUnOQW4ivXaAZ8RlkIKlEcfP70Ipl5uM+4HqnV+YdhGgCiE
         znqbyCDlahrQu1NDx5PfxmRwvv2fbaqegHMTFVAOHHTnB6q6hq8fu4vubM/CWqwIDYkj
         dP0Rh88LPdqu9saCwXkmKU9jQZzq+eyVNuHlrTJjrqZqlVeYD/Zq/aMufSEWEBFqcY+b
         VoIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854459; x=1797459259;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ca/+jpRjPnNd4dMfajETxz2E/GivcinsubbshU/0nZI=;
        b=Xiv2pIbSTfAGRKrUt+CzfA15FUAzC8atpJBuztcIAXvmoAskCGmeh6wJ9HmsWsFi89
         1UYnQZcMpGCJZ5E5AakWTdx4XmKLSr0nX+VnOssOq/jAdaY8GqF8BAv4hVW+IqZ3V7wv
         1BR6e5jVgOa1x4LusXWzQT7fJ283sU+WA4Z9Fxyc5oUHU+NiyUWd0cSihNNX/ZPV9/a8
         djTCfy1l7vUUlhW7dT4EXMaXiVkeuhpFK/fJBheZPq0g+5J6fhgPt6MndErdSn/qp7uo
         OFSFPWBHTzu7bL6mNprw7A01oKHxbDd5fwYWGlcDsZr+Y0fz3Dn8wE2W8WO9xgBBJPRU
         CnAA==
X-Forwarded-Encrypted: i=1; AL+hErGa2XTt8tqWXqWmowBhebzYYeHpfZKYRDhv51MAPsjxdli12xFl/9nyJn+rybTtlTTVFuK1cVQlqFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RGnLDhJPGgYnfFrHwoEaQp61RWmI/d3uDnqqCH7kdH8Wm+/m9
	rqK+jhKc6UtEcVLZsLlMLdYOiUQviq9erCrm1R5wzaklq5TjHpCw1bfLB+7ludxUkwQ=
X-Gm-Gg: AZFdTZempt6psb3WP6hDCGpuWMd85UgoeG3NkQd0L8irpsMfCha8tUw1MZYJCxo4zKL
	o+Oof+vY3ogB85VAUaZXZFNfY5PwS+Q5NDPT6wtmbixo70cKiKikFb8VvC1sZokmP4gW5rZb9E8
	RIB5HVA3YpcH8rUFCVnk8aqRMac7/hg4lRtIUFni2vRH9Zu451ClK3RCteYCVyG6A1ThYFdHyNz
	QVGbzYuIyKMvNHvstCZlhKGdQzKCItfeliHNiei2h+uhdQ7zLlaeWJ0Kft/1FBxLQ/6IAi4lpve
	k45iNdA+j2OUkUwW6A4t2hWpmAiyhNQN40uRYNgO0D9NFodCWOKCPHUUWt6kgzc39Ry6ho/O2Zi
	loCQ/9g7jQUcPLjPajrsNRZHfhitmb4EVzfFe+yhSvRTlEldbAoB2tpa3IUZ1di6hBL6GA65hlW
	OLLQbyeGn5zDw7trIgKc4BuqW7rZfb9xnHJwrdD27VVyLiUcxo1kNIurCtw6w5UjEMegNy7iIdF
	a8klf/U+YoCyNIKH/ha+7VllXtXwMEjkYmd4YMpKnVpYYqCS5vROkTayt3APwYOkNkJxjbImd6B
	o9lSS9oIGPTH5QshqjHIRM6yDPUWS4TkJ/z9vnN86z7iu7dX
X-Received: by 2002:a05:6830:6743:b0:864:3c99:e2ee with SMTP id 46e09a7af769-8643c99e81cmr3108519a34.4.1796854459507;
        Wed, 09 Dec 2026 14:14:19 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55d5b2sm3752413a34.1.2026.12.09.14.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:14:19 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Chuck Lever <cel@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH RFC 0/2] SUNRPC: Hold GSS Calls until the sequence window
 has room
Date: Wed, 09 Dec 2026 17:14:17 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <B03E4CFE-9162-4AA1-AE10-98ABA5098278@hammerspace.com>
In-Reply-To: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
References: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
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

> An RPCSEC_GSS service is required to silently discard a request whose
> sequence number has fallen below its sequence window (see RFC 2203
> Section 5.3.3.1). NFSD additionally closes the connection because
> several existing client implementations rely on that signal to
> detect the lost message.
>
> The Linux RPC client assigns the GSS sequence number when it encodes
> a Call. Later Calls can transmit ahead of an earlier Call, so a busy
> krb5p mount (especially with nconnect) regularly sends requests that
> NFSD needs to drop. Connection loss has its risks, and this behavior
> makes such loss frequent.
>
> Once this series is applied, the Linux client blocks when the next
> GSS sequence number to be assigned would exceed the lowest sequence
> number that is still pending. This approach completely addresses the
> under-run.
>
> Since this fix sits in the client's encode path, I'd like to know
> whether this is a sensible general approach.
>
> The GSS sequence number cannot be chosen at transmit time because
> the GSS checksum or wrap token computed during encoding covers that
> number. Instead, call_encode() now waits until the next number is
> within the sequence window of the oldest number on the GSS context
> still awaiting a reply. Every GSS Call gains a new sleep point, soft
> ones included. A waiting task gives back its congestion credit so
> the request holding the oldest number can still transmit.
>
> The wait is bounded by the retransmit timeout of the request holding
> the oldest number. Past that deadline, gss_reserve_seqno() stops
> tracking the number. A copy of that request already in flight can
> still arrive below the window, and NFSD then closes the connection.
>
> The GSS context now embeds an rpc_wait_queue whose tasks sleep with a
> timeout. rpc_destroy_wait_queue() can sleep, so the context has to be
> freed in process context rather than from an RCU callback (patch 1).
>
> This series is independent of "SUNRPC: Fix a stale RPC GSS Reply
> match and two decode bugs", which fixes EIO failures that follow the
> disconnects. Both series add fields at the same spot in struct
> rpc_rqst, so whichever applies second needs a trivial merge conflict
> resolution.
>
> https://patch.msgid.link/20261205-gss-stale-reply-v2-0-c9e745261524@kernel.org
>
> Tested with krb5p and nconnect=4 against NFSD on v7.4-rc5, with an
> earlier version of the gss-stale-reply series applied underneath. In a
> 240 second run, none of 4.2 million window checks asked for a
> re-encode, and no request timed out. The v7.4-rc6 rebase posted here
> has been build-tested only.
>
> ---
Pretty nice - I sent these two patches through the wash with agents, and
thought about some alternatives, but I think its a good idea to do this.

I can't see any major problems with this approach, though there might be
other things we can do to help.

For both:
Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>

Ben
