Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844163;
	b=bPapxBvbKjcuyX+C3bc18dcxz8I4g/qKXNQMzkVmMRpBX3ly1YTp5Mqj0Sv2HQXBX9rN
	 R+aptBhTQUzCYUUN5kjqPg0QYvngudeqRHQuOKOhPQWkwOjNH/BsP7i8RS8aVMMTIrcAp
	 49mv6Z4i2ql4xn6Yari5maJw6mnNrthZ/wEaRjvCd5z8T2bzZDgWqNTMKU2Z4PL5psutC
	 72VqHlom1VDL62ZZ33oiqdmnRA/O4Ju2Muai6dtqHwdOCNF84Ow7mlVEG2xle85fKNU2z
	 ioTr1PDH59NPoUH8PwoJoKvVbIDaxFwV/O6l+O1HjgJXhwjIskIfaxw3Y7m65HCLkKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844163;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6MDIWaIfWuytQ9N7yaTHXZ/5OZ186AnWvSNahMuMTEY=;
	b=EOMKL0AYgYd2Xx19bqpgVriZEDcFxcxvBZeFhQeSqv8euv9zC93lluMQVFGah6XtvxkB
	 sxN2alaDFQAocYoPAZmHMDOO6RiboGbxf1OJfccfUudRB/YbCXUJ3diXxGGf0Hp+clM++
	 wet6lpQkMKV3lpM8GNSiO95Bb82Refwf0s9c5jCXr8FjZ3iM/gwhWqkqf85kZYsEgnp/X
	 NUoJyVQTcK6ID1YEjIcLf2UbxwrdShUgNmN6+6YOgsV45dMChssrmufMi4w6SaVi2begU
	 0eLllq0gQpTwaGl18qMJQceub0JE3Mr/TClaYVrfTv+iHt+kbSDBx9RA2OnRwvf0B7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iz4A7pI5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69B7606A31D
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 19:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iz4A7pI5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31941F00A04;
	Wed,  9 Dec 2026 19:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844163;
	bh=6MDIWaIfWuytQ9N7yaTHXZ/5OZ186AnWvSNahMuMTEY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Iz4A7pI5q8o1HtqbQcwi0ShtfsLqteCQWS9B74ILgLwtUBKFy0MaFgPeuxess3XSv
	 ulFIc80jAp9V/wEzmQRAnKHFt/dROGWEUBCcRWCUYms0V8jU8KqR1454KivTGgAutj
	 bDqIJXmE0AGjVOn0e+PeUky++VAjvINTp+gNhv+uAuMkQGmSvPPQP/WQ7l4nndU7zu
	 lv+y0RQjYvm9VR7rrdM1bNY93Oo19CAbcmJRmDnpff1FzZx0L5e9b3APXKnxjs/50X
	 XOkunJXGaHpR+o5yMVnsPgUOjQMifTNRJpWO7aQebWEGuxF5jTDE2EsW0th9EhctiM
	 XhE87lxN/3J9w==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 24415F40067;
	Wed,  9 Dec 2026 14:22:42 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 14:22:42 -0500
X-ME-Sender: <xms:gqoZa7FFPf8e0M5KHA_r9JsJXYVJkPZV0W3hWhBOTr0WTpZKsQS_zQ>
    <xme:gqoZazKGblIVeK9DUOpzsY_9FTyuVcLhb535wyaDpzaygFZy7dYdLm3IhMbnhq2q6
    YWbeVn61lZchh-mkQgeiwSPcru_S2vggAC8tSW8NJJi2te1CJxHM836>
X-ME-Proxy-Cause: dmFkZTF163JN8g+7p19WdYb+EcsiEHf+RdkywIHotArXFbqgMdLdImYiLivDpJRcV0Z2Zl
    V63tl87uKnRAgr1SI6648hziVsCZmABWXzmYHdx8rIraHHi/1GBl2saytG8DL88CQ+/TKX
    Xm3NG5Cn1ddbsqmDTuONzW68iAQTXqiqLMSu5odCtvpuKZD28YkNqX5B4mdw8ayMFhsk11
    EXN9tqNxxrX2iDXwJ/kzwdcMNPOOLmjmuCVOuxh+3sMDuO+Mhf/xS5xG15ZHg3Seo9pyPz
    z52aHb+nFr72Aa6ZHIRoADOT0Dh4jTfiVy9Fs9j9T3NwPGELTMFuMYC25ZWQKpYOhR5ClX
    4oQqLjhNFApSmK7KFHrS4aRy7hXyGMJpbdaaXGKT9Gn++SXuYSbq5Mz79vxpS5b4uSv/8+
    /5Gy8KNiuVOf+DNJIGMUEYdfBfOUqMKe9z1Jx78vdQxQIuhMc6gLgWtE79Vl60rZuQQ2zC
    etxv4VNBtcednk1csLJs9kE9lR1jOieq+UOtro720MvnRyKZ40vQNJN6maqQ3G6BQwImYK
    kQoQgjWYOSLs0DaM0hWy8cyMNJltJ/jMkgkFJyfMbH6gyVR5yDCI+l+vtEGOT0qfJWe4ur
    wkJOxsKqBg+WCtLExSBmEIIY2K4tbpPrNJ5lFuJ2TWoh7hUP/6wUUhsGHhZg
