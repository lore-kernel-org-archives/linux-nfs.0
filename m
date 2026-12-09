Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853969;
	b=nfYPTOh1PzlGHsW9g1aEPA421/RtQ3BZX8zIS4tZ3J9Pjg4SoOGVLiq8WWpCnVn3S5c3
	 PqfoXm2O9iRAvxy/JktuUB3JFHHz6yIrev6HuJghgPWHFDS9ROuqTbxWivKJna3uihTLI
	 O9rLafIk3bH/ZyoSLyHUQ4ZSpa7VCb8ouxSIfLoPvzrXUyQS1AH/kfGZFOEYdq97DRic1
	 bqla/EB9VSZCvUbis9/Jto4WAWjNW1CAtGuwLntrT0PTaLKY1laUQlhEgQ7i0hWuMJ794
	 ZFVutCjlMsLGwR3MrbZzJBZA5cZ/RtLgYdjv+5g1qbiZpzikBPkyxn+igWfvsDBlUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m6gM/RazIdLf5PrxFqx16hfpaJXwAVm+hza52bKcH0M=;
	b=KxYpgWOsUg0mfd9EirmkQI+Kr7lWuXjIgxpp6YlFCm+Q0gkXdw+zuY1D7dhIFJUrReM3
	 ZJg7UvZwI0G59c7f4J0BahYBLnmCXhIBBi42BTBlvmaTalFjbDlE3mwo9ByaP9JUs2L5L
	 7vr405MVfl5H21iyXV+yeqh7/ioIQKdbn7NwlRaULg1ec5HUzS4HWHG0vUS/Ate3ZAkLq
	 hpProRyCPeGPVuUlugJhcsUKrhAR0JPrZDdmd235JrJjRymlizwUNc10UDOiKzFShsaUM
	 ZYrGalY2jxbI60RZDg6jxx2F9stuGRdo6GJzikR+nh+GAWR3T3L2T0h1GZBjJToXYQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhWQCCSY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32875606A31A;
	Wed,  9 Dec 2026 22:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhWQCCSY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C19D1F0092B;
	Wed,  9 Dec 2026 22:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853969;
	bh=m6gM/RazIdLf5PrxFqx16hfpaJXwAVm+hza52bKcH0M=;
	h=From:To:Cc:Subject:Date;
	b=XhWQCCSYoT/L8N5uyxcVL0j9FZVmtx/I+VN/r7yEE7RIpI6u5cpevCGsdtccZcVcy
	 Xm6ZHcygrYEqBKpKDtPk4ta+iUlCYWydd1YRhWfFCziinTRVjy32HHpndHxdld0HsX
	 zhBXMl0CdDQSoU5k1AhqItcFUtCZ4OVvoMmDiwmkzdEuqF+CW/YZHLSEBO/nvcEnbA
	 i56axQbcfciWdXMbzTPy5YB+OuhKBOSjmutJhD1UMpa0xd3lF0Hm4tKLQMOlXEB0cD
	 HCkloSPRHwJVRpv0qEFG2OP1253hGbVS/WiO4m/dpe3aj+qFTxpDgSgYer+d9NRjnp
	 m8t/B7mG+D6gg==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>,
	<linux-rdma@vger.kernel.org>
Subject: [PATCH] svcrdma: Sync Receive buffers for the device before posting
Date: Wed,  9 Dec 2026 17:06:07 -0500
Message-ID: <20261209220607.708220-1-cel@kernel.org>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Since commit 3316f0631139 ("svcrdma: Persistently allocate and
DMA-map Receive buffers"), each Receive buffer stays DMA-mapped for
the life of the connection. svc_rdma_recvfrom() syncs the buffer for
the CPU before decoding it, but svc_rdma_refresh_recvs() posts it
again without syncing it back for the device. The buffer can be
dirty at that point: svcauth_gss_unwrap_priv() decrypts a krb5p Call
in place in rq_arg.head[0], which is the Receive buffer when the
Call arrives inline. On a platform without cache-coherent DMA, cache
lines left dirty by the unwrap can be written back over a later
message that the device has placed in the same buffer.

Sync each Receive buffer for the device before posting it.

Fixes: 3316f0631139 ("svcrdma: Persistently allocate and DMA-map Receive buffers")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/xprtrdma/svc_rdma_recvfrom.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c b/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c
index 0cdc994e037c..38c2f2115484 100644
--- a/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c
+++ b/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c
@@ -294,6 +294,13 @@ static bool svc_rdma_refresh_recvs(struct svcxprt_rdma *rdma,
 		if (!ctxt)
 			break;
 
+		/* Upper layers can write a Receive buffer in place, as krb5p
+		 * unwrap does.
+		 */
+		ib_dma_sync_single_for_device(rdma->sc_cm_id->device,
+					      ctxt->rc_recv_sge.addr,
+					      ctxt->rc_recv_sge.length,
+					      DMA_FROM_DEVICE);
 		trace_svcrdma_post_recv(&ctxt->rc_cid);
 		ctxt->rc_recv_wr.next = recv_chain;
 		recv_chain = &ctxt->rc_recv_wr;
-- 
2.56.0

