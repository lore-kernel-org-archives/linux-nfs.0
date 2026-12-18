Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598019;
	b=jkrQa+gePBfiRmDBJB6f8LYgB8HkQAJk72Uu2+/HOLsxSfeFTUdH4nY5aM38ftf95HAL
	 2P1KTck9FnoZ96iMn5mqLvqnxpqBVZkiutgTYC3P39LYYJIPC/vZbNsKbdslO01c5FxmX
	 xMre7Ee0ZaXLZF4lA8KMk4gXzEXiUmankgeiNiVWraUyCuK7221pYOMrw6O6EWBOf8Dw+
	 8gg34g8Tia3V8vqQh2KpbUVg2U+GX3zytTBe5CeEDxB3J+hdt1KWPgslHdnyQCcRKcNop
	 Jl+kZQmkD1tJfbiOvHoOwov/gDOecO5Nv3UowjkQWEdjDr8C1WtzIe/Hd3QKYNNHqrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598019;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cnd28NAacSjgDmfa3hT381hgftCOEocRdWmsa+z1/hY=;
	b=s3Rp256M7WGGTcf04VBhKStUz2VKNa7oIic8LX1PYVc8mMDbmOfZDw/D4Ac48N4vGINw
	 FZjkEtJqAsvWNe639skHuN0+b2livcxMED5hgW1Soc2ug1mxZ4+OUQDY6zXTX4G5KzNXN
	 TmJuhUOvTayYNFUw+xQtQw00eEINE1cfd59KD980SUn5cHKk1JoQlRq3tyvK/1a608Zfl
	 0y2+9TwrSf3WA2Z+0PAa0H/FwV1+jz7Xzf3UoaQwJpG+vKotkMu5AAJwqNI8TqvAJhvT6
	 C+f7a705K3owJzjKrRV1t0/lgLlZYbg1r4HsBZ8V3TpkaxePpyhAjqczVtMTkUXveig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mICQEn+z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1909F606A68C;
	Fri, 18 Dec 2026 12:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mICQEn+z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0527D1F000E7;
	Fri, 18 Dec 2026 12:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598019;
	bh=cnd28NAacSjgDmfa3hT381hgftCOEocRdWmsa+z1/hY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mICQEn+zO3wf0mqSnC66sidizaCGTdVPMm1JOv9EfFhI4sYzqodlbmOWKxkULDb5E
	 s5i6QhErMTRpICyssE82ZaylnAjN7U1woLkTQAEg1Lf+qI+PhpG/XGKAdrpiNZn7w9
	 ORxPOG5PhCf3wYPXMsnF9sB5rpGYCkvF/B5qukwIQtbWE+Hn0Hrf2wIpPJBNAOmMjC
	 bUrxXPRVSESK7CXECdV9TEmWtH72YUkPmkgcrEIAunG+gcN+wVFda1D5jpcx/cxDq0
	 Emj8Fu/8/jN08C9zIpr/Vnd+fp27/mPPZhEixSUr7NJGyMIYHp2q3DUloSrCznq1w/
	 0VZFkRrWMiBAA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:29 -0500
