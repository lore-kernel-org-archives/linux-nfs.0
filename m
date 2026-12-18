Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598021;
	b=qXJjvNIl5hkrqIWpORvvITSrhT5EIZLLIylJ9lMPIvsEEPtnyJFFeQ2OZWPYoz/thybC
	 eC3AZMruQFtImtpJd/n/eIm5uPobNjMDfJhznAX93FAsz27L/kaZGK56g58s8HmUqTci5
	 5epqqN6sgLiWNLNywetMTOu39a5F354IZNrbDJTVC+aE1VPV+tN9Dy4ERtixmGgWJzF63
	 MN2qMZ78bb5XL1gPpzpKbexiyScO2yHJcRvoE6sbJ6GcYpfJobMmlKLT4kpIOITWI9nmb
	 estxOvYx1cYagUdWQkamwRiE8UMDLe7nKN1OJUhhq8W0BzvIhnAd2r9h2Ar5sPyuLyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598021;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ba4smiqkF+X8/DAfGvGbB26bUz7P3Lw9vaxPVNrpA+0=;
	b=Pfnr6XAFWrRHDL0LtSAEsSfI8K4jGPh1Cm8ewXRCDLL4xaN0q7an5xIWdwSYSBH8uHIq
	 47VZPc6lC7CSSRH7EvKyYI3KmQ1AA0sj1+9fXepshlRfKQQGLfpZvi0/lgjS9D5FY5o3O
	 nTvaKru4BmI4Sr3Rl/mQ/HL1ySbTPsOXJnAfJdTk5lDsYfd8cnCKlYu7HQZpyFcyqQpnC
	 AOPrV9J5W/wc988sM0eV4QXjfQmcJlQIKghNEPhC8+1ctB+9dk2yENn7k0UpeAdBuou/t
	 YWanoploSHinJ0qRDs0R5/vXAaNe0el30qCjfHeTsgcFKgxm3xW2rvEUOFRnvHFgVgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9uDozoD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E379606A6AE;
	Fri, 18 Dec 2026 12:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9uDozoD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9051F000D9;
	Fri, 18 Dec 2026 12:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598021;
	bh=ba4smiqkF+X8/DAfGvGbB26bUz7P3Lw9vaxPVNrpA+0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=C9uDozoDULv35QDpygsZZSxd/PkLdT0pHhZ30uMPGaXToXdee97wdn1us5SYaT0BQ
	 fppa87We5QJTD6nIma/cvjkNg6gmQixWHu4PVRwYX3WfNWyvc2ALzaIVxr9Gi5Hfld
	 DhCsrwS+ia+fThT3cz7ytPvkUPbSNzo7HAUVWFzZJYdtxQ6MiyJ2ylWfygcDRRsMx9
	 DjQzbSUp/6BZvwpLe2pqwCwZp2+/5DNCkyy8Zwzd8Kp3tf72H0B2Dp04jCJOlucu2o
	 OJncluk3XyB+KmwaZrY4l6apvS+m1M5cw66/FMjN19uJZwP4JIJrETaanDHcG1Vnnt
	 eRVRsnIee7GXw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:31 -0500
Subject: [PATCH v3 22/26] NFS: add nfs_flush_notify()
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
Message-Id: <20261218-nfs-write-congestion-v3-22-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16652; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=by3fLyMeXdF/9L+NxbwqTEftzxKsOLBUg/WvdDQ98WY=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSspEQSiTUedC1Dj5QV2tFFsIsrYMLaWvEUKQ
 jzRdiFQhKOJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrKQAKCRAADmhBGVaC
 FRQAD/0Y/Ch0X61WCJwt4nxjQL3Vj5e/CpfDvXYcO4PtCaEJ1fbxqdIE3xAYh9pRUri1jB9b3L+
 zoqnwC6pk0gylHRuSMF7j1Frf7TkoH3+R4EKufv9T0oWRekmGUV4BxPbQXkUIm++SoI8ZlUjCup
 hs5gsmqCxrhx3353Ukc2X9JNgewtx8iEPk7QFJ3w0U+5fcH5qx9f/JTZfURpTB6QYH3YmT+gFsz
 +2WJvKQbpX9lMyjIURzjhrABn3cuSF/4bfVEYSwfMG542IT5e9ZsT4edYTqEohtsNwfkkQTmF0b
 nz4u4Y26TsbuySgy0DMyLe6DjlloCyZ17H4uv76RNxLor1KVDF3pxwOGi1CaCTLKx2kZXA3funu
 oE+1a0McrbbURUR2LeMej7n5bx/V+aHLZLZCEV9Zk/jUMVp7G0rvUjSbaPMtKS9/ERTgLXJuyEm
 vJTf1yajob/OsA8KosFk+t4kgnE47Pm04sXuLz3Rj7g5ijtJtJgqZfgBCFG7qWJ4kaodl9W6LyE
 x4ogohyn9ZhaboK6CZiHDUjK6ILbRb/FSHJxunJyGYp83rTCsywuacOI5vEXHIlq1VZWixU0oj7
 J3OgZf95sIb+W9NA8VbISx9D8NFJkyl3ObzCRyOmP9gmpaNXK/7F/MM2vRdhRM3ns6lbpM/h1Rm
 G4jyhN1Cm1kdfsA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

