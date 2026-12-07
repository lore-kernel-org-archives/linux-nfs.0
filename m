Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682259;
	b=1nu8Y2pkTpU426AcqE2YisnOdxv3a/EKnlgNXclMpp5NAZS3BEAu1b1i6w4qQ1gbHHcS
	 7hZ/4XjgpD4wOmgR9HozW9ag8cpiUj2YcgV1emH2FikWmaXRCD2BfyPrU80xMUC1+cKgL
	 wDEaHQnNM/RwOxgD1njRF5RchF2x346StmHxfOBtCdQFiSfN1nLJ5ILu/t7TFRLatGu55
	 H/XOE143DjCPxD8Sbv17a/gmOH+tJA1QRfdPKFENxZd7g+CmwY1RnoT1hFssjCl4lkod+
	 yHKVPUlFRLkAFs8yHrZWsJ5ZiqUlCG1fwYXLjcCuFWvHzCbSJqUG6FwFOUYxM0ARF2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XwWlEQdtolxmdBZ8qBfT23wnnQwTC7IVQqeVy+5JrLU=;
	b=eT8gx23kyANzrTq4fcII8NBWZ0zctE20qv3iVOP5gM2sDdgoLXERKMDft2PUKx2d96U6
	 L+cF0kMH9rfuOUI9Pjd33Axs/GOWrUNgxLXPshJzxKWwq9WuUsoSnhDSfDtXuYxQiAsUu
	 J9jaPJZPt8lB1aIqn46Xi9m/rc37+cLDkhYmJsF0hBqPSWs+Cvt0/w4MYTrC64DOmuBBy
	 gl1viww+rX7N6OFCMCWaZV/IMNsetNW36IPdD4hexqoXd2OI3NKcWW+M7SGrybIryzNXb
	 9dkXKcYjnVAZqjs4FlTOrdTUwsq25Is/B7IUh9+sIiO8lx+YxQvTOlo0AM3c86RodSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJtFCtVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B376F606A697
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 22:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJtFCtVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9321F00936;
	Mon,  7 Dec 2026 22:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682259;
	bh=XwWlEQdtolxmdBZ8qBfT23wnnQwTC7IVQqeVy+5JrLU=;
	h=From:To:Cc:Subject:Date;
	b=cJtFCtVxIx88XZoqUpmtzpTtGxhWz1s2FFggdoIF9LpCEnoYvEMxFAj6kxWcJaiq+
	 Fx0U1F4TEV6U/sBJF/mtIp3KJAsj6QOw0VFqlVI0RtJmxeLgZm5jXbUjdhiUFhoHH4
	 yVzFit9s+IFn5t9afFlV/8NKrORxcgof/C/2wYErlmnAjKAMLuK8GabJVF9ep/IF5f
	 Jw8iYgcxNCXdZvkIb+34HB0Xlw7z1dAbz1ETYqVTLNJVqhs+Dsy6NXbvyIswZ8L1cw
	 khs3momD1qLQ9aBN8Fi1wL1bb0/T1OTDR7sOCfZ+PfkIXMubm9cnGSSCR6HS03CQCa
	 rBSRmU/Qi7zsg==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>
Subject: [PATCH] SUNRPC: Advertise a larger RPCSEC_GSS sequence window
Date: Mon,  7 Dec 2026 17:24:17 -0500
Message-ID: <20261207222417.323726-1-cel@kernel.org>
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

The seq_window that a server returns at context establishment is
the number of requests a client may have outstanding on that context
(RFC 2203 Section 5.2.3.1). The purpose of this sequence number
window is to detect and prevent replay attacks.

NFSD advertises and enforces a sequence number window of 128,
closing the connection when a request arrives 128 or more below
the highest sequence number it has seen on the context. That limits
how many requests a client can have in flight on one GSS context,
even when it spreads the context over several connections.

Raise NFSD's GSS_SEQ_WIN to 1024 to permit more concurrency. On
a heavy local workload or a workload over a network with a high BDP,
more concurrency helps improve throughput. The cost of a larger
window is the bitmap that tracks the window grows from 16 to 128
bytes in each struct rsc.

This change also happens to make GSS sequence window under-runs less
frequent, but it does not fix under-runs completely. A client that
transmits anywhere inside the advertised window can still arrive
below a window of any fixed size, and NFSD still closes the
connection when such a request arrives. Other code changes are
still needed to address the window under-run problem fully.

With unmodified Linux clients using krb5p and nconnect=4, three
60-second rounds each, below-window requests per run on NFSv4.2 fell
from 291-461 to zero over TCP and from 116-134 to 6-13 over RDMA.
NFSv3 kept losing connections at a window of 1024, with 15-45
below-window requests per run over RDMA and 153-825 over TCP.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/auth_gss/svcauth_gss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index 918b91b398f2..166ef2d704d4 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -354,7 +354,7 @@ static struct rsi *rsi_update(struct cache_detail *cd, struct rsi *new, struct r
 #define	RSC_HASHBITS	10
 #define	RSC_HASHMAX	(1<<RSC_HASHBITS)
 
-#define GSS_SEQ_WIN	128
+#define GSS_SEQ_WIN	1024
 
 struct gss_svc_seq_data {
 	/* highest seq number seen so far: */
-- 
2.56.0