X-ME-Proxy: <xmx:gqoZa2kCV1_1sf5Sk1Jht6EGJqM68aOCU6Wy7V6Lbn1DnF_ZzcxryQ>
    <xmx:gqoZaw5edzv0C7gXmKx-QONDykgOhdDRaNXXLj7vRcHTKGVgI0K8UA>
    <xmx:gqoZa_R3WcURcy7r8IoBgwF3QTx8CQFRtCNes83F8i0eR2hIMyCh1g>
    <xmx:gqoZa2zCz25Him8SgcyAa7UyCpIZ88RvRxsPz1VXjHzrcYj7DqCdkg>
    <xmx:gqoZa_o4c067La-8sLrbNBlooXquyayWn3i5jezoHEia5ECemeKyTXCT>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id F100D780070; Wed,  9 Dec 2026 14:22:41 -0500 (EST)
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
Date: Wed, 09 Dec 2026 14:22:21 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jiwoong Wi" <dwdnlzj@gmail.com>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>
Cc: "Trond Myklebust" <trondmy@kernel.org>,
 "Anna Schumaker" <anna@kernel.org>, linux-nfs@vger.kernel.org,
 BoB_Tobabz <bobtobabz@gmail.com>
Message-Id: <2876c9d2-6ee5-4c6f-b996-c18fc1083b7e@app.fastmail.com>
In-Reply-To: <2e83b623-8713-4dd9-9133-0a68a625e445@app.fastmail.com>
References: <20261202132114.31702-1-dwdnlzj@gmail.com>
 <2e83b623-8713-4dd9-9133-0a68a625e445@app.fastmail.com>
Subject: Re: [PATCH 1/2] SUNRPC: reject oversized legacy GSS init keys
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, Dec 3, 2026, at 10:01 AM, Chuck Lever wrote:
> On Wed, Dec 2, 2026, at 8:21 AM, Jiwoong Wi wrote:
>> rsi_request() encodes the context handle and input token as two hex
>> fields in a single PAGE_SIZE upcall buffer. A key that exceeds the
>> buffer cannot be delivered to the userspace GSS helper, but
>> svcauth_gss_legacy_init() first copies the token and rsi_lookup()
>> retains it in the cache. Distinct oversized keys can thus leave
>> unserviceable cache entries and consume memory.
>>
>> Check the encoded key length before allocating the input token. Account
>> for both "\\x" prefixes and field separators, while accepting an
>> exact-fit upcall.
>>
>> On a 4 KiB arm64 QEMU kernel, the legacy channel accepted exact-fit
>> 4096-byte upcalls for INIT and CONTINUE_INIT. In both cases, a key one
>> byte over the limit was rejected before rsi_alloc() and did not reach
>> the channel. No KASAN, lockdep, Oops, or panic report occurred.
>>
>> The vulnerability research and validation were conducted by members of
>> the Tobabz team as part of the Best of the Best 15th program.
>>
>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
>> Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
>> ---
>>  net/sunrpc/auth_gss/svcauth_gss.c | 14 ++++++++++++++
>>  1 file changed, 14 insertions(+)
>>
>> diff --git a/net/sunrpc/auth_gss/svcauth_gss.c 
>> b/net/sunrpc/auth_gss/svcauth_gss.c
>> index a7e6edbbc42c..ce84a58bb22b 100644
>> --- a/net/sunrpc/auth_gss/svcauth_gss.c
>> +++ b/net/sunrpc/auth_gss/svcauth_gss.c
>> @@ -95,6 +95,8 @@ static int netobj_equal(struct xdr_netobj *a, struct 
>> xdr_netobj *b)
>> 
>>  #define	RSI_HASHBITS	6
>>  #define	RSI_HASHMAX	(1<<RSI_HASHBITS)
>> +/* Two "\\x" prefixes and two trailing separators. */
>> +#define	RSI_UPCALL_KEY_OVERHEAD	6
>> 
>>  struct rsi {
>>  	struct cache_head	h;
>> @@ -107,6 +109,14 @@ struct rsi {
>>  static struct rsi *rsi_update(struct cache_detail *cd, struct rsi 
>> *new, struct rsi *old);
>>  static struct rsi *rsi_lookup(struct cache_detail *cd, struct rsi 
>> *item);
>> 
>> +static bool rsi_key_too_large(unsigned int handle_len,
>> +			      unsigned int token_len)
>> +{
>> +	unsigned int max_len = (PAGE_SIZE - RSI_UPCALL_KEY_OVERHEAD) / 2;
>> +
>> +	return handle_len > max_len || token_len > max_len - handle_len;
>> +}
>> +
>>  static void rsi_free(struct rsi *rsii)
>>  {
>>  	kfree(rsii->in_handle.data);
>> @@ -1177,6 +1187,10 @@ svcauth_gss_legacy_init(struct svc_rqst *rqstp,
>>  		kfree(rsikey.in_handle.data);
>>  		return SVC_DENIED;
>>  	}
>> +	if (rsi_key_too_large(rsikey.in_handle.len, len)) {
>> +		kfree(rsikey.in_handle.data);
>> +		return SVC_DENIED;
>> +	}
>>  	p = xdr_inline_decode(xdr, len);
>>  	if (!p) {
>>  		kfree(rsikey.in_handle.data);
>>
>> base-commit: 86df59b69d8fbacb9ba5aae22291d472f02b15a0
>> -- 
>> 2.50.1 (Apple Git-155)
>
> I don't think there's anything wrong with these two patches. But I wonder
> if it's time to simply remove the svcgssd code paths rather than continuing
> to patch them. Distributions have largely switched to gssproxy and I'm not
> aware of any specific upstream testing that is done for svcgssd.
>
> I'll try to post a patch soon that introduces a CONFIG ifdef wrapping this
> code to start the deprecation process.

A patch to start deprecating the legacy rpc.svcgssd upcall mechanism was
posted here yesterday and merged today. 

I don't see a reason to make any more changes to code that is essentially
dead, so I've marked 1/2 and 2/2 in Jiwoong's series "Rejected" in
patchwork.


-- 
Chuck Lever
