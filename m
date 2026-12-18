Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598005;
	b=5VR7wwmES+4NF+1Oc0CB9jD0YB62KSzaLjDKpRbiVk8+S4hAJuJYPsUImTEVosGCm0Gp
	 M+ht+EWlNx6/HhID4D54+eg4J2EJ18JbtVrnn6IiyBQpZEel23LvqcWO1WFYNUI0p8fGF
	 eyfb1lkEhLuN9pBzGEUvoGjd4J1UQuhf9SN4RjrcW4IvmTvp8LZoQZUnikf1AwDKwXZcb
	 tzctFg9jvGj0Shelk7oiS8i/6chPoO6rvjm7xh2/1XvLTCHCV94WIOKpCvEbG6vw2fMuL
	 9eNTY/TiaXce6Q6toGmAM8iUOcjZsy1TRwkpBfm0+rxMQEtRZMPQJQp5MQoXUkzH20w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598005;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pwrQMOlFMuqcYt4V8okWflpJX8cZ+ffCGKDHQmG+Puo=;
	b=sqp/h02KX//IQ0MNRH8yiZHNCOcXglw7oHYMwGfgXAu/iUr8HY6iAGNptJ7yHjaR4dO9
	 M/467vBI6xbzGXFNYnlF4svHm46oD7aYAxsR8+pBxrr4iZ9mZrtBDe78Puf49PZpLKaUC
	 79vqBwEMObu7lg/ulPNqmf7qIA+B++oqsETWCsTYbwdEgL/xMJqs/EiwIaP+rWHK/CacW
	 Q+Q25cAiaYZVz705qDpe1dkCYeXS+G8iqpQeZnoxbHQM64s+fyXf6KLylqeqKii3jy7o/
	 X/VUsLOuQ0oM7fF3EbM0kyfSdmqHIlIf5F63Ay5gMFANakT/e3F3TExCD0AlsiQ9u+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqLt51vB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C552606A69A;
	Fri, 18 Dec 2026 12:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqLt51vB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0AE21F008B5;
	Fri, 18 Dec 2026 12:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598004;
	bh=pwrQMOlFMuqcYt4V8okWflpJX8cZ+ffCGKDHQmG+Puo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TqLt51vBpPnpc6FclnzpBVA53WSUyiGSjsq50UgQKgvZkOJ+uNTAPsT4qXe4yzOLW
	 buf3PuFX11AcqkT9YwkTqLGExS3Q7zt6+znAUYSR7tyxAoEqkCOSOOqq33yCVV5E6t
	 v+bIfE8kvyCfZtjc7Yu6mJjyZecqSOSG6UQxAI1lWljqvNdXsMqr17SX4ae/XrWMoA
	 7p/a1mUacgO85IWQLfYnjzQRCeY9M6lUSbuFgjkAj9eApOmzaT9hsecOXzFlY6piVx
	 Lpcjw0J8uc97Q/TmQauSyAzwKl06fM8JABDWvR/f9BaAxuX1eZhQWk1tPl3fccRM5c
	 pHC3ovpZSM/+Q==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:17 -0500
Subject: [PATCH v3 08/26] NFS: add nfs_flush_nowait()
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
Message-Id: <20261218-nfs-write-congestion-v3-8-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=26999; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=MK7x5TSCvOdOQQT8OZC4JIOa+gGB/7jahLubHa64doA=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSslYuRwnfmlzAFrDGfUhLlFX27zLLlbfkpqV
 YMmKg6MokOJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJQAKCRAADmhBGVaC
 FZryD/oC9T3wD52ffxAFbNLMTGBLhbhD+UFI6PR0pk733TiOve/kQVMHA7jZoM5C9TZ2xMLsqJH
 wJk+GbY9rp+ykSqc5lkRGWkcCnnxlQlee3OejlP38/G7qNlfebf8iYz/gVCqRv1cEMU6lfPLNL9
 IbeXKp7Z/r29wJH9YhGnJisqtarZl91h+jgSjwDivONhqfjVAgLIPCWRzz1zLG/C8FcESSyXNz6
 Aj1g9Px9MCJniBHXnlnhOfGihTi88xcVQwOJkBI2SATyrYCZ+qNhD03+7M2Ddh/PmpQc6feeDJp
 ukPFMeXs8HtTXfwb0qDuoiJ9xB/wI9Jdm80PMeKIUdSas92shf21+fzVWbhmbZ9co/SwgiZ4BWh
 2ydpUo0vz0sqrnWMt+CYtG7IQs4pnT4NiZCONAxhmnRrCXvYOJiKPhSol8McrBmMJgaWj7NWlGU
 ijd+HflRcHaUN16sAmWvPL13AcGtv5NfnE9jlX9wO+WWLes8FqjVufLtSQ3+TaVMkC4lN72lAMH
 Hoco3i4/lRl0uSdsZ+ZemIeD+PIj6QJkaqGlfrIIYBQgSCCOPu7jZ4e4bswLKJwWntLm/p2I/jH
 eL/f3vEYTduU0U7PsCkmFVHIrei3GX0ft1iKXavx3sqyubxkoOWf67ELbI/BejTHmR8GkWHIe5s
 c2rASQKcfpdLYSg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

