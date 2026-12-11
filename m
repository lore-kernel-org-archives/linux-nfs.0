Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998029;
	b=faVSluAg4m6yOAgF7LkPE7P2F2+4DoVT5y/6Akqt1d6Yp+Hdh1IbXGkXNHcAfgJwvAr6
	 0YU2B9kXKUEOdrF1ZBk0B+UQCUvreMRwaI/pF1yu+9n9rhX27RgiWm3h70EJOmhwAPqrt
	 MihkjuwpLWNJ2HyulRXZmNPL8tS0+VV9XTn4chtlw3lN+4frELgDOIOlxruvDyCanCwyD
	 gPni82/yr/pBAKCmvZag3tPeCn4StX9bZcrhGzU9+xqQc8KZ24U87vyA9cOR1Q9NKku8s
	 Y3A1c1ZnKpfVDBZ/tGL4frEAVgrrduBBhwXViou8H3hRZqOJGSKwUhCw6rHVKerGacQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998029;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6/u4k7GJ9EMUgAWpCL2WVFgHflnZxr9WocZz2fzIj6w=;
	b=kP1L3OhQZ31yHhPS4BHWrA1+CndQbbrWMxu0RQWZhj1yoTptsCv5psc+3AaFet+AF5s2
	 6rkRRFhP7xOfVPcDy5Lu8KMNSoQaq6oZHx8FjwlZjLC6n8QXiSRAdqfbdOPScZ+tjJF7w
	 l6wb08l5McF1LT1mZGjh6U/AePLzEBG91jDmEKrIImfkBDKiGyH9UO9PQjSnuJ0EHVsR0
	 r1McVorCw/V1DmycUM0/II8Z7BjfIoMBeVHQHrlvYraC3WASNKkKn49LJcuxV5lh/hlgV
	 eGJ8WrYvyK8LsbQ991/sqmeFvIIFbWOTgZSYM5JcO0kfDLfKFzuFaDGdi+D6tPIs5JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bwhej+B/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931FA606A31A;
	Fri, 11 Dec 2026 14:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bwhej+B/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81FC91F00A11;
	Fri, 11 Dec 2026 14:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998029;
	bh=6/u4k7GJ9EMUgAWpCL2WVFgHflnZxr9WocZz2fzIj6w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Bwhej+B/3fXx4ba+iDf/N2YhBa7F2Odmx35ePC9ywXKFvSQjbxwt+OkX45JWOiMta
	 BQUEhyzP9JLcF1Bja6CKYJoHwBeBDJwFKmgH5U5y82lpODcVpsrZDA5XV6GabxRIBV
	 EIxaD9xxkf88KNtaiuWTdtm8+0GRwJso78sz5pZ2O1wuMmuXwwM/QGJDuPym2jaLpS
	 PXG6wHzJ8YA2TJv8AjfyW/BynszzjW4dD3GwX/MYVqhhEM9LjBkxAs8QnK9bCNfUY1
	 ziVhqSzg3DY/LHtdKQhk5lFLq/KQEH637HFzMzIcvikkraapxplv+4feQcxEZNCsIx
	 xgiIMdZ7AkImA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:18 -0500
Subject: [PATCH v2 12/23] NFS: add nfs_discard_folios()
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
Message-Id: <20261211-nfs-write-congestion-v2-12-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
In-Reply-To: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Sagi Grimberg <sagi@grimberg.me>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4770; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=3DZexgxqp4xxB1t7uD2XciynQ4Seazfk0ZzI0Y6jaFU=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN8290dkEuk+RQrpBX2ra1oQhoBdZN6/gTWj
 gvTioIsFUSJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDfAAKCRAADmhBGVaC
 FZ18EADD9aIFT0Wg9OKugfUUVQIT1xqJ66cF/ZYMpghp5M8p6rVzLBuUMtKhbAYvGFGlREhHcJI
 8cdeb5Hvy/1Bx164GWPEkdCOYa6/qIC9JmxaWhbVgxg3nwWrcRN94PdA5wA+CRezPCZWbpzpXEG
 ft/5I7FmNcb/bq240gFNLG94gSJ8ja5Ef+iKkFQpN9U7D04x5sExpzAP0Wq9KmBXgJH72cLe6hn
 DPhu07YkmTfX1+GBWOoPbhWZH9ASQgUbZYdVGAiHW8qYWjB44x1wsHfYVS8AH7qYS6YlleAo91g
 oozFQVQpuVWTXB+AAL0VVfQNUnjr6yyOo09HHYOmdw3RfNUHEPt+Slz47sZPDK9SAt4oxto295H
 kEwIuNbkuF4WztCmShSeZWYz+qa+9VtO62eAt9uD3crmQgD+G11Pnbeqek0CwOVocTy4e7INNCB
 4x3CrbiAMuDvX+JQ6c1dACALJW/++N7ncWIrY5O6rOibGtV2F4YsZTncWcmWNu93QvTLWaBtEsM
 YjQiV/koSuY6tz9CmXFAegwLk1fdrmwakJCQ7CjyrKrRnyoFUMfAte0yAHvB+FRTQbqV7xcc90R
 3gbL/FKLycx9VcitNiEn8fXfcxuFMNOi09EXyM0W6S9tsfpgDDqiolRMot7C53OdglMgPbgomDV
 fM1MqBqBA4M66Ag==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Add a helper that drops the cached writes of a file whose data nothing
