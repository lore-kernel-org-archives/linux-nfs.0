Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221061;
	b=NZHYyAT80J4121NC23SVwpgxe29b9+olctpR3epOMoR3dQ+tIEr1E/peCbuxpBcoTaId
	 y0zBYlojrTgb9FUslQWSu4doLg1FK3hVer3hzf1SvZAeIP/cFrcAuzDHkDGy54zZSiiAW
	 Ji0tnaEqqWTVX6ehA25j0kJYTWy/Iu4dWTN4EzG+/Po+D12zs+Tw4Ul060kvJVbZE88Z7
	 AWagDj1u81oy3Qybav9wrx7jKtpmw+DQh9ES9cgPcNkqTneZmONxKN4wh4TQNHeVGkeKD
	 pHLYpuRhIuq6z+K8xXwMEwYu+nacBSvQ00e6b83KM6UWo1jBNGouXUYiiSngOz1+bgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221061;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=oW5SF3Yox9XZxyA7zMVW9mpdibcJtvJbVaRJ3IzWZB0=;
	b=fW10xBLFw68xJzV/OH5ZUxhGKWuoVQKgNZ3MJvZfPbFcfPFoVl8kYsZRDRyamVR33NbO
	 1p1JwkGFkcXc2Ig+SYGibucwhWRHHu8itYVGbUUEloKGvREmgNSzzZIqclMlInGLS0W0N
	 liQ4MlOH3fGmdcF1qYt5EL67LRLnBbDR15PV+CiDGJhVflLQBA8tZ3CGXpUSGGpj5S5ex
	 wAz5J60RxeWVcUwPQP9ZmpTylr8XxKIZa48VdsWPd6wJj/gyG21glEtZtmuzqdecxpvU5
	 0w6Ds115OM2Q2jWz34002tK8chlTXaPYEH8ZG/jisxXKJACiEpF9zGIvpGYszylINAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsWSm9sR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614AA606A330
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 14:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FsWSm9sR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD45A1F00919;
	Wed,  2 Dec 2026 14:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221060;
	bh=oW5SF3Yox9XZxyA7zMVW9mpdibcJtvJbVaRJ3IzWZB0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=FsWSm9sR0k6WMphZVUMp09b0W4VnqcM7D9zUAf2eSh9jLUvWXh6wYwlGV9nr1FTvT
	 lrrLKeG7kMTy/Dj8X2OnT8g5byAGtQ8ApuX1OxFedwHViuM1qI1hJH4OYX7oKf6kqV
	 y5Ql0s+uul40r3Fnl+INaw6eQSTmOR/LQ66V7V/5IgCXzakxXiOyw0Nwq8YyP+jj2B
	 mPFVbUHdIfzetWmkeOfdGdfmECwe7uw6XmWIz8Ggm+E09byW4V2e54Q80KbX2DtoGG
	 FSBvTuDrgd2N1p892/89YBZ3forznIt4jx/7Uchf88nh76N7RF9qZtAOEQaCzvcO65
	 tJcaefC0wJ+SA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 1F121F40066;
	Wed,  2 Dec 2026 09:17:39 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 09:17:39 -0500
X-ME-Sender: <xms:gygQa5HApexFeNfjEuDcEMxGVW5yfgVw_Rj3Q-LXs9sp_5bPYe7DUw>
    <xme:gygQa5IX0MxcMNy60_aRmFxFnlJDxjD717KJs4Lp5u1bUlgaSteSmPbAKO4aLosll
    uwom-zHq6RN0WErdox5PQ04fXMSuvlSxmtVfIxQCmPRw6VD-qQF9_N0>
X-ME-Proxy-Cause: dmFkZTEUOz9wRu/oOf3W1Wny+MEdCtQPKZlv2Ny0RVl7B54JXsNybkuB8MxpIkNtPPqK9H
    qZvOOU5gEI5OP0IDI9ENDP+LfL/GhJYHf81qAj7cvrZgNOl5l4LSQqxDKechJ4LJnMbinA
    C71rF4s2QYy23SkjHWHis0Ma9ZsqcNAd6gV7BjniVXfUDEMJkNb77iBwhW6QvAlzSnbVDy
    lLdOnH0eMdQL3P2Vk9PoyY+zNYyMyhWwM7JXoSY4Tg/9vurlpWxvbqglZiWJfQm3qsx3Bc
    jmTjjcfOjnGTFtHaF85p9xU1aJqwOa7A9qzgsf52KQhlXsdBGvw47R67JmYlvKHIlJjIIx
    NClC5GmlCQDP019xTAFXxwtge3/WRXJHDDuUeusSlc1qqCdlsIj6qWQTbpaMer63YJFRh3
    wCtVeU7osQqQVFQNfzzTzI15RfDLqxcNgBYxwWBfaurF9nMv10kaxfKVSlH96lWV9Q70lE
    y+9P+DJDdvgVtc1752lQ03Rr9X++mW9qu3CVFKp7Kvu5YgFxZw4pA2qYowDUKt1iIq8yha
    NASW6acmVUj9ayijWxubBXyEPmJsmmf7t8/QQPXsl78tKQzvnM10fNMGyTIhI1szn0vdFv
    na9jT8/nDw124b2k5XbaUkjkByFIZmpJUgFgIbLApEV7Z6zmbtKof8ZW/qXw