The next patch makes the return of a write delegation wait until the
data written before the last close() under the delegation is on the
server, without making anything sleep for it: not the state manager,
which handles the recovery of every other file of the client, and not
a worker, which an unreachable server could tie up.

Add nfs_flush_notify() for that. It starts writeback of the file from
the nfs_flush_async() work item, as nfs_flush_async_start() does, and
sets NFS_INO_WB_NOTIFY on the inode. Once nfs_requests_before_close()
reaches 0, so all the data written before the last close() is on the
server, written FILE_SYNC or committed, a new ->writeback_done() rpc op
is called, once. That may happen before nfs_flush_notify() returns, if
the data is on the server already, and it happens wherever the last such
request goes, so ->writeback_done() mustn't sleep.

The writeback has to keep moving with nobody waiting for it. When a
WRITE or a COMMIT completes, nothing is under writeback any more and
such requests are left, the completion runs the nfs_flush_async() work
item, which flushes data that is dirty, as when it was dirtied again
under writeback, which WB_SYNC_NONE writeback skips, and then sends the
COMMITs if nothing is dirty or under writeback. So the writeback stays
throttled, and the COMMITs go out without fsync() or the flusher to
send them. The work item doesn't flush again when it ends: if its pass
left data dirty, a WRITE completion kicks, and if it failed, flushing
again at once would just spin. A resend that fails redirties its
requests, so the WRITE completion checks then as well.

Another writer to the file can keep it under writeback without a break,
as on a write=eager mount, and then the page cache tags never show that
the requests from before the close() have been written: they would wait
on the commit list until the return gives up. So a COMMIT also goes out
once the commit list holds as many requests as are still owed from
before the close(), and no COMMIT is in flight. The commit list also
holds requests made since the close(), so with another writer a COMMIT
can go out before the owed requests are all on it, and the next COMMIT
completion checks again. Without another writer, the condition holds
only once they have all been written, so a return still sends one
COMMIT at the end of its writeback.

The COMMITs go out from the work item, never from where the check runs:
nfs_flush_notify() is called from the state manager, and the check also
runs in COMMIT completion. LOCALIO runs a COMMIT inline, as an fsync()
of the server's file, unless it is sent from reclaim or from a
WQ_MEM_RECLAIM workqueue. In the state manager, that would hold up the
recovery of every other file of the client, and in COMMIT completion it
could recurse. nfs_flush_wq is WQ_MEM_RECLAIM, so from the work item
LOCALIO hands the COMMIT to nfslocaliod.

The existing nfs_io_completion isn't enough to tell when this is done:
it covers the WRITEs of one writepages pass, while the return has to
wait for all the data written before the close(), whoever started its
writeback, and for the COMMITs. Nor are the page cache tags: they don't
show the COMMITs that are still owed, and a file that is still open for
write may never be clean.

Nothing calls nfs_flush_notify() yet, and no rpc_ops sets
->writeback_done().

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/internal.h       |   1 +
 fs/nfs/nfstrace.h       |   3 +-
 fs/nfs/write.c          | 190 +++++++++++++++++++++++++++++++++++++++++-------
 include/linux/nfs_fs.h  |   1 +
 include/linux/nfs_xdr.h |   1 +
 5 files changed, 170 insertions(+), 26 deletions(-)

diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 089760894f71..fdfad804bd08 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -657,6 +657,7 @@ void nfs_write_congestion_uncharge(struct nfs_pgio_header *hdr);
 int nfs_flush_nowait(struct address_space *mapping);
 void nfs_flush_async_init(struct nfs_inode *nfsi);
 void nfs_flush_async_start(struct inode *inode);
+void nfs_flush_notify(struct inode *inode);
 void nfs_request_count(struct inode *inode, struct nfs_page *req);
 void nfs_requests_mark_closed(struct inode *inode);
 unsigned long nfs_requests_before_close(struct inode *inode);
diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index 5bbdfc47678b..1a6a5d1dcf21 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -47,7 +47,8 @@
 			{ BIT(NFS_INO_LAYOUTSTATS), "LAYOUTSTATS" }, \
 			{ BIT(NFS_INO_ODIRECT), "ODIRECT" }, \
 			{ BIT(NFS_INO_FLUSH_ASYNC), "FLUSH_ASYNC" }, \
-			{ BIT(NFS_INO_FLUSH_ASYNC_AGAIN), "FLUSH_ASYNC_AGAIN" })
+			{ BIT(NFS_INO_FLUSH_ASYNC_AGAIN), "FLUSH_ASYNC_AGAIN" }, \
+			{ BIT(NFS_INO_WB_NOTIFY), "WB_NOTIFY" })
 
 #define nfs_show_wb_flags(v) \
 	__print_flags(v, "|", \
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index bfe5e38a2482..354cc3901ba1 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -144,6 +144,8 @@ static void nfs_io_completion_put(struct nfs_io_completion *ioc)
 		kref_put(&ioc->refcount, nfs_io_completion_release);
 }
 
+static void nfs_flush_notify_done(struct inode *inode);
+
 /*
  * The requests that an inode holds, which nrequests counts, are also
  * counted in two parts: those made before the last close() under a write
@@ -170,15 +172,20 @@ void nfs_request_count(struct inode *inode, struct nfs_page *req)
 static void nfs_request_uncount(struct inode *inode, struct nfs_page *req)
 {
 	struct nfs_inode *nfsi = NFS_I(inode);
+	bool drained = false;
 
 	atomic_long_dec(&nfsi->nrequests);
 	spin_lock(&inode->i_mapping->i_private_lock);
-	if (req->wb_gen == nfsi->req_gen)
+	if (req->wb_gen == nfsi->req_gen) {
 		nfsi->nreq_since_close--;
-	else
+	} else {
 		WRITE_ONCE(nfsi->nreq_before_close,
 			   nfsi->nreq_before_close - 1);
+		drained = !nfsi->nreq_before_close;
+	}
 	spin_unlock(&inode->i_mapping->i_private_lock);
+	if (drained)
+		nfs_flush_notify_done(inode);
 }
 
 static void
@@ -1174,6 +1181,8 @@ static bool nfs_flush_async_park(struct nfs_flush_async *fa,
 	return false;
 }
 
+static void nfs_flush_notify_commit(struct inode *inode);
+
 static void nfs_flush_async_work(struct work_struct *work)
 {
 	struct nfs_flush_async *fa =
@@ -1224,6 +1233,8 @@ static void nfs_flush_async_work(struct work_struct *work)
 		    test_and_set_bit(NFS_INO_FLUSH_ASYNC, flags))
 			break;
 	}
+	/* Send the COMMITs that a notification waits for */
+	nfs_flush_notify_commit(inode);
 	/*
 	 * @fa may be gone after the iput(). If NFS_INO_FLUSH_ASYNC has been
 	 * taken again, the new owner holds its own reference, and its run
@@ -1233,33 +1244,13 @@ static void nfs_flush_async_work(struct work_struct *work)
 	nfs_sb_deactive(sb);
 }
 
-/*
- * nfs_flush_async - finish a stopped flush from a work item
- * @inode: inode to write back
- * @clp: congested client that stopped the flush, or NULL; its reference
- *	passes to this function
- *
- * Once the congestion on @clp clears, or right away if @clp is NULL,
- * write back the whole file from a work item. Like nfs_flush_nowait(),
- * the work item stops when a WRITE goes to a congested client, and then
- * waits for that congestion to clear on the client's waitqueue rather
- * than in a worker, so that an unreachable server can't tie up the
- * workqueue. Each inode has at most
- * one such work item; a request made while one is queued, running or
- * waiting makes it go round again instead of queueing another.
- *
- * The work item is embedded in the nfs_inode, so that queueing it needs
- * no allocation: a return of a write delegation waits for this writeback.
- * It fails only if the inode or the superblock is going away. The caller
- * must hold a reference to @inode.
- */
-static void nfs_flush_async(struct inode *inode, struct nfs_client *clp)
+/* nfs_flush_async(), even if nothing is dirty: the work item sends COMMITs */
+static void __nfs_flush_async(struct inode *inode, struct nfs_client *clp)
 {
 	unsigned long *flags = &NFS_I(inode)->flags;
 	struct nfs_flush_async *fa = &NFS_I(inode)->flush_async;
 
-	if (!S_ISREG(inode->i_mode) ||
-	    !mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY))
+	if (!S_ISREG(inode->i_mode))
 		goto out_put;
 
 	set_bit(NFS_INO_FLUSH_ASYNC_AGAIN, flags);
