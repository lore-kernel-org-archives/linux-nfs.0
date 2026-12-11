Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998034;
	b=l2wSQIglAX5jKxcQTlDqjFge7Brm1TJLldO6C7T9VvvRcLxDXvGdBt5FjWEr3fzf4h5x
	 lyKw2ktaHrhLWPuGyjI7AZGBJdMk23UknCB07vGWGQ54g1MYfNUbEJZ82Z/rCgppIyD7j
	 VazADU5evkJ5irInUtZ+F74BuDtAK2DGnDI3Mk4994FOy65B5jCrgMjukRdD4nsnCbIIA
	 P3+CmjQVx0afSOInvdpusZl2hIn8oB+UblMzM57R3xSmjqj2BI4pKlUk8VUQeTEhqa5UR
	 OUW07KXHTX8oHbEV0JkFqDaid47f55CVSkeyKC9mQ+z/vrASadwSDoBjzNyQ5ilyhPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998034;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+l6SGDXgtWGgjYGARhgHyCtWLTvQ7HXMCcfKwImZ2Hw=;
	b=AmYmSlpRcz6XKGLI1PvCFVKv0wsAh9UHz1vtbivxvBcWDklwUrN6FPwG9IOy3Kb3rVIf
	 FvGrYWBFXOf67ESvpBjmjA69PcvZqOp47jNsgzGBBcbiHL/+Jxh1glYohfzXmSb1ltzIO
	 WOEu/9eDEiguklSshEfHR7m4HVYibmvxLicMPQRqCR97ChRQuHhTiZvpq65AL99l+lA+e
	 L8WBoxlcFK7r4sSL1Dd40trs83m9go01QmQk7kKSD7U9dJ/osXxwTNoOivoVokR77jGFj
	 cAwy2PlXR4yLEU2ELdLQSNK2vRrLA031K+GStLvZjFEjIVVPd8YiBl4s0FI9LgBfwKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0vTFzyV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1261606A33E;
	Fri, 11 Dec 2026 14:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0vTFzyV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA6901F00A13;
	Fri, 11 Dec 2026 14:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998034;
	bh=+l6SGDXgtWGgjYGARhgHyCtWLTvQ7HXMCcfKwImZ2Hw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=h0vTFzyVy41m/IDi9cM3r8bsFf0wzC3nWsl3BKE+g0f37AhOD3EnFGGwsA8dpRZ73
	 hZfUlYdQlfGdbOXyEjLFxgbttMV89ShKED7gDL9OVqm6gn8gxVKZPq8X7Ce2os8M+d
	 QhrOKNOBIpELm3j/kf9d3lqJ41wKnzlKcw6M94y2qvVz8oQ/WSRVL+ucQCDGH13ZGP
	 TBh6emRygNFLgUXtyjr2y97Dmaf6UJI/gTxwDqh2iN08+jh0nkJDbi8bNJOlazyXUR
	 S9+I+XVxhePc4OoASC+77ySkRlxJPXX6cK5qLq6OaUhNDuAc7rwkeQ5BdWJnMIcQJU
	 T2ksdO5ZczKsA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:23 -0500
