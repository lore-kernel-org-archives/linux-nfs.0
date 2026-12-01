Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136543;
	b=D/K3xGMJKNMszej51GrUqvKYgWDNhKtRhkFNOMcqYG56cnOO+rPM1TLRzkJzyOz55j8H
	 ettuXeWQs8sXBfJzpU4fiq4rEI0Llb0i196eNRdlrTOsTMDOEG+9xu5e9Rsk2w2CP9T+8
	 1dgpf5DpR0ITTmLv8JJx1A5ml8EmRizC05k9hEuthFATNWqNk7WTpuxiPp9ra1tWxzbyC
	 biakMywSI+Y7P1aTPD3amItxgT9StjIx7SKthObHZFh6kj37a8dw4Dyn/p6Yo0vj9rm+z
	 S1GxcIp0eoOfNdgzzpjdSQi1JgWdaO69HSZ1yQHZBoKIf4OFnM+JB4b0Xvc1R6DNolg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136543;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=2hGrzEMLBdmV9mqkft1FFd8/I+j8Nqm+HudsWTTdD9Y=;
	b=PjPK5G905F6O69g6bAbAquB21r3YYJz3Q0FKMCefVVMP5ow1fXT0uD9JjGsdzrwKj9Ow
	 qAB21ea3QZr/DNgzcjibcTk2k/tUa06Tp8IJm5DfwVJ6u4FBXRcUrKU8LNeC6HxBT/hVT
	 7ip7y3Dnpn/oYrMtjXDftSjdJnTo+qgLg28l4XKzUCaaSk6lmByJDwhsGJtpaC2HNaCeH
	 BqzEjYln490lliOaCKsIAzFmo+hsZU46FRaWasoXXpJS3CfWg1QwVIvzFtMY2MeRKZZP6
	 6pvwHvQDhnw+qb1+NwnzV6r1FfbRy30YHDZYWeDv7ip1CvXYMcQ7ST+XG2N8C0/IrlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaS8QIQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E255B606A31A
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 14:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaS8QIQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C821F00925;
	Tue,  1 Dec 2026 14:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136542;
	bh=2hGrzEMLBdmV9mqkft1FFd8/I+j8Nqm+HudsWTTdD9Y=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=eaS8QIQ18l+4a/L8A8AOOiHSEWcz2zDXhIoMnHgyAcqgzy2aLtJNMShA4rD31DOWy
	 EqIxbftn+lG/gcfua0Bh9qRIEEt0x18CoLWDUbmkT2uInPzAkIJ8zv0UxTWU1Oe/Sp
	 PcaD96i+21tlT2lOMBKNHrFOJgrfXjg5rCmhzZB84QXHCcR0NM/OmB7jaOvLUV9pYj
	 Ojew31LSVlZ9OoFxe+GXX2TWoBXlUrWF++jIwLuDpG9iWeRT0K42qyJ7LCBHEJCS6P
	 Jpq7MJmZseG4mgZfQ+74ywZRxFZCTcLlbKa68Aw+mJN1lv/rEJ2ymsXjBhl4Nf2a9G
	 LEHOhyiwF7Z4w==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 2F4C5F4006D;
	Tue,  1 Dec 2026 09:49:01 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Tue, 01 Dec 2026 09:49:01 -0500
X-ME-Sender: <xms:Xd4OaxsKwPeB4vHylMEFKzikx1moRWUGNtHtc3yri4Xoi_oQ8hHKzw>
    <xme:Xd4Oa1RjS5zA9MagX6aNRAB72Qm_zyXdadUppi09oRAywGPAuRH5X178NYIv00n4Q
    Xfjg2dW0oVQYruE0iL5Ck9ayJsB4smvt62Y4ZZPkyuF9heZrwk0Io4->
