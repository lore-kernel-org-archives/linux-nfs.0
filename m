Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180574;
	b=FgCQ1Brwa3i0WpBRrpENSvFZwDvfc5BxOWNkIon9b3hXXcR1M9+fqLvaWe1VvKTnglu9
	 UBTMiifYOsbJzNE2wzPUlpab1xYkOE6/tmCWsCOHKwgI9Y5/uYP+UrOLR2RKaBhN07rSH
	 6FSkXOewaqh2m8KUwosD0aT4PN9EcTU0dcsBPp0GUyKMP9jc2qgFwyz3bkgwXdTr4K/jq
	 g5Z/msZ5SAUeN2VQBEuCH/ma/LJeX/1lAXrb9L/I3WqzHcxlvfFE9Gyti8gj6nl9aD7Xs
	 iFXVTIHF4ovPIye7byhP6V4j1Q5UKPJjmEOoSbED260SHYxXivPzDWF7m2LltbkAqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180574;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=XSySGcDphTszgGRxJ1DjhmOyF5jfgQGFnCF6g513d+w=;
	b=AKPwYYiYeTRdYTHT/KNuJynmPYi185E9tThfJdchZUx4fQjXB+/nHR9vVfxYQzQdGuA3
	 50XjUfdq21qcKIedUt1ELETyMQwngAr4hTRsgEEp6GfKAy5PSiauwl2b/05tOCwASTFGw
	 L2q7o4JSfiptxDCPrmtzjJFGyqMQlCaIH3OxKT1HBKq6LuV2ZT873Rx/Wm8EYzs+VnD5w
	 U6UwW8vMkQMVmBNhTKkFtE43s3LaPqTkhQ/DiDK3xA+EinG82vbb2epa0p5o+XubpzzoJ
	 e8GmuaVuU5np4ounVJQMHbapdVg3y+eZBvJ1p0AUh/L0q2em/j7RojkYsWv3tuz3Quw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWOQK0YO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5ADE606A32C
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 16:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWOQK0YO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1E21F01565;
	Sun, 13 Dec 2026 16:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180573;
	bh=XSySGcDphTszgGRxJ1DjhmOyF5jfgQGFnCF6g513d+w=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=LWOQK0YOyduPPydWfprMAL2TiHJzaC7BUCSo6PRrg/id6hOuVbO31dND/XIX0KukJ
	 Jkd1oSR1u+EmAkWM7JzGdB0ZERIO8D5uGQ/GpAZg/Odf7w2hDc5QbryoMH8Swx+7ae
	 3eFZlZCJCH3Z39QPHsMiyuwlY0cDcNqxWKmSkigGhK8FkyPWL+jn2xh+LGBMKCqVqK
	 3y1jbn2FvCQ/REixlRkzWlL5tOxZrOVKAkMneQAPNraGMKs2RCg1+ChdoHQKU+VvGU
	 M8XDVlqKq7dAA/qVW2ofNxQjexuo+1kwP9I4cOpVLq5sPiV5BfhCetjIHJuGKrDja0
	 ojNS1ZgR7rdqg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 6A73CF40066;
	Sun, 13 Dec 2026 11:49:32 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sun, 13 Dec 2026 11:49:32 -0500
X-ME-Sender: <xms:nMweawibghZk5OkhrfiSiJZj9MeVItdFA8xLt7wLMqUE_7GLVdxCBA>
    <xme:nMweaz0G1KN7FFH5kX4SRoTdUJfoFyzhy6c39qJBoK9AJTRdj3d6FgF_K0Ghoau-6
    PojXZIfGSSERvrEQhCDge6kqr7x9sCVP1O_smUswOmMp9pgb8ut_S_u>
