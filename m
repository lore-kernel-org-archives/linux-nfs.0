Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051331;
	b=qz4gtHZMwrMx6/XlFCBxBVgFPtoffLylHHpXipjqzU7TG3Zy0iUnbN3B0UGpN16/W1Cp
	 uuVqJzfsHsRxaZqM78iTDOzGt2238IfV8pz5sBi0LzPfEU0Giz8v6Wcn0EhKSTCxU1RM7
	 L7ccKtfOYKZy+qo1t74RC25Axn10MDnQeLNdBPPdN0udCmVleYNuWvg1u/EcAJRGE8SIS
	 SSzWkZJBpTBgn6gCCr/VJ8AIp69es9BbpDQlXYB3zT6gLV25JS8JYwU3bVXYOzZDqjGzk
	 aWn+ovycHVtCBhDc2CXZZxKRYt/ja4AF1RYLRh6UT9sVK5FgG8dX2QT4T2576ByKjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051331;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7U0EQ8t+CUsnrVWsvNaFrF+K+FmcSu33NgWrwYjWsCk=;
	b=Wv8RN+Xv3U1bsdTBB3xh0qZdxIn/zhFS/UFVJsMwWn1Lymx5lDnd0zeKfmAsW6rmfhQU
	 bZyeWyA0Miqq3B7Fik1Z70zhrUtaWb8NyiBwTG3j7JVhDwvju365RAa6ikZOs1tOO3Dtg
	 PlRM8Hsyla69mtLytMIZOc3PDhpz48UdrlwytDq0uD1E6Mncn/37RhjUVCwGURKEZyIOG
	 Qp5At4qw1DH3+ki4wQvSh75mC7qu2/XafE/4f44wEkxxzuMBPSQZz26xDnT5YE21+FMy0
	 aLbOuFZON2qQ1it7uL0WLkNab0oSUWHptT+95bGDvEBMoj+nsX4ho94JUDQuMbCT6jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia8LCEC9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1014606A32C
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 15:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia8LCEC9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBEF71F00923;
	Mon, 30 Nov 2026 15:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051330;
	bh=7U0EQ8t+CUsnrVWsvNaFrF+K+FmcSu33NgWrwYjWsCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ia8LCEC91ygV+NX43BQitg9/q2HkWsVw6koxxI/yUU+bbdgayVnITFsnW51ZZ+tqJ
	 1fN3+wHpZZacryx49X5xxASnEjJaJYdvFUEtTjH0p4UPvWTO3Eu5I3VhuubPMsNZnD
	 bDa8A7W+5XIezTPEXcvkdAOfK3IiloFYFNpL575lpksg4Ukt3v8jGoF9cMJaI6N2fC
	 2DEpUYktUJWCpmso55yzz4i+VcXC2niqbeJ8e21myaXDMvcf0dWe5d6guqY/qoqrzc
	 jQIYEcjsNBylJkz9NFkU5fQscLi7MmquV+NBeh57VyU7NjCl6Pu0kZOViHKF4zdqhL
	 vhEXoej1Ftu5A==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 30 Nov 2026 10:08:39 -0500
