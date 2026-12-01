Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163728;
	b=rS5+BIQGQGSIpcCqyGdJrYG36NVkPCTQXf1JQpkDY8AOFfLQo7rocCAO2S3fi19/X1fp
	 yKGlHSZbwKILurt75llG1RANLVNiqXW63/JJWLQR9P8drhGspb9pDYdAxK2j87rgqmIzf
	 MJv0Z9pdGhLucSpMsczQ9LEeE2IYKao8No7zVVCSPW4t+R5y2wniRj+esTIm79BU3rt1w
	 nZOB20A1RWUaeAh5MI9uTjY3kPT/dgWpF99VsMAJHa9j2ZL1NhkQcLulZ+q9Od2nL6d01
	 tpBZliD9gIAGbXItXp0FGPbXV/BAKlaq7RmHPLpM24+nAHRjLqBsNkOPtMkQGC6I7LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163728;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=xYqRKAeCZ1A655vsBBG1nSY65pw/uKqjPXNk3x/pArA=;
	b=ziPzu1kF6qyqIVcHxf/u/v/I7Dkt+bjTOlqU4DbdG6JolVH9bw+zmm5Gg5aQVgoTxUcu
	 wtFn9GHCdrF23fFjRwcUYAV7Pri0j5OuMyTtZRY+xX8jxzpdzBECpgYSXMVt4P+OdSgTL
	 5ppp3cf8G7YPHsEOI0WnOY4n6+RYAxGlMRcLdd1qQMt+YZI3/u7YhWrSo2Qps/bJrlw/E
	 eeFKpoFoCR9qwINN9fLOJ7MxFBQw6b6Cmy1P4jPkGzDzb4rtNUkWP+KFejR8FBzENNvUS
	 nGRR853our4fa1J8W3JzKC9p7eMbUbS7c54zQL61kyG8uwqjUtG+FUAyxFaR7VwrvzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohGJX6vD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B21606A31A;
	Tue,  1 Dec 2026 22:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohGJX6vD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B61381F00897;
	Tue,  1 Dec 2026 22:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163728;
	bh=xYqRKAeCZ1A655vsBBG1nSY65pw/uKqjPXNk3x/pArA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ohGJX6vDpSlDhOT/Oup0MksviSdqS1lKfD08y1OSt44V/x83xvs+w99jqF7I/JrVD
	 9CXeIqGOICmc0t3pKy21goFVBcbMLGx4xvmjl2Qdkg6P17SvXMNf7mFZpq/Dqn1IL1
	 pA5V7hfokJ6LpCQYdzIgH52ViK3G6/DzD1zK7aHypeKi+BqpnoNcjk8D1oya88F7oR
	 TdmbLzl3XltkxtiJmivvqXx+Rtp4eCAcbALqtoTxrvTqd531/TYzdOw3uixwUAIEJc
	 MG/fPDiENzHHEP9+ntoYl7IGMyc8ARTCgAXnBL07MRX1y8iDasBoe+pLcv4A1hhx02
	 WryqidaxZO+jg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id EB3A0F40068;
	Tue,  1 Dec 2026 17:22:06 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Tue, 01 Dec 2026 17:22:06 -0500
X-ME-Sender: <xms:jkgPa-QHUmlgol_Rdkppik-NRqkof0j4YsgH3lHwkVLDJ2mYedJCEA>
    <xme:jkgPa-kHw2S5x64M6X33-XUKvhhZl4Bw99Oj03jXhW1EychZGaJp3R7lFXqVX7LSB
    brzoqzumg4xKZjqfpFeMK1Q1vXJ5ESwgq2fVsLz9k2TEYWWWxgbjg7Y>
X-ME-Proxy-Cause: dmFkZTE9I+tVAjppTNqtbhsAvDf4sZ7mZ2kxH1pTjncU1OVZqkEBqySSwMPGk5ILZyaYw6
    RVlbbhCt+srbiok9PDcLibSuXGkubtGymQcMzP1NWoVHcanuyPt0vPg8talqYYSU8n09Ev
    z8MNGyLhVKEf2M7W/PfJfsUoGx57S3pm+fzo6PhpphoeSe00mjVkUHa+RPFv0Wu8jX1xrQ
    UhAaLGQLlwEU7uXLw7MiqPv5KbGZtlPpbZj+MRvD6o8pzWf8UQvKFfI5SWhCnIQDx5+Cmb
    088QdNQlxRLLuIlQZQ/XyBcGmYi5xhrzXX+0xh/y9Htxq8iJ8R5rAINqa3DtKhYUjn1knH
    gFNFcgOVKWpvKVF9JX50urFqu0dHInhFRj/N7/URO/VCjdIX9MX8TfNBcmLX2f9jqrWcKZ
    ohzfZl4uY4M2fyacT3jVsoDfvF2h5IwCYh+NfnhHs26gC9LbPSeqVcXPcO27GYiS4OcNpq
    n+wKwwWV1LZ9CWNgVRkbUwJ8Mz1dssO0f1RY1CZw2yP2ZNyixsJF98e4hU097sm/+9YtP1
    atQApqUEtIC2V4a1zeJeYj6HaaVDJ1SmNNtZOG5dnPDxTHAND9W4xLTaYnXQJsj7wJF+eB
    xCzDPjW8hM5dyfeZqZKdXltaag3Nz9TSXyMq6sYEsFn0/dqHCR00iJhlIwRg