X-ME-Proxy: <xmx:gygQa0KP3f9x7S2P6MusDjSqjq4EX7pV3kV9EYMkGPP5emZCKc6quQ>
    <xmx:gygQayg1VqBRI8qofPJibwNuJasuk9GVa0_C-JOf7uu597F1SEguow>
    <xmx:gygQawtLwuSnIV34JAp4J_w7pJxwrPjbsBBQUasBN0KhsJItKDp0VQ>
    <xmx:gygQa0hspW4ws7g9MQhgeHcTv9rOEzEy0xHuHwpfdwrIURQRgdydDw>
    <xmx:gygQazfs4QeSluA12-bjDGWtcfGI-oum1D9qv4LRGknbsCpb2bS8ycg7>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id DE594780075; Wed,  2 Dec 2026 09:17:38 -0500 (EST)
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
X-ThreadId: A_umGGPHPaig
Date: Wed, 02 Dec 2026 09:17:18 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Stefan Metzmacher" <metze@samba.org>,
 "Ammar Ratnani" <ammrat13@gmail.com>, "Li Xiasong" <lixiasong1@huawei.com>
Cc: "Trond Myklebust" <trondmy@gmail.com>, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>,
 linux-nfs@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org, yuehaibing@huawei.com, zhangchangzhong@huawei.com,
 weiyongjun1@huawei.com, "Tim Menninger" <tmenninger@everpuredata.com>,
 "Leon Romanovsky" <leon@kernel.org>, linux-cifs@vger.kernel.org
Message-Id: <426096d5-42e7-4b67-9e85-f4da470d0a4f@app.fastmail.com>
In-Reply-To: <a200a36d-0fe2-48ed-83bf-8d3ff558f7f7@samba.org>
References: <20261124021842.130141-4-lixiasong1@huawei.com>
 <308f5aff56453bbaaff95d79a1cd78e45f0dc93b.camel@gmail.com>
 <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
 <f491838c-f364-41a3-b886-ec75d281bf03@gmail.com>
 <a200a36d-0fe2-48ed-83bf-8d3ff558f7f7@samba.org>
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, Dec 2, 2026, at 6:11 AM, Stefan Metzmacher wrote:
> Am 02.12.26 um 09:16 schrieb Ammar Ratnani:
>>> Ammar, Leon: is DISCONNECTED meant to reach an ID that never reported
>>> ESTABLISHED? The description of ba88a28b47a7 covers only the
>>> connected case.
>> 
>> I can say what was going through my head when I wrote the code in Commit
>> ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ fail"). I
>> assumed that anyone calling rdma_disconnect() on a connected RDMA ID
>> would be prepared for the disconnect to actually happen, and thus would
>> be prepared to handle an RDMA_CM_EVENT_DISCONNECTED. I thought that
>> checking that the current state is RDMA_CM_CONNECT would be a sufficient
>> guard. I did not consider IDs that never reported ESTABLISHED, to answer
>> your question, Chuck.
>> 
>> I'd also like to point out that the reason ba88a28b47a7 exists is
>> because smbdirect_socket_destroy_sync() waited for the event, and would
>> hang if it never came. I see that the wait was removed in Commit
>> 4ca76b89917a ("smb: smbdirect: don't wait for RDMA_CM_EVENT_DISCONNECTED
>> in smbdirect_socket_destroy_sync()"). Perhaps it would be safe to revert
>> ba88a28b47a7 altogether? Perhaps that wouldn't be correct though, since
>> then the event could get dropped.

> I don't think a revert is right. For an established connection the
> DREQ and the DREP also fail if the link is down or the address was
> removed, and without ba88a28b47a7 the ID stays in RDMA_CM_CONNECT and
> the consumer never gets an event. smbdirect doesn't wait for it anymore
> since 4ca76b89917a, but other consumers rely on it.

I disagree: I think a revert now is correct. There is clearly a regression
in v7.4-rc for RPC/RDMA and it is already late in the -rc window.

But then ba88a28b47a7 should be resubmitted for the next merge window with
the RPC/RDMA regression addressed properly, to address Metz's concerns.


-- 
Chuck Lever
