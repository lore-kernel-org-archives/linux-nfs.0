Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842013;
	b=1XIj18E1goxQ4nA4pf0TbY8xvVOcjsm0g+bSryaonIvl+deNpdMLMWQq+tSTMgfyKhiq
	 p7UXBhzDb9pTshb59zhhO/YSBO8pElVxKBD/2MdC6vB49FHwOD7BQCH80QUEK1HKiz8TB
	 46HiJ1m+0EaNNgc2uWVAk4IVosR19ZJTXyv7A/KhCq2Dn+jzVZMVZEAh1sZyH2VlysBN5
	 pmAJ0hzoD9XH9/vU5lbJO97HWtBwk7ECFtUS+jaHac+zWn6DgvLEEKpFEoqdCk5IibSRp
	 rXJDYVhIUdfIcZRV7I1eAISQngxBT3+VcfZl7YSNJgXvoWPfM9zHaruqwI77Lrd8fjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842013;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=rQVRNcDeTN1s//GX0sYrPlfgZthtONlelvcSGHi/gC4=;
	b=GqPqLQjFCIjpuZYpFa8d7/HLBmaZc8mnPYi7JPEDZoRWDQXffE8lP0L0cn+Dcd7udZfZ
	 0bpQxgnEn+euR1QUWtHrk8cIBgmhWYqvIDPGyT85MmMapsWmlOhcfifCld55hm8MfvOf+
	 Qq6HrZGk0M/xr8UJ2jiHb6LczvQZ3KiAKBD2qFKgDtxwyOXqmaVKXJCep6JMs0AL79yYr
	 HTnZUPmSskvUMY2cOvXeJlNtNAz2wUL/QHlLD8hGaJpxd6gDdxZ/uV0G1IKmWpXieXMKx
	 LxNc+X2BbH0gbXhE5/oIURXUDmB0zcAVmicqav1zL17JeSgVnsdOvMeQXxO+WYKrT5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVVDH4oa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D012E606A31F;
	Fri,  1 Jan 2027 22:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVVDH4oa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9681F000CA;
	Fri,  1 Jan 2027 22:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798842013;
	bh=rQVRNcDeTN1s//GX0sYrPlfgZthtONlelvcSGHi/gC4=;
	h=Date:From:To:In-Reply-To:References:Subject;
	b=oVVDH4oadYlFpJNxMdKVwrS2xsXhuiOqZr+210igecrktB7fot8vCCFeAkgNYuzF8
	 2R7lZ+X/AZ8VAMlJ76nUT4b8RcCYjuHN8+hxRE2927LcQ62zOB778x9E9iDnKbtCC/
	 G5o8/1Me+ixX5Ye2KSsVsMGJymJPjcDqh5mpUqqav76thj4OQg8yB9OJtjOZA6d9Qq
	 YXuTCBEvimbgN3zpqBSvS1BeIiD94wfMWPnYGRATRYemS1MXF0KDSrClCzt5dqyttI
	 mlV3UdvnA2YP65BC+hRan70NSNbt5mTjv2e2BnWafzDeDMS5YEI/1Zi0FhwPSv6TTV
	 YeKx/hjeI5YlQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 81198F40066;
	Fri,  1 Jan 2027 17:20:12 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 01 Jan 2027 17:20:12 -0500
X-ME-Sender: <xms:nCY4ayQMV785Nlh7Aesni15o2KY43QXLXLBkksUNZ09zgrcqaHm9KA>
    <xme:nCY4aylXt_GZ-Ibs6V7VrL5lW1fdxClEnkTmBRZhRLgh9enhNvdrypGf7HNdZlSE0
    MDXIVtB4Ra2EWEmAoQ3Vs7rRgQuzWj1MQoDmoHDRj63XAwuAi17VA>