X-ME-Proxy: <xmx:jkgPa83pzXSu9hoxGWdvB59WPlEGImI9EhBMyz4poAbPYVhFka475g>
    <xmx:jkgPa_1V36enRfGxvA2okbx4TpwZ5GPvW2Qo39MSUViD1yZqnHHAHw>
    <xmx:jkgPazkKNBeoa-iZZlTAn8TUmxsKwZoJ_Ckpt0_0jzBYcGFSIQbkDg>
    <xmx:jkgPa4Mn_t653VnlgeYzBo0mQdwzrG6DmwtElk6qhdhLJyz34J7eLw>
    <xmx:jkgPay5EMexe-ZTEE1_GistZKIAXj8SmFutM4LQRV8eG0zdlp5nI2zFa>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id C572E780070; Tue,  1 Dec 2026 17:22:06 -0500 (EST)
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
Date: Tue, 01 Dec 2026 17:21:46 -0500
From: "Chuck Lever" <cel@kernel.org>
To: lixiasong1@huawei.com
Cc: trondmy@gmail.com, jlayton@kernel.org, neil@brown.name,
 okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, trondmy@kernel.org,
 anna@kernel.org, linux-nfs@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org, yuehaibing@huawei.com, zhangchangzhong@huawei.com,
 weiyongjun1@huawei.com, tmenninger@everpuredata.com, ammrat13@gmail.com,
 leon@kernel.org
Message-Id: <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
In-Reply-To: <308f5aff56453bbaaff95d79a1cd78e45f0dc93b.camel@gmail.com>
References: <20261124021842.130141-4-lixiasong1@huawei.com>
 <308f5aff56453bbaaff95d79a1cd78e45f0dc93b.camel@gmail.com>
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, 29 Nov 2026 17:13:03 -0500, Trond Myklebust wrote:
> I've kept 1/3 and 2/3 in my testing branch, but dropped this one for
> now.

With 3/3 dropped, the failed-connect underflow Tim reported on v7.4-rc3
is unfixed. An NFS/RDMA client here on v7.4-rc5 (RoCE, mlx5) hit the
same bug at boot as a KASAN use-after-free:

 BUG: KASAN: slab-use-after-free in rpcrdma_ep_put+0x1c/0x220 [rpcrdma]
 Write of size 4 at addr ff1100026d5e3400 by task kworker/u50:0/90
 Workqueue: events_dfl_long xprt_rdma_connect_worker [rpcrdma]
 Call Trace:
  rpcrdma_ep_put+0x1c/0x220 [rpcrdma]
  rpcrdma_xprt_disconnect+0xf14/0x13a0 [rpcrdma]
  xprt_rdma_connect_worker+0xc8/0x280 [rpcrdma]

 Freed by task 90 on cpu 11 at 146.297216s:
  rpcrdma_ep_put+0x1c2/0x220 [rpcrdma]
  rpcrdma_xprt_disconnect+0x1c1/0x13a0 [rpcrdma]
  xprt_rdma_connect_worker+0xc8/0x280 [rpcrdma]

The underflow is new in v7.4. Since ba88a28b47a7 ("RDMA/core: Force
disconnect if DREP and DREQ fail"), rdma_disconnect() queues a
DISCONNECTED event through cma_force_disconnect() when an ID in
RDMA_CM_CONNECT cannot send a DREQ or a DREP. A connect that fails
before ESTABLISHED leaves the ID in RDMA_CM_CONNECT. When
rpcrdma_xprt_disconnect() calls rdma_disconnect() on that ID, the
forced event reaches the DISCONNECTED arm, which drops a reference
ESTABLISHED never took. Tim's trace shows the same DISCONNECTED event
without a prior ESTABLISHED.

Ammar, Leon: is DISCONNECTED meant to reach an ID that never reported
ESTABLISHED? The description of ba88a28b47a7 covers only the
connected case.

-- 
Chuck Lever
