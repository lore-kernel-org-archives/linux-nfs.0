Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038328;
	b=OOQqYTM+7etHcdXzjLrgG4BCADNsjsHQ2Ax1fFBKf50BFhRtrqDZ13hawus9DgToIUGZ
	 kbwFuDyKwwv/kzOeY4ztvmPykot1oitP1fTWDAlV48VDO3Rs5EfaZYLXAEXWKq4YQhNMS
	 fH4s7J6idwxHpYvneqA/SpIfw0yoXlGRqFtJB1L+9JRXzNyLN7f1Teb1i+lsT0EkqDVy3
	 GgkKsB8/QNggDcQPJWrvGoxfVXhbhZogGOC/j4w/LCNezqK0coY7/eiuu4YypBnIDYzcg
	 zw4/nCgOhQvZp5Op1ZZAjwpygN+Cec8mNST4rD/jjcGaANM5s+FW36+jdrCLNSOovjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038328;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=lutyKlraC/X7ObykpY94QvZcJgvVZT5peNZPP+y8ZMc=;
	b=5tnLXYqhVhOT08VWGUhtWX/DD27dHYJ/Hn+0QlWtwNA5GCmH8FbRdOuEWbBmZzPoDzWQ
	 iHFJ38utpAJyYGD6ikZ4GiNoEBfVgVsLjktaGkuIPM2joHZaPat25IXoos/VHS8Wrp1aY
	 GPnEppuRdgthnVHdaCkeubnk1ZA5/rCZd5cc4Ex4Pch/zaJn/XchWGrKNWGRRK0KeYujJ
	 tn/QtNVT/yu9nOvghZLUSTh20QpQ25mIfDuNi9ZTb6OmendMxDBleQl5vXg6vsjjeHqgJ
	 qM4rhzq2shxK8eQdyimsz2snW8CTHNzRxOVXL0W8zmWVtw6PbSisel8M4deq7iCcYxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8PL4QpN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F335606A31A
	for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 01:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8PL4QpN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE0D1F00936;
	Sat, 12 Dec 2026 01:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797038327;
	bh=lutyKlraC/X7ObykpY94QvZcJgvVZT5peNZPP+y8ZMc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=J8PL4QpNwRxL5QiU587EFqf0HAGnaVSqfsQpK+6uOLD/P9+BARAyhajccTLMGb6/O
	 i4nZK0GJcLi3f3IAm8Az8F3oIc1TK1N8QDzchKU6lk5Bi6y+6DQ669Z/GSI58Tcc4y
	 li8c1+btGChQrDqRp/Wg34UiKhtFMRnl3ANx1OwVI7COMd0QsyeZyfQPhNXI6LShv4
	 o1WpWbBK7gMZUdY58+dqBIfUKhHR4rxc4FpAS6cvc4fgVOSfDQfwly3Jr03BgH9+qc
	 9PUaIbNqBw7agNqKnudm3p2pHKnN9RQsBD6GwuOBl8f3icXCsMdNqpOxq68SoBHCfN
	 tS1ZGyHNH2iDw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 8E965F40069;
	Fri, 11 Dec 2026 20:18:46 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 20:18:46 -0500
X-ME-Sender: <xms:9qAca7BBBIpziwxcDt1CmkZINp8OEjyjIxu_vayvQgyWf4aopM_xhw>
    <xme:9qAca8XroqCMC9JVibinDC843qiMX2GSSjox9jwOZr0yD3Xb7pbM-XqfsoslOLWHN
    M5Ozup7MZV1Q0zRLe-R9a8QJ_7y2iWriuiPrDnFAblj_AKLr_bsrlrG>
