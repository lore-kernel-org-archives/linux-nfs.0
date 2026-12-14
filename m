Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274366;
	b=S4KuuxHCyuBqHvbNb0fB3dn3RRiNkA5nOBMFCuURn3SEVdBpT77ZliAOtgtpWEkohhVt
	 PoLRfC5qBZ4yhClbJ0RF1uyaYw2oMzBtVTNHprMKt08ojcSjbVfTkiJ3chHqTykWM4cGN
	 ABqHLS7bjqegLxjGjcSewXh8VmAQXxcK9VhdLyYr1ZtIHj4fyMeTwB5Ruu+iYrkmRkmfD
	 WLw7wLyyUsqL7gJH6/0wjqDyQzFVjmRWfGy1Nz8+fR4/hHGibpFAS4A7CIdkqanaMZF22
	 ZUNc8bJKUep+RIVUa88oCBD+wl57FsrAybCvpiU3GSyUATUnZ4nRt+f/4QD7iK49pxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q417/PO5KXOmabJztJabL3LBIu6RI1MdLx2w9BMsZNI=;
	b=XJiOSG6B0dg3PfJlu9WbAsYtAoIad5NI2I8hYScJ9eAFEx4zz6+v5ek0+exRNnZodINr
	 ga01+55iOsLcU3AZPv66QdQJPhtg4aMtUR0dSMp0Qq+njxtxqmejw7yA6B42NmW+MoC42
	 khMWc8ilx7WknWWyi/Fld0QA5huUQfK7enEYfPK+XJ4Ay/9S/n/IiRtdGX8j8f2+Dsg3I
	 khWti6Ddlbb7XCv/fhDf4oXR/AueQK0aVzoRVp2UZzqFcv3D18ewufInmCCdqTBxkYdOH
	 tK7IG3j8bJN/nr5Mqt1n0b01OBKjv0yZ0HtXt+JNxse5dYKq4orLT60xsM9IHOX3oAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSdFTva7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A05606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 18:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSdFTva7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7531F1F00936;
	Mon, 14 Dec 2026 18:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274366;
	bh=q417/PO5KXOmabJztJabL3LBIu6RI1MdLx2w9BMsZNI=;
	h=From:To:Cc:Subject:Date;
	b=mSdFTva7U6tai77IUSEc/XkkbkQaGrLO6jHuj5VSU5KB7VscdqvKnSZRewx7tFRES
	 FKe4wgeC4kHmBzeYH1XaUcVX4BXz/8e8o5Waz3MEwkyQtbSzJqBgdLL5f+gy2NGURD
	 QE4qBqQHTO/XXUkGsLW8XCnLPYQUztHNw8nVNLiOZlJ6Xq7CZo2tlFy6rDQKKTOjhQ
	 mCXz0YlQGtzSXSm+OlRxC1Jby9AwNYpOg1Ez4W/xKsyB+ocFcaKlx7bYJYKaD3WFnV
	 tB1nltEeOlzX5gYQZT8A/fVpoQ072W9Gx3n3BI3Ogbwr8omby3JudJ0VcGT8wGsHhO
	 H5GPNFp97D3Bg==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>,
	stable+noautosel@kernel.org
Subject: [PATCH] SUNRPC: Release the backchannel request when svc_process_bc() bails
Date: Mon, 14 Dec 2026 13:52:41 -0500
Message-ID: <20261214185241.1862-1-cel@kernel.org>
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

When xdr_inline_decode() cannot skip the XID and calldir fields,
svc_process_bc() returns without decrementing bc_slot_count or
calling xprt_free_bc_request(). The rpc_rqst never returns to the
preallocation list, and the transport reference that
xprt_enqueue_bc_request() took is never put.

The early return cannot fire today: both backchannel transports
place the whole Call in head[0], and the transport has already
parsed those two words from the same buffer. Release the request
the same way the svc_process_common() failure path does, so the
check is not a trap for a future transport.

Fixes: f4afc8fead38 ("SUNRPC: Hoist svcxdr_init_decode() into svc_process()")
Cc: <stable+noautosel@kernel.org> # current code can't reach this
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/svc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/svc.c b/net/sunrpc/svc.c
index 73bafe41863d..b9bece02d910 100644
--- a/net/sunrpc/svc.c
+++ b/net/sunrpc/svc.c
@@ -1826,8 +1826,11 @@ void svc_process_bc(struct rpc_rqst *req, struct svc_rqst *rqstp)
 	 * been processed by the caller.
 	 */
 	svcxdr_init_decode(rqstp);
-	if (!xdr_inline_decode(&rqstp->rq_arg_stream, XDR_UNIT * 2))
+	if (!xdr_inline_decode(&rqstp->rq_arg_stream, XDR_UNIT * 2)) {
+		atomic_dec(&req->rq_xprt->bc_slot_count);
+		xprt_free_bc_request(req);
 		return;
+	}
 
 	/* Parse and execute the bc call */
 	proc_error = svc_process_common(rqstp);
-- 
2.56.0