@@ -1285,6 +1276,35 @@ static void nfs_flush_async(struct inode *inode, struct nfs_client *clp)
 	nfs_put_client(clp);
 }
 
+/*
+ * nfs_flush_async - finish a stopped flush from a work item
+ * @inode: inode to write back
+ * @clp: congested client that stopped the flush, or NULL; its reference
+ *	passes to this function
+ *
+ * Once the congestion on @clp clears, or right away if @clp is NULL,
+ * write back the whole file from a work item. Like nfs_flush_nowait(),
+ * the work item stops when a WRITE goes to a congested client, and then
+ * waits for that congestion to clear on the client's waitqueue rather
+ * than in a worker, so that an unreachable server can't tie up the
+ * workqueue. Each inode has at most
+ * one such work item; a request made while one is queued, running or
+ * waiting makes it go round again instead of queueing another.
+ *
+ * The work item is embedded in the nfs_inode, so that queueing it needs
+ * no allocation: a return of a write delegation waits for this writeback.
+ * It fails only if the inode or the superblock is going away. The caller
+ * must hold a reference to @inode.
+ */
+static void nfs_flush_async(struct inode *inode, struct nfs_client *clp)
+{
+	if (!mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY)) {
+		nfs_put_client(clp);
+		return;
+	}
+	__nfs_flush_async(inode, clp);
+}
+
 /* Set up an nfs_inode's nfs_flush_async() work item */
 void nfs_flush_async_init(struct nfs_inode *nfsi)
 {
@@ -1363,6 +1383,122 @@ unsigned long nfs_requests_before_close(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(nfs_requests_before_close);
 
+/* Tell whoever set NFS_INO_WB_NOTIFY, once */
+static void nfs_flush_notify_done(struct inode *inode)
+{
+	unsigned long *flags = &NFS_I(inode)->flags;
+
+	/*
+	 * Pairs with smp_mb__after_atomic() in nfs_flush_notify(): either
+	 * it sees the count at 0, or we see the bit set.
+	 */
+	smp_mb();
+	if (test_bit(NFS_INO_WB_NOTIFY, flags) &&
+	    test_and_clear_bit(NFS_INO_WB_NOTIFY, flags) &&
+	    NFS_PROTO(inode)->writeback_done)
+		NFS_PROTO(inode)->writeback_done(inode);
+}
+
+/*
+ * Can the requests from before the last close() all be waiting for a
+ * COMMIT, with none in flight? Another writer to the file can keep it
+ * under writeback without a break, and then the page cache tags never
+ * show that those requests have been written: count them instead.
+ * ncommit also counts requests made since the close(), so this can be
+ * true early, and a COMMIT then goes out before those requests are all
+ * on the commit list. But it is never false once they are all there.
+ */
+static bool nfs_flush_notify_commit_due(struct inode *inode)
+{
+	struct nfs_mds_commit_info *cinfo = &NFS_I(inode)->commit_info;
+
+	return !atomic_read(&cinfo->rpcs_out) &&
+	       atomic_long_read(&cinfo->ncommit) >=
+	       nfs_requests_before_close(inode);
+}
+
+/*
+ * If someone asked to hear when the data written before the last close()
+ * is on the server (NFS_INO_WB_NOTIFY), and it is, tell them. Otherwise,
+ * with @kick set, and nothing under writeback or a COMMIT due, move it
+ * along: run the nfs_flush_async() work item, which flushes data that is
+ * dirty, as when it was dirtied again under writeback, which WB_SYNC_NONE
+ * writeback skips, and then sends the COMMITs that are left. Called when
+ * WRITEs and COMMITs complete, and by nfs_flush_notify().
+ *
+ * Never send a COMMIT from here. This runs in the state manager, and in
+ * the completion of a COMMIT, and LOCALIO would run the COMMIT inline in
+ * either: an fsync() on the server's file, which could stall the state
+ * manager for every other file of the client, or recurse through this
+ * function again. The work item runs on a WQ_MEM_RECLAIM workqueue, from
+ * which LOCALIO hands its COMMITs to nfslocaliod instead.
+ */
+static void nfs_flush_notify_check(struct inode *inode, bool kick)
+{
+	/* Pairs with smp_mb__after_atomic() in nfs_flush_notify() */
+	smp_mb();
+	if (!test_bit(NFS_INO_WB_NOTIFY, &NFS_I(inode)->flags))
+		return;
+	if (!nfs_requests_before_close(inode)) {
+		nfs_flush_notify_done(inode);
+		return;
+	}
+	if (!kick)
+		return;
+	if (mapping_tagged(inode->i_mapping, PAGECACHE_TAG_WRITEBACK) &&
+	    !nfs_flush_notify_commit_due(inode))
+		return;
+	__nfs_flush_async(inode, NULL);
+}
+
+/*
+ * The end of an nfs_flush_async() work item: check as
+ * nfs_flush_notify_check() does, and send the COMMITs that are left if
+ * nothing is under writeback or dirty, or if a COMMIT is due anyway.
+ * Don't flush again: if this pass left data dirty, a WRITE completion
+ * kicks, and if it failed, flushing again at once would just spin.
+ */
+static void nfs_flush_notify_commit(struct inode *inode)
+{
+	struct address_space *mapping = inode->i_mapping;
+
+	/* Pairs with smp_mb__after_atomic() in nfs_flush_notify() */
+	smp_mb();
+	if (!test_bit(NFS_INO_WB_NOTIFY, &NFS_I(inode)->flags))
+		return;
+	if (!nfs_requests_before_close(inode)) {
+		nfs_flush_notify_done(inode);
+		return;
+	}
+	if ((mapping_tagged(mapping, PAGECACHE_TAG_WRITEBACK) ||
+	     mapping_tagged(mapping, PAGECACHE_TAG_DIRTY)) &&
+	    !nfs_flush_notify_commit_due(inode))
+		return;
+	nfs_commit_inode(inode, 0);
+}
+
+/**
+ * nfs_flush_notify - write back a file, and report when it is done
+ * @inode: inode to write back
+ *
+ * Start writeback of @inode as nfs_flush_async_start() does, and once all
+ * data written before the last close() under a write delegation is on the
+ * server, written FILE_SYNC or committed, or its WRITE or COMMIT has
+ * failed, call ->writeback_done(). That may be before this returns.
+ * Nothing waits: the WRITE and COMMIT completions check. Data written
+ * since that close() isn't waited for. The caller must hold a reference
+ * to @inode.
+ */
+void nfs_flush_notify(struct inode *inode)
+{
+	set_bit(NFS_INO_WB_NOTIFY, &NFS_I(inode)->flags);
+	/* Pairs with smp_mb() in nfs_flush_notify_check(), _commit(), _done() */
+	smp_mb__after_atomic();
+	nfs_flush_async(inode, NULL);
+	nfs_flush_notify_check(inode, true);
+}
+EXPORT_SYMBOL_GPL(nfs_flush_notify);
+
 /**
  * nfs_flush_async_start - write back a file from a work item
  * @inode: inode to write back
@@ -1623,6 +1759,8 @@ static void nfs_write_completion(struct nfs_pgio_header *hdr)
 		nfs_release_request(req);
 	}
 out:
+	/* Even after a resend failed, which redirties the requests */
+	nfs_flush_notify_check(hdr->inode, true);
 	nfs_io_completion_put(hdr->io_completion);
 	hdr->release(hdr);
 }
@@ -2534,6 +2672,8 @@ static void nfs_commit_release_pages(struct nfs_commit_data *data)
 
 	nfs_init_cinfo(&cinfo, data->inode, data->dreq);
 	nfs_commit_end(cinfo.mds);
+	/* After nfs_commit_end(): with no COMMIT in flight, one may be due */
+	nfs_flush_notify_check(data->inode, true);
 }
 
 static void nfs_commit_release(void *calldata)
diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
index 834d6d64d367..060a32fdcf8a 100644
--- a/include/linux/nfs_fs.h
+++ b/include/linux/nfs_fs.h
@@ -367,6 +367,7 @@ struct nfs4_copy_state {
 #define NFS_INO_REQ_DIR_DELEG	(13)		/* Request a directory delegation */
 #define NFS_INO_FLUSH_ASYNC	(14)		/* async flush queued or running */
 #define NFS_INO_FLUSH_ASYNC_AGAIN (15)		/* async flush requested again */
+#define NFS_INO_WB_NOTIFY	(16)		/* report when writeback ends */
 
 static inline struct nfs_inode *NFS_I(const struct inode *inode)
 {
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index 3112935c3111..6288580aacbd 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -1863,6 +1863,7 @@ struct nfs_rpc_ops {
 	void (*return_delegation)(struct inode *);
 	bool (*hold_delegation)(struct inode *inode);
 	void (*return_held_delegation)(struct inode *inode, bool discard);
+	void (*writeback_done)(struct inode *inode);
 	struct nfs_client *(*alloc_client) (const struct nfs_client_initdata *);
 	struct nfs_client *(*init_client) (struct nfs_client *,
 				const struct nfs_client_initdata *);

-- 
2.56.1

