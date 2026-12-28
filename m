Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467218;
	b=gA96WuCA2O3+Vp7oj2CcwEnX1mnvQi89ajj7saK1IwskvKxPOBkDpkwU5HmzRRHNPIGC
	 AmL8RT7i0hfyJvXbdosknOMmhrvLYN369jXRIbMry25tK7afz/aHVbaGECyM7feT+yWNZ
	 gIYF3UwZCw+HtvF8/0eetiIZBN2TnFmN1C7N5AiO4F3qhzL+nUNGhO8SfKxqiKuZPp7Lq
	 FwHaRRT2Ygs7RgmwyDHrzCMdYk7X5Eam7zmr8kl5zlsiJM6ufb5b2N4Aq9aYgD5XpFAQj
	 Ipdj7vWLvJiyy7ea3fvtSStt/SLCD9kujCzCEpG6X1KtWd0MLDr33sHlt/NkY+RgP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467218;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=w5kPzi/RHe50uAHM5pyZ/mD6t9fIPE4KTwY2fUvAie4=;
	b=u3qdt1J3VYqR+gxEbjyGd6RRHDeAFO6QcNzeY3ORawMdVVUWE1lw5RLNPdwa9tpi9bQY
	 Km/mJnxA1ajh8keR3SgIW8ES3tw6E7hkrh7XEG8NDHIcfA7UV+z1Qi+AfUcanMz2qUTDx
	 ah787xrEHDCzX5VXo0G8tYclF2xgAkqR+TNXdq2qA6ZuFjrSoEgMeGx1lf0/fGl5oRhji
	 M+YBzV1yqR+ZNhAy86NJ15NP/qfGgSST1V1Y4yBYsJ+ajLVt7y6hL9tGUeYyh6hm7ZucH
	 WvvxIqShAL2DEBLt5Ykl/2/Vns+9AmIZxyU3bDGUW4XO2sRRPgVY0B+9nSXXygp4DAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvCiwA3Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D379606A683
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 14:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvCiwA3Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE811F000DB;
	Mon, 28 Dec 2026 14:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467217;
	bh=w5kPzi/RHe50uAHM5pyZ/mD6t9fIPE4KTwY2fUvAie4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=MvCiwA3QfdmN1FTSsjU6EGomeQ7jknF/a17cE7e5r+pAHZIiahhz4xyUTKh1GYhXj
	 TN60u1ln/llMGoGHmuP+714hmug6bHe1TFI9MEfltxAHJUNFdk27yUAmVehVHgNCtZ
	 bWna3J4Xcr62Kk4IdSseVQmzCo6DoCwwjFLJxhO+FeX9cvg24VGqat8b/zql/OdrQF
	 X//GmL++dM3HNTenSMGZ6R/YaKnQaC/hqjaX18SgkTXrsRlNP3NOA74f8fDXaGcTkI
	 UM6Zg1kYEg+2KSKtw2vnFlxOPVt/1TGZ2H5sDe9FTKZcb/4lJogunbBKn3kFeOctz8
	 W7wwwX8DFdSPA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 06ACDF40066;
	Mon, 28 Dec 2026 09:13:36 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Mon, 28 Dec 2026 09:13:37 -0500
X-ME-Sender: <xms:kG4yaw7nZXygCGtBWjkf6QN0gULXorngJ9XGMuKuZFBwZySpuZhspQ>
    <xme:kG4ya8vIcIUsJVw_hECgvYGEDgunotyuDmlAC1ajlKYSlifekc9G4MtpMaVsZ7KSG
    myXty1Ea9WIOrE1o0PwXi7PSivZFbjxGZHtKt-OnAe9B3rpvsMGC1da>
X-ME-Proxy-Cause: dmFkZTGTsMpltZDYb4sfb+CkipKScE3w2gKvKInQ0Epawd/WGjn/yFIdNhP2p6SIBkPDCZ
    CM/rD6FQrTgDkY4J/SuaPnYqY0fy2Tzr/B1AHek6mhZW5584P4tR2eEfY0PPoMpkVCpFRV
    /vncnbWCuC3LxhFuyiGyF+DC3keqvm23Qhy22QZFV0jCluOYs8embiAPbn09gTnk+n/380
    jZxf2AjFiohqbz4E0Yy1GYx5pvXP/6XnRK3KTe/skzdyjrAGk3vCr4F65lfKUPp1+G6KED
    ifNwN9fRzzFUQgLqBZlfPGrQTcBOEqt+AqJz47ySKggtRJS1iyPSDdyDrWlyWQ4FuPwWpj
    AGIptt5WWeJ4+983kQ2j45xmSwJUbOg9B8y8R9lN+AsHPJHLNwfIc8L3BLkGneBQBtkQqw
    Bwa2x6JyhTWz8o3Wzh5FisK4KgpKyDDnQpcXqwqHf7Bnw0M0w3dcPrPYT3XNS8C9ReCW1D
    Wn7102Ln/ff3b2hWce29uj4hS1K1a+Zrq3VHZFHFCEzOiAUgkSK9bCKPrVTjrYIOgjco+D
    7lavA0TYkPW7EiqLY8oEcB0VZNcT2hLpUCJwENsi90UYqhL+FMyI5BmFwQyi/bXF2wIR5l
    JIXKI15hFYwKCxccmTTAC/2A9hJrY68HWGfWjfDn8y5ywt+/p2DomIft8e1A