X-ME-Proxy-Cause: dmFkZTECvagBVUBrcg68lmwkckGJb5HJA3e5SI6wJcbO82PTdSIh3AbCUSledPczshojBh
    KLbI0PE+TYNBs21FEWRopz6/OykrIcsj1ySGgHu9s4ITReSFDfgTx1UzZFQaEop4Yp1us1
    Zox2Nt9RVbaiu0UsyucSQd2emXdnGlyFis2Prpf81NRe/q5BK9d1GM40pMJJN8PXSIEJdr
    8mYTgmAHMqLsatcsLxrV4GIfiz9jC2gPHExyfLn/tCmKJrBnJqbeRwfkb6W3d1LWDDfJfj
    KnDQQcVwED92LjOOjbgCpP1NUPph3t7JWQF9o56En1LLcfe37YQ+vZ7z53r7Iu6siM6akZ
    8ZBD0ey6ppwz2qAKk3pQwH9efqpTpxlMXVIsXC+bj+jk4x4QjvdaIJA3eQppVyOg4gImkT
    WI8/bngO2Yyzbky8AGy6XPVoMFH7+Ojc5BG5WGe48IouNcy8PKQjkzOxpJyct2bKlhcnNn
    BfVqzpRLMheAFHJauAmxZvilIE5NCGf4t1IZ5wNmp7EyK5yyezKOypNBVvNFDQzjmC1f52
    tQ6htuu5do8YD9gjNSyQjFkRUh1QwzXpOonvjJWoNbwotpJQWxPeDNvK8qunVLcPeYQkx9
    g/Ig0L3CTmfobAkhJFP9cnX83vIpOryiImCP+vno2bNm9DQIDEYoUg7TGEIg
X-ME-Proxy: <xmx:nMwea6Ol_gcr1FVc9FfNy30u68KzlcGaJklRPjyyMGAgDoQmOEsHiA>
    <xmx:nMwea-9vgxXlSlFMlFSkIjlO5ZPKBoAkvEJcMjp9yeCgsJWj8wZbVA>
    <xmx:nMwea8HLm0WDZ4r46i6Rdq-qe__ZpVnuOqXCy1AWK_laM1WAkkKjsg>
    <xmx:nMwea9g3w5JpFgRtyJY7Fg2RpHoJWQZzkd6wLfO386ACk1K3lBqXvg>
    <xmx:nMweaxuZ5TVZ9D0UW6jwxmj8GrIZeZTBwG1cwdu1kMqE5nMfzuxPLUs5>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4B9E6780070; Sun, 13 Dec 2026 11:49:32 -0500 (EST)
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
X-ThreadId: AREctHaunoS3
Date: Sun, 13 Dec 2026 11:49:11 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Andrew Stellman" <bugs@stellman-greene.com>,
 "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Message-Id: <f5d60ea9-406d-4d12-9c48-91559061cd3f@app.fastmail.com>
In-Reply-To: <20261213063056.29646-1-bugs@stellman-greene.com>
References: <20261213063056.29646-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] SUNRPC: Advance cache readers past oversized upcalls
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sun, Dec 13, 2026, at 1:30 AM, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
>
> When cache_request() returns -E2BIG for an oversized RPCSEC_GSS INIT
> token, cache_read() returns the error without advancing rp->next_seqno.
> Subsequent reads keep returning the same error even if there are other
> upcalls waiting on the channel. Advance rp->next_seqno before returning
> -E2BIG, as cache_read() already does for -EAGAIN.
>
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
>
> Fixes: 0c217d5066c8 ("SUNRPC: improve error response to over-size gss 
> credential")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on nfsd-next 73e7992fe523 in arm64 QEMU with KASAN: after a
> 2300-byte token, the next read returned E2BIG before the fix and the
> queued upcall after it.
>
> A reproducer is available on request.
>
>  net/sunrpc/cache.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/net/sunrpc/cache.c b/net/sunrpc/cache.c
> index 871ba9562684..f51eb8485045 100644
> --- a/net/sunrpc/cache.c
> +++ b/net/sunrpc/cache.c
> @@ -867,8 +867,10 @@ static ssize_t cache_read(struct file *filp, char 
> __user *buf, size_t count,
> 
>  	if (rq->len == 0) {
>  		err = cache_request(cd, rq);
> -		if (err < 0)
> +		if (err < 0) {
> +			rp->next_seqno = rq->seqno + 1;
>  			goto out;
> +		}
>  		rq->len = err;
>  	}
> 
> -- 
> 2.53.0

We recently decided to begin the deprecation of rpc.svcgssd support in the
kernel, since most everyone has converted to gssproxy. I'm inclined to not
apply this change for that reason.


-- 
Chuck Lever