Subject: [PATCH v2 17/23] NFS: count an inode's requests by close
 generation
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
Message-Id: <20261211-nfs-write-congestion-v2-17-decc926ca54e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10145; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=ufXFKSmHTpqkdNhB+pQx4kRDfQvZX8zktjyiQbzQHN4=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN+zY3wUAa+oBZqCW+J0mIeEego6uRMpD8rd
 opKxwhOFjKJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDfgAKCRAADmhBGVaC
 FWpZEACR7n2hX1Cilsqf7NjgesJj+YErZs/8Leud9hVBV9ONufuVDR5w3C7jOfWJ8l8dYYZTGpG
 YujHhz44FUNxvmZodoW9+KfZioiwYEwLhD/nuIuOLSmbAZJaZugCfVFNkBMnDE2EGROsz+nkN6W
 uhCkqQnUa12lZPxvwPLBsNQMYxFIbv3sbcqcrotol5BahLRhJcAPXzLIdj+4HOR8Hinuemk20PF
 cP8fWsFqLb595t9e7WCzpFmUUE5G/fstXIZxiXX5p9ZvO/D5z1Dcb5oc43ODsjFtocNWgpyEAvz
 84hI2s86LIxd0fHcGoVFvWumI9eU2DsCuJj93priB6JSTYdcHU5t3QA7Elfdb7tH5QnlGL4Jjna
 Bimr7zPZI8mmE3EZzVLSsxsivSYX58MYKxQ8xUKsOFVZ84ORH7D/4B+ziBRp371LNTbD9Xla6lR
 jwuqcth8Xp0rMC3MLIMOx5Sw6eWL47jeYVUaXxHIrJlZDO1Vlj18uXPyZ58r95w4nWz3ArV67FJ
 u8MReWaXi0CFJ9+hsU9E6U0r0V3EPlecUV28DfDd8MY2wm2R2Vwakebz1+AA2Vpe0fexoYFPUfl
 ppi2j5oykP1jNwX/HFzQNIjg+Fd5efh7kOCQFo5YCSREyU0rGTWVkU8NupLE0izYnBJyO8vYVpt
 3Bq/XK6LXCJw/ng==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

A later patch makes the return of a write delegation wait until the data
written before the last close() under the delegation is on the server,
since close-to-open consistency covers that data. The client keeps that
data cached past the close(), so to know when it is on the server, count
the requests that an inode holds, which nrequests counts, in two parts as
well: those made before the last close() under a write delegation, and
those made since.

Each request takes the inode's generation number when it is made, and
nfs_requests_mark_closed() bumps the generation and moves the requests
made so far to the first part, which nfs_requests_before_close() reads.
The subrequests of a page group take the head's generation, so that
joining the group can't move data from one part to the other. Every byte
written before the close() is in one of these requests, or already on the
server: write() puts its data in a request at once, and so does a store
through a shared mapping, which faults again once its folio's writeback
has started. A request leaves the count only once its data is on the
server, written FILE_SYNC or committed, or once its WRITE or COMMIT has
failed, which is what fsync() already relies on through nrequests.

The page cache tags can't give this: they don't show the COMMITs that
are still owed, and a file that is still open for write may never be
clean, while the data written before its last close() still has to reach
the server.

The counters are protected by the mapping's i_private_lock, which
nfs_inode_add_request() already takes. Each struct nfs_page gets a
32-bit wb_gen, which grows it from 96 to 104 bytes on 64-bit. Nothing
marks a close() yet, so all requests stay in the second part.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/inode.c           |  3 ++
 fs/nfs/internal.h        |  3 ++
 fs/nfs/pagelist.c        |  3 +-
 fs/nfs/write.c           | 85 +++++++++++++++++++++++++++++++++++++++++++++---
 include/linux/nfs_fs.h   |  4 +++
 include/linux/nfs_page.h |  1 +
 6 files changed, 94 insertions(+), 5 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 3817b78f7602..caf2b0fb5456 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -414,6 +414,9 @@ nfs_ilookup(struct super_block *sb, struct nfs_fattr *fattr, struct nfs_fh *fh)
 static void nfs_inode_init_regular(struct nfs_inode *nfsi)
 {
 	atomic_long_set(&nfsi->nrequests, 0);
+	nfsi->nreq_before_close = 0;
+	nfsi->nreq_since_close = 0;
+	nfsi->req_gen = 0;
 	atomic_long_set(&nfsi->redirtied_pages, 0);
 	INIT_LIST_HEAD(&nfsi->commit_info.list);
 	atomic_long_set(&nfsi->commit_info.ncommit, 0);
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index e735901a04f5..b4f44dfe4f31 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -647,6 +647,9 @@ void nfs_write_congestion_charge(struct nfs_pgio_header *hdr);
 void nfs_write_congestion_uncharge(struct nfs_pgio_header *hdr);
 int nfs_flush_nowait(struct address_space *mapping);
 void nfs_flush_async_init(struct nfs_inode *nfsi);
+void nfs_request_count(struct inode *inode, struct nfs_page *req);
+void nfs_requests_mark_closed(struct inode *inode);
+unsigned long nfs_requests_before_close(struct inode *inode);
 void nfs_discard_folios(struct inode *inode);
 extern void nfs_pageio_init_write(struct nfs_pageio_descriptor *pgio,
 			struct inode *inode, int ioflags, bool force_mds,
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index c71c24ab60fe..f779fe36b728 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -327,6 +327,7 @@ nfs_page_group_init(struct nfs_page *req, struct nfs_page *prev)
 		req->wb_head = prev->wb_head;
 		req->wb_this_page = prev->wb_this_page;
 		prev->wb_this_page = req;
+		req->wb_gen = req->wb_head->wb_gen;
 
 		/* All subrequests take a ref on the head request until
 		 * nfs_page_group_destroy is called */
@@ -339,7 +340,7 @@ nfs_page_group_init(struct nfs_page *req, struct nfs_page *prev)
 			inode = nfs_page_to_inode(req);
 			set_bit(PG_INODE_REF, &req->wb_flags);
 			kref_get(&req->wb_kref);
-			atomic_long_inc(&NFS_I(inode)->nrequests);
+			nfs_request_count(inode, req);
 		}
 	}
 }
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 823ad9292dd2..9e9695e7239a 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -144,12 +144,49 @@ static void nfs_io_completion_put(struct nfs_io_completion *ioc)
 		kref_put(&ioc->refcount, nfs_io_completion_release);
 }
 