X-ME-Proxy-Cause: dmFkZTFiLtkHGG+1JxJb7wM+y3iDUhWtapjXowiy5U4zexdgGhwU6ECvEu2+dtsjnqTMD3
    NjOTfH7MlEBlFlp/4vSnGUth2wJ/6VsjK96PvQVNtMb/HhqOuJ7YlTXZJRcgup3kbMKM+O
    4B+K/FG1+VVUyJFgAKZZ/x1TFFNjcQIzVZW5QT+Hg4KP+HeWc5B38AUVdMdCZ9PIhxoC6K
    XmuTG5bpx6gjBV8mAZfdvbJqTFGLm0cu8DpEf2/Vjrr3cDiNmQAmW0twjx5IlOATI0/YTy
    dgnL5bAVla7mys5wAZNZw0EBe16t4CVV0Nue5XztH0XFdzzPl4rQK+8Dc7mamq8Kl4UDRY
    sBEV+pDu/Sq9ArJ9LwJPPRwJvxV0rQPj0XINoKhqniTuFp14vhr+se/ql1PUiX86hLQuCF
    KV4Z+SJu1m58KBE8iuwlyqOm3i61I3XYgUwlnY+EzocQCPYBb2srRoh16SDubJ/RN1xEea
    3hJPyG0EJoIKqVBjS/W4wr9s5XwsOSHif1JapSHjIIB1D1ORWcvXDHZSPuANvrUOo3Yj7S
    oLO+iEqyuQ6kbvc5cVEozFPYMDb06kc4Or1cfnsjt770wMdol4PF+grb9JrA2K8OsRva+Q
    6GCsmTIOaEBX+YV3a8YRyBFkv0MkHqJzIhcSDGfmpuHCiSFoZ2vbsyzGQUAA
X-ME-Proxy: <xmx:Xd4Oa5XVFf72g9oIeG63_aQ8rciSgM8gNkmTBZPUrgTLYckJ-JKgwg>
    <xmx:Xd4Oa3bcq8HLs0lGadCbh8T2gxSKC15F0XvEaJ7MLLwEDOo2vn-FjQ>
    <xmx:Xd4Oa_0XSBzWnZVVMs7T_XIYI-1dK3fFmZ1_knIJKCMKkNVoQxpPyQ>
    <xmx:Xd4Oa5jSEaLjXbPvw3tm042UYL_wZNteUm21pl6Yq3AR4vsfPHTz2A>
    <xmx:Xd4OazZO1oBqwb6Nxzj0GXu2dZik3z7csQ6s7lPdMcXHiwZAKqzoqBKZ>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 14807780070; Tue,  1 Dec 2026 09:49:01 -0500 (EST)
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
X-ThreadId: AkK9xiJcrb7R
Date: Tue, 01 Dec 2026 09:48:39 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Rida Shamasneh" <ridahani@gmail.com>,
 "Calum Mackay" <calum.mackay@cdmnet.org>, "Jeff Layton" <jlayton@kernel.org>
Cc: linux-nfs@vger.kernel.org
Message-Id: <e3e8abb9-caa1-432a-ad3f-335106fce817@app.fastmail.com>
In-Reply-To: <525d6d4a-f015-415a-a4b9-9ffdbb8966be@app.fastmail.com>
References: 
 <CANkg2rNRVyYLYLaVnCz75nYvC0DAKrphNazX1Asacf8MuBnxAg@mail.gmail.com>
 <525d6d4a-f015-415a-a4b9-9ffdbb8966be@app.fastmail.com>
