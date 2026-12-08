Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702754;
	b=hsh3+2HFYiACSt36PJ5SZ7muJ9FmpXa/ZfDXpTAtvsBotdcLxNTIFvygASktW4f9DHfT
	 EdkMz/xgk5lAgBsuunDHWBqf0/S4wdi6aL8NhEiQOOI+d6m2Mbo2G0RNhhZa3FwhM9/58
	 QOcKztB2uyf1X0OKwRbujsFNts1eHMY3FYElQv9TxYC3Sb7S2x3QNevpi+Zxlrh3AlKyi
	 bUSIUKRfIqCH4GovAhKoxiYg0vYxRVAFXq0irbZ1qGeZ1o2z2PBh/br/9OekU0JJFtDKc
	 K3H5SRcFT4M0ZWx8vmLGiEFe9FonAdfM/gNkdRKgbDq3aDFd7oQ88rK9FJGMvIKPNWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AYQJjWCvWC6JNJSnBUiGKR1xZAFfKuBaeApaPtdxrBQ=;
	b=u3Ebp77Viv0tmdYSUC3XmvwL2LinDqmz/BmJ/jwLNLyrdrwXO1MQjqzKBVYhib5dTfpf
	 VFxQfn2pumBkUf51iSNA/o8QFU59LsM4LrE6zIqs3j5Cfbk7sTjh0P7C9OetbY5D8YGBq
	 F4VzooLr9ub9ox2pWFIs8XLFPH/OGvtbhDI3OR2ZxPfIZUmumPO3djwvbiQn8QiNt4h06
	 JGUZwOB/CnWCkQqpLazzrhhwPtdoEu4621Z02BlZnwlE2DHKtsTKfh5pKLxoU6hlxmqaz
	 xkr5aIXVvfe1FAl9e7N1rKgzZBh8aMu605GiFmiKKL0jbIUki/AqUfULQXctA/dq1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrSUf6Jf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EECB606A335;
	Tue,  8 Dec 2026 04:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrSUf6Jf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029F11F0092B;
	Tue,  8 Dec 2026 04:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702754;
	bh=AYQJjWCvWC6JNJSnBUiGKR1xZAFfKuBaeApaPtdxrBQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HrSUf6JfR4LMVZiOUleg7Z2i0IvOvhvG6DuJWZIIXTgdTLn36gRQ37n/b1WgfTaLg
	 GbFnhk5nl9UdU3buHm+HKvqnn5pHEWbDCj6n4JXYoYnVgqT3D61he6DLnEP1tfNQhV
	 zwRlR9imw3w3ij4nt6tbPZS+fHKlTyl/QR8pi10y2O9TBbaxKUNXqQs33rWuDde5Yj
	 ktewa85n61+Nfn/RG77uL/LNldqcWreRhqJbbR69j6NK3Fjtzw6+fg3j5vw76R0KTv
	 q8iap/yVLqvzTATI9Tr1VOErxoxUgKpkCLFfv7e1AtfZ31EMVOrt7vWzcJGcLnxubz
	 9emSBuAmxJ1xQ==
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
Subject: [PATCH 1/5] mm: move clearing the dropbehind flag of a found folio into a helper
Date: Mon,  7 Dec 2026 23:05:42 -0500
Message-ID: <20261208040551.94273-2-snitzer@kernel.org>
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

Move the code in __filemap_get_folio_mpol() that clears PG_dropbehind
on a folio found by a cached lookup, and takes the folio off
WB_DONTCACHE_DIRTY, into filemap_clear_dropbehind().  No functional
change.  The next patch changes the helper.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 mm/filemap.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index 5895c9a7bd4ca..26f776e679ab5 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1956,6 +1956,24 @@ void *filemap_get_entry(struct address_space *mapping, pgoff_t index)
 	return folio;
 }
 
+/* Clear the dropbehind flag of a folio that a cached lookup found. */
+static void filemap_clear_dropbehind(struct address_space *mapping,
+				     struct folio *folio)
+{
+	if (!folio_test_clear_dropbehind(folio))
+		return;
+	if (folio_test_dirty(folio) && mapping_can_writeback(mapping)) {
+		struct inode *inode = mapping->host;
+		struct bdi_writeback *wb;
+		struct wb_lock_cookie cookie = {};
+		long nr = folio_nr_pages(folio);
+
+		wb = unlocked_inode_to_wb_begin(inode, &cookie);
+		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
+		unlocked_inode_to_wb_end(inode, &cookie);
+	}
+}
+
 /**
  * __filemap_get_folio_mpol - Find and get a reference to a folio.
  * @mapping: The address_space to search.
@@ -2087,19 +2105,8 @@ struct folio *__filemap_get_folio_mpol(struct address_space *mapping,
 	if (!folio)
 		return ERR_PTR(-ENOENT);
 	/* not an uncached lookup, clear uncached if set */
-	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio)) {
-		if (folio_test_dirty(folio) &&
-		    mapping_can_writeback(mapping)) {
-			struct inode *inode = mapping->host;
-			struct bdi_writeback *wb;
-			struct wb_lock_cookie cookie = {};
-			long nr = folio_nr_pages(folio);
-
-			wb = unlocked_inode_to_wb_begin(inode, &cookie);
-			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
-			unlocked_inode_to_wb_end(inode, &cookie);
-		}
-	}
+	if (!(fgp_flags & FGP_DONTCACHE))
+		filemap_clear_dropbehind(mapping, folio);
 	return folio;
 }
 EXPORT_SYMBOL(__filemap_get_folio_mpol);
-- 
2.52.0

