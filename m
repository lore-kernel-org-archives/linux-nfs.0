Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310097;
	b=sCkoD5K/ej7893US/ZAvs5nnOHE5xwLsiAXM0q+kZkUC69gwxHrlbrZJie0uRvtlW5wL
	 jSM4j0gCBIzcPUOoLZodAxg84q9+kP7oZkFmtLLSkDZjfCUS6KVyLMXl3sgsYKOEHZ9sI
	 qZWJ+QnJF8i5xu+WFQtuzNiZH422/RkB2WynuGqN0N1iWa7s19Xe/gu6LGefqgw+YJT70
	 ickB8YHCftiZ9t+aiRgVXOArTj0+lt+R0s+Z/eZfRyucD6N9U2mxCRPApg78QBzDv7055
	 FzLd4AdBx/FyO2HNqRxfdKqJOpmm/BzBjfX1NM8QPHEzVjLLajhPye0+p3zgk96488A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310097;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=9LxkV2tu5SKBBZEbUhZIZrh7Jruf6AQGZ0seeYvM+NI=;
	b=kjpmOMvP358XmW6+g3eEafKLCREOfW8pLYBI6R8bm4VX58zeaHt6WXxbHE0ctcdBUDPA
	 QbwaQwx0xDVDqWmC7x4JCWJCi88D9MrcBK2GP9LAX/Wko/0kRgJe/don2nhA0GdfRfoAL
	 tquT3IVo5fos0sHXC8eaLfqwNys9VWHtBvvjYLWja1hUr8CFr/EgkvcOlJy7a5kx+TvdV
	 niClx5LI1SuahJHZfOZHAr6B6BhXaG4ScFJW3fSr48T/GOgpiMPkdPB0N63+4XiNoQW5S
	 WPjinvyeebmn+5LcEp1toHQzzu8j8/RjWi/l+GFW0W/omCiuqp2MAP/IJUbLwmx5HdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3jqpCvh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA892606B277
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 15:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3jqpCvh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9A21F00899;
	Thu,  3 Dec 2026 15:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310096;
	bh=9LxkV2tu5SKBBZEbUhZIZrh7Jruf6AQGZ0seeYvM+NI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=R3jqpCvh8/ZXmdyMiqIJroVjOHtupeVyeTQCZ4jPr8ukQiy5EK9i+hM0ewa72H6Pq
	 z0ovTK61mxODRlnyB8EIGIRs2yZxL4eE5Tmfs/PHwO5jt2JrgemnewNCfkYZCf/B5D
	 85yGnUw/hzl4sZTvilHXq3V5kH4OUXfpNnQI+pPZ1v/a7bKfdjgmZ+xx1J1Ur+y9UY
	 Rh38m7L6R9H2bnYAguofG+B3eZi8p4dkfyynP33DueJdofB7YnGUnBvnT7fCtXEWoS
	 8awpSxtnjw+ezn7M6CLbAnXwUcUHto+RILWHEioQAlJbaUrmP5HpUgq3FRpLByjQFg
	 q0Z+s6Nz7MEAA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 2A992F40066;
	Thu,  3 Dec 2026 10:01:35 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Thu, 03 Dec 2026 10:01:35 -0500
X-ME-Sender: <xms:T4QRa1S22k59YmdJehqJegqF0uXaZS56FB5xH9Sdq-2XhImuEi4IXQ>
    <xme:T4QRa5nt7dtudLKBiurbfjP-ap7xvERTx5STDRw70XuyL7v5otZwPyMnrGxQ1zF3K
    53_INC_OR7emJcEaI0NTZ1ZFFOY4b2-jQP-SIcP_oqURL7DRQZjrl_M>
X-ME-Proxy-Cause: dmFkZTFt3DotCTOU37b6MKwfS4zTBuAqjcPBd2u7sM3v/uCyrqZmAHwjlXelbEPqFOtRDr
    +8KrlRj8tD2f1lZ4kQIM6BoTdaDxmKcMZ0GZjifQdjFR6rFW2f7LlqwnUxLw1VA0XYceJM
    g6NFyxjz0q5+qK0t0zagepk4VxlkVs53E3eA3r6E++CWZq8sX8zHJ9nyeSkZ1+iASo1cpr
    tZfgL5ZlAIHItM2Z27k3/E+OT6SfQILqK0TfoqH2Bv3FdCe6UARl1VV34XYfCj0lFkdiHR
    eGbGb2no4eeTBuTk9cUvu34yR2nPUbq6L8K5VjxSSWIhkYfgI4An8pb3K6Tcf5cUgNw+s3
    OjIBAw5qSgAU6QWRccn+FDrnbibwtrwR4602MNXY+2KHhHX2kDjUKRkPD9181Jnas4vnG/
    Js//Ag7nDeQWX60LGG25dIZVQAx8QqbJDLxaKrTYz77hgIDNYR9+tU3D5Q5/yJwRGdX2Cr
    iEhaykWNR2D7sv/yMNngkk0PuS+1i6kJUUyl42FMgLWZ1OnRn7OJD9SAVLJEphJnmtbv+4
    15BrZ0OTCfqAC8OVuf2mAmON6jp0q573nRimiipozDIqSSNv+PuB1KTCFDxt4oEoGKSwpt
    ZrQ5qVS0LTZzruqYaLuFFmMCWWjXkG8jtNZUwNarKDg7e9X0lkuOovzHO7sQ