+/*
+ * The requests that an inode holds, which nrequests counts, are also
+ * counted in two parts: those made before the last close() under a write
+ * delegation (see nfs_requests_mark_closed()), and those made since. A
+ * request leaves the count once its data is on the server, written
+ * FILE_SYNC or committed, or once its WRITE or COMMIT has failed. The
+ * subrequests of a page group take the head's generation, so that joining
+ * the group can't move data from one part to the other.
+ */
+void nfs_request_count(struct inode *inode, struct nfs_page *req)
+{
+	struct nfs_inode *nfsi = NFS_I(inode);
+
+	spin_lock(&inode->i_mapping->i_private_lock);
+	if (req->wb_gen == nfsi->req_gen)
+		nfsi->nreq_since_close++;
+	else
+		WRITE_ONCE(nfsi->nreq_before_close,
+			   nfsi->nreq_before_close + 1);
+	spin_unlock(&inode->i_mapping->i_private_lock);
+	atomic_long_inc(&nfsi->nrequests);
+}
+
+static void nfs_request_uncount(struct inode *inode, struct nfs_page *req)
+{
+	struct nfs_inode *nfsi = NFS_I(inode);
+
+	atomic_long_dec(&nfsi->nrequests);
+	spin_lock(&inode->i_mapping->i_private_lock);
+	if (req->wb_gen == nfsi->req_gen)
+		nfsi->nreq_since_close--;
+	else
+		WRITE_ONCE(nfsi->nreq_before_close,
+			   nfsi->nreq_before_close - 1);
+	spin_unlock(&inode->i_mapping->i_private_lock);
+}
+
 static void
 nfs_page_set_inode_ref(struct nfs_page *req, struct inode *inode)
 {
 	if (!test_and_set_bit(PG_INODE_REF, &req->wb_flags)) {
 		kref_get(&req->wb_kref);
-		atomic_long_inc(&NFS_I(inode)->nrequests);
+		nfs_request_count(inode, req);
 	}
 }
 
