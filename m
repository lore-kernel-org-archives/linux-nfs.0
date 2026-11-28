Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890029;
	b=OiMJU4yjW4rPeWMf72d5+C17g4/mpPml7Ru5de4uFx3t7aZ+qf1w6rhA4g3PRGBMANsZ
	 Pz8+H3uoEQ6ytozQXH5dCcI3WKcIv+TbFTSUH9j8TJ4A4k5DH8lFHT7KQ8Y/EP0zfUX78
	 4a4HkfwuZ/JnsgypLLtFuAKz0WdrOrYemfAYlgo2IW9Y+W7hj5PwrSjtHH2Fk+5/tZscz
	 1IYJ6hZOwRS40lrl38Roi7TLFtNJRQDXrv8PfoBNf6LkAnnQj9Qg0C0DZv9RicOJiW1iF
	 f99CW9FS23ohPrfW12eM/459P5d/P3nMQzOUUTOvbAFvSVlnMlV/RqhQbvdkJBay5ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890029;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=EuK4zVnx9w4OmVpBjBxvE9rFXCSTHvtD2L8fUdB/A7Q=;
	b=bsRweNT8GwZIgpGxljUTQ6ZVuAMX/CskZAoT0y0gS739LA6Y/JUwH+jXYLfAljzZ4VTq
	 blXKAKigJuz5jjiOs9X2y9FtLjXQbHEXM/J2PExEqNMhJxPMZRc69rL4+DC24ME3agFIS
	 6klwq3zVOJb9GhUX2e75poizbcpbf+eZ+yJJpVkMb2xpT9MinjdAuCLd7de9YD99458mB
	 QeRC6HRdBEoDGe+Y2qbt8EK0tvNCFYWNG60VBmNq5jvQthdeGUq/+pet5gZN04Jl+cG/b
	 p4QU9UDCAESy90PRDhVqDzQNi7/dykraXwL/bjjQ4qgzTgkrIWGID7ILv7NAlaqsVqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRBOZYml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F7E606A31C;
	Sat, 28 Nov 2026 18:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRBOZYml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26DAD1F0089F;
	Sat, 28 Nov 2026 18:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795890029;
	bh=EuK4zVnx9w4OmVpBjBxvE9rFXCSTHvtD2L8fUdB/A7Q=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=JRBOZYmlzOaZDRtEVWd2LyuQaG3aq/SrKj1inp8VooJ1JoMKWIOIf13EZEQ9S/sGw
	 dPruNN/xtjSYlBMLYkiCy+IylwJLMXv5hH2GBz4+oJKPQqLdbuUiDb6k24AbS0r3tv
	 oIXY12eS+Ui53pieIITYLq5IhiSWyVOAYhkJdvOmYYPy+g7pN1aP6nHr2H02LF4Z6v
	 kGxkeELek69d9vPrAxNjz75GnjLn9aDxE9YBe5nvnwxlK5N9/uZ6WdQecHeaJ3Y7ia
	 I/3Xc6ckfGZPgSlx7zkJmc+OlyaIvPpMR2J22ayf4D16r5qP1u2vU7dg9NMzgPudkP
	 CB2t4oYToRKYg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 52ED1F40066;
	Sat, 28 Nov 2026 13:20:28 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 28 Nov 2026 13:20:28 -0500
X-ME-Sender: <xms:bBsLa4PG74yKpAcFd9aweqYf1jb-mKUyVE0jhxB3vUlJTzasEqRUDA>
    <xme:bBsLa5wLxOTyZViHr7qk_VFC-c9B5jR9KiWC4pUEG-7trd5wX5DDr1jzj4Byo3hrB
    8Li_k2-wvTX2SJIBQOqnLVLkZOLo-b8RCdmFeJzD5d9Vci6EGBMHRnA>
X-ME-Proxy-Cause: dmFkZTGlcIaZWfByKKnyZtSo4FwNUFgw64Z0kvdPrqolhjJ7DPOPWh8sdMAZkrIeeNYr93
    IADxWYNZZqIFGmI48kt2NhocqVLM5NoNtiLLB6vBw1FuiffmA9f/ZpW9Nh8XLHjKabFVKo
    19ipWyQkyn3TViqKsjnfmagpQ9nEv8SIWaPmZ93UEhOEcjHwOuBxxb45y4QD8p9pCXW/RA
    IvW6XjneZh3KWjmCQWuR4mWSZPeW2wXw5Xm6AEfdKBEaAAYu6Pf2lf0dhzXNnzzhNxW5Mb
    +jnrZ37J6OroGoZMN3RS1MtBTBwVGzpKPiK5XEkKyL0UZRIcQ6gn5CuCNtYDaiQphY8Tql
    ok6de3YqmgX69HujLk6guZIodBpQQ1FRziE6v5eMn2UYXHe7Ih4mpJWMb/s6P02SxZRSB6
    PFHBPPgp6uaexLC+KjF5eQVZ9IiGWPoS1Hjhb8gwwceDU3mO2LT6h+o9f3Xmq4LVsjJskD
    IjkTdG9Wk35mweX1Q9j6UUayl+T86YtiVQsGJM9oTwk/29WkfCy84+hSKJrsbhqtBC2bxx
    4pEI50f4g9k1apn9YiQXluBfTZMifJBIR82d623h5sLcsp0kOXXWf8MUBtuxCmyYLINH4u
    YLjkFCy5wKgi7YSrGghZXRMJT2tGPrBkEhkzJOVgtn+AMnSCcuhSAeG2F9Aw