X-ME-Proxy: <xmx:kG4ya-7YiXtcLK--HMeWvl50Z3f9oYsZcO22LoiwvjTaa8rzsXHvMw>
    <xmx:kG4yaz4vt7LcPpGsCXhXraI_RDap5mCS6c9ok7HufwztqUs7hJg5gA>
    <xmx:kG4ya_ohXIB_ZRQkoOJQYUCnj3ZnHZ-xJe51jETqtvDrmWZiH0cwsA>
    <xmx:kG4ya8Pz7L4tzMlIuQBkE84kq_PplwClIn1ksuUOPvLhY_Rjy67o2g>
    <xmx:kG4ya_3QxoZ31ogR_KMMe3Io08Z5KbmxoSuYxCqAq_rsxrGDSjsM03D5>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id D66DD78356C; Mon, 28 Dec 2026 09:13:36 -0500 (EST)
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
X-ThreadId: ANdAdJ1AtwOw
Date: Mon, 28 Dec 2026 09:13:16 -0500
From: "Chuck Lever" <cel@kernel.org>
To: dangyuyan <dangyuyan0427@gmail.com>, "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <5b0c908d-b711-4f99-a98f-caa16d0b114b@app.fastmail.com>
In-Reply-To: <20261228025706.1990-1-2020212063001@cuc.edu.cn>
References: <20261228025706.1990-1-2020212063001@cuc.edu.cn>
Subject: Re: [BUG] nfsd: user-triggerable WARN_ONCE in nfsd_nl_listener_set_doit() on
 duplicate NFSD_A_SERVER_SOCK_ADDR
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Sun, Dec 27, 2026, at 9:57 PM, dangyuyan wrote:
> From: Yuyan Dang <dangyuyan0427@gmail.com>
>
> Hi NFSD maintainers,
>
> While fuzzing the nfsd generic netlink interface on Linux 7.3.10, I found a
> deterministic user-triggerable WARN_ONCE() in nfsd_nl_listener_set_doit()
> (which panics systems running with panic_on_warn=1).
>
> Root Cause
> ==========
> In fs/nfsd/nfsctl.c, nfsd_nl_listener_set_doit() handles listener removal by
> setting `delete = true` when any existing listener is absent from the new
> NFSD_A_SERVER_SOCK_ADDR list, destroying all remaining listeners via
> svc_xprt_destroy_all(), and then iterating over the user-supplied attributes
> to recreate them:
>
>     if (delete)
>         svc_xprt_destroy_all(serv, net, false);
>
>     nlmsg_for_each_attr_type(attr, NFSD_A_SERVER_SOCK_ADDR, info->nlhdr,
>                              GENL_HDRLEN, rem) {
>         ...
>         xprt = svc_find_listener(serv, xcl_name, net, sa);
>         if (xprt) {
>             if (delete)
>                 WARN_ONCE(1, "Transport type=%s already exists\n",
>                           xcl_name);
>             svc_xprt_put(xprt);
>             continue;
>         }
>         ret = svc_xprt_create_from_sa(serv, xcl_name, net, sa, flags,
>                                       current_cred());
>
> Because userspace is allowed to include duplicate NFSD_A_SERVER_SOCK_ADDR
> entries (same transport name and sockaddr) in a single NFSD_CMD_LISTENER_SET
> message:
> 1. The first entry creates the listener via svc_xprt_create_from_sa().
> 2. The second identical entry in the same message finds the listener that
>    was just created via svc_find_listener().
> 3. Since `delete` is still true, it hits:
>    WARN_ONCE(1, "Transport type=%s already exists\n", xcl_name).
>
> The WARN_ONCE was introduced in commit 61b490d48618 ("nfsd: fix management
> of listener transports") assuming no listener could already exist after
> svc_xprt_destroy_all(), without accounting for duplicate attributes within
> the same netlink message.

There are two reasons this is a low severity issue:

1. The only user that can trigger this issue is root.

2. Documentation/process/coding-style.rst:1256 has a section titled "Do not
worry about panic_on_warn users". It says whoever enables panic_on_warn "has
explicitly asked the kernel to crash if a WARN*() fires, and such users must
be prepared to deal with the consequences." The panic in this report is self-
inflicted.

But I agree that the WARN here seems like a loose end that should be cleaned
up. Jeff, thoughts?


-- 
Chuck Lever
