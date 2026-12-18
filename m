Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598002;
	b=O8szvp2av1DUhwY80Vq5Q4TFpc3RNrDH56Y7pmxJ63HqRfKWJk6oCkZnFg45OWGnrEr/
	 GH8zPdQoKJkydv9jw6EBbqEjUB7yW9yvmH+vPIQnnG7+DVUkRiHVVI3PYUgHvKvOgz8On
	 Jv/xquewzo02rvp+KiEIy7de/SxC5j5EXTjNeXo95xTMRHwC44H+Qs+ukUGRJNEI8r9BH
	 cRbE4nnL5oJ5Slb+a3tlnYOHqSS0ryo95casjibzYniwgL29lq3LCxswObOxZSgUo8RRM
	 DnbZFtG4vmsv6qKqbXAaW4+a80pmyW/wmWZEYWDUeneUB8sOsiN4KlUUUh2lVLoqo6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598002;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IS/IZEU33CXsSyO6+EzxvD6wtLI23xqvirTlboF/IJw=;
	b=F/3zGA6OP3uo1OwVOsIq+FpLCybFzssC2swYQ0QcZNWkyqPIxi29d0UpKk56msAaXAKY
	 X9uBD12cw7QUaiP4bu6Qv+TrMoHojaLED0hDag0OSo4KT5Kh46wtKueAs43OGPFtr9Oik
	 p3HBZSWAvWjxFpB+fHxz7tle7ezgNEyDGCfeMyrPoMKKJcVo7lH/1BfcYkIczQJwvPGar
	 u7TRu41x4lFg99DKwIBGtuGf9Re4c7ODPZyPBwy8wsparoi8Cfpm2FvyCLvXFGF05SHIZ
	 46xKI2O5mcl0C4+EccntyHkssX2gllq8zZPjHRYsN9wgjVtOGm6uPliAEKjLkoH9oHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeBnmkHx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D971A606A6A0;
	Fri, 18 Dec 2026 12:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeBnmkHx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8B11F000D9;
	Fri, 18 Dec 2026 12:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598002;
	bh=IS/IZEU33CXsSyO6+EzxvD6wtLI23xqvirTlboF/IJw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aeBnmkHx1kmddDV1gjDedOW3x/wvWXWar0yBtp9Fgt5/0RGPt/SQ24nPFBrxaxckS
	 fuZzSIg/o5IVhBOL5tNo7WviTp1wMtZUoYlSH02qyeD5KFRNrDvcRRCWXvJDXAU88n
	 A/A8sToiDPdKiDTXph7d/l6R0VMyIKqxAh65fQoj8R+w0HMIKpEHJ34/wKtuASaZTb
	 pzUY0nR4r6vR032oyw+b056OJ0yTbgiXRryKVEFLHlACX1XV9UksU0SQ5/kM47bMqR
	 0Gu32VrQWuXIpzmArjZoa2xcOpYGgOGn0XPMXwcPUYPU8zpE1YiJ3XzMldsi421euo
	 SfhJ+VVnvqrWA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:15 -0500