X-ME-Proxy: <xmx:bBsLa4OOsJVBv24KE6TkGpSc9e0gquYlTygdHqnOT6rnQSzBfh9piQ>
    <xmx:bBsLa7hGxs5PVTyyArJkkBgukA7U_p06nFTYwbq7NtlO85QI1J17HA>
    <xmx:bBsLazulO2OelychvW4oR99Y78SKxIFsgPPzYveLiUH8WWB3SATjLQ>
    <xmx:bBsLa3hdsYO0S8gNTByUtV7fbJQAm7Sww9uuL5zpgytekCVg4bm4Pg>
    <xmx:bBsLaxZ0PAMEQztJqZNhBa5mEqR0mZJv-LmOIRznnhRebqlMaGXmnHc0>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 2EFF4780070; Sat, 28 Nov 2026 13:20:28 -0500 (EST)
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
X-ThreadId: A_PcbiEKUtzZ
Date: Sat, 28 Nov 2026 13:20:07 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Piyus Kedia" <piyus@iiitd.ac.in>
Cc: "Jeff Layton" <jlayton@kernel.org>, linux-nfs@vger.kernel.org,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 linux-kernel@vger.kernel.org, "Kapil Vaswani" <kapil@presceralabs.ai>
Message-Id: <ca34f8c3-292c-4c6a-974d-0ff779c83bb1@slotpi15m67>
In-Reply-To: <20261128102940.733689-1-piyus@iiitd.ac.in>
References: <20261128102940.733689-1-piyus@iiitd.ac.in>
Subject: Re: [PATCH] SUNRPC: name a listener socket before publishing its transport
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Nov 28, 2026, Piyus Kedia wrote:
> svc_addsock() hands the new transport to the service and then reads it
> back:
>
> 	svc_add_new_perm_xprt(serv, &svsk->sk_xprt);
> 	return svc_one_sock_name(svsk, name_return, len);

The reported issue is confirmed, but a few things need to change before
I can apply the fix.


> Commit ed2849d3ecfa ("sunrpc: prevent use-after-free on clearing
> XPT_BUSY") stated the rule - "when a creator clears XPT_BUSY it is
> dropping its only reference and so must not touch the xprt again" - and
> fixed svc_create_xprt() by reading the port it wanted to return before
> publishing the transport.  It only touched svc_xprt.c, so svc_addsock()
> kept its dereference-after-publication.

ed2849d3ecfa did not introduce this bug. At that commit, svc_addsock()
already called svc_xprt_received() before svc_one_sock_name(). The
svc_addsock() ordering goes back to b41b66d63c73 ("[PATCH] knfsd:
allow sockets to be passed to nfsd via 'portlist'"). Let's use that
commit for the Fixes: tag.

The fix to svc_create_xprt() in ed2849d3ecfa also did not survive.
39b553013719 ("svcrpc: share some setup of listening sockets") moved
the svc_xprt_local_port() call back after publication, and
_svc_xprt_create() still reads newxprt after svc_add_new_perm_xprt()
returns. Let's drop that part of the patch description, and add a
second patch that moves the svc_xprt_local_port() call in
_svc_xprt_create() ahead of svc_add_new_perm_xprt(), with Fixes:
39b553013719.


> +	/*
> +	 * Format the name while this thread still owns the transport
> +	 * exclusively.  svc_add_new_perm_xprt() clears XPT_BUSY, and an
> +	 * nfsd thread can then delete and free the transport before
> +	 * svc_add_new_perm_xprt() has returned.
> +	 */

One line is enough here, for example:

	/* svc_add_new_perm_xprt() drops this thread's only reference */


Lastly, svc_addsock() should not accept a stream socket that is not
listening. Can you add a third patch that fails such a socket with
-EINVAL, without a Fixes: tag?


-- 
Chuck Lever
