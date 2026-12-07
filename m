Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653182;
	b=JOW0cmLnYMwYDIp/dRFJrskVwLcrQJChKyEp7X2GtTVwf8B24Pianc3jrn03T3K+XV/y
	 SHtlZ7OWchffWbyP0lnsq9FSO+Wvz3rf3znjEjqM8lTU0wLx8ZblKrYNY9cf8HR1ggb2A
	 R5ppfOt8yoT+5HX+qNGNbI9MZDxNkyP+N21wz/8eK+Al5P68M0U001wjMbFDWuvHzjm/y
	 UlguHyAI6rPLJB0imBkpnmXAnIsI6IP+HI22lDe3Amiyj3N311TncB9QXsjjjFZnnEHmP
	 dBroTXZw2WzSL/3PL8nYNvh74Pfc6gBfNqTiXZZAACDw40AExKAAKk2HXlxruF9wgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653182;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QuzII9MEPsMCIx8gUdAckLUPJNoums6LsYXf0lxLGH8=;
	b=xuqt6mHxMtTXq9eOnhAhBroarvGT3Q13LRbLBo1bn0l4dpazF+AE+1dAUYNsHZeq6oaE
	 u9BB1pxiq83EFkx8GqGqOQHiuGhgZE/lD6rzNAz8Itvq28P/uKLF1Fmdr+0AiEoqx+98T
	 LQxMA/ueigMWrYdDfCTZHORcSVRkcKauoaQQ2JBbMWHFUDfQzVxUFfgJq8dYHw8/jhpRP
	 ks6nA4f3LZQZlpT4rKFdtXJKgaD6Hy6j96cpHV5v5E2Qc5IPSNbfstJRJZHAJBSUydD38
	 eBfmXan9uesgvtYMQDk8N8iWcMEZlsB6aaRdkE2SiMu2FDXbs6n3yWOK5ORDufXs1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB9mVsoQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0508C606A31D
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 14:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB9mVsoQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47C091F00A10;
	Mon,  7 Dec 2026 14:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653181;
	bh=QuzII9MEPsMCIx8gUdAckLUPJNoums6LsYXf0lxLGH8=;
	h=From:To:Cc:Subject:Date;
	b=BB9mVsoQuZI0HipUa+mQsI1+h9VnbWOIP5mudSfioyNgkettM+IAV+gLipJ+0LxQ6
	 gS0R1R+AfV/2bc1rjLpliQnIUKJ4vs8FwmNPztK+Vj9Rjr9hnzNkhDABkNhHlpAQK5
	 aIZSuDhAtBvI6aFJYEYbGFn1UfWAJNYu6SwIrUzD7FcavZpMiZRw1BGzypmRsfhAHx
	 xvegOWHgdNXJ4FXnsMkEssNfp8c7oSPcSlN0J5ANt8F2YuZZBFyal/fdlxPu3DJfYu
	 hPy/eM3xAQqh+ut+RemilJylaf2XIOgeYx7tFtWBun/YzLY9Kjyqaqx+r5vRGYYTo9
	 u5VOyBc1KXM+Q==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>
Subject: [PATCH 1/3] NFSD: Check for a NULL statp before using it in nfsd_cache_update()
Date: Mon,  7 Dec 2026 09:19:38 -0500
Message-ID: <20261207141940.245045-1-cel@kernel.org>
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

nfsd_dispatch() passes a NULL statp to nfsd_cache_update() when it
drops a request or fails to encode the reply. nfsd_cache_update()
subtracts resv->iov_base from statp before it tests statp for NULL.
Pointer arithmetic on a NULL pointer is undefined behavior. The
result is never used, because the size check that follows tests
statp first.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfscache.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfscache.c b/fs/nfsd/nfscache.c
index 80364b91331a..1127579bc23a 100644
--- a/fs/nfsd/nfscache.c
+++ b/fs/nfsd/nfscache.c
@@ -587,11 +587,17 @@ void nfsd_cache_update(struct svc_rqst *rqstp, struct nfsd_cacherep *rp,
 
 	b = nfsd_cache_bucket_find(rp->c_key.k_xid, nn);
 
+	/* Don't cache XDR failures */
+	if (!statp) {
+		nfsd_reply_cache_free(b, rp, nn);
+		return;
+	}
+
 	len = resv->iov_len - ((char*)statp - (char*)resv->iov_base);
 	len >>= 2;
 
-	/* Don't cache excessive amounts of data and XDR failures */
-	if (!statp || len > (256 >> 2)) {
+	/* Don't cache excessive amounts of data */
+	if (len > (256 >> 2)) {
 		nfsd_reply_cache_free(b, rp, nn);
 		return;
 	}
-- 
2.56.0