X-ME-Proxy-Cause: dmFkZTEvCA1NPyMLEFD8XIsMnbI3+rwoVIobRuetEVm6Nj9unIbjhJMOQwpoUpk1Scr8vR
    ktz3i8wOmprC6aFLFL/3tbvgMEfWhIy85wrtZgqsu8Nr4pi9YXtsw2FVJq+r8eUrb/WjHS
    KM1p4j4KmOvGQOFCjfBWXEM1OC4KQcoKeEWSB/jnIwYztW9t77ojGUADBDvvdcqXFINZ7w
    wIOAtC6eNWMNhflhbVTS1otmis8um/jGYyv0NaX7jsEA1Am3SV+W+7YpBFxhaC95EWgdZQ
    gtRPdUxIXgtu1xRHQCHV/t4ZgXyt1kdWUGZOsfFdKkbLTI/WpGDwggbcasuIqcLZP9Hgkf
    0hUVJt+dXUEoJIFYYbK8Laok4RvyKPtoExz1uRys0CPzW7tvP/uVr2x/V56v/ZKXP24LFN
    pcJc5hf8ZnJSK8PaUVCiijfwy4c4qZAvByYNvAwrNGTYVxXgafTKnbp0yasIvQnX7md7Fx
    0LIsQ8g0eiSLP77yjYm+B1A9Mp+mM/RqdF7KxVhVEubJritE//kXx8FXVqBOI385s1lIkX
    /cfg8PKQPuOI/lsbpw+IRDj17vwtTAoolWvPYu6i+SIelOybwVPswhdoCfbicvL+75M/lY
    saExbgLXMeMEOss4DQEQh7OAaF53DlXmkxhdYthx6oDkaOw7qsVkyDZQdRow
X-ME-Proxy: <xmx:9qAca2sE0r-FtyHQhZLsm_t6-tqdtn6Crz9-F4dARlg8jec7eK2TQg>
    <xmx:9qAca0xz9RyCOmtDg4lFr-p1TBZA70aeDu1sJBGOF7ucx6Ap-uTNTw>
    <xmx:9qAca5AunnKSQPcqTq2bobd7AikYyY4tC3BFkq6pXEkUghq29MZnaQ>
    <xmx:9qAcaydSH0fpnQlUeQQy0QctTSYa1Z4XylBmsIeXkbBX39rYxbvy0Q>
    <xmx:9qAcazl7IQjIlMsjVzHY_a4Zk07lwUaM4AViXrYpLWh9aUm7VCeDYpyu>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 71484780070; Fri, 11 Dec 2026 20:18:46 -0500 (EST)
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
Date: Fri, 11 Dec 2026 20:18:26 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
Message-Id: <04912b1e-0257-4255-9af2-ebc4c18196d0@app.fastmail.com>
In-Reply-To: <4bbab6112d8761469f129179da01781b9879f1b7.camel@kernel.org>
References: <20261211-svctcp-next-v5-0-32365cbd2127@kernel.org>
 <4bbab6112d8761469f129179da01781b9879f1b7.camel@kernel.org>