can read again, such as a file whose last link has been removed.

nfs_discard_folios() cancels the write requests that are dirty or
waiting on the commit list, and then drops the folios that are clean.
It doesn't wait for I/O that is already in flight. A COMMIT in
particular lasts until the server has written the file's data to disk,
which can take seconds and is wasted on a file that is being deleted.
So it skips a folio that someone else has locked, a folio whose WRITE
is in flight, and, with the new nonblock mode of
nfs_lock_and_join_requests(), a folio whose requests a WRITE or COMMIT
in flight has locked. That I/O finishes on its own and releases its
requests.

It shares the code that cancels a folio's requests with
nfs_wb_folio_cancel(), which waits instead of skipping.

There are no callers yet.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/internal.h |  1 +
 fs/nfs/write.c    | 66 +++++++++++++++++++++++++++++++++++++++++++++----------
 2 files changed, 55 insertions(+), 12 deletions(-)

diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 7f4cf42b4e2c..e735901a04f5 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -647,6 +647,7 @@ void nfs_write_congestion_charge(struct nfs_pgio_header *hdr);
 void nfs_write_congestion_uncharge(struct nfs_pgio_header *hdr);
 int nfs_flush_nowait(struct address_space *mapping);
 void nfs_flush_async_init(struct nfs_inode *nfsi);
+void nfs_discard_folios(struct inode *inode);
 extern void nfs_pageio_init_write(struct nfs_pageio_descriptor *pgio,
 			struct inode *inode, int ioflags, bool force_mds,
 			const struct nfs_pgio_completion_ops *compl_ops);
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index eec47de630b4..823ad9292dd2 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -2490,20 +2490,20 @@ int nfs_wb_all(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(nfs_wb_all);
 
-int nfs_wb_folio_cancel(struct inode *inode, struct folio *folio)
+/*
+ * Cancel all write requests of @folio, which must be locked and not under
+ * writeback, and clear its dirty bit. With @nonblock, fail with -EAGAIN
+ * instead of waiting for a request that I/O in flight has locked.
+ */
+static int nfs_folio_cancel_requests(struct folio *folio, bool nonblock)
 {
 	struct nfs_page *req;
-	int ret = 0;
-
-	folio_wait_writeback(folio);
-
-	/* blocking call to cancel all requests and join to a single (head)
-	 * request */
-	req = nfs_lock_and_join_requests(folio, false);
 
-	if (IS_ERR(req)) {
-		ret = PTR_ERR(req);
-	} else if (req) {
+	/* cancel all requests and join them to a single (head) request */
+	req = nfs_lock_and_join_requests(folio, nonblock);
+	if (IS_ERR(req))
+		return PTR_ERR(req);
+	if (req) {
 		/* all requests from this folio have been cancelled by
 		 * nfs_lock_and_join_requests, so just remove the head
 		 * request from the inode / page_private pointer and
@@ -2512,9 +2512,51 @@ int nfs_wb_folio_cancel(struct inode *inode, struct folio *folio)
 		nfs_unlock_and_release_request(req);
 		folio_cancel_dirty(folio);
 	}
+	return 0;
+}
 
-	return ret;
+int nfs_wb_folio_cancel(struct inode *inode, struct folio *folio)
+{
+	folio_wait_writeback(folio);
+	return nfs_folio_cancel_requests(folio, false);
+}
+
+/**
+ * nfs_discard_folios - drop a file's cached writes without waiting
+ * @inode: inode of a file whose data nothing can read again
+ *
+ * Cancel the write requests that are dirty or waiting on the commit list,
+ * and drop the folios that are then clean. Skip a folio whose WRITE is in
+ * flight, whose requests are locked by a WRITE or COMMIT in flight, or that
+ * someone else has locked: that I/O completes on its own and releases its
+ * requests. Waiting for it would mean waiting for the server to commit data
+ * that is about to be deleted.
+ */
+void nfs_discard_folios(struct inode *inode)
+{
+	struct address_space *mapping = inode->i_mapping;
+	struct folio_batch fbatch;
+	pgoff_t index = 0;
+	unsigned int i;
+
+	folio_batch_init(&fbatch);
+	while (filemap_get_folios(mapping, &index, (pgoff_t)-1, &fbatch)) {
+		for (i = 0; i < folio_batch_count(&fbatch); i++) {
+			struct folio *folio = fbatch.folios[i];
+
+			if (!folio_trylock(folio))
+				continue;
+			if (folio->mapping == mapping &&
+			    !folio_test_writeback(folio))
+				nfs_folio_cancel_requests(folio, true);
+			folio_unlock(folio);
+		}
+		folio_batch_release(&fbatch);
+		cond_resched();
+	}
+	invalidate_mapping_pages(mapping, 0, -1);
 }
+EXPORT_SYMBOL_GPL(nfs_discard_folios);
 
 /**
  * nfs_wb_folio_reclaim - Write back all requests on one page

-- 
2.56.1

