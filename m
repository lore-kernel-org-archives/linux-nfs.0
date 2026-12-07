Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653183;
	b=2PZ4Kmz9tN5jWrsPrM1WGA4CxY8yJDE68ESWo4bfdOa8DYybi1kCdeXEPCla6e2FRGPa
	 ODGnHQye74uDDOVpZZDhF4Z2FhZw/Hl0UNo+ydyRrudMZSU/hMjSZcFUsQ7dWH8+kHdHW
	 pxArHp2A0//MCZAuK9ghFa5rvNsWMfFeASQCvuAlCs1ticoIax10AAvGrKuUs3cVDgFF+
	 YYPagwFhgI+uVSA/wq5Q497Cxs5DL3bi4QRqgB/gw8r7vW8b8eSBRw4rpGIuDMmCmWSGH
	 xaHgJiUsr+eLdNVqbuuASprf86yJ3DbbpJ68JUdWVKoAQorsWe3euZf0I4fHVNEBMKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=M6Aw1eRVDdXRGmBhvFTgD+rYe3zJvxw9S/FWBs0rnAk=;
	b=BhFH/zQ5Uf2vbEcLN3Twa9lhueeR2KrzeHTJaVfao3qgRjYvrtHfFOOTWIyXN4jkU13X
	 zXyZfcyPGqxOGJTbsfiKvzsTgBlFUXNL4V9IXW9PL9iHtSp2wWWj5W52gLdu+1YgseoB5
	 f4sxrEV/8lYdaCVkKlmJhxud6d/p2vLg3562i8jpE70pNnNB7ypTtfAoA93YAvS464k+r
	 cpK6vc5468XpvFBqDIxDLG3Cd/kqTJpPOI37LqlpZ+13h+coourcWTpsQJzxMIfxrq/15
	 +cV3+a7RDHzvMe0P5sVOnD9hSIKabgJanaAw1oKeI+kEP2O7fZJ4Hu8J7PwOaL7NUCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJqmQRQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DAE606A31D
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 14:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJqmQRQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15D3A1F00936;
	Mon,  7 Dec 2026 14:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653182;
	bh=M6Aw1eRVDdXRGmBhvFTgD+rYe3zJvxw9S/FWBs0rnAk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bJqmQRQGnt8SinAya3Nra84oznLFJvkcYOg+LH5ImU7epFlFdyiG2cXMMMb0MXXjY
	 E0MmpGKwLa26vvrs1aw0aiV5KPg+hjbr9uD+5ikEVl6oOem2xre5td2eqL0KZcsTKt
	 /PbK0r5S9TfDco7nJ7myzRItjYpoD2GIwiMrB7iQOL6MqITTJpigWhNjRCsg4W44qj
	 kMyrz9L2RHoHwVM4ssre86uri8+fBNEYNfGgBACQGfn4GTedvq9gHxL3v5N1k/SupI
	 RXXveAhxFevlZCZSp4agpFCIwyIuPnLM5s975vd5/BvPbuXzQMTTcl9S5gsx8GDPsc
	 lVB/uM+q+OmlA==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>
Subject: [PATCH 2/3] NFSD: Do not cache replies that carry page data
Date: Mon,  7 Dec 2026 09:19:39 -0500
Message-ID: <20261207141940.245045-2-cel@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207141940.245045-1-cel@kernel.org>
References: <20261207141940.245045-1-cel@kernel.org>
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

nfsd_cache_update() copies only head[0] of the reply into the cache
entry, and measures the reply's length from head[0] alone.
xdr_reserve_space_vec() starts every READ payload in the page array,
leaving head[0] short. A cacheable NFSv4.0 COMPOUND that also
contains a READ, such as PUTFH, WRITE, READ, therefore passes the
size check. The cache entry then lacks the READ data, any XDR pad in
the tail, and the results of operations encoded after the READ.

When the NFS client retransmits that COMPOUND, NFSD replies with the
truncated copy, which the client cannot decode. Only a client that
puts READ in the same COMPOUND as a non-idempotent operation can
trigger this, and the Linux NFS client does not.

Do not cache a reply that has data in its page array or tail. The
NFSv2 and NFSv3 replies that the DRC caches use neither, so this
check affects only NFSv4.0 COMPOUNDs. A COMPOUND whose reply is not
cached loses replay protection for its non-idempotent operations, as
a COMPOUND with a reply larger than 256 bytes already does.

Fixes: 1091006c5eb1 ("nfsd: turn on reply cache for NFSv4")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/nfscache.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/nfsd/nfscache.c b/fs/nfsd/nfscache.c
index 1127579bc23a..fcfa822b964d 100644
--- a/fs/nfsd/nfscache.c
+++ b/fs/nfsd/nfscache.c
@@ -602,6 +602,12 @@ void nfsd_cache_update(struct svc_rqst *rqstp, struct nfsd_cacherep *rp,
 		return;
 	}
 
+	/* Only head[0] is copied, but a READ payload starts in the pages */
+	if (rqstp->rq_res.page_len || rqstp->rq_res.tail[0].iov_len) {
+		nfsd_reply_cache_free(b, rp, nn);
+		return;
+	}
+
 	switch (cachetype) {
 	case RC_REPLSTAT:
 		if (len != 1)
-- 
2.56.0