Subject: Re: [PATCH v5 0/3] SUNRPC: Reduce send-side lock contention for NFSD TCP
 sockets
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 11, 2026, at 7:24 PM, Jeff Layton wrote:
> On Fri, 2026-12-11 at 15:05 -0500, Chuck Lever wrote:
>> When several NFSD threads send replies on one TCP connection, the
>> threads serialize on xpt_mutex. A sender that finds the mutex held spins
>> while the owner runs, and profiling high-throughput workloads shows
>> about 15% of cycles in that spin-wait path.
>> 
>> After this series, senders queue their records on an llist, and one
>> thread, the combiner, writes every queued record to the socket.
>> XPT_SENDING replaces xpt_mutex on the TCP send path. Each record in
>> a batch except the last goes out with MSG_MORE, so a batch of small
>> replies leaves in fewer segments.
>> 
>> NFSv4.1 backchannel Calls share the connection with fore channel
>> replies. Currently bc_sendto() in xprtsock.c sends the Calls and
>> takes xpt_mutex on its own. Moving the Calls onto
>> the server's TCP send path comes first (patch 1), so the combiner
>> serializes both kinds of record. Because an rpciod worker can then
>> be the combiner, each combiner sends one batch and hands off to a
>> queued sender (patch 2).
>> 
>> Earlier postings also added a receiver kthread per connection on the
>> receive side, and a reviewer objected to the kthread. The receive
>> path now uses ->read_sock instead, merged in v7.4-rc1, and this
>> series now covers only the send side.
>> 
>> Tested against a Linux NFS client over TCP, with NFSD built with
>> KASAN, lockdep, and DEBUG_ATOMIC_SLEEP. cthon04 passed over NFSv3,
>> NFSv4.0, NFSv4.1, and NFSv4.2. A stress test ran 64 threads of
>> GETATTR, LOOKUP, READDIR, and large READ over one NFSv4.2
>> connection. During that load, writes from an NFSv3 mount drove 601
>> CB_RECALLs onto the same connection. Every READ payload verified,
>> and NFSD logged no warnings.
>> 
>> Tracing tcp_sendmsg() on the NFSD host showed about three records per
>> send batch. Backchannel Calls went out in the same batches as
>> replies, with both nfsd threads and rpciod workers acting as the
>> combiner. The record marker allocation failure paths were not
>> exercised.
>> 
>> ---
>> Changes in v5:
>> - Hold Calls on a closing transport until bc_close() (sashiko).
>> - Skip markers behind a record xdr_buf_to_bvec() rejects (sashiko).
>> - Link to v4: https://patch.msgid.link/20261209-svctcp-next-v4-0-0b62c56c01ef@kernel.org
>> 
>> Changes in v4:
>> - Disconnect the backchannel rpc_xprt on a closing svc_xprt (sashiko).
>> - Skip marker allocation once the batch cannot be sent (sashiko).
>> - Correct the retry path named in patch 1's message (sashiko).
>> - Link to v3: https://patch.msgid.link/20261207-svctcp-next-v3-0-9782b891082c@kernel.org
>> 
>> Changes in v3:
>> - Drop the receive-side patches, superseded by ->read_sock in v7.4.
>> - Drop the TCP buffer sizing patch.
>> - Drop the datagram usercopy patch from this series.
>> - Drop the XPT flag list patch, merged in v7.1.
>> - Convert the backchannel send path first, ahead of flat combining.
>> - Replace xpt_mutex on the TCP send path with an XPT_SENDING bit.
>> - Wait for the combiner without a timeout or a mutex fallback.
>> - Limit each combiner to one batch, then hand off to a waiter.
>> - Send backchannel Calls without MSG_SPLICE_PAGES.
>> - Restore MSG_MORE, with record markers allocated before any write.
>> - Link to v2: https://patch.msgid.link/20260210162025.2356389-1-cel@kernel.org
>> 
>> Changes in v2:
>> - Drop the affinity scope patch
>> - Skip user memory hardening for kernel-to-kernel copies
>> - Avoid invoking wake_up when the receive is already running
>> - Refactor svc_tcp_receiver_thread() for legibility
>> - Do not set MSG_MORE during batched sends
>> - Link to v1: https://patch.msgid.link/20260205155729.6841-1-cel@kernel.org
>> 
>> ---
>> Chuck Lever (3):
>>       SUNRPC: Send backchannel Calls through the server's TCP send path
>>       SUNRPC: Implement flat combining for TCP socket sends
>>       SUNRPC: Set MSG_MORE on all but the last record in a send batch
>> 
>>  include/linux/sunrpc/svc_xprt.h |   3 +-
>>  include/linux/sunrpc/svcsock.h  |  10 +-
>>  include/trace/events/sunrpc.h   |   1 +
>>  net/sunrpc/svcsock.c            | 398 ++++++++++++++++++++++++++++++++--------
>>  net/sunrpc/xprtsock.c           |  73 +++-----
>>  5 files changed, 363 insertions(+), 122 deletions(-)
>> ---
>> base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
>> change-id: 20261127-svctcp-next-f20668e002d1
>> 
>> Best regards,
>> --  
>> Chuck Lever <cel@kernel.org>
>
> Sashiko has some comments around performance on patch #2, but I'm
> assuming you've decided to waive those off.

Based on those comments, Claude ran some tests that showed the
sashiko-predicted performance cost did not materialize.


> Reviewed-by: Jeff Layton <jlayton@kernel.org>

Thanks!


-- 
Chuck Lever