Subject: [PATCH v3 20/26] NFS: count an inode's requests by close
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
Message-Id: <20261218-nfs-write-congestion-v3-20-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
In-Reply-To: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=10496; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=iBPqk21tZE4n+bDvBuxZhJXk3+CByTE6xb8RJuGzMXQ=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSso61tdiqPyp0gRnpv259s97Dh8ckbFgxwjh
 5pUWc9OOtCJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrKAAKCRAADmhBGVaC
 FcVdD/0bAGV8CzmmTphwGO0m1pqiVY0EbJK6tKfLiU5z1CNmHoBxNnMm4xQv4mzeKBfbW74muud
 0Sn7fEheIAbiWFVjmOlM8KIeKvU19nArzxKZvRDajpVl6GqeN4ygAIT2v4tYK+GFuKqpEwwrOEE
 oDeCIdr9mMYrXrMPEE4Q0GV6z3SikrFBul3vL26JW6CKm1awOS3oZhZs7qYoOw1w6O8hgYnrFBi
 KmT0lVZsyMKs+pth4c3tgLpkvek9maohL/R5qplhEUAsPj997hhVC50GVg0BAipbhS5GrwzH6js
 mJyb+ul9dV4sPnuiTbfvOMVuTr4TdRqD/ZDz7hTWWugwGz0zKcyDqxzbyvfDz9n+7rHw0a3/h2F
 WZr1mDtbj2bgYoAhaND0XKkXU7/N+lqjcpJuOnFUZ7qCdInpM85CSuUUAD0NKntYnZuFPMMkU+o
 yog6RmE29vbeZ90YpQQHk/EJNth9ZKXzBv3nhxADTY4pJXqA0jp3BAbqxOh1cukxoWf2BXy7Bil
 hHIDip112a+YuFmc+Yt9P/qpkjWjiiej/bV0g+yJWG8SHySZSJCVfrGz4cZXsM+H9E5iGVJk7cn
 wwrM3eB3Y/zczC7PGgf5Zz1C6p8DD7lFNBrjUXIDqAqZeDHkVA7dXywACGOz5yUXHjF1g5BdRfZ
 v6gFCSwvBtJpQXw==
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
32-bit wb_gen, which grows it from 96 to 104 bytes on 64-bit; with
64-byte cache lines, both round up to the same 128-byte slab object.
On 32-bit, it grows the struct from 64 to 68 bytes. Nothing
marks a close() yet, so all requests stay in the second part.

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/inode.c           |  3 ++
 fs/nfs/internal.h        |  3 ++
 fs/nfs/pagelist.c        |  3 +-
 fs/nfs/write.c           | 87 +++++++++++++++++++++++++++++++++++++++++++++---
 include/linux/nfs_fs.h   |  4 +++
 include/linux/nfs_page.h |  1 +
 6 files changed, 96 insertions(+), 5 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index e9af2be271e6..845835a9a7d3 100644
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
index a16637ec5ff4..90f57d19bc46 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -656,6 +656,9 @@ void nfs_write_congestion_charge(struct nfs_pgio_header *hdr);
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
index 7271057d5a72..62563ca3033a 100644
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
 
@@ -594,7 +631,7 @@ nfs_destroy_unlinked_subrequests(struct nfs_page *destroy_list,
 
 		if (test_and_clear_bit(PG_INODE_REF, &subreq->wb_flags)) {
 			nfs_release_request(subreq);
-			atomic_long_dec(&NFS_I(inode)->nrequests);
+			nfs_request_uncount(inode, subreq);
 		}
 
 		/* subreq is now totally disconnected from page group or any
@@ -1285,6 +1322,46 @@ int nfs_flush_nowait(struct address_space *mapping)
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
+ * folio's writeback has started. A request also goes once its WRITE or
+ * COMMIT has failed.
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
+ * before that close() is on the server, or its WRITE or COMMIT failed and
+ * the error has been recorded in the open context or the mapping.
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
@@ -1301,6 +1378,8 @@ static void nfs_inode_add_request(struct nfs_page *req)
 	spin_lock(&mapping->i_private_lock);
 	set_bit(PG_MAPPED, &req->wb_flags);
 	folio->private = req;
+	req->wb_gen = nfsi->req_gen;
+	nfsi->nreq_since_close++;
 	spin_unlock(&mapping->i_private_lock);
 	atomic_long_inc(&nfsi->nrequests);
 	/* this a head request for a page group - mark it as having an
@@ -1316,7 +1395,7 @@ static void nfs_inode_add_request(struct nfs_page *req)
  */
 static void nfs_inode_remove_request(struct nfs_page *req)
 {
-	struct nfs_inode *nfsi = NFS_I(nfs_page_to_inode(req));
+	struct inode *inode = nfs_page_to_inode(req);
 
 	nfs_page_group_lock(req);
 	if (nfs_page_group_sync_on_bit_locked(req, PG_REMOVE)) {
@@ -1336,7 +1415,7 @@ static void nfs_inode_remove_request(struct nfs_page *req)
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