close() under a write delegation should start writeback without
waiting on congestion from other files on the server. filemap_flush()
now throttles too, and keying "don't wait" off the wbc would also hit
flusher passes, which must never give up (commit 2f1f31042ef0 ("nfs:
Block on write congestion")). Add an NFS-local entry point:

- nfs_flush_nowait(mapping): whole-file WB_SYNC_NONE flush that stops
  instead of waiting. On a WRITE to a congested client, nfs_writepages()
  zeroes nr_to_write so that writeback_iter() exits normally. Queued
  requests are sent; the rest stays dirty. There is no wait after the
  final send in this mode either. Like the WB_SYNC_ALL
  filemap_fdatawrite() it replaces, the pass is tagged
  (tagged_writepages), so it doesn't follow a concurrent appender.
- The flush goes through filemap_flush(), and so do_writepages(), which
  maintains the bdi's write bandwidth estimate. Calling the writepages
  code directly would skip that, and the first update after an idle
  period would then divide by the whole idle time. nfs_flush_mapping()
  tells nfs_writepages() to stop rather than wait through a small
  context on a list in the nfs_inode, which nfs_writepages() looks up
  by task. The list is empty, and the lookup a single load, for every
  other writeback.
- On an early stop, hand the rest to nfs_flush_async(), a work item.
  The flusher alone can take up to dirty_expire_centisecs (1GB close on
  a congested server: ~31s, vs ~1.2s with filemap_flush()).
  NFS_INO_FLUSH_ASYNC and _AGAIN allow one work item per inode without
  losing requests, so the work item is embedded in the nfs_inode, and
  queueing it needs no allocation. The return of a write delegation
  will wait for this writeback, so it mustn't depend on an allocation
  that fails under memory pressure. The work item holds an inode and an
  active superblock reference.
- The work item never sleeps on congestion. It waits for the congestion
  that stopped the close() to clear before it first runs, and its own
  passes stop like nfs_flush_nowait()'s. To wait, it puts an entry on
  the congested client's waitqueue whose wake function queues the work
  item again. A worker waiting in wait_event_killable() instead would
  hold one of the workqueue's active slots for as long as a server is
  unreachable: closes of enough files on a dead server would use up all
  of them, and flushes for healthy servers would queue behind.
- The work items go on a new unbound nfs_flush workqueue, not a system
  one, as their writeback passes can be long. It has WQ_MEM_RECLAIM, as
  bdi_wq does, since reclaim may be waiting for the data that it writes
  back. LOCALIO already defers I/O from such a worker to its own
  workqueue. Module exit destroys the
  workqueue, which also waits out a work item that has just dropped
  the last superblock reference, and with it the module reference,
  but hasn't returned yet.
- Pass FLUSH_COND_STABLE, as wb_priority() does for
  filemap_fdatawrite(): a file that fits in one WRITE goes FILE_SYNC
  with no COMMIT (~10% in a small-file create/write/close benchmark).
  nfs_generic_pgio() drops the flag after a pg_moreio WRITE, so larger
  files and data after a stop stay UNSTABLE + COMMIT. The async work
  item doesn't use the flag.
- Tracepoints nfs_write_congestion_stop, nfs_flush_async_queue and
  nfs_flush_async_done. If the last WRITE of such a flush goes to a
  congested client, there is nothing left to stop, and
  nfs_write_congestion_skip reports it with reason NOWAIT.

Use it on close() under a write delegation whose space_limit allows
caching. Since commit 5445b1fbd123 ("NFSv4: Respect the server imposed
limit on how many changes we may cache") that path uses
filemap_fdatawrite() to avoid waiting on writeback, but as WB_SYNC_ALL
it now waits on congestion in the writepages loop.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 Documentation/admin-guide/nfs/nfs-client.rst |   6 +-
 fs/nfs/inode.c                               |   2 +
 fs/nfs/internal.h                            |   3 +
 fs/nfs/nfs4file.c                            |   5 +-
 fs/nfs/nfstrace.h                            |  51 ++++-
 fs/nfs/write.c                               | 329 ++++++++++++++++++++++++++-
 include/linux/nfs_fs.h                       |  16 ++
 7 files changed, 401 insertions(+), 11 deletions(-)

diff --git a/Documentation/admin-guide/nfs/nfs-client.rst b/Documentation/admin-guide/nfs/nfs-client.rst
index 479e34e5bc5d..c4e7f1ff7884 100644
--- a/Documentation/admin-guide/nfs/nfs-client.rst
+++ b/Documentation/admin-guide/nfs/nfs-client.rst
@@ -75,7 +75,11 @@ WRITEs handled locally by LOCALIO. Once that count exceeds the limit,
 the client instance is marked congested, and a process writing back
 dirty data to it waits after its next WRITE until the count falls to
 three quarters of the limit. This applies to writeback by the flusher
-threads as well as to fsync(), close() and sync(). Data that the client
+threads as well as to fsync(), close() and sync(). The exception is
+close() of a file under an NFSv4 write delegation whose space_limit lets
+the client keep the data cached: it starts writeback without waiting,
+and once the server is congested it hands the remaining dirty data to a
+background work item, which is throttled as usual. Data that the client
 is still gathering into a WRITE is not counted, and O_DIRECT writes are
 neither counted nor throttled. Writeback of a single page that the
 client starts itself, for example before it reads the page, writes to
diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 1d79ee0ce3e3..80587008ca70 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -2604,6 +2604,7 @@ struct inode *nfs_alloc_inode(struct super_block *sb)
 	nfsi->xattr_cache = NULL;
 #endif
 	nfs_netfs_inode_init(nfsi);
+	nfs_flush_async_init(nfsi);
 
 	return &nfsi->vfs_inode;
 }
@@ -2632,6 +2633,7 @@ static void init_once(void *foo)
 
 	inode_init_once(&nfsi->vfs_inode);
 	INIT_LIST_HEAD(&nfsi->open_files);
+	INIT_LIST_HEAD(&nfsi->flush_ctxs);
 	INIT_LIST_HEAD(&nfsi->access_cache_entry_lru);
 	INIT_LIST_HEAD(&nfsi->access_cache_inode_lru);
 	nfs4_init_once(nfsi);
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 2c8d4d9660fa..b994cb37368e 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -649,10 +649,13 @@ enum nfs_wcong_skip_reason {
 	NFS_WCONG_SKIP_WB_ERROR,	/* the folio's writeback failed */
 	NFS_WCONG_SKIP_SEND_ERROR,	/* sending queued requests failed */
 	NFS_WCONG_SKIP_INTEGRITY,	/* last WRITE of integrity writeback */
+	NFS_WCONG_SKIP_NOWAIT,		/* last WRITE of nfs_flush_nowait() */
 };
 
 void nfs_write_congestion_charge(struct nfs_pgio_header *hdr);
 void nfs_write_congestion_uncharge(struct nfs_pgio_header *hdr);
+int nfs_flush_nowait(struct address_space *mapping);
+void nfs_flush_async_init(struct nfs_inode *nfsi);
 extern void nfs_pageio_init_write(struct nfs_pageio_descriptor *pgio,
 			struct inode *inode, int ioflags, bool force_mds,
 			const struct nfs_pgio_completion_ops *compl_ops);
diff --git a/fs/nfs/nfs4file.c b/fs/nfs/nfs4file.c
index 24f6be064c34..f0926b94e1c8 100644
--- a/fs/nfs/nfs4file.c
+++ b/fs/nfs/nfs4file.c
@@ -123,10 +123,11 @@ nfs4_file_flush(struct file *file, fl_owner_t id)
 
 	/*
 	 * If we're holding a write delegation, then check if we're required
-	 * to flush the i/o on close. If not, then just start the i/o now.
+	 * to flush the i/o on close. If not, then just start the i/o now,
+	 * without waiting for congestion caused by other files.
 	 */
 	if (!nfs4_delegation_flush_on_close(inode))
-		return filemap_fdatawrite(file->f_mapping);
+		return nfs_flush_nowait(file->f_mapping);
 
 	/* Flush writes to the server and return any errors */
 	since = filemap_sample_wb_err(file->f_mapping);
diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index 78f1acd50ac9..5bbdfc47678b 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -45,7 +45,9 @@
 			{ BIT(NFS_INO_LAYOUTCOMMIT), "NEED_LAYOUTCOMMIT" }, \
 			{ BIT(NFS_INO_LAYOUTCOMMITTING), "LAYOUTCOMMIT" }, \
 			{ BIT(NFS_INO_LAYOUTSTATS), "LAYOUTSTATS" }, \
-			{ BIT(NFS_INO_ODIRECT), "ODIRECT" })
+			{ BIT(NFS_INO_ODIRECT), "ODIRECT" }, \
+			{ BIT(NFS_INO_FLUSH_ASYNC), "FLUSH_ASYNC" }, \
+			{ BIT(NFS_INO_FLUSH_ASYNC_AGAIN), "FLUSH_ASYNC_AGAIN" })
 
 #define nfs_show_wb_flags(v) \
 	__print_flags(v, "|", \
@@ -1129,6 +1131,7 @@ DECLARE_EVENT_CLASS(nfs_write_congestion_event,
 
 DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_on);
 DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_off);
+DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_stop);
 
 TRACE_DEFINE_ENUM(WB_SYNC_NONE);
 TRACE_DEFINE_ENUM(WB_SYNC_ALL);
@@ -1261,13 +1264,15 @@ TRACE_DEFINE_ENUM(NFS_WCONG_SKIP_SIGNAL);
 TRACE_DEFINE_ENUM(NFS_WCONG_SKIP_WB_ERROR);
 TRACE_DEFINE_ENUM(NFS_WCONG_SKIP_SEND_ERROR);
 TRACE_DEFINE_ENUM(NFS_WCONG_SKIP_INTEGRITY);
+TRACE_DEFINE_ENUM(NFS_WCONG_SKIP_NOWAIT);
 
 #define show_nfs_wcong_skip_reason(reason) \
 	__print_symbolic(reason, \
 			{ NFS_WCONG_SKIP_SIGNAL, "SIGNAL" }, \
 			{ NFS_WCONG_SKIP_WB_ERROR, "WB_ERROR" }, \
 			{ NFS_WCONG_SKIP_SEND_ERROR, "SEND_ERROR" }, \
-			{ NFS_WCONG_SKIP_INTEGRITY, "INTEGRITY" })
+			{ NFS_WCONG_SKIP_INTEGRITY, "INTEGRITY" }, \
+			{ NFS_WCONG_SKIP_NOWAIT, "NOWAIT" })
 
 TRACE_EVENT(nfs_write_congestion_skip,
 		TP_PROTO(
@@ -1320,6 +1325,48 @@ TRACE_EVENT(nfs_write_congestion_skip,
 		)
 );
 
+DECLARE_EVENT_CLASS(nfs_flush_async_event,
+		TP_PROTO(
+			const struct inode *inode,
+			int error
+		),
+
+		TP_ARGS(inode, error),
+
+		TP_STRUCT__entry(
+			__field(dev_t, dev)
+			__field(u32, fhandle)
+			__field(u64, fileid)
+			__field(int, error)
+		),
+
+		TP_fast_assign(
+			__entry->dev = inode->i_sb->s_dev;
+			__entry->fileid = inode->i_ino;
+			__entry->fhandle = nfs_fhandle_hash(NFS_FH(inode));
+			__entry->error = error < 0 ? error : 0;
+		),
+
+		TP_printk(
+			"fileid=%02x:%02x:%llu fhandle=0x%08x error=%d",
+			MAJOR(__entry->dev), MINOR(__entry->dev),
+			(unsigned long long)__entry->fileid,
+			__entry->fhandle,
+			__entry->error
+		)
+);
+
+#define DEFINE_NFS_FLUSH_ASYNC_EVENT(name) \
+	DEFINE_EVENT(nfs_flush_async_event, name, \
+			TP_PROTO( \
+				const struct inode *inode, \
+				int error \
+			), \
+			TP_ARGS(inode, error))
+
+DEFINE_NFS_FLUSH_ASYNC_EVENT(nfs_flush_async_queue);
+DEFINE_NFS_FLUSH_ASYNC_EVENT(nfs_flush_async_done);
+
 DECLARE_EVENT_CLASS(nfs_kiocb_event,
 		TP_PROTO(
 			const struct kiocb *iocb,
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 1ceab1aaa317..6ab243727f58 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -486,13 +486,14 @@ static int nfs_writepages_throttle(struct nfs_pageio_descriptor *pgio,
  * in this one WRITE, and doesn't wait for it. Other integrity writeback
  * goes on to wait for its own WRITEs, so don't make it wait for other
  * files' as well. Nor wait if the final send failed, just as
- * nfs_writepages_throttle() doesn't, or after a fatal signal.
+ * nfs_writepages_throttle() doesn't, or after a fatal signal, or if the
+ * caller asked not to wait (@nowait, a flush through nfs_flush_mapping()).
  *
  * Return: true if a fatal signal interrupted the wait.
  */
 static bool nfs_writepages_wait_last(struct nfs_pageio_descriptor *pgio,
 				     const struct writeback_control *wbc,
-				     bool killed, bool eager)
+				     bool killed, bool eager, bool nowait)
 {
 	enum nfs_wcong_skip_reason reason;
 
@@ -502,6 +503,8 @@ static bool nfs_writepages_wait_last(struct nfs_pageio_descriptor *pgio,
 		reason = NFS_WCONG_SKIP_SIGNAL;
 	else if (pgio->pg_error)
 		reason = NFS_WCONG_SKIP_SEND_ERROR;
+	else if (nowait)
+		reason = NFS_WCONG_SKIP_NOWAIT;
 	else if (wbc->sync_mode != WB_SYNC_NONE && !eager)
 		reason = NFS_WCONG_SKIP_INTEGRITY;
 	else
@@ -883,9 +886,65 @@ static void nfs_io_completion_commit(void *inode)
 	nfs_commit_inode(inode, 0);
 }
 
+/*
+ * A flush that stops at write congestion instead of waiting for it:
+ * nfs_flush_nowait(), and the work items that finish what it leaves.
+ * Writeback has to go through do_writepages(), which maintains the bdi's
+ * bandwidth estimate, so nfs_flush_mapping() can only hand this to
+ * nfs_writepages() through the inode. It is found by task.
+ */
+struct nfs_flush_ctx {
+	struct list_head	list;		/* on nfs_inode->flush_ctxs */
+	struct task_struct	*task;		/* task doing the flush */
+	int			how;		/* FLUSH_* flags to add, as wb_priority() */
+	struct nfs_client	*congested_clp;	/* set if the flush stopped */
+};
+
+/* Find the flush context that the current task set up for @inode, if any */
+static struct nfs_flush_ctx *nfs_flush_ctx_find(struct inode *inode)
+{
+	struct nfs_inode *nfsi = NFS_I(inode);
+	struct nfs_flush_ctx *pos, *ctx = NULL;
+
+	/* A task adds its own context before it gets here */
+	if (list_empty(&nfsi->flush_ctxs))
+		return NULL;
+	spin_lock(&inode->i_lock);
+	list_for_each_entry(pos, &nfsi->flush_ctxs, list) {
+		if (pos->task == current) {
+			ctx = pos;
+			break;
+		}
+	}
+	spin_unlock(&inode->i_lock);
+	return ctx;
+}
+
+/*
+ * Stop instead of waiting for congestion, and pass the reference to the
+ * congested client on to @ctx, so that the caller can wait for it.
+ */
+static void nfs_writepages_stop(struct nfs_pageio_descriptor *pgio,
+				struct writeback_control *wbc,
+				struct nfs_flush_ctx *ctx)
+{
+	struct nfs_client *clp = pgio->pg_congested_clp;
+
+	trace_nfs_write_congestion_stop(clp, nfs_write_inflight(clp),
+					nfs_congestion_on_thresh());
+	if (!ctx->congested_clp) {
+		ctx->congested_clp = clp;
+		pgio->pg_congested_clp = NULL;
+	} else {
+		nfs_pageio_clear_congested(pgio);
+	}
+	wbc->nr_to_write = 0;
+}
+
 int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 {
 	struct inode *inode = mapping->host;
+	struct nfs_flush_ctx *ctx = nfs_flush_ctx_find(inode);
 	struct nfs_pageio_descriptor pgio;
 	struct nfs_io_completion *ioc = NULL;
 	unsigned int mntflags = NFS_SERVER(inode)->flags;
@@ -895,7 +954,7 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 	 */
 	bool eager = mntflags & NFS_MOUNT_WRITE_EAGER && !wbc->for_kupdate &&
 		     !wbc->for_background && !wbc->for_sync;
-	bool killed = false;
+	bool killed = false, stopped = false;
 	int priority = 0;
 	int err;
 
@@ -908,9 +967,13 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 		if (ioc)
 			nfs_io_completion_init(ioc, nfs_io_completion_commit,
 					       inode);
-		priority = wb_priority(wbc);
+		priority = wb_priority(wbc) | (ctx ? ctx->how : 0);
 	}
 
+	/* A flush through nfs_flush_mapping() doesn't chase new folios */
+	if (ctx)
+		wbc->tagged_writepages = 1;
+
 	do {
 		struct folio *folio = NULL;
 
@@ -923,6 +986,16 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 			folio_unlock(folio);
 			if (!pgio.pg_congested_clp)
 				continue;
+			/*
+			 * Stop instead of waiting: with nr_to_write at zero,
+			 * writeback_iter() releases its batch and returns
+			 * NULL. Folios not reached stay dirty.
+			 */
+			if (ctx) {
+				nfs_writepages_stop(&pgio, wbc, ctx);
+				stopped = true;
+				continue;
+			}
 			/*
 			 * Throttle before sending more. On a fatal signal,
 			 * stop waiting and let writeback_iter() see the
@@ -940,11 +1013,11 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 		}
 		pgio.pg_error = 0;
 		nfs_pageio_complete(&pgio);
-		if (nfs_writepages_wait_last(&pgio, wbc, killed, eager))
+		if (nfs_writepages_wait_last(&pgio, wbc, killed, eager, ctx))
 			killed = true;
 		if (err == -EAGAIN && mntflags & NFS_MOUNT_SOFTERR)
 			break;
-	} while (err < 0 && !nfs_error_is_fatal(err) && !killed);
+	} while (err < 0 && !nfs_error_is_fatal(err) && !killed && !stopped);
 	nfs_io_completion_put(ioc);
 
 	/*
@@ -960,6 +1033,241 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 	return err;
 }
 
+/*
+ * WB_SYNC_NONE writeback of the whole of @mapping, which stops, instead
+ * of waiting, once a WRITE goes to a congested client. If it stops, it
+ * leaves a reference to that client in @ctx->congested_clp.
+ */
+static int nfs_flush_mapping(struct address_space *mapping,
+			     struct nfs_flush_ctx *ctx)
+{
+	struct inode *inode = mapping->host;
+	int ret;
+
+	ctx->congested_clp = NULL;
+	if (!mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
+		return 0;
+
+	ctx->task = current;
+	spin_lock(&inode->i_lock);
+	list_add(&ctx->list, &NFS_I(inode)->flush_ctxs);
+	spin_unlock(&inode->i_lock);
+
+	ret = filemap_flush(mapping);
+
+	spin_lock(&inode->i_lock);
+	list_del(&ctx->list);
+	spin_unlock(&inode->i_lock);
+	return ret;
+}
+
+/*
+ * nfs_flush_async() work items can run long writeback passes. Keep them
+ * off the system workqueues, and let module exit wait for them. They
+ * write back dirty data, which reclaim may be waiting for, so give the
+ * workqueue a rescuer, as bdi_wq has.
+ */
+static struct workqueue_struct *nfs_flush_wq;
+
+static struct inode *nfs_flush_async_inode(struct nfs_flush_async *fa)
+{
+	return &container_of(fa, struct nfs_inode, flush_async)->vfs_inode;
+}
+
+/* The congestion on fa->wait_clp has cleared: run the work item again */
+static int nfs_flush_async_wake(struct wait_queue_entry *wait,
+				unsigned int mode, int sync, void *key)
+{
+	struct nfs_flush_async *fa =
+		container_of(wait, struct nfs_flush_async, wait);
+
+	list_del_init(&wait->entry);
+	queue_work(nfs_flush_wq, &fa->work);
+	return 1;
+}
+
+/*
+ * Wait for the congestion on @clp to clear without tying up a worker: put
+ * @fa on the client's waitqueue, and let the wakeup queue the work item.
+ * Takes over the caller's reference to @clp. Once this returns true, the
+ * caller must not touch @fa again, except to return from the work item.
+ *
+ * Return: true if @fa waits for the wakeup, false if the congestion has
+ * already cleared.
+ */
+static bool nfs_flush_async_park(struct nfs_flush_async *fa,
+				 struct nfs_client *clp)
+{
+	struct wait_queue_head *wq = &clp->cl_wcong.wait;
+
+	/*
+	 * Check and add under the waitqueue lock: once @fa is on the queue,
+	 * a wakeup can run the work item, which may drop the last reference
+	 * to @clp, and to the inode that holds @fa.
+	 * nfs_write_congestion_uncharge() clears the flag before it takes
+	 * the lock to wake us, so either we see the flag clear or the wakeup
+	 * sees the entry.
+	 */
+	spin_lock_irq(&wq->lock);
+	if (nfs_write_congested(clp)) {
+		fa->wait_clp = clp;
+		__add_wait_queue_entry_tail(wq, &fa->wait);
+		spin_unlock_irq(&wq->lock);
+		return true;
+	}
+	spin_unlock_irq(&wq->lock);
+	nfs_put_client(clp);
+	return false;
+}
+
+static void nfs_flush_async_work(struct work_struct *work)
+{
+	struct nfs_flush_async *fa =
+		container_of(work, struct nfs_flush_async, work);
+	struct inode *inode = nfs_flush_async_inode(fa);
+	struct super_block *sb = inode->i_sb;
+	unsigned long *flags = &NFS_I(inode)->flags;
+	struct nfs_flush_ctx ctx = { };
+	int ret;
+
+	/* Queued by nfs_flush_async_wake(), which can't drop the reference */
+	if (fa->wait_clp) {
+		nfs_put_client(fa->wait_clp);
+		fa->wait_clp = NULL;
+	}
+
+	for (;;) {
+		clear_bit(NFS_INO_FLUSH_ASYNC_AGAIN, flags);
+		/*
+		 * Clear the bit before looking for dirty folios, so that a
+		 * request for data dirtied after this pass started its
+		 * lookup is seen by the check below.
+		 */
+		smp_mb__after_atomic();
+		ret = nfs_flush_mapping(inode->i_mapping, &ctx);
+		trace_nfs_flush_async_done(inode, ret);
+		/*
+		 * Stopped at congestion: carry on when it clears. Requests
+		 * made meanwhile find NFS_INO_FLUSH_ASYNC still set.
+		 */
+		if (ctx.congested_clp) {
+			if (nfs_flush_async_park(fa, ctx.congested_clp))
+				return;
+			continue;
+		}
+		if (test_bit(NFS_INO_FLUSH_ASYNC_AGAIN, flags))
+			continue;
+		/*
+		 * Give up ownership, then look again: a request that set
+		 * the AGAIN bit before we cleared NFS_INO_FLUSH_ASYNC found
+		 * it set and relies on us. If someone else has already taken
+		 * NFS_INO_FLUSH_ASYNC, they will do it.
+		 */
+		clear_bit(NFS_INO_FLUSH_ASYNC, flags);
+		/* Pairs with set_bit() + test_and_set_bit() in nfs_flush_async() */
+		smp_mb__after_atomic();
+		if (!test_bit(NFS_INO_FLUSH_ASYNC_AGAIN, flags) ||
+		    test_and_set_bit(NFS_INO_FLUSH_ASYNC, flags))
+			break;
+	}
+	/*
+	 * @fa may be gone after the iput(). If NFS_INO_FLUSH_ASYNC has been
+	 * taken again, the new owner holds its own reference, and its run
+	 * of the work item waits until this one returns.
+	 */
+	iput(inode);
+	nfs_sb_deactive(sb);
+}
+
+/*
+ * nfs_flush_async - finish a stopped flush from a work item
+ * @inode: inode to write back
+ * @clp: congested client that stopped the flush; its reference passes
+ *	to this function
+ *
+ * Once the congestion on @clp clears, write back the whole file from a
+ * work item. Like nfs_flush_nowait(), the work item stops when a WRITE
+ * goes to a congested client, and then waits for that congestion to clear
+ * on the client's waitqueue rather than in a worker, so that an
+ * unreachable server can't tie up the workqueue. Each inode has at most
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
+	unsigned long *flags = &NFS_I(inode)->flags;
+	struct nfs_flush_async *fa = &NFS_I(inode)->flush_async;
+
+	if (!S_ISREG(inode->i_mode) ||
+	    !mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY))
+		goto out_put;
+
+	set_bit(NFS_INO_FLUSH_ASYNC_AGAIN, flags);
+	if (test_and_set_bit(NFS_INO_FLUSH_ASYNC, flags))
+		goto out_put;
+
+	/* The caller holds a reference, so an iput() here can't be the last */
+	if (!igrab(inode))
+		goto out_clear;
+	/* Keep the superblock alive too: an inode reference doesn't */
+	if (!nfs_sb_active(inode->i_sb))
+		goto out_iput;
+	trace_nfs_flush_async_queue(inode, 0);
+	if (!nfs_flush_async_park(fa, clp))
+		queue_work(nfs_flush_wq, &fa->work);
+	return;
+
+out_iput:
+	iput(inode);
+out_clear:
+	clear_bit(NFS_INO_FLUSH_ASYNC, flags);
+out_put:
+	nfs_put_client(clp);
+}
+
+/* Set up an nfs_inode's nfs_flush_async() work item */
+void nfs_flush_async_init(struct nfs_inode *nfsi)
+{
+	struct nfs_flush_async *fa = &nfsi->flush_async;
+
+	INIT_WORK(&fa->work, nfs_flush_async_work);
+	init_waitqueue_func_entry(&fa->wait, nfs_flush_async_wake);
+	INIT_LIST_HEAD(&fa->wait.entry);
+	fa->wait_clp = NULL;
+}
+
+/**
+ * nfs_flush_nowait - start writeback without waiting on congestion
+ * @mapping: address space to flush
+ *
+ * Start writeback of all dirty data in @mapping, like filemap_flush(),
+ * but never wait for write congestion to clear. Once a WRITE goes to a
+ * congested client, stop, and leave the folios not yet reached to a work
+ * item that writes them back once the congestion has cleared.
+ *
+ * A file that fits in one WRITE is sent FILE_SYNC, as WB_SYNC_ALL
+ * writeback would, so that it needs no COMMIT, except on a mount with
+ * write=eager or write=wait, where it is sent UNSTABLE.
+ *
+ * Return: 0, or a negative errno if starting writeback failed.
+ */
+int nfs_flush_nowait(struct address_space *mapping)
+{
+	struct nfs_flush_ctx ctx = { .how = FLUSH_COND_STABLE };
+	int ret;
+
+	ret = nfs_flush_mapping(mapping, &ctx);
+	if (ctx.congested_clp)
+		nfs_flush_async(mapping->host, ctx.congested_clp);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(nfs_flush_nowait);
+
 /*
  * Insert a write request into an inode
  */
@@ -2422,6 +2730,11 @@ int __init nfs_init_writepagecache(void)
 	if (nfs_commit_mempool == NULL)
 		goto out_destroy_commit_cache;
 
+	nfs_flush_wq = alloc_workqueue("nfs_flush",
+				       WQ_UNBOUND | WQ_MEM_RECLAIM, 0);
+	if (!nfs_flush_wq)
+		goto out_destroy_commit_mempool;
+
 	/*
 	 * NFS congestion size, scale with available memory.
 	 *
@@ -2444,6 +2757,8 @@ int __init nfs_init_writepagecache(void)
 
 	return 0;
 
+out_destroy_commit_mempool:
+	mempool_destroy(nfs_commit_mempool);
 out_destroy_commit_cache:
 	kmem_cache_destroy(nfs_cdata_cachep);
 out_destroy_write_mempool:
@@ -2455,6 +2770,8 @@ int __init nfs_init_writepagecache(void)
 
 void nfs_destroy_writepagecache(void)
 {
+	/* Waits for a work item that dropped the last superblock reference */
+	destroy_workqueue(nfs_flush_wq);
 	mempool_destroy(nfs_commit_mempool);
 	kmem_cache_destroy(nfs_cdata_cachep);
 	mempool_destroy(nfs_wdata_mempool);
diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
index 29f59796ed57..1ef4eedcbe6b 100644
--- a/include/linux/nfs_fs.h
+++ b/include/linux/nfs_fs.h
@@ -144,6 +144,16 @@ struct posix_acl;
 
 struct nfs4_xattr_cache;
 
+/*
+ * A work item that finishes a flush stopped at write congestion. It waits
+ * for the congestion to clear on the client's waitqueue, not in a worker.
+ */
+struct nfs_flush_async {
+	struct work_struct	work;
+	struct wait_queue_entry	wait;		/* on wait_clp's waitqueue */
+	struct nfs_client	*wait_clp;	/* client whose congestion we wait out */
+};
+
 /*
  * nfs fs inode data in memory
  */
@@ -219,6 +229,10 @@ struct nfs_inode {
 
 	/* Open contexts for shared mmap writes */
 	struct list_head	open_files;
+	/* flushes that stop at write congestion, see nfs_flush_mapping() */
+	struct list_head	flush_ctxs;
+	/* nfs_flush_async() work item, owned by NFS_INO_FLUSH_ASYNC */
+	struct nfs_flush_async	flush_async;
 
 	/* Keep track of out-of-order replies.
 	 * The ooo array contains start/end pairs of
@@ -347,6 +361,8 @@ struct nfs4_copy_state {
 #define NFS_INO_LAYOUTSTATS	(11)		/* layoutstats inflight */
 #define NFS_INO_ODIRECT		(12)		/* I/O setting is O_DIRECT */
 #define NFS_INO_REQ_DIR_DELEG	(13)		/* Request a directory delegation */
+#define NFS_INO_FLUSH_ASYNC	(14)		/* async flush queued or running */
+#define NFS_INO_FLUSH_ASYNC_AGAIN (15)		/* async flush requested again */
 
 static inline struct nfs_inode *NFS_I(const struct inode *inode)
 {

-- 
2.56.1

