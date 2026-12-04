Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394679;
	b=AQ5pU/fCkzmPHvfQycWJpVkdRPhjDwj2B0Tp+uHATHfZdpWHdZkKAThUaW13TLDp8dRP
	 os2qWQPCO04bWQSP/+2NeDzrMAsYlwT7IKx+g/vppzyI8xNAyigqgf7OXy3pacA6G6Wl6
	 ZmCD0+Ra9ghW38Ql8IL8vp5+xkbFDLr1bHurHHkQxH7gBzXxOGihLyrxFPICzWkalqFXg
	 3tMRXkQ9e3d5TBjNcNSCK0Ln8bT72R7cpXwkI96z29A229I/877+w5Yll4S523cLBH3OY
	 sMsKLcJrUId5+wFbLzlCtAXZoCoEY+h984xkB9ZsGs/ut1V5GcS8YoR0TErEEGiTqyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394679;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=h4mXXX5Sy41QDk+LwQFBY9P9w823vcCNoNczQUDBDVg=;
	b=rvRbVYPP7rFS3KrhdVnBGQZs/kdOPmCdeu32PFbIZrNSMobYsCQ6+Is/f4FBlrgQU53u
	 HcomEw66uZNr5l7vgYW033uuJW223I6K71BNXbsKY/Thc8GP6CmszO1h0B/U6XVkxGySu
	 LOey8x2R1eE/yMaen+KUrCj7lpQoqOEgv4Moa3cGCntMKA9Sf6D4MSzAAQg+7zBrZsNf1
	 gdK1avyBZDwi2VTNE4b7W7qYacarVRFG/ctN6ptkREfl6Q+ZEKqUICnCRNXELStjshLL6
	 YEW9GzSj1VMRtSLFUoSzVK4aWsjau6Db3RbLC1UkJWjnFlOErXbdPWfWjdNN3deED4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSfBp8Y+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25E0606A333
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 14:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSfBp8Y+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF0C1F00897;
	Fri,  4 Dec 2026 14:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394679;
	bh=h4mXXX5Sy41QDk+LwQFBY9P9w823vcCNoNczQUDBDVg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kSfBp8Y+vVrINTUQ/MHgsg4rQa2L9Pu12aCraY244OGgTlG9RGb2xauqx++jrjd7j
	 HddpVJCdAsmqPsXmXEMpsMAbqmikPeYKV5ONJ61okXneoIUfAXTVjur2N/izrmto1b
	 HOvV1nuyrVEvzf3rTsqZpQlERvluhYE7rYgyaVFFU/hdNcBFU6qd27ydMWV6D6Sol9
	 yUZGxQp/BL3etJpg8dRD3Ipelp2k16K/Mradk4ahmab/qOJrDW63ziAjtIlgoUBmqj
	 Tj16y2joGmkekN4546oT8YZ360Lm2uwX+p1NhtXjECoH7yAusoiwgiXu+gFlFi6XfQ
	 BQoR3hMrOE5qA==
From: Chuck Lever <cel@kernel.org>
Date: Fri, 04 Dec 2026 09:31:05 -0500
Subject: [PATCH 1/4] SUNRPC: Fix integer overflow in
 gss_unwrap_resp_integ() bounds check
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
Message-Id: <20261204-gss-stale-reply-v1-1-902eae7812ca@kernel.org>
References: <20261204-gss-stale-reply-v1-0-902eae7812ca@kernel.org>
In-Reply-To: <20261204-gss-stale-reply-v1-0-902eae7812ca@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1399; i=cel@kernel.org;
 h=from:subject:message-id; bh=BV//xinbSytrWizp1uFsmvU3GAmBltf7PEvFwEYLPtE=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrEs60AbOgNzGqN+Dl3/zERu/X6eLY+H+z3Iv8f
 qgv/qBvXj6JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxLOtAAKCRAzarMzb2Z/
 lzJ2D/45+MVYbeyN+h2f6LKaUwPBs7eBExK1MBVrgZ1+RdqFQddGsL2/bu7VMTyYpQXwYQjclwK
 htLSp0ocgRfWUz8k7r9qzC5dGuJejq/Fx/e3IaQArUGYBkAUPqhK2CN38CQp+P1KjsImdiBmhNv
 2AqC3mY9lQ0qbcd7kKchNyVzvENC/2jI7C0gXwBE2uH24S2A/Q/mOjEoOjtv6AiXY85Drx916wK
 AMXWG+GeACnz00xFhptEmBOiU6lILD6k0KNBZFgVeUv0THyswOg/+yPbVYuoRwVPb5ln6hsmS9B
 CjsWDL2/r/SyBsA/8CrRqOi0j78z525eSqku1bOu4h9YVqjBPJQTZDL2CJMjPHE9IVLaY0F1OWR
 5qMZQ87BENS6RrzLMzhf9bxMCer4qrYQqlmKhepOghbeBHvHtLOvZFQunjZcy9NKSz5gpKjTbTw
 nF70X913rvYmeMT8digpXMNGd7AGDgUEwyRcvKfYQLUkSfMR26vq/N6V9uobwLRNwUQD1eoddXP
 YOaqy5qtqnwkhisufgoxXG7H12Fp529D2SgdaS8bEGdgb2ts5qaiy/L/KNK16S9bIInvi49PrrH
 Nmo0/FS9Jp1jMa1ZUZUfbp6YCAQEp90zmoK8VZzAZHaSqrg902xj8mIrDOyiZPqiHFUnbn3Ep5q
 UnymJdFVQwBem9A==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

gss_unwrap_resp_integ() reads the length of the reply checksum before
anything has verified that length. The bounds check adds the length to
an offset in 32 bits, so a value close to U32_MAX wraps the sum and
passes. kmalloc() then warns about the oversized request. The warning
panics an NFS client running with panic_on_warn. A faulty server, or
anyone able to modify replies, can send such a length.

Compare the length with the space left in the receive buffer. Check
the offset first, because xdr_decode_word() does not limit reads to
rcv_buf->len and the subtraction could otherwise underflow.

Fixes: 4047aa909c4a ("sunrpc: Fix gss_unwrap_resp_integ() again")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 net/sunrpc/auth_gss/auth_gss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sunrpc/auth_gss/auth_gss.c b/net/sunrpc/auth_gss/auth_gss.c
index 8ddc65e894da..50b8503d3a12 100644
--- a/net/sunrpc/auth_gss/auth_gss.c
+++ b/net/sunrpc/auth_gss/auth_gss.c
@@ -2024,7 +2024,7 @@ gss_unwrap_resp_integ(struct rpc_task *task, struct rpc_cred *cred,
 	if (xdr_decode_word(rcv_buf, offset, &len))
 		goto unwrap_failed;
 	offset += sizeof(__be32);
-	if (offset + len > rcv_buf->len)
+	if (offset > rcv_buf->len || len > rcv_buf->len - offset)
 		goto unwrap_failed;
 	mic.len = len;
 	mic.data = kmalloc(len, GFP_KERNEL);

-- 
2.56.0

