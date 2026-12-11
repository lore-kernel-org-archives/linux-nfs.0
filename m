Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998024;
	b=hB77V3nImthZYloZ0cc1Y7/ikCxXWn3LzdfWk69Goob4FaxaBULaB6fEL46i18P6knwV
	 wywYU22aKZmFTv/11mHp9nHXF3ERmUqZGsEnMdT+7d22uB0Cbd7tHUW9vsy/waLWw3159
	 64nexjfk2B2H1SY+BmPOlx9yJz+wA5YfwkqHjF6ZE25LxxnJ+zrVtFjpvGwHkKwcGnlPk
	 mjipUjPK4ou9u6Og3VUzI4AwR3DPoP7H0FD2M1aCrhAHRilGszomVQSwNowPEhv0neTtS
	 Iex/kHWu6D5CBhQqhE2DS+tAP8udwDHPi9mo+xOJ4H6z7MBD0oqt9nhHgfGmDGxUOIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998024;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EXCjMBvQLU8BiLn4LXinlUhTo2YaM8nqsjCPhO1oSsQ=;
	b=TvoGSutHlQZLtG2jg2+WkBa4rV96ns1oEqT7ojPTzmScVHBsxFVzR2ceFrfSykQS6beQ
	 ZG/IMdhpB6TCTWtwsjv9/cYDvQeF5R4OhA8RFrwxYgjK6fWl4n8BUH9EHMJdoy7CXQbNT
	 4E+FPplvGrKtrgHm6g6HwvLC4x8rdWcSN4cITAfj6R5c7Y/8punnb2x15bSeudUxx6UUF
	 113T2Va1hX/BUCGMKgkIXXiQahDdBhSy68GWp8Foyn8pPcQ15R9cMBMKwKHHFNGPPt301
	 69HF2OPmiCD4y83dR3p62HXM5GIbRYGeU6sKv/FGBzxIn/bs+tIwQSrMz2q9W/k23Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwiIXVeq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874D2606A338;
	Fri, 11 Dec 2026 14:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwiIXVeq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474CD1F00A13;
	Fri, 11 Dec 2026 14:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998024;
	bh=EXCjMBvQLU8BiLn4LXinlUhTo2YaM8nqsjCPhO1oSsQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bwiIXVeq3mvc7EapRErB4WIUtgStrRu0ZKKo6n/TE5O3b+MvK2f5nK2sd+W1ZB+9b
	 c8Gz2rRhv3i4dObS38efoLrWGabGvhr5DfPUCHd08HzpmEjKnyyLj/TiTjxjPpsYCm
	 KdKhT1asdey3Be2K2Du4b0ZdrtFUPvmerS0jqid7ZDjyiMT9Zhuhx0vkHqupYGcHiL
	 I20dElqunlTZ63A3N2TC/uDP2B2ZqGPbJVJG4BCXZVMVqNV1BJSywrlUC2H8Tm3ltL
	 KGtD+cOd+9pgbxiw/gi8n1TsN5TOmV/aTKnnemW/lRCadl4daA/fxQPN3sM17k8qiY
	 +RRo8hrVaPiug==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:13 -0500
