Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209504;
	b=vC+M2t3It0aeSLS0ZvkeMhFhVX2mFgulK/q9Lzv0JKgT+nai53tW7JXbhl5cnVl7tq9E
	 tTTrqU+1UcmCNi4PAnGOAg1rvNj0gzVj9tleBQoK2969KVyaRdkrFuY/ZT9TAKAhUUEOm
	 9qFmvGf6BEXXwc45CfTYYg+nDvTwdOaDt74K6Svzxq/S9exncab34NLTvLm9mPa0unHG0
	 +Za+KstGt4oEF5t/o11qEAeLaRWliDIl/pzeeAqfEicCsabtccRumZa/AFr9/e5kYTBPj
	 f4QPMTFPgArYQb0KzAg+dhpq8n5OQ++yodBWD8WFJjfO+Defs5Qn9GRVnWSVcvs90aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209504;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uQdQ0llTaAMzaSYm5M9W7Poei8w4iqlYiZQhFfYHVro=;
	b=zaGXf1L7CjTGiXRUssdAmz6UM/m+P1i/Z0qakUgLBytWwJn/2kq7UK3bJdTeijwlQ4Ga
	 tQ1/ousl7h/siivwZJGplyCqyO/TyHded3Qlj73FxUUhOOlgcj3JQcd2BHk8np/IMR1IA
	 MLsHPplI28eBv1slg2MXIMaacxAhi8ys3BZOAVxxza3aWWGY9Q2rL9qBs6sbGoQ/L47V9
	 HGCPB/Aywi2SonHJdgGCsx2Dn2scAo2kFIfzRndU6FsNMm17mjrPUWUYmUW4KocrDp6rr
	 BOE7wys8VN7vd+6FzwDMdfVE1xVLSXFJKWujzxAJnEX+iajn3DQR1vAnJcrYm4JsPqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XULDUomo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F27606A31D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 00:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XULDUomo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797209503;
	b=A/sXcb62BH01FAkQ6ppLPdMvbNvnpWI5iQPsWe95sW29TuYSU0pw4aYP5xtuKRAtWPmH
	 ebHI3wtrTajspn+owvz/T728rQS1YZC/RLxsAvsYuB+NhO1TXqhGYq1yA+xCc3YVYRcGN
	 hz5GHVy/iRQEJvqmyaUA7HubVOcdeQNGDLoytoqXzmqIdlxQHxo37cRu41NyW2AdP184M
	 d7NGgiijBY8XOLfeyyolHc3gCD8VtGPTKg+eY158Eyy2Kc9Tsln86WNP6JNJNRo3hwGhy
	 xffaDIte89fv6+B9OVxsjmL9vLVuO3FbO5gEbAKUEH9MwBG2LQ6bdGrkHmAH1xSTPAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797209503;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uQdQ0llTaAMzaSYm5M9W7Poei8w4iqlYiZQhFfYHVro=;
	b=T7f3y9Yo7jo7h82ix4YrqW6JAv0IuPNu6Z4j3E+gEthQmV6zw/fU/sAOQ+8CyiMseOdX
	 RfHprQawix6m9eLQrEioRbrOPm4sM9DIWQqpfE+d5VNo+hZ7SRWPj2rIk+sWf9awz34os
	 DGG6zB3cRN9qJnUL/VOiQl0QZSskz9yOBtvsQSen8xn0fXeACFPRr9Nt9tHa/UdoXfe3a
	 wWIOvUMTi9jvLJiG8JISZeAIsN9EE7wPWclbWPGYEokQMBci6lcg3ploDSA0PBeGJXyx3
	 lWXrGtt5j3x4Q8Kj+2Z5uKaXGBeqUgB5VTeevtdGf5hxVcWnH40NeVwzwJjLq2kCVpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15E621F00936;
	Mon, 14 Dec 2026 00:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209503;
	bh=uQdQ0llTaAMzaSYm5M9W7Poei8w4iqlYiZQhFfYHVro=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XULDUomoO+36YrLcOoH/lBkhuAsy2VQyiHu+B+DqBscUHa+tGX0vwaCiVqNaISjTm
	 fUYRCpigWKxjVAe/CP/fgMZSAe8Yy6KBNcgSGahXS6BoD/5iuYF3WFzRCrFhIvUhpU
	 /Bg3Jq7UUE+f3NkJ3cXRGKraEqIb4Hm+cI+1gtbjG2YvOqWS8wf4w+/8IA8H+qWeDy
	 g6n4zr8XijyHyUMh/SALpwKx0edyw2KxlksiyOe93BUA8ovdgGmkOzLJKryv3Jyqbq
	 T8NHOMnSdzeMDGFBRnJ3EhZRMIJYaTcKSIFBWQfsIzTC4z+VXgP/MYawIDJJe0q3kk
	 prw/hCcV1Ie+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89B435364B;
	Mon, 14 Dec 2026 00:51:42 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sun, 13 Dec 2026 18:51:43 -0600
