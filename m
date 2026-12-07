Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653183;
	b=Ls5HDWg9Ib2hrbbsfumeMuowUxOm3gv0LbkksWeb3ScsQlh1G+WyKcfEDxQXp5kRrki+
	 5Le+cPgLb5zvNb8MywCi6NNsj+58+q6Mz1EBc8EJzzbErMZlMnY/Muc3LIQtTEEKXELYe
	 HaNZI6N2aXppUY4E4op+uVSVDwx54el672oHzACjgxUm6OPt1onP5DbwupQIT66m9W+gP
	 VfdKR9IchktbxeurS5dL0AvYgGTx9Ot2fLKtLMIuXNhkV7iRNofN2pv7UOSgh5a4MLAX8
	 On+61sLB6UxGqZAG3kJPCElnL7ImzrKHBCxbdeiJi0u67D2rckhXj0UQ7shnDCXUFzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ABxXX6zFTnGjJEB5d9GSU0/utRRDzZsbcA4tuzGoqkA=;
	b=nq9nkIrRM2sL56x8Sm1TI+bMlwU8dGucBKX8QDOBhjZUqhmiOEhGOfbaGWIsbOj2q5PQ
	 78Aj2AYGttqgx3eiPIVAp84jfpz2F6nq/35r8bwYPREBgfBW85olNRp8SH+Q2qyCE9jq7
	 c/Qw6qbQ+nEQSTOmBxHor/WJyVbkG4+SKsw2+kcxbCv3/SATlHiFyPE7QahRly6j597DW
	 p+1sUAeEw69tDRpAqjLXEKM10soSVefyHhj1u4RvRDsek6GoLBGXjPRWqws1TJTfNzKWN
	 zjSWtHVGRlIVhUQmFTiFwmyCyBi85z6YKYvrAQnm5jthjiZYXKEgYzjzKEd5cQ5/U+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRofC2xh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7A1606A321
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 14:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRofC2xh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92221F00A07;
	Mon,  7 Dec 2026 14:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653183;
	bh=ABxXX6zFTnGjJEB5d9GSU0/utRRDzZsbcA4tuzGoqkA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZRofC2xhC8QG4U4Q5BKe6vKftJy2T4AuUjGFc9jzT/hFdXkqs69881euLDZdJe9zP
	 0/n6jegMNjVYmLFAbmGVKYKhIz/jYju1DUKFHDOM7Gzi0DF3HERp/mJRf5gtU+YUM/
	 R71D3uk7nCiAELAf8zHVEdZeRajIwAPr54YriG4nNYQ5T68qkadIMfkJmy8BPPO3MU
	 k9TNYUJtFPubn1T/slEYDS+tpmzPD2UOmHA0q+vZUNR7TgNhGgfAWHZ80yrL1N8Yl1
	 sqfO20mdKQOsxnCEN2fScd4CHdCmSLmb/AhrIuFDuo/3wtwOOylogudRr685HHIJiz
	 ZkhfyRSVJp5tQ==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>
Subject: [PATCH 3/3] NFSD: Raise the DRC's maximum cached reply size to 512 bytes
Date: Mon,  7 Dec 2026 09:19:40 -0500
Message-ID: <20261207141940.245045-3-cel@kernel.org>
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

nfsd_cache_update() does not cache a reply whose NFS result is longer
than 256 bytes. A successful NFSv3 CREATE, MKDIR, SYMLINK, or MKNOD
result is 216 bytes plus the length of the new object's filehandle,
so NFSD stops caching these replies once the filehandle grows past 40
bytes. Several export configurations produce filehandles that long:
btrfs subvolume exports, exports that use subtree_check, and, since
commit 2a83ffc55750 ("NFSD: Sign filehandles"), any non-root ext4 or
xfs export with sign_fh enabled.

Raise the limit to 512 bytes. The largest NFSv3 result that the DRC
caches is 280 bytes, a CREATE result carrying a 64-byte filehandle,
so every cacheable NFSv3 reply now fits. NFSv4.0 COMPOUND replies
between 257 and 512 bytes are now cached as well.

Note that the limit itself remains necessary. The DRC caps the
number of entries, not their total footprint, so the per-entry limit
is what bounds its memory use. Without it, an NFSv4.0 client can add
operations to a cacheable COMPOUND until each cached reply
approaches a page. The sizing comment above nfsd_cache_size_limit()
budgets about 1KB per entry in the worst case; the DRC's maximum
memory consumption stays within that estimate.

Fixes: 2a83ffc55750 ("NFSD: Sign filehandles")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/cache.h    | 3 +++
 fs/nfsd/nfscache.c | 4 ++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/cache.h b/fs/nfsd/cache.h
index 3bc4856e34b8..b568dabc847f 100644
--- a/fs/nfsd/cache.h
+++ b/fs/nfsd/cache.h
@@ -79,6 +79,9 @@ enum {
 /* Checksum this amount of the request */
 #define RC_CSUMLEN		(256U)
 
+/* Largest NFS result, in bytes, that the cache retains */
+#define RC_MAXREPLYLEN		(512)
+
 int	nfsd_drc_slab_create(void);
 void	nfsd_drc_slab_free(void);
 int	nfsd_reply_cache_init(struct nfsd_net *);
diff --git a/fs/nfsd/nfscache.c b/fs/nfsd/nfscache.c
index fcfa822b964d..6945ef881cc6 100644
--- a/fs/nfsd/nfscache.c
+++ b/fs/nfsd/nfscache.c
@@ -564,7 +564,7 @@ int nfsd_cache_lookup(struct svc_rqst *rqstp, unsigned int start,
  *
  * We're copying around data here rather than swapping buffers because
  * the toplevel loop requires max-sized buffers, which would be a waste
- * of memory for a cache with a max reply size of 100 bytes (diropokres).
+ * of memory for a cache of small replies.
  *
  * If we should start to use different types of cache entries tailored
  * specifically for attrstat and fh's, we may save even more space.
@@ -597,7 +597,7 @@ void nfsd_cache_update(struct svc_rqst *rqstp, struct nfsd_cacherep *rp,
 	len >>= 2;
 
 	/* Don't cache excessive amounts of data */
-	if (len > (256 >> 2)) {
+	if (len > XDR_QUADLEN(RC_MAXREPLYLEN)) {
 		nfsd_reply_cache_free(b, rp, nn);
 		return;
 	}
-- 
2.56.0

