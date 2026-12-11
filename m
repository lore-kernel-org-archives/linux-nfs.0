Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017095;
	b=Moz26teKInnMagsM0nFGeDTiacRoaTp4gYyNgjL2jc855htxF09xEkKKZcaP38AXgrNH
	 WKM1XCIBcdPVz+bKlH2YizkxzYKWMS/0yFcAuo0an4MVUNMDEn9NVeIXKEc9YKhfdRQ+b
	 5pE7NGOEJyMMYiCNkdliVUitYiV5U7p2gMKCkOWDZx4Xq0SSmhXG4X/YJpxMyjYu0IO7y
	 4YTE98USXQ29EIt6ZI/e/Vkr1q7wsIqPK1MjaleEA5e4QJuurlHJ422dEGvn29HNQ7YiQ
	 +NK8ECZw7d/kZg3aY3Np1Sbsd5hxraOgaZKE/Pm5b2GOG0f19Aw/imddZRc+5teDflg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lon993Wbb1/pnFpzWEjHTptIJmnS/ciUbt+XXXU0J4M=;
	b=uL5JZtGVgA1lyDjTQXYCVeCGrta6MEayqC/1MKOFu+2VDtvjZjbEVYkC8radIyafD0rA
	 UNZ4BVfbTO6b/GhJpjvrhIQyezy3ssh6X45zOpvkXZ+t1YJxFhFu57LRoolGCPq7ZFjvV
	 jyDB1E7M25YlLHzUnhqvLfHwuVD1S9qkJjYzv65JInQUxgRSxg/qY/9O6H0W6/feI2Qf2
	 8nYAYh+kNJc6st4xtHu/emjfoppEtvLNrYl6UoAyRx0wlAJIaxPuopqHsCiZr+r078z4B
	 VPhsgkFqkEMfdjJ9hebGoSpQhIjJwLD7lbjV2QkD/9sTg/ukmxUirLMB2jjX5Vx2lMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9VOY1kX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1D1606A31A;
	Fri, 11 Dec 2026 19:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9VOY1kX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40CC81F01563;
	Fri, 11 Dec 2026 19:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017095;
	bh=lon993Wbb1/pnFpzWEjHTptIJmnS/ciUbt+XXXU0J4M=;
	h=From:To:Cc:Subject:Date;
	b=H9VOY1kXeHyh/iRryuVHTMBP9T9PFfkaRUlGvn60vQQneFunaapKx1YX3m1Iltwr2
	 zrvmrl6x5Wo8iPwkH8EoTlC+xuVnC5TBJ1kPWf1DXTQ7vYfrAbnEXritJeSuRLbdfq
	 8sycdk2mXoD5VjL+eAEMPDktDHHjPsWjrBHCyxB5/gEJHQMR6rkIfuahSHqkm9PPnh
	 wEbacx65nnadPo8VRHO1axYuWhivipoa4DRZUx40C/FjmiX89wmuhljcE7jcIvBHYk
	 5MwztCGBibncP8fSIvDLFYiGKjm0imy4iosrm9UgbWA5qSMsNX3vF89829dDJQ1v2X
	 M9WdIamjarvmw==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-rdma@vger.kernel.org>,
	<linux-nfs@vger.kernel.org>
Subject: [PATCH v2] svcrdma: Sync Receive buffers for the device before posting
Date: Fri, 11 Dec 2026 14:24:53 -0500
Message-ID: <20261211192453.1114773-1-cel@kernel.org>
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

Sync each Receive buffer for the device in svc_rdma_recv_ctxt_put(),
before the buffer returns to the free list. Upper layers see only
the rc_byte_len bytes the device wrote, so only those bytes are
synced. svc_rdma_recv_ctxt_put() normally runs in nfsd thread
context. Syncing there keeps the work off the single-threaded
Receive completion handler, as commit dd2d055b278b ("svcrdma:
DMA-sync the receive buffer in svc_rdma_recvfrom()") did for the
sync to the CPU.

Fixes: 3316f0631139 ("svcrdma: Persistently allocate and DMA-map Receive buffers")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/xprtrdma/svc_rdma_recvfrom.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

Changes in v2:
- Move the DMA sync out of the completion handler (sashiko)

diff --git a/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c b/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c
index 0cdc994e037c..8b573179aff3 100644
--- a/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c
+++ b/net/sunrpc/xprtrdma/svc_rdma_recvfrom.c
@@ -219,6 +219,17 @@ struct svc_rdma_recv_ctxt *svc_rdma_recv_ctxt_get(struct svcxprt_rdma *rdma)
 void svc_rdma_recv_ctxt_put(struct svcxprt_rdma *rdma,
 			    struct svc_rdma_recv_ctxt *ctxt)
 {
+	/* Upper layers can modify a Receive buffer after receipt (see
+	 * krb5p unwrap).
+	 */
+	if (ctxt->rc_byte_len) {
+		ib_dma_sync_single_for_device(rdma->sc_cm_id->device,
+					      ctxt->rc_recv_sge.addr,
+					      ctxt->rc_byte_len,
+					      DMA_FROM_DEVICE);
+		ctxt->rc_byte_len = 0;
+	}
+
 	svc_rdma_cc_release(rdma, &ctxt->rc_cc, DMA_FROM_DEVICE);
 
 	/* @rc_page_count is normally zero here, but error flows
-- 
2.56.0