Subject: Re: RFC: RPC-over-RDMA client transport for pynfs (testserver.py --rdma)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Tue, Nov 24, 2026, at 10:43 AM, Chuck Lever wrote:
> [ Corrected Calum's email address ]
>
> On Mon, Nov 23, 2026, at 4:08 PM, Rida Shamasneh wrote:
>> Hi Calum,
>>
>> (Resending in plain text: my first copy was rejected by the list for
>> having an HTML part.)
>>
>> I've added an RPC-over-RDMA (RFC 8166) client transport to pynfs, so the
>> NFSv4.1/4.2 tests can be run against a server over RDMA:
>>
>>     ./testserver.py --rdma SERVER[:PORT]/PATH <tests>
>>
>> Before I clean it up for submission, I'd like to know whether you would
>> be interested in having this upstream, and how you would like it split.
>>
>> WHY
>> pynfs can only exercise a server over TCP today, so the RDMA transport
>> code of a server (svcrdma in nfsd, for one) gets none of the
>> protocol-level coverage the tests give it over TCP. This runs the same
>> tests over RDMA, including chunks, the backchannel (RFC 8167) and the
>> connection setup (RFC 8797).
>>
>> WHERE
>> https://github.com/RidaShamasneh/pynfs/tree/add_rdma
>> 17 commits on top of master, about 3,000 lines added: ~1,200 for the
>> transport (rpc/rdma.py, rpc/rdma_verbs.py), ~1,350 of unit tests
>> (nfs4.1/rdmatests), ~150 of README (nfs4.1/README, "RPC over RDMA"),
>> and the rest glue in nfs4client.py, nfs4lib.py, rpc.py, testserver.py
>> and environment.py.
>>
>> WHAT IT DOES
>> - Pure Python and no new dependency: it talks to librdmacm and
>>   libibverbs through ctypes, loaded when the first RDMA connection is
>>   made. TCP behaviour is unchanged (apart from the logging fix below).
>> - The inline size is negotiated with the RFC 8797 private data (4 KB
>>   with nfsd, 1 KB otherwise).
>> - Read, Write and Reply chunks. The Reply chunk is sized per call from
>>   the session's maximum response size and a bound on the COMPOUND's
>>   reply. READ data goes in a Write chunk. The data of a big WRITE is
>>   sent from the caller's own memory with a Read chunk at its position,
>>   so nothing of it is copied in Python.
>> - The backchannel works over the same connection, with separate forward
>>   and backward credits.
>> - A lost connection fails the waiting calls at once, instead of leaving
>>   them to pynfs's 300 s timeout.
>>
>> TESTING
>> Against a Linux nfsd 5.15 over soft-RoCE (rxe), the pass/fail results
>> over RDMA are identical to TCP, test for test, as NFSv4.2 sessions
>> (testserver.py's default minorversion) and, for the 179-test subset, as
>> NFSv4.1 sessions too. That subset is what I used as a regression
>> (exchange_id, create_session, sequence, open, rename, file, dir and
>> others). The remaining groups (copy, xattr, deleg, pnfs, flex and
>> others) and courteous/callback were run as NFSv4.2 and also match TCP.
>> The failures are ones nfsd also has over TCP. The reboot group has not
>> been run over RDMA. The transport has 80 unit tests of its own (from
>> nfs4.1: python3 -m unittest discover -s rdmatests -t .); about half of
>> them need no server.
>>
>> NOT COVERED / LIMITATIONS
>> - Only tried against nfsd 5.15 over soft-RoCE: no iWARP, real hardware,
>>   other servers or RPCSEC_GSS.
>> - Client side only, and NFSv4.1/4.2 only (nfs4.0, nfs3client, the proxy
>>   and the data server are not wired).
>> - No reconnect: a lost connection stays lost.
>> - Some of it is nfsd-specific (5.15 wants the Reply chunk to cover the
>>   whole reply even with a Write chunk, and mishandles a Write list with
>>   more than one chunk). It is documented in the README.
>
> Fwiw, I'm interested in seeing pynfs get RDMA capabilities. Or, as the
> kids say these days: +1

I've spoken with Calum about this privately, and he has signed off on
moving RPC/RDMA forward if we can. We still have a backlog of a few
previously-posted patches which need to be put into a fresh pynfs
release first.

I'm working on improvements to svcrdma (the kernel SunRPC implementation
of RPC/RDMA). It will be great to have scaffolding to build corner case
testing onto.


-- 
Chuck Lever