Subject: [PATCH 1/3] SUNRPC: Reject a GSS credential that does not lie in
 head[0]
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-gss-rpcstart-oob-v1-1-8ce0f5b82c5a@kernel.org>
References: <20261130-gss-rpcstart-oob-v1-0-8ce0f5b82c5a@kernel.org>
In-Reply-To: <20261130-gss-rpcstart-oob-v1-0-8ce0f5b82c5a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=2495; i=cel@kernel.org;
 h=from:subject:message-id; bh=Ngqdh2de7DEIbQRUvMrW+lE+FaTuoVGkN1mhITuwe8o=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrDZF/KLSPMc2/Mzhs2e0mbZT5YM1haQlbJyq6P
 fELPlobnVeJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaw2RfwAKCRAzarMzb2Z/
 lw1/D/9Tx5e1s2G1yR/kYqORXfVzQFl6IYI/dbhb+OHt/JxmYT+MPVBFSNVcJPBPHGnxOC1xgOC
 dI0fQL9MlOAmM1i4g/cRdzFuUrDp3cinIZYzsqYX+TLLVnmGtX0+Uk7HSiP3cFBQJn+VL+/L+ZD
 zn07xNEVAaMSrVxqna/b3QrXFGIbqrs5zrOjjvF8N0jOUmeAi2Zz0+yhRFmcEg0C2jJ03DVnO4l
 oM+wKY5DHsUaBMERoNwIuIoXbU5huJ2P3NWJzaXEiXJ8HGFwtBMqUdI0FUPKlJj9Y7YIv5doVCC
 rvlzzkSpxmb1i67H/btb/PCAZNazKJjmzFYXpLbOFNwbhN+3n4qgKO6C3dcEyK+g+F34M9Giqwp
 WohgavZFlm7yXO/3jrA71VUrTPfdSlbds36ES+1t1eQQBn6jXp/Cg+PPTlN8vsEj5vMh9YOUyja
 o7AAKqYyUWT8plX53JJzBN2MIIDG7TPC+YllamZAqcaZSKwuAuccnChGxAT5P7wRxST9feMuGNK
 ga3JUJzJHVTD7K9CBEUnWX9Nl7cnZ3JEtnGpxdyqVIKJdcQnkvEW+B1GF2zl5CrQiyfPU5nggSN
 Y/VXcMW/EtxvOUQJe0RvkcfgyBBaSF7RiL0ovum2mOkhH0Lyj5FBT1dD7JIc4Kp3bPia2ilsQT9
 7zELhj/EewL0s6A==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

svcauth_gss_decode_credbody() sets rpcstart seven words before the
credential length word, and svcauth_gss_verify_header() runs
gss_verify_mic() over a kvec from rpcstart to xdr->p. Both steps
assume the octets from the xid through the end of the credential are
contiguous. The xdr_stream decode crosses from head[0] into the
pages and tail[0] without telling the caller, so p, rpcstart and
xdr->p can each sit in a different segment of rq_arg.

TCP and UDP place the first page of a call in head[0], and the RPC
header through a maximum-size credential fits in 432 octets. svcrdma
is different. An RDMA_MSG call with one Read chunk whose position
falls inside the RPC header ends head[0] at the chunk position, and
svcrdma accepts any 4-aligned position up to the inline length. With
such a call, rpcstart can point before rq_pages[0] or before the
Receive buffer, and iov_len can be the difference between two
unrelated addresses. gss_verify_mic() then reads outside rq_arg. Only
a nonconforming Requester sends this layout, since no RPC header
field is DDP-eligible, but anyone holding a GSS context handle that
NFSD knows can send it.

Before commit b0bc53470d1a ("SUNRPC: Convert the
svcauth_gss_accept() pre-amble to use xdr_stream"), rpcstart came
from head[0] and the credential decode failed when head[0] was too
short. Commit 0653028e8f1c ("SUNRPC: Convert gss_verify_header() to
use xdr_stream") made iov_len depend on xdr->p.

Restore that bound: once the credential is consumed, fail the decode
unless the stream position is within head[0]. The caller has already
set rpc_autherr_badcred, so the call is denied before the MIC runs.

Fixes: b0bc53470d1a ("SUNRPC: Convert the svcauth_gss_accept() pre-amble to use xdr_stream")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/auth_gss/svcauth_gss.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index 918b91b398f2..9358af4c8824 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -1607,6 +1607,9 @@ svcauth_gss_decode_credbody(struct xdr_stream *xdr,
 		return false;
 	if (body_len != XDR_UNIT * 5 + xdr_align_size(handle_len))
 		return false;
+	/* The pointer arithmetic on @rpcstart is valid only within head[0]. */
+	if (xdr_stream_pos(xdr) > xdr->buf->head[0].iov_len)
+		return false;
 
 	gc->gc_ctx.len = handle_len;
 	return true;

-- 
2.56.0