Subject: [PATCH v2 07/23] NFS: throttle writeback in the writepages loop,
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
Message-Id: <20261211-nfs-write-congestion-v2-7-decc926ca54e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11463; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=a/Kf3Wsv9KELoFwuGe6FH+vhFA/bYH/1bz3a+oJOeCg=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN7eI/loMYb7xcLUvm2/LOx9jt4IkQOqDyO7
 vax3dv1t2iJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDewAKCRAADmhBGVaC
 FXnqD/0Yc5qGvvyGZcf/lOzlQIlIQgfsLwRHKqEbHvuavCSKg14yyjh8WnepOfGCCs+tbMdzLx8
 8fWCa0SXAHfi8SLNWo+o+hm8w8xWrs3nEOD4Y0AW0In4KohgmhmwYi4A1VabjHWoyEKPBh9M0sa
 sHeuQO5yJvcQEw8cm83qsQC9DYA3nkTsMeBribTQSVb17stECm2K7sDqySlwdtAhVd7NWxmxSXd
 1zqUO92bvPo0hQKqdtPzvnTFrApic9joHX3442vqPVv59yMLKk4kqcHrce7UMSMWqFHWvntyB3p
 OuaAR+cySHzflsKPi9mF5ZFJyUzowhRuBEfSlvtdNeZvfSOhyLzUv6pAJZb09RyDJ1oIqgu7H6+
 DNUXV2xEXMFIxkuyd8zM955mCIHbuxMf8OejenpwdH7JotW4+7NN6RZI+iXjYE1+kYVoNxunc30
 2kk1GOTf9nAfyjTiTXOcXzQCezgGhlvVDZtYKp3QdZJTXnwic+BF624UqDg9RRklFhI9bkokyRT
 v1fjvzgTGBX4beDjyJX3xcEGgPBYQgCKfXgBUQV5nmrX6iiqqlxy49SixxNdL/DwkypeY82Bz8A
 O+aY1yhA29QGd9grtIvI06lu6i1q3CVyrtDCNWaFTbkCZVGLTe7EXBhkYUxfXwVfFmhMKvzeNWH
 rs38PSoU/SnyvhQ==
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
  one WRITE from there, would never wait. Integrity writeback doesn't
  wait there, as it goes on to wait for its own WRITEs, and neither does
  a pass whose final send failed.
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
 fs/nfs/pagelist.c        |   4 ++
 fs/nfs/write.c           | 116 +++++++++++++++++++++++++++++++++++++++++------
 include/linux/nfs_page.h |   2 +
 include/linux/nfs_xdr.h  |   1 +
 4 files changed, 110 insertions(+), 13 deletions(-)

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
index dd0cf9eb1306..c8bd9f2db835 100644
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
@@ -340,6 +348,63 @@ void nfs_write_congestion_charge(struct nfs_pgio_header *hdr)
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
+/* Wait for the congestion that a WRITE from @pgio ran into to clear */
+static int nfs_pageio_wait_congested(struct nfs_pageio_descriptor *pgio)
+{
+	struct nfs_client *clp = pgio->pg_congested_clp;
+	int ret;
+
+	pgio->pg_congested_clp = NULL;
+	trace_nfs_write_congestion_wait(clp, nfs_write_inflight(clp),
+					nfs_congestion_off_thresh());
+	ret = wait_event_killable(clp->cl_wcong.wait,
+				  !nfs_write_congested(clp));
+	nfs_put_client(clp);
+	return ret;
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
+static int nfs_writepages_throttle(struct nfs_pageio_descriptor *pgio)
+{
+	pgio->pg_moreio = 1;
+	nfs_pageio_complete(pgio);
+
+	/*
+	 * Report a failure to send now. The next nfs_do_writepage() would
+	 * report it too, but this may have been the last folio.
+	 */
+	if (pgio->pg_error < 0) {
+		nfs_pageio_clear_congested(pgio);
+		return pgio->pg_error;
+	}
+	return nfs_pageio_wait_congested(pgio);
 }
 
 /**
@@ -721,22 +786,12 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 	struct nfs_pageio_descriptor pgio;
 	struct nfs_io_completion *ioc = NULL;
 	unsigned int mntflags = NFS_SERVER(inode)->flags;
-	struct nfs_client *clp = NFS_SERVER(inode)->nfs_client;
+	bool killed = false;
 	int priority = 0;
 	int err;
 
 	trace_nfs_writepages(inode, wbc->range_start, wbc->range_end - wbc->range_start);
 
-	/* Wait with writeback until write congestion eases */
-	if (wbc->sync_mode == WB_SYNC_NONE && nfs_write_congested(clp)) {
-		trace_nfs_write_congestion_wait(clp, nfs_write_inflight(clp),
-						nfs_congestion_off_thresh());
-		err = wait_event_killable(clp->cl_wcong.wait,
-					  !nfs_write_congested(clp));
-		if (err)
-			goto out_err;
-	}
-
 	nfs_inc_stats(inode, NFSIOS_VFSWRITEPAGES);
 
 	if (!(mntflags & NFS_MOUNT_WRITE_EAGER) || wbc->for_kupdate ||
@@ -754,20 +809,55 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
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
+				nfs_pageio_clear_congested(&pgio);
+				continue;
+			}
+			err = nfs_writepages_throttle(&pgio);
+			if (err == -ERESTARTSYS)
+				killed = true;
 		}
 		pgio.pg_error = 0;
 		nfs_pageio_complete(&pgio);
+		/*
+		 * The last WRITE may have gone to a congested client too. In
+		 * background writeback, wait for that here: otherwise a
+		 * flusher working through small files, each sent in a single
+		 * WRITE from here, would never wait. Integrity writeback goes
+		 * on to wait for its own WRITEs, so don't make it wait for
+		 * other files' as well. Nor wait if the final send failed,
+		 * just as nfs_writepages_throttle() doesn't.
+		 */
+		if (pgio.pg_congested_clp && wbc->sync_mode == WB_SYNC_NONE &&
+		    !killed && !pgio.pg_error &&
+		    nfs_pageio_wait_congested(&pgio))
+			killed = true;
+		nfs_pageio_clear_congested(&pgio);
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