X-ME-Proxy-Cause: dmFkZTE7tqqBl6BX5ViLhr17QKK1IVA3XpCJeuLh4iCdt2oY/9gCsmKNyU+eFp5V7osxG5
    hbqJbF1Ns5cRgDDyg69MuLfTvx7mpQu+XayESvpXhEyurdRtLZznMoKyOagBF2WuD5m+58
    FK4vujFCEnuss01VNW098gcSbGhRe5svfGB5C2NTDP1wWpRnjO8YiXOHjFCDpz0ZGUNs3V
    Fafo+1fZ6i0qOZQMMv78mnh83QBuuY572vL1whb4/nNBm2SiEKriZowwwKNSV0qYSB1S1u
    AHXXwdOTsrNA9GtCMJ21HkPIVTFG44eRr/8HJekl5EusSbI//MUIWNj2G9vggURYaAd8lP
    2xcCgqyP+0CbrRCnkTCwkDyP/jm8ztStQIazwV8NdbpaAGe8nh4VFkM6s8O0kcTEWAFAQ+
    yiKyrf1KRRJ3uZrZW9vkXvoAWPWsXOriZx2olqaJCe/UVPJm1bbHbINFzZfMnYqQPQbPJf
    30UZOhHmBGI05fXazwCUpayKP3k5hado9vVPVmPxVC+DgSb/OB2zUPp3McGOM8GUfShhvV
    PN57LXHDDGDDnSGnl1cbRLdcwmIEkKnS7c8HnbowYQbbsQbEDoRJV9lsq4d2cuJleTRyQP
    bLf0xjUxutJR/GKA30h2NItuZySueOKPrt9neY0uuw7C7sQ9asj4o0q6xF2g
X-ME-Proxy: <xmx:nCY4axl6D0-fVJRR9Cc6vgiLKy8QT-Ycp4I4nYZ4C-ovlP4ZFgvZIQ>
    <xmx:nCY4axJe7WtuEQvBKFzW8r_RYFwM-fYAxr50svAmPp_GyiW9Z5M8EA>
    <xmx:nCY4a2zswWanHQXKzgnrIb1FyxuLyiXuz8ntpA9SV1m163Fw5ev3iQ>
    <xmx:nCY4a5upXEiMKLNBNPY0Jpq4HbcbBFQjxPSl3P6rTLE2Qf5vpHeNQg>
    <xmx:nCY4a1uBNwkbI9NoNLZRMa5gZdqwPsINQgdNxPOedRJniOYgCjaCu8Xb>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 631C57839AC; Fri,  1 Jan 2027 17:20:12 -0500 (EST)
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
X-ThreadId: AOz4iAFdOcjo
Date: Fri, 01 Jan 2027 17:19:52 -0500
From: "Chuck Lever" <cel@kernel.org>
To: sashiko-reviews@lists.linux.dev, linux-nfs@vger.kernel.org
Message-Id: <9f7b70c4-c8ec-4a3d-a311-517830ee85d9@app.fastmail.com>
In-Reply-To: <sashiko-outbox-295035@kernel.org>
References: <20261231-intake-v3-0-c2bdf11f6013@kernel.org>
 <20261231-intake-v3-2-c2bdf11f6013@kernel.org>
 <sashiko-outbox-295035@kernel.org>
Subject: Re: [PATCH v3 2/2] SUNRPC: Protect svcsock socket callbacks with RCU
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