Subject: [PATCH] NFS: Bound the hostname copy in legacy binary mount data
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
Message-Id: <20261213-kbug-l2572-v1-1-d87fe8af78ab@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAJ49H2sC/yXMQQ5AMBBA0avIrDXRESquIhZag0GQVkUi7q5Yv
 sX/FziyTA7K6AJLBztelwAZR2CGZulJcBsMmGAuUaZi0r4XM2YKhaIWpdEFqURDCDZLHZ/frKp
 /O69HMvt7gPt+AJvhvvhuAAAA
X-Change-ID: 20261213-kbug-l2572-7ed21cb8e70b
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>, 
 Chuck Lever <cel@kernel.org>, Tom Talpey <tom@talpey.com>, 
 linux-nfs@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797209502; l=1686;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=z6z8ECwDUx8EU4+CAq30hMxC/062pZ9GqsQs8ODwHLg=;
 b=GJerJRJVIMgaU/AT1YDhPx5nxGNvUGes9ZD6eXO3qx3vfMeZGzpN2+di1DjfbDGIZ7ItuPsX2
 ZO2oOnFtM4cC5I68aZMLHegvfKQMM4Dx/SMvefV2FtT2BSgieuHePO7
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

nfs23_parse_monolithic() calls kstrdup() on the fixed-size hostname
field of the binary mount data supplied by user space. The field is
not guaranteed to be NUL-terminated, so strlen() can run past the end
of the 4 KiB mount data copy and read adjacent slab memory. Use
kstrndup() bounded by the field size.

Found by a static analysis tool.

Fixes: 2283f8d6ed21 ("NFS: use in-kernel mount argument structure for nfsv[23] mounts")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/nfs/fs_context.o; no
  new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/nfs/fs_context.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/fs_context.c b/fs/nfs/fs_context.c
index 0f65cd4aa591..04dbe877eb2d 100644
--- a/fs/nfs/fs_context.c
+++ b/fs/nfs/fs_context.c
@@ -1239,7 +1239,9 @@ static int nfs23_parse_monolithic(struct fs_context *fc,
 		if (!(data->flags & NFS_MOUNT_TCP))
 			ctx->nfs_server.protocol = XPRT_TRANSPORT_UDP;
 		/* N.B. caller will free nfs_server.hostname in all cases */
-		ctx->nfs_server.hostname = kstrdup(data->hostname, GFP_KERNEL);
+		ctx->nfs_server.hostname = kstrndup(data->hostname,
+						    sizeof(data->hostname) - 1,
+						    GFP_KERNEL);
 		if (!ctx->nfs_server.hostname)
 			goto out_nomem;
 

---
base-commit: ba92c8e1771d5abde20da68570e7a5b1a2c63f1f
change-id: 20261213-kbug-l2572-7ed21cb8e70b

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


