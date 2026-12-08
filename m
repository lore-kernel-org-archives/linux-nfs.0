Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702755;
	b=2hA+FOyzq3r+Xamfh/lFuo0E7Q0wh5l/UlCtGxpaLgE7U5G+EcN5QuIoXjO1CpzsM2kl
	 H9I4K9kboaZY2bgA8VQOM0owvu2LA1SdwStNIqk33whIDk+TodE+ZWAl7ngZ3+txIlU5S
	 nv8kjuOv9e/b/q185GGnKLd6DIuNB3CYshZ3K/3Pj+o/WiuQKf0S9kgz+lw+sFIB32oAO
	 KPEaKBES/J3vGL4jFw/gy911b28u8c013eStDIdTAF7324WY9eeO9E66Nf51nda1v8NHq
	 Sijl+jMk6L9TFIRbgCNOukXPgWfoRcUQi8NYyDt7awDWHu4bHZUxfdAiRrcyc9Lt4MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ezIKlYIkthGTOMmTk4gxVDmjkYel+PZrcnnZ/4vSKTk=;
	b=lwV0am0gIAbWs8hT16cLoP2A6G2JoDbOzm11aHYGKDtSs2XxiNYkSJiMNLRpMfc1ZtMS
	 2QBhflBN0vt/irCnktiAty6zkqr1N/sMWWGQP9WaLF3ny/HX0Ig02nNtOcHjg5Mh4exwV
	 hiux2PtrhadQK09HCTr+EKZ7TZy+4wEfb6c1yT/ph1eFodRnqU+rauN9zBKqKacDet74Q
	 gXop9z3lFY2v2OWssSNqAcpGE2NfbAF2wgVEEcYFFXfDGbLx+q/CkBwX/L0JGjYqgnscs
	 p/rImmc78VAnAz9B18ceYJfzOKp3szQkFkm5AHUYAqMUMHY3lp5nPDp3Lok7bjE1Sxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KA+UhRbs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84DD606A33E;
	Tue,  8 Dec 2026 04:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KA+UhRbs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0271F00A07;
	Tue,  8 Dec 2026 04:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702755;
	bh=ezIKlYIkthGTOMmTk4gxVDmjkYel+PZrcnnZ/4vSKTk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KA+UhRbsszaMkN16hyQYUNL5pKDpZwGRbdor8TzKmAneB6Ba4IPqK5tol/MR5KWyO
	 tFalLVIU49pbr90Ro26QDO0D9bfKK8b+gk6bCo6ijVL6203lO81cG9+7YtGV/wbCKC
	 eaJljFekvH77scdScvm14EF6FBRkoNswS+Ikd4m2E8+ZTgQFGvmWe37NQFlRIvg9qh
	 kQ18peQ4FAopEl4DrOxd7otbahz/rTJBxBuD1Nhx5QUxykL3kU9R8ak2alxx85HYBR
	 SyTGCCt6EeJAApX7TPvua7/PMWR9+CrplDa2+E+v21OUUBiHH28347oNKFH/9xd4XQ
	 j2Pd1fuqLB5mg==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 2/5] mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there
Date: Mon,  7 Dec 2026 23:05:43 -0500
Message-ID: <20261208040551.94273-3-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261208040551.94273-1-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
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

A cached lookup that finds a dropbehind folio clears the flag and
subtracts the folio from WB_DONTCACHE_DIRTY if PG_dirty is set.  That
test races with the dirtying of the folio.  filemap_dirty_folio() sets
PG_dirty before folio_account_dirtied() counts the folio, so a lookup in
between subtracts a folio that was never added.  The lookup also does
not hold the folio lock.  Every other path that subtracts a dirty folio
from the counter holds it, so the lookup can subtract the folio a second
time.  Either way the counter drifts, and once it is negative the
DONTCACHE writeback kick writes nothing.

Fix this by having filemap_clear_dropbehind() clear the dropbehind flag
of a folio that a cached lookup found, and take the folio off
WB_DONTCACHE_DIRTY if it is counted there.  With the folio locked and
the i_pages lock held, the folio is counted if both PG_dirty and the
dirty tag are set.  A folio that another task has locked keeps the
flag.

Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 mm/filemap.c | 42 ++++++++++++++++++++++++++++--------------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 26f776e679ab5..fd79ca97cc750 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1956,22 +1956,36 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	return folio;
 }
 
-/* Clear the dropbehind flag of a folio that a cached lookup found. */
+/*
+ * Clear the dropbehind flag of a folio that a cached lookup found, and take
+ * the folio off WB_DONTCACHE_DIRTY if it is counted there.  With the folio
+ * locked and the i_pages lock held, the folio is counted if both PG_dirty and
+ * the dirty tag are set.  A folio that another task has locked keeps the flag.
+ */
 static void filemap_clear_dropbehind(struct address_space *mapping,
-				     struct folio *folio)
+				     struct folio *folio, bool locked)
 {
-	if (!folio_test_clear_dropbehind(folio))
-		return;
-	if (folio_test_dirty(folio) && mapping_can_writeback(mapping)) {
-		struct inode *inode = mapping->host;
-		struct bdi_writeback *wb;
-		struct wb_lock_cookie cookie = {};
-		long nr = folio_nr_pages(folio);
+	unsigned long flags;
 
-		wb = unlocked_inode_to_wb_begin(inode, &cookie);
-		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
-		unlocked_inode_to_wb_end(inode, &cookie);
+	if (!locked) {
+		if (!folio_trylock(folio))
+			return;
+		if (unlikely(folio->mapping != mapping))
+			goto out;
 	}
+	if (!mapping_can_writeback(mapping)) {
+		folio_clear_dropbehind(folio);
+		goto out;
+	}
+	xa_lock_irqsave(&mapping->i_pages, flags);
+	if (folio_test_clear_dropbehind(folio) && folio_test_dirty(folio) &&
+	    xa_get_mark(&mapping->i_pages, folio->index, PAGECACHE_TAG_DIRTY))
+		wb_stat_mod(inode_to_wb(mapping->host), WB_DONTCACHE_DIRTY,
+			    -(long)folio_nr_pages(folio));
+	xa_unlock_irqrestore(&mapping->i_pages, flags);
+out:
+	if (!locked)
+		folio_unlock(folio);
 }
 
 /**
@@ -2105,8 +2119,8 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 	if (!folio)
 		return ERR_PTR(-ENOENT);
 	/* not an uncached lookup, clear uncached if set */
-	if (!(fgp_flags & FGP_DONTCACHE))
-		filemap_clear_dropbehind(mapping, folio);
+	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_dropbehind(folio))
+		filemap_clear_dropbehind(mapping, folio, fgp_flags & FGP_LOCK);
 	return folio;
 }
 EXPORT_SYMBOL(__filemap_get_folio_mpol);
-- 
2.52.0