On Fri, Jan 1, 2027, at 4:25 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] sunrpc: O(N) sequential synchronize_rcu() calls during
>   multi-listener teardown
> --
>
> commit 0f9251b2ce6a82a99f65c1b1055d6c7e5b27043e
> Author: Chuck Lever <cel@kernel.org>
>
> SUNRPC: Protect svcsock socket callbacks with RCU
>
> This commit protects sk_user_data accesses in the svcsock socket callb=
acks
> with RCU and waits for an RCU grace period in svc_sock_detach() and wh=
en
> detaching TCP listeners in svc_tcp_sock_detach().
>
>> diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
>> index 48c4c0ad720e8..fd98f057fa63c 100644
>> --- a/net/sunrpc/svcsock.c
>> +++ b/net/sunrpc/svcsock.c
>
> [ ... ]
>
>> @@ -1768,15 +1778,10 @@ static struct svc_xprt *svc_create_socket(str=
uct svc_serv *serv,
>>  static void svc_sock_detach(struct svc_xprt *xprt)
>>  {
>>  	struct svc_sock *svsk =3D container_of(xprt, struct svc_sock, sk_xp=
rt);
>> -	struct sock *sk =3D svsk->sk_sk;
>> =20
>> -	/* put back the old socket callbacks */
>> -	lock_sock(sk);
>> -	sk->sk_state_change =3D svsk->sk_ostate;
>> -	sk->sk_data_ready =3D svsk->sk_odata;
>> -	sk->sk_write_space =3D svsk->sk_owspace;
>> -	sk->sk_user_data =3D NULL;
>> -	release_sock(sk);
>> +	svc_sock_reset_callbacks(svsk);
>> +	/* Wait for callbacks that have already loaded sk_user_data. */
>> +	synchronize_rcu();
>>  }
>> =20
>>  /*
>> @@ -1788,9 +1793,16 @@ static void svc_tcp_sock_detach(struct svc_xpr=
t *xprt)
>> =20
>>  	tls_handshake_close(svsk->sk_sock);
>> =20
>> -	svc_sock_detach(xprt);
>> +	svc_sock_reset_callbacks(svsk);
>> =20
>> -	if (!test_bit(XPT_LISTENER, &xprt->xpt_flags)) {
>> +	if (test_bit(XPT_LISTENER, &xprt->xpt_flags)) {
>> +		/*
>> +		 * tcp_child_process() invokes a listener's sk_data_ready
>> +		 * without the listener's socket lock, so lock_sock() does
>> +		 * not exclude that call.
>> +		 */
>> +		synchronize_rcu();
>> +	} else {
>>  		svc_tcp_clear_pages(svsk);
>>  		kernel_sock_shutdown(svsk->sk_sock, SHUT_RDWR);
>>  	}
>
> [Severity: Medium]
> Can calling synchronize_rcu() per transport turn multi-listener teardo=
wn into
> N sequential RCU grace periods?
>
> svc_xprt_destroy_all() -> svc_clean_up_xprts() calls svc_delete_xprt()=
 ->
> xpo_detach() sequentially for each transport.  In nfsd_nl_listener_set=
_doit(),
> removing a listener tears down all configured listeners (up to
> NFSD_NL_LISTENER_MAX, 1024) under nn->nfsd_mutex, waiting a full grace=
 period
> for each UDP socket and TCP listener.
>
> The same per-transport wait happens under the global nlmsvc_mutex in
> lockd_down(), and when the single shared lockd kthread closes listener=
s via
> svc_handle_xprt() -> svc_delete_xprt(), stalling NLM servicing for oth=
er
> active network namespaces.
>
> Could teardown instead defer freeing via call_rcu(), or detach callbac=
ks
> across all closing transports first and share a single synchronize_rcu=
()?
>
> --=20
> Sashiko AI review =C2=B7=20
> https://sashiko.dev/#/patchset/20261231-intake-v3-0-c2bdf11f6013@kerne=
l.org?part=3D2

This finding has come up several times from other reviewers. It's a
legitimate and interesting question, so I'd like to respond "on the
record."

The answer to "Can calling synchronize_rcu() per transport turn tear-
down into N sequential grace periods" is "Yes, it can". That's why the
series cover letter mentions the (slight) increase in NFSD shutdown
time.

While developing this series I prototyped a mechanism for handling
transport tear down in parallel, but ran into a number of corner cases
that began to make the mechanism complicated and unwieldy.

The only transports that are subject to the grace period are TCP
listeners and UDP sockets. Accepted TCP connections are not subject to
the new grace period, and neither are RDMA endpoints. Thus the number
of transports to tear down is not likely to be a significant number.

I decided to defer tear-down parallelism until there is evidence that
longer mean NFSD shutdown time is a real problem.


--=20
Chuck Lever