Subject: [PATCH v3 06/26] NFS: throttle writeback in the writepages loop,
 for all sync modes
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
Message-Id: <20261218-nfs-write-congestion-v3-6-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=20491; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=mCHq4S00h4GW45OJmOoSKk30qLD9WR7HQIRNJ5RVV0c=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSslrncfvtP/+6FlHv6rSq3eRdXQUCeJaGuT8
 pMWPY6oQYaJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJQAKCRAADmhBGVaC
 FTKKEAC2zIGBAM98K6+qHAFHTg9zoq9TIcU649avKH7DetVFUBecVMlWchcAflwOSnE61DMuX8R
 HmroK6IneFVBzHEnTZBB9UzKwA4y7KKjuvEgyLjmhZed0U4eIaxhzS0MsRqx1DKLqrLkA26bG+M
 fyWxPWp5WATKL2hAsIkz52h+cFvwz46DIXCQvutk3LQj5Wmma10bNAOTpzNUnf09EaZ4DvwlLzP
 zFtdJh1BwtbT2c0PqhxJ9KwdeM8x26E/+LFMbuhvkaRPlCK0HfTSAHn5Gt1xg/iL3VACaFk3DPU
 eDH3qQMAulT2VzbHdGmACdBE11Nlzg72jpC+2WtSqPK1KU6Bgx/Z3frNuciUojaRy22MOs3HS6X
 yGKawJ/fysTIzV3LYOIGZjYivsxrLl1n0PQ6BGHGB7orQkLOSW3D+Dso2CKiFVWNjvLXEzWNeQP
 cWJSmlY7klDyovTWSo8RaYFxIhdCeFfx+eAymcuF69KMxp/QtTTwlxrKqjrhxgewWEaIsus4JQz
 QImqtrNvwP+W8xk5oahrPmZetK/R4yRSQkd3G1XeZRazMYWpG0cnACqjurwYVhdWPLtoTilxS++
 EORyVcSu8DX+3wWM6AWBkUZ2A9JYxtXPuoQ9Fs2dX9hj+R8rWv4OsMNwqN0xg7ZhWvG/AH381LA
 pAvx7nWisyj5bmw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfs_writepages() checks congestion once, on entry, and only for
WB_SYNC_NONE:

- The WB_SYNC_NONE limit dates from when the VM skipped a congested
  bdi (commit 89a09141df6a ("[PATCH] nfs: fix congestion control")),
  which only non-integrity writeback may do. Commit 2f1f31042ef0 ("nfs:
  Block on write congestion") made the skip a wait but kept the limit.
  Waiting doesn't break integrity, so fsync/close/sync need not be
  exempt.
- One call with nr_to_write = LONG_MAX (filemap_fdatawrite(),
  filemap_flush()) passes the check once and is then unbounded.
- It checks the MDS; with pNFS the DS isn't known yet.

The previous patch counts only sent WRITEs, so a writer can wait
inside the loop without its own queued requests holding the count up:

- New descriptor flag pg_throttle. nfs_pgheader_init() points the
  header at the descriptor's pg_congested_clp; charging a WRITE to a
  congested client stores the client there, with a reference. Only the
  first is kept: one folio can need several RPCs (large folio,
  mirrors, striping). The pointer is used only during submission,
  while the descriptor lives, and is cleared at charge time; the header
  may be freed once the WRITE starts.
- After each folio, if a WRITE hit a congested client, nfs_writepages()
  sends what the descriptor still holds, then waits killably on that
  client's waitqueue with nothing held. Those requests are locked with
  folios under writeback, so without the send, callers of
  folio_wait_writeback() or nfs_lock_and_join_requests() would wait out
  the congestion too. Cost: one short RPC per congestion event.
- If sending fails, the error is returned without waiting, as the next
  folio would have reported it; there may not be one.
- A fatal signal is passed through writeback_iter() so it releases its
  folio batch; no further waits and no further passes. It is returned
  even if writeback_iter() reports an error saved from an earlier
  folio.
- After the final nfs_pageio_complete(), background writeback waits
  too. Otherwise a flusher writing back many small files, each sent in
  one WRITE from there, would never wait. So does eager writeback:
  write() on a write=eager mount starts WB_SYNC_ALL writeback of just
  the bytes it wrote, and a write of up to wsize goes out in that one
  final WRITE. write() doesn't wait for it, so without this wait an
  eager writer is never throttled. As for the choice of priority and
  COMMIT, eager writeback is any writeback on such a mount other than
  the flusher's and sync(2)'s, so fsync() and close() there wait too,
  if they send a WRITE at all. Other integrity writeback doesn't wait
  there, as it goes on to wait for its own WRITEs, and neither does a
  pass whose final send failed or that got a fatal signal.
- New tracepoint nfs_write_congestion_skip reports each time a WRITE
  to a congested client doesn't make the writer wait, and why: a fatal
  signal, a writeback error, a failed send, or the last WRITE of
  integrity writeback. It reports the same file and writeback context
  as nfs_write_congestion_wait.
- Mounts that share a client share its congestion, so the WRITEs that
  keep it congested may not be the writer's own. A soft mount can
  share a client with a hard mount, whose WRITEs to a dead server are
  retried forever; there the wait ends after as long as one of the soft
  mount's requests takes to time out (timeo * (retrans + 1)), so that
  its next WRITE times out and reports the error. And since integrity
  writeback sends its last WRITE without waiting, enough fsync()
  callers of small files can keep a client congested while a large
  fsync() waits for it to clear; integrity writeback waits at most a
  second at a time. A wait that times out sends the next WRITE and
  goes on throttling; nfs_write_congestion_wait_done reports it with
  -ETIMEDOUT.
- Entry check removed. The check is made once per folio, so a writer
  can overshoot by one folio, or by one descriptor per mirror (wsize or
  layout segment boundary), whichever is larger.

Resend descriptors (MDS fallback, nfs_pageio_resend()), O_DIRECT and
nfs_writepage_locked() don't set pg_throttle, so nothing waits in
rpciod or nfsiod.

WB_SYNC_ALL callers now wait on other WRITEs to the same client. Safe
because:

- The state manager and callback thread, which completions may need,
  do no writeback.
- Locks these callers hold (i_rwsem in setattr, rename and copy/clone
  before nfs_wb_all()/nfs_sync_inode()) are per-inode and not needed by
  completion or recovery.
- No per-client lock is held across the wait, and these callers
  already relied on recovery for their own WRITEs.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/internal.h        |   8 ++
 fs/nfs/nfstrace.h        |  63 +++++++++++++
 fs/nfs/pagelist.c        |   4 +
 fs/nfs/write.c           | 224 ++++++++++++++++++++++++++++++++++++++++++-----
 include/linux/nfs_page.h |   2 +
 include/linux/nfs_xdr.h  |   1 +
 6 files changed, 281 insertions(+), 21 deletions(-)

diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index bf2a166ff2d7..2c8d4d9660fa 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -643,6 +643,14 @@ int  nfs_show_stats(struct seq_file *, struct dentry *);
 int  nfs_reconfigure(struct fs_context *);
 
 /* write.c */
+/* Why a WRITE to a congested client didn't make the writer wait */
+enum nfs_wcong_skip_reason {
+	NFS_WCONG_SKIP_SIGNAL,		/* a fatal signal ended waiting */
+	NFS_WCONG_SKIP_WB_ERROR,	/* the folio's writeback failed */
+	NFS_WCONG_SKIP_SEND_ERROR,	/* sending queued requests failed */
+	NFS_WCONG_SKIP_INTEGRITY,	/* last WRITE of integrity writeback */
+};
+
 void nfs_write_congestion_charge(struct nfs_pgio_header *hdr);
 void nfs_write_congestion_uncharge(struct nfs_pgio_header *hdr);
 extern void nfs_pageio_init_write(struct nfs_pageio_descriptor *pgio,
diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index 47d50179d2d3..78f1acd50ac9 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -1257,6 +1257,69 @@ TRACE_EVENT(nfs_write_congestion_wait_done,
 		)
 );
 
+TRACE_DEFINE_ENUM(NFS_WCONG_SKIP_SIGNAL);
+TRACE_DEFINE_ENUM(NFS_WCONG_SKIP_WB_ERROR);
+TRACE_DEFINE_ENUM(NFS_WCONG_SKIP_SEND_ERROR);
+TRACE_DEFINE_ENUM(NFS_WCONG_SKIP_INTEGRITY);
+
+#define show_nfs_wcong_skip_reason(reason) \
+	__print_symbolic(reason, \
+			{ NFS_WCONG_SKIP_SIGNAL, "SIGNAL" }, \
+			{ NFS_WCONG_SKIP_WB_ERROR, "WB_ERROR" }, \
+			{ NFS_WCONG_SKIP_SEND_ERROR, "SEND_ERROR" }, \
+			{ NFS_WCONG_SKIP_INTEGRITY, "INTEGRITY" })
+
+TRACE_EVENT(nfs_write_congestion_skip,
+		TP_PROTO(
+			const struct nfs_client *clp,
+			const struct inode *inode,
+			const struct writeback_control *wbc,
+			s64 inflight,
+			enum nfs_wcong_skip_reason reason
+		),
+
+		TP_ARGS(clp, inode, wbc, inflight, reason),
+
+		TP_STRUCT__entry(
+			__field(dev_t, dev)
+			__field(u32, fhandle)
+			__field(u64, fileid)
+			__field(int, sync_mode)
+			__field(unsigned int, wbc_flags)
+			__field(unsigned int, reason)
+			__field(s64, inflight)
+			__string(dstaddr, clp->cl_hostname)
+			__field(bool, ds)
+		),
+
+		TP_fast_assign(
+			__entry->dev = inode->i_sb->s_dev;
+			__entry->fileid = inode->i_ino;
+			__entry->fhandle = nfs_fhandle_hash(NFS_FH(inode));
+			__entry->sync_mode = wbc->sync_mode;
+			__entry->wbc_flags = nfs_trace_wbc_flags(wbc);
+			__entry->reason = reason;
+			__entry->inflight = inflight;
+			__assign_str(dstaddr);
+			__entry->ds = nfs_client_is_ds(clp);
+		),
+
+		TP_printk(
+			"reason=%s fileid=%02x:%02x:%llu fhandle=0x%08x "
+			"sync_mode=%s wbc_flags=0x%x (%s) dstaddr=%s%s "
+			"inflight=%lld",
+			show_nfs_wcong_skip_reason(__entry->reason),
+			MAJOR(__entry->dev), MINOR(__entry->dev),
+			(unsigned long long)__entry->fileid,
+			__entry->fhandle,
+			show_wb_sync_mode(__entry->sync_mode),
+			__entry->wbc_flags,
+			show_nfs_trace_wbc_flags(__entry->wbc_flags),
+			__get_str(dstaddr), __entry->ds ? " (DS)" : "",
+			__entry->inflight
+		)
+);
+
 DECLARE_EVENT_CLASS(nfs_kiocb_event,
 		TP_PROTO(
 			const struct kiocb *iocb,
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index 72dbb5adab08..c71c24ab60fe 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -113,6 +113,8 @@ void nfs_pgheader_init(struct nfs_pageio_descriptor *desc,
 		hdr->completion_ops->init_hdr(hdr);
 
 	hdr->pgio_mirror_idx = desc->pg_mirror_idx;
+	/* Only valid until the WRITE is sent; see nfs_write_congestion_charge() */
+	hdr->wcong_feedback = desc->pg_throttle ? &desc->pg_congested_clp : NULL;
 }
 EXPORT_SYMBOL_GPL(nfs_pgheader_init);
 
@@ -881,6 +883,8 @@ void nfs_pageio_init(struct nfs_pageio_descriptor *desc,
 		     int io_flags)
 {
 	desc->pg_moreio = 0;
+	desc->pg_throttle = 0;
+	desc->pg_congested_clp = NULL;
 	desc->pg_inode = inode;
 	desc->pg_ops = pg_ops;
 	desc->pg_completion_ops = compl_ops;
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index fd67029efd45..1ceab1aaa317 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -318,13 +318,21 @@ static s64 nfs_write_inflight(struct nfs_client *clp)
  * Charge the WRITE's byte count to the client it is sent to: the pNFS
  * data server if there is one, otherwise the MDS. O_DIRECT writes are
  * not charged, and neither is a header that has been charged already.
+ *
+ * If the header came from a descriptor that asked for congestion
+ * feedback (pg_throttle) and the target client is congested, record the
+ * client in the descriptor, unless an earlier WRITE already did. The
+ * descriptor's slot is only touched here, synchronously during
+ * submission, while the descriptor is known to be alive.
  */
 void nfs_write_congestion_charge(struct nfs_pgio_header *hdr)
 {
+	struct nfs_client **feedback = hdr->wcong_feedback;
 	struct nfs_write_congestion *wcong;
 	struct nfs_client *clp;
 	s64 inflight, limit;
 
+	hdr->wcong_feedback = NULL;
 	if (!(hdr->rw_mode & FMODE_WRITE) || hdr->dreq || hdr->wcong_clp ||
 	    !hdr->args.count)
 		return;
@@ -340,6 +348,166 @@ void nfs_write_congestion_charge(struct nfs_pgio_header *hdr)
 	if (inflight > limit &&
 	    !test_and_set_bit(NFS_WCONG_CONGESTED, &wcong->flags))
 		trace_nfs_write_congestion_on(clp, inflight, limit);
+
+	if (feedback && !*feedback && nfs_write_congested(clp)) {
+		refcount_inc(&clp->cl_count);
+		*feedback = clp;
+	}
+}
+
+/* Drop the descriptor's reference to a congested client, if any */
+static void nfs_pageio_clear_congested(struct nfs_pageio_descriptor *pgio)
+{
+	struct nfs_client *clp = pgio->pg_congested_clp;
+
+	if (clp) {
+		pgio->pg_congested_clp = NULL;
+		nfs_put_client(clp);
+	}
+}
+
+/*
+ * A WRITE from @pgio went to a congested client, but the writer won't
+ * wait for it: report why, and drop the reference to the client.
+ */
+static void nfs_pageio_skip_congested(struct nfs_pageio_descriptor *pgio,
+				      const struct writeback_control *wbc,
+				      enum nfs_wcong_skip_reason reason)
+{
+	struct nfs_client *clp = pgio->pg_congested_clp;
+
+	if (!clp)
+		return;
+	trace_nfs_write_congestion_skip(clp, pgio->pg_inode, wbc,
+					nfs_write_inflight(clp), reason);
+	nfs_pageio_clear_congested(pgio);
+}
+
+/* The longest that integrity writeback waits for congestion at a time */
+#define NFS_WCONG_INTEGRITY_WAIT	HZ
+
+/*
+ * How long a writer waits for congestion to clear before it sends its
+ * next WRITE anyway. Mounts that share a client share its congestion,
+ * so the WRITEs that keep it congested may not be the writer's own:
+ *
+ * - A soft mount can share a client with a hard mount of the same
+ *   server, whose WRITEs to a server that stopped responding are retried
+ *   forever. Wait no longer than one of the soft mount's own requests
+ *   would take to time out, so that its next WRITE times out and the
+ *   writer sees the error.
+ * - Integrity writeback sends its last WRITE without waiting (see
+ *   nfs_writepages_wait_last()), so enough fsync() callers of small files
+ *   can keep a client congested while a writer of a large one waits for
+ *   it to clear. Send another WRITE at least once a second.
+ */
+static long nfs_write_congestion_timeout(struct inode *inode,
+					 const struct writeback_control *wbc)
+{
+	struct nfs_server *server = NFS_SERVER(inode);
+	const struct rpc_timeout *to = server->client->cl_timeout;
+	long timeout = MAX_SCHEDULE_TIMEOUT;
+
+	if (server->flags & (NFS_MOUNT_SOFT | NFS_MOUNT_SOFTERR))
+		timeout = min_t(unsigned long, to->to_initval *
+				(to->to_retries + 1), MAX_SCHEDULE_TIMEOUT);
+	if (wbc->sync_mode == WB_SYNC_ALL)
+		timeout = min_t(long, timeout, NFS_WCONG_INTEGRITY_WAIT);
+	return timeout;
+}
+
+/*
+ * Wait for the congestion that a WRITE from @pgio ran into to clear, or
+ * for nfs_write_congestion_timeout().
+ *
+ * Return: 0, also if the wait timed out, or -ERESTARTSYS if it was
+ * interrupted by a fatal signal.
+ */
+static int nfs_pageio_wait_congested(struct nfs_pageio_descriptor *pgio,
+				     const struct writeback_control *wbc)
+{
+	struct nfs_client *clp = pgio->pg_congested_clp;
+	struct inode *inode = pgio->pg_inode;
+	ktime_t start = ktime_get();
+	long ret;
+
+	pgio->pg_congested_clp = NULL;
+	trace_nfs_write_congestion_wait(clp, inode, wbc,
+					nfs_write_inflight(clp),
+					nfs_congestion_off_thresh());
+	ret = wait_event_killable_timeout(clp->cl_wcong.wait,
+					  !nfs_write_congested(clp),
+					  nfs_write_congestion_timeout(inode, wbc));
+	if (ret > 0)
+		ret = 0;
+	else if (ret == 0)
+		ret = -ETIMEDOUT;
+	trace_nfs_write_congestion_wait_done(clp, inode, wbc,
+					     nfs_write_inflight(clp),
+					     start, ret);
+	nfs_put_client(clp);
+	return ret == -ETIMEDOUT ? 0 : ret;
+}
+
+/*
+ * A WRITE sent from @pgio went to a congested client. Send what the
+ * descriptor still holds first: those requests are locked and their
+ * folios are under writeback, so anyone waiting on them would otherwise
+ * also wait out the congestion. Then wait for the congestion to clear.
+ * Nothing is held across the wait.
+ *
+ * Return: 0; the error from sending, without waiting; or -ERESTARTSYS
+ * if the wait was interrupted by a fatal signal.
+ */
+static int nfs_writepages_throttle(struct nfs_pageio_descriptor *pgio,
+				   const struct writeback_control *wbc)
+{
+	pgio->pg_moreio = 1;
+	nfs_pageio_complete(pgio);
+
+	/*
+	 * Report a failure to send now. The next nfs_do_writepage() would
+	 * report it too, but this may have been the last folio.
+	 */
+	if (pgio->pg_error < 0) {
+		nfs_pageio_skip_congested(pgio, wbc,
+					  NFS_WCONG_SKIP_SEND_ERROR);
+		return pgio->pg_error;
+	}
+	return nfs_pageio_wait_congested(pgio, wbc);
+}
+
+/*
+ * The last WRITE of a pass, sent by the final nfs_pageio_complete(), may
+ * have gone to a congested client too. In background writeback, wait for
+ * that: otherwise a flusher working through small files, each sent in a
+ * single WRITE from there, would never wait. The same goes for @eager
+ * writeback: write() on a write=eager mount sends a write of up to wsize
+ * in this one WRITE, and doesn't wait for it. Other integrity writeback
+ * goes on to wait for its own WRITEs, so don't make it wait for other
+ * files' as well. Nor wait if the final send failed, just as
+ * nfs_writepages_throttle() doesn't, or after a fatal signal.
+ *
+ * Return: true if a fatal signal interrupted the wait.
+ */
+static bool nfs_writepages_wait_last(struct nfs_pageio_descriptor *pgio,
+				     const struct writeback_control *wbc,
+				     bool killed, bool eager)
+{
+	enum nfs_wcong_skip_reason reason;
+
+	if (!pgio->pg_congested_clp)
+		return false;
+	if (killed)
+		reason = NFS_WCONG_SKIP_SIGNAL;
+	else if (pgio->pg_error)
+		reason = NFS_WCONG_SKIP_SEND_ERROR;
+	else if (wbc->sync_mode != WB_SYNC_NONE && !eager)
+		reason = NFS_WCONG_SKIP_INTEGRITY;
+	else
+		return nfs_pageio_wait_congested(pgio, wbc) != 0;
+	nfs_pageio_skip_congested(pgio, wbc, reason);
+	return false;
 }
 
 /**
@@ -721,32 +889,21 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 	struct nfs_pageio_descriptor pgio;
 	struct nfs_io_completion *ioc = NULL;
 	unsigned int mntflags = NFS_SERVER(inode)->flags;
-	struct nfs_client *clp = NFS_SERVER(inode)->nfs_client;
+	/*
+	 * On a write=eager mount, writeback other than the flusher's and
+	 * sync(2)'s: that started by write(), and also by fsync() and close()
+	 */
+	bool eager = mntflags & NFS_MOUNT_WRITE_EAGER && !wbc->for_kupdate &&
+		     !wbc->for_background && !wbc->for_sync;
+	bool killed = false;
 	int priority = 0;
 	int err;
 
 	trace_nfs_writepages(inode, wbc->range_start, wbc->range_end - wbc->range_start);
 
-	/* Wait with writeback until write congestion eases */
-	if (wbc->sync_mode == WB_SYNC_NONE && nfs_write_congested(clp)) {
-		ktime_t start = ktime_get();
-
-		trace_nfs_write_congestion_wait(clp, inode, wbc,
-						nfs_write_inflight(clp),
-						nfs_congestion_off_thresh());
-		err = wait_event_killable(clp->cl_wcong.wait,
-					  !nfs_write_congested(clp));
-		trace_nfs_write_congestion_wait_done(clp, inode, wbc,
-						     nfs_write_inflight(clp),
-						     start, err);
-		if (err)
-			goto out_err;
-	}
-
 	nfs_inc_stats(inode, NFSIOS_VFSWRITEPAGES);
 
-	if (!(mntflags & NFS_MOUNT_WRITE_EAGER) || wbc->for_kupdate ||
-	    wbc->for_background || wbc->for_sync) {
+	if (!eager) {
 		ioc = nfs_io_completion_alloc(GFP_KERNEL);
 		if (ioc)
 			nfs_io_completion_init(ioc, nfs_io_completion_commit,
@@ -760,20 +917,45 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 		nfs_pageio_init_write(&pgio, inode, priority, false,
 				      &nfs_async_write_completion_ops);
 		pgio.pg_io_completion = ioc;
+		pgio.pg_throttle = 1;
 		while ((folio = writeback_iter(mapping, wbc, folio, &err))) {
 			err = nfs_do_writepage(folio, wbc, &pgio);
 			folio_unlock(folio);
+			if (!pgio.pg_congested_clp)
+				continue;
+			/*
+			 * Throttle before sending more. On a fatal signal,
+			 * stop waiting and let writeback_iter() see the
+			 * error so that it releases its folio batch.
+			 */
+			if (err || killed) {
+				nfs_pageio_skip_congested(&pgio, wbc, killed ?
+						NFS_WCONG_SKIP_SIGNAL :
+						NFS_WCONG_SKIP_WB_ERROR);
+				continue;
+			}
+			err = nfs_writepages_throttle(&pgio, wbc);
+			if (err == -ERESTARTSYS)
+				killed = true;
 		}
 		pgio.pg_error = 0;
 		nfs_pageio_complete(&pgio);
+		if (nfs_writepages_wait_last(&pgio, wbc, killed, eager))
+			killed = true;
 		if (err == -EAGAIN && mntflags & NFS_MOUNT_SOFTERR)
 			break;
-	} while (err < 0 && !nfs_error_is_fatal(err));
+	} while (err < 0 && !nfs_error_is_fatal(err) && !killed);
 	nfs_io_completion_put(ioc);
 
+	/*
+	 * In integrity writeback, writeback_iter() reports the first error
+	 * it saw, which may hide the signal.
+	 */
+	if (killed)
+		err = -ERESTARTSYS;
+
 	if (err > 0)
 		err = 0;
-out_err:
 	trace_nfs_writepages_done(inode, wbc->range_start, wbc->range_end - wbc->range_start, err);
 	return err;
 }
diff --git a/include/linux/nfs_page.h b/include/linux/nfs_page.h
index c38e4b380be5..a0b4e70a5d2b 100644
--- a/include/linux/nfs_page.h
+++ b/include/linux/nfs_page.h
@@ -120,6 +120,8 @@ struct nfs_pageio_descriptor {
 	u32			pg_mirror_idx;	/* current mirror */
 	unsigned short		pg_maxretrans;
 	unsigned char		pg_moreio : 1;
+	unsigned char		pg_throttle : 1;	/* report write congestion */
+	struct nfs_client	*pg_congested_clp;	/* congested target, ref held */
 };
 
 /* arbitrarily selected limit to number of mirrors */
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index 4acf649aa122..e000b6ad569b 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -1696,6 +1696,7 @@ struct nfs_pgio_header {
 	struct nfs4_deviceid_node *ds_dev;	/* device node ref held across the I/O */
 	struct nfs_client	*wcong_clp;	/* client charged for this WRITE */
 	unsigned int		wcong_bytes;	/* bytes charged to wcong_clp */
+	struct nfs_client	**wcong_feedback; /* desc->pg_congested_clp */
 };
 
 struct nfs_mds_commit_info {

-- 
2.56.1