X-ME-Proxy: <xmx:T4QRawxOYdZX6qcGhv2GFJJ22Jo1OTzCII1Pr-GpRVfU682EGOceFg>
    <xmx:T4QRa3UEEj9-UAknJEGYjnICQkeAq3VnDewFMs4g9nltRjponaMW5w>
    <xmx:T4QRa8_bpvhBToryDD3fhPZn436m7PO2FW-j1TW9aCj0lJtdA6ZHrg>
    <xmx:T4QRa6sIXsYs-ydPzRGSTzwMi3akPPHb3cMx_WvPQKr0cnKZgn_60g>
    <xmx:T4QRa827N832PRlFGTAsgWApBr-Cr3QqyujyLPSV-knZn-Kojr84RRP->
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 00375780070; Thu,  3 Dec 2026 10:01:34 -0500 (EST)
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
X-ThreadId: AmJvenj9o5N7
Date: Thu, 03 Dec 2026 10:01:14 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jiwoong Wi" <dwdnlzj@gmail.com>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, linux-nfs@vger.kernel.org,
 BoB_Tobabz <bobtobabz@gmail.com>
Message-Id: <2e83b623-8713-4dd9-9133-0a68a625e445@app.fastmail.com>
In-Reply-To: <20261202132114.31702-1-dwdnlzj@gmail.com>
References: <20261202132114.31702-1-dwdnlzj@gmail.com>
Subject: Re: [PATCH 1/2] SUNRPC: reject oversized legacy GSS init keys
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, Dec 2, 2026, at 8:21 AM, Jiwoong Wi wrote:
> rsi_request() encodes the context handle and input token as two hex
> fields in a single PAGE_SIZE upcall buffer. A key that exceeds the
> buffer cannot be delivered to the userspace GSS helper, but
> svcauth_gss_legacy_init() first copies the token and rsi_lookup()
> retains it in the cache. Distinct oversized keys can thus leave
> unserviceable cache entries and consume memory.
>
> Check the encoded key length before allocating the input token. Account
> for both "\\x" prefixes and field separators, while accepting an
> exact-fit upcall.
>
> On a 4 KiB arm64 QEMU kernel, the legacy channel accepted exact-fit
> 4096-byte upcalls for INIT and CONTINUE_INIT. In both cases, a key one
> byte over the limit was rejected before rsi_alloc() and did not reach
> the channel. No KASAN, lockdep, Oops, or panic report occurred.
>
> The vulnerability research and validation were conducted by members of
> the Tobabz team as part of the Best of the Best 15th program.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
> ---
>  net/sunrpc/auth_gss/svcauth_gss.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
>
> diff --git a/net/sunrpc/auth_gss/svcauth_gss.c 
> b/net/sunrpc/auth_gss/svcauth_gss.c
> index a7e6edbbc42c..ce84a58bb22b 100644
> --- a/net/sunrpc/auth_gss/svcauth_gss.c
> +++ b/net/sunrpc/auth_gss/svcauth_gss.c
> @@ -95,6 +95,8 @@ static int netobj_equal(struct xdr_netobj *a, struct 
> xdr_netobj *b)
> 
>  #define	RSI_HASHBITS	6
>  #define	RSI_HASHMAX	(1<<RSI_HASHBITS)
> +/* Two "\\x" prefixes and two trailing separators. */
> +#define	RSI_UPCALL_KEY_OVERHEAD	6
> 
>  struct rsi {
>  	struct cache_head	h;
> @@ -107,6 +109,14 @@ struct rsi {
>  static struct rsi *rsi_update(struct cache_detail *cd, struct rsi 
> *new, struct rsi *old);
>  static struct rsi *rsi_lookup(struct cache_detail *cd, struct rsi 
> *item);
> 
> +static bool rsi_key_too_large(unsigned int handle_len,
> +			      unsigned int token_len)
> +{
> +	unsigned int max_len = (PAGE_SIZE - RSI_UPCALL_KEY_OVERHEAD) / 2;
> +
> +	return handle_len > max_len || token_len > max_len - handle_len;
> +}
> +
>  static void rsi_free(struct rsi *rsii)
>  {
>  	kfree(rsii->in_handle.data);
> @@ -1177,6 +1187,10 @@ svcauth_gss_legacy_init(struct svc_rqst *rqstp,
>  		kfree(rsikey.in_handle.data);
>  		return SVC_DENIED;
>  	}
> +	if (rsi_key_too_large(rsikey.in_handle.len, len)) {
> +		kfree(rsikey.in_handle.data);
> +		return SVC_DENIED;
> +	}
>  	p = xdr_inline_decode(xdr, len);
>  	if (!p) {
>  		kfree(rsikey.in_handle.data);
>
> base-commit: 86df59b69d8fbacb9ba5aae22291d472f02b15a0
> -- 
> 2.50.1 (Apple Git-155)

I don't think there's anything wrong with these two patches. But I wonder
if it's time to simply remove the svcgssd code paths rather than continuing
to patch them. Distributions have largely switched to gssproxy and I'm not
aware of any specific upstream testing that is done for svcgssd.

I'll try to post a patch soon that introduces a CONFIG ifdef wrapping this
code to start the deprecation process.


-- 
Chuck Lever