@@ -488,7 +525,7 @@ nfs_destroy_unlinked_subrequests(struct nfs_page *destroy_list,
 
 		if (test_and_clear_bit(PG_INODE_REF, &subreq->wb_flags)) {
 			nfs_release_request(subreq);
-			atomic_long_dec(&NFS_I(inode)->nrequests);
+			nfs_request_uncount(inode, subreq);
 		}
 
 		/* subreq is now totally disconnected from page group or any
@@ -1184,6 +1221,44 @@ int nfs_flush_nowait(struct address_space *mapping)
 }
 EXPORT_SYMBOL_GPL(nfs_flush_nowait);
 
+/**
+ * nfs_requests_mark_closed - note a close() under a write delegation
+ * @inode: inode of the file being closed
+ *
+ * Mark the requests that @inode holds now as holding data written before
+ * a close(), which nfs_requests_before_close() counts until they are
+ * gone. Every byte written before the close() is in one of them, or
+ * already on the server: write() puts its data in a request at once, and
+ * so does a store through a shared mapping, which faults again once its
+ * folio's writeback has started.
+ */
+void nfs_requests_mark_closed(struct inode *inode)
+{
+	struct nfs_inode *nfsi = NFS_I(inode);
+
+	spin_lock(&inode->i_mapping->i_private_lock);
+	nfsi->req_gen++;
+	WRITE_ONCE(nfsi->nreq_before_close,
+		   nfsi->nreq_before_close + nfsi->nreq_since_close);
+	nfsi->nreq_since_close = 0;
+	spin_unlock(&inode->i_mapping->i_private_lock);
+}
+EXPORT_SYMBOL_GPL(nfs_requests_mark_closed);
+
+/**
+ * nfs_requests_before_close - count requests from before the last close()
+ * @inode: inode to check
+ *
+ * Return: the number of requests that @inode holds that were made before
+ * the last nfs_requests_mark_closed(). Once it is 0, all data written
+ * before that close() is on the server.
+ */
+unsigned long nfs_requests_before_close(struct inode *inode)
+{
+	return READ_ONCE(NFS_I(inode)->nreq_before_close);
+}
+EXPORT_SYMBOL_GPL(nfs_requests_before_close);
+
 /*
  * Insert a write request into an inode
  */
@@ -1200,6 +1275,8 @@ static void nfs_inode_add_request(struct nfs_page *req)
 	spin_lock(&mapping->i_private_lock);
 	set_bit(PG_MAPPED, &req->wb_flags);
 	folio->private = req;
+	req->wb_gen = nfsi->req_gen;
+	nfsi->nreq_since_close++;
 	spin_unlock(&mapping->i_private_lock);
 	atomic_long_inc(&nfsi->nrequests);
 	/* this a head request for a page group - mark it as having an
@@ -1215,7 +1292,7 @@ static void nfs_inode_add_request(struct nfs_page *req)
  */
 static void nfs_inode_remove_request(struct nfs_page *req)
 {
-	struct nfs_inode *nfsi = NFS_I(nfs_page_to_inode(req));
+	struct inode *inode = nfs_page_to_inode(req);
 
 	nfs_page_group_lock(req);
 	if (nfs_page_group_sync_on_bit_locked(req, PG_REMOVE)) {
@@ -1235,7 +1312,7 @@ static void nfs_inode_remove_request(struct nfs_page *req)
 	nfs_page_group_unlock(req);
 
 	if (test_and_clear_bit(PG_INODE_REF, &req->wb_flags)) {
-		atomic_long_dec(&nfsi->nrequests);
+		nfs_request_uncount(inode, req);
 		nfs_release_request(req);
 	}
 }
diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
index 1ef4eedcbe6b..834d6d64d367 100644
--- a/include/linux/nfs_fs.h
+++ b/include/linux/nfs_fs.h
@@ -221,6 +221,10 @@ struct nfs_inode {
 		/* Regular file */
 		struct {
 			atomic_long_t	nrequests;
+			/* nrequests, before and since a delegated close() */
+			unsigned long	nreq_before_close;
+			unsigned long	nreq_since_close;
+			u32		req_gen;
 			atomic_long_t	redirtied_pages;
 			struct nfs_mds_commit_info commit_info;
 			struct mutex	commit_mutex;
diff --git a/include/linux/nfs_page.h b/include/linux/nfs_page.h
index a0b4e70a5d2b..68252553b33f 100644
--- a/include/linux/nfs_page.h
+++ b/include/linux/nfs_page.h
@@ -60,6 +60,7 @@ struct nfs_page {
 	struct nfs_page		*wb_head;       /* head pointer for req list */
 	unsigned short		wb_nio;		/* Number of I/O attempts */
 	unsigned int		wb_nr_pinned;	/* Number of pinned pages */
+	u32			wb_gen;		/* nfs_inode->req_gen when made */
 };
 
 struct nfs_pgio_mirror;

-- 
2.56.1

