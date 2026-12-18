Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598023;
	b=NGGhF5xeyeepCNzemK0L+RAuAx5KJjbxyHWdnNxBccNWqDLTzVBOclMcgMP9gGZzZKeA
	 rkk7YlT+1SW8cY7jFRrFuhTM4wTpKvTDpqJdbla/0f0q2O71kYGLVDrVf4+iOQDKUwAhx
	 weeSPADVvtEfnTdef17pWBJDcjlCn41Uhd62B+n72yaL0nmErXahIQ4WwWnLUvm4dV+/H
	 HpxwJCuCg/KL49VG3jEmo+dmcq2lWh99YN0HcY5jtkFIE0H+iYM70CtwgXt8kdwy9Fd2g
	 wOmIKR9KyLugPzQRH6XERke77BEVwjeDkIx+4LXNiFcIVQqB/pjNtxviSLjmNyBeowg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598023;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=x3lMMW77tQ3CJRIE/m2Nc8+xdkPnYl6jD+ehsnSumQc=;
	b=XU8mATuKqYXhl9NY8ABd9OuaeAfRqw6trcCW27ckBO2aPPh9iS7dSSB1j8Ra2Hf11gp3
	 DDCezKzwkJR6tG3e2KrI9SjgzDuCJRNp3wEBKdCkjsbmlGVgLOqsklGS4FrjglqIX9vsz
	 +DWwd6OEQsCIiwVvh9DnaU3gQjckDLTy9AIt0as45uE5cWK736JSIx/Zw9RvaXdYwPhbv
	 xxFZTyNw89SdfqJtfLINgnPyw/W/c5m7MBGWD8SSH3FZ5mSM9Lw/5R8JKEdY+m72XKC2e
	 KZQrVkDZ/HyD2M4Q8arom4Bfhb8fDgaye7HOHRr0E1uZXNteQUvj176Juolumajy2Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YW1WPxUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA227606A32E;
	Fri, 18 Dec 2026 12:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YW1WPxUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B61171F000D9;
	Fri, 18 Dec 2026 12:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598023;
	bh=x3lMMW77tQ3CJRIE/m2Nc8+xdkPnYl6jD+ehsnSumQc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YW1WPxUQLBNBNUZkScxRNFN7Wush3K40V1qItGNY9lf/3nnfT/VAokqWQJoUCVf84
	 B9Y2+wIHJyiLdGN819fDJCf0N2Qo5WDnZeXOknyik8XpGnlZCFdijERp5DDl9sIy/1
	 1vS7Bm3ZrZ13yRDb3qonVWV8ot9515D0OhyTLKMChK6YF9xiEQc8fihyMSsb7eFoNc
	 Wc1qHE9zH6raV/pE/EFhTD5coq4zHSkgysp1e7buL4zceXhlT620+6qebRDw1ypwLz
	 8DvmZnPc3xQNZCSsGp9vHgrC6Oz6UoCK2wC4hAwH2mxx3OHil/Dfd/0zDq71c8LjMc
	 dse9Z5M4oIYTw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:33 -0500
Subject: [PATCH v3 24/26] NFS: don't throttle the writeback that a recall
 waits for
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
Message-Id: <20261218-nfs-write-congestion-v3-24-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=15119; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=7zPjQtste+Be6eg5GYn1uurATdNXWtiAeJTuBGFYYa4=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSspO6SfkX+5c1f0TDM4h2Za/iB6f1wEgaRBy
 1/QZ+PcEnGJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrKQAKCRAADmhBGVaC
 FcmfEACfv8jTkgfZw5yT5FzfLTGNXaocOG3lMFrW+H2S9fODU69THmciHa66FR+WZAD65GfE72t
 73/MkyN8rYZpt00seNa+AulXohLF4JTRrNU4VhubQrwjxMHCrPhLKhqNvAvQ8tt0rgWExp5g5rm
 rADgRW7dVAllhRSnZhQbnVfapK/0L97jRHFLlVN5uSaa+anH4v5qfKcTIgsNxfpKFRdRVBPJSXT
 fr6lyM2mJa3mGyNcQ1v2MmKuVRkqCe+Id06soM1bHUj2VwTOig/gcPVQK8/L5U0jqoOInH8z5rz
 Do5G/UzLfwKepoa2IkEEZ3YQWRm9WyebFHlNtnz9siZMr/D4FwkzVKSAbEeqE7oBJFgMf7wjIdR
 MJEcpFZ174vE4nd6gA4Wg8KaiHVfHnQaOb1b0kK5ZZZBmopUvDndhcliLdBFWqAa79kZCtkWxj6
 pstgR/ixhEwLt900K/iq7nv/fMNvoMMZI+sEtQTUxuXOfmhXirwFy/pSVuZsOqRsAwgE9onE19u
 DwwRajp2CHVITOAj+c2x1k/rvguH+nydUwUHRwR9zFrlKsagGidlfUkUG6uggtgYuu916MBExrC
 3EpxohQ9FILoJyBYhv0s5y+zFLfp5Ek5apMn+v134MNUuzyKkONc0gxy4G2Ioc8mJfWaMvGGKDl
 Kgtg1tZG5PYgBwQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When the server recalls a write delegation, the other client's OPEN is
held off with NFS4ERR_DELAY until the DELEGRETURN, which now waits for
the file's writeback. That writeback is throttled like any other, so a
client that writes to the same server keeps it congested, and the
recalling client waits behind every other file's data.

So once a recalled delegation's return is deferred, have the
nfs_flush_async() work item write the file back without throttling: a
flush context marked unthrottled makes nfs_writepages() neither wait
nor stop at congestion. Its WRITEs are still charged to the client, so
other writers wait for them instead. NFS_INO_FLUSH_UNTHROTTLED on the
inode asks the work item for this, and each pass looks at it; the
delegation code clears it when the return goes ahead, or when the
delegation is detached, before a new delegation can use the inode, so
that a stale work item can't clear it under the new one. A pass that is
waiting for congestion to clear when a recall comes in carries on once
it has.

NFS_DELEGATION_RECALLED marks a delegation that the server asked for,
set by nfs_async_inode_return_delegation(), which CB_RECALL and the
do_recall paths in nfs4proc.c use, and by nfs4_delegation_held() when a
CB_RECALL finds the delegation held over a REMOVE or RENAME. Returns
that nobody waits for, from the LRU, the watermark or CB_RECALL_ANY,
stay throttled, so that a burst of them can't push the data in flight
past the congestion limit. If a recall comes in while such a return is
pending, its writeback is switched over. nfs_delegation_recalled() does
that itself, since a recall of a held delegation doesn't go through the
state manager, and the hold may have handed it the return, throttled,
before the recall was seen. A reclaim after a server reboot clears
NFS_DELEGATION_RECALLED, along with the return clock.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 Documentation/admin-guide/nfs/nfs-client.rst | 42 +++++++--------
 fs/nfs/delegation.c                          | 76 ++++++++++++++++++++++++----
 fs/nfs/delegation.h                          |  1 +
 fs/nfs/nfstrace.h                            |  3 +-
 fs/nfs/write.c                               |  8 ++-
 include/linux/nfs_fs.h                       |  1 +
 6 files changed, 99 insertions(+), 32 deletions(-)

diff --git a/Documentation/admin-guide/nfs/nfs-client.rst b/Documentation/admin-guide/nfs/nfs-client.rst
index 26488c037da7..f0c27541d57b 100644
--- a/Documentation/admin-guide/nfs/nfs-client.rst
+++ b/Documentation/admin-guide/nfs/nfs-client.rst
@@ -82,26 +82,28 @@ and once the server is congested it hands the remaining dirty data to a
 background work item, which is throttled as usual. When the delegation
 is returned, the data written before the last such close() is written
 back and committed before the delegation goes, so that other clients
-opening the file afterwards see it. On a mount with nocto, the
-delegation is returned without waiting. Data that the client is still
-gathering into a WRITE is not counted, and O_DIRECT writes are neither
-counted nor throttled. Writeback of a single page that the client starts
-itself, for example before it reads the page, writes to it through
-another open file, or releases it, is counted but never waits. A value
-of 0 makes each writer wait after every WRITE until all WRITEs in flight
-to that server have completed. If one folio of the page cache needs
-several WRITEs, because it is larger than wsize, the writer waits only
-after the last of them. fsync(), close() and sync() don't wait after the
-last WRITE they send, since they go on to wait for their own WRITEs
-instead, but they can wait just before it, if that WRITE finishes a
-folio whose earlier WRITEs found the server congested. On a mount with
-write=eager, write() starts writeback of the data it wrote and does not
-wait for it, so that writeback waits after its last WRITE as well. On
-such a mount, fsync() and close() do too, if they send any WRITEs. Since
-integrity writeback sends its last WRITE without waiting, enough fsync()
-callers writing small files can keep a server congested, so fsync(),
-close() and sync(), and write() on a write=eager mount, wait at most a
-second at a time before they send another WRITE.
+opening the file afterwards see it. If the server recalled the
+delegation, so that another client is waiting for it, that writeback is
+not throttled. On a mount with nocto, the delegation is returned without
+waiting. Data that the client is still gathering into a WRITE is not
+counted, and O_DIRECT writes are neither counted nor throttled.
+Writeback of a single page that the client starts itself, for example
+before it reads the page, writes to it through another open file, or
+releases it, is counted but never waits. A value of 0 makes each writer
+wait after every WRITE until all WRITEs in flight to that server have
+completed. If one folio of the page cache needs several WRITEs, because
+it is larger than wsize, the writer waits only after the last of them.
+fsync(), close() and sync() don't wait after the last WRITE they send,
+since they go on to wait for their own WRITEs instead, but they can wait
+just before it, if that WRITE finishes a folio whose earlier WRITEs
+found the server congested. On a mount with write=eager, write() starts
+writeback of the data it wrote and does not wait for it, so that
+writeback waits after its last WRITE as well. On such a mount, fsync()
+and close() do too, if they send any WRITEs. Since integrity writeback
+sends its last WRITE without waiting, enough fsync() callers writing
+small files can keep a server congested, so fsync(), close() and sync(),
+and write() on a write=eager mount, wait at most a second at a time
+before they send another WRITE.
 
 All mounts of one server that use the same server address, NFS version
 and minor version, transport protocol, network namespace and transport
diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index 9aefcd6b6ba4..0801550f1a7a 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -284,6 +284,7 @@ static void nfs_delegation_reset_return_clock(struct nfs_delegation *delegation)
 {
 	lockdep_assert_held(&delegation->lock);
 	clear_bit(NFS_DELEGATION_RETURN_DEADLINE, &delegation->flags);
+	clear_bit(NFS_DELEGATION_RECALLED, &delegation->flags);
 }
 
 /**
@@ -460,8 +461,15 @@ nfs_detach_delegations_locked(struct nfs_inode *nfsi,
 	list_del_rcu(&delegation->super_list);
 	delegation->inode = NULL;
 	rcu_assign_pointer(nfsi->delegation, NULL);
-	/* A return waiting for writeback has nothing left to wait for */
-	nfs_delegation_wb_kick(delegation, false);
+	/*
+	 * A return waiting for writeback has nothing left to wait for. Its
+	 * writeback is the inode's, which a new delegation may use once
+	 * cl_lock is dropped, so stop exempting it from congestion now.
+	 */
+	if (delegation->return_wb) {
+		clear_bit(NFS_INO_FLUSH_UNTHROTTLED, &nfsi->flags);
+		nfs_delegation_wb_kick(delegation, false);
+	}
 	spin_unlock(&delegation->lock);
 	clear_bit(NFS_INO_REQ_DIR_DELEG, &nfsi->flags);
 	return true;
@@ -726,10 +734,14 @@ static void nfs_delegation_wb_work(struct work_struct *work)
 	 * Nobody waits for the notification any more. But once the
 	 * delegation has been detached, a new one may have asked for it:
 	 * leave the bit, which nfs_flush_notify_done() clears once the
-	 * data is on the server.
+	 * data is on the server. nfs_detach_delegations_locked() has
+	 * cleared NFS_INO_FLUSH_UNTHROTTLED then.
 	 */
-	if (!done && !detached)
-		clear_bit(NFS_INO_WB_NOTIFY, &NFS_I(inode)->flags);
+	if (!detached) {
+		clear_bit(NFS_INO_FLUSH_UNTHROTTLED, &NFS_I(inode)->flags);
+		if (!done)
+			clear_bit(NFS_INO_WB_NOTIFY, &NFS_I(inode)->flags);
+	}
 	spin_unlock(&delegation->lock);
 	/*
 	 * A kick that came in while we ran queued us again. None can come
@@ -794,11 +806,48 @@ nfs_delegation_start_return_clock(struct nfs_server *server,
 	return deadline;
 }
 
-/* A CB_RECALL came in: the server's clock for revoking it is running */
+/*
+ * A recalled delegation's return has a client waiting for it, so don't
+ * throttle the writeback that the return waits for. If a recall comes in
+ * while an LRU return is pending, switch its writeback over. A pass that
+ * is waiting for congestion to clear when that happens carries on once it
+ * has. Not once the delegation has been detached: the inode's writeback
+ * may be a new delegation's by then. Called with delegation->lock held,
+ * and return_wb set.
+ */
+static bool nfs_delegation_unthrottle(struct inode *inode,
+				      struct nfs_delegation *delegation)
+{
+	lockdep_assert_held(&delegation->lock);
+	if (!delegation->inode ||
+	    !test_bit(NFS_DELEGATION_RECALLED, &delegation->flags))
+		return false;
+	return !test_and_set_bit(NFS_INO_FLUSH_UNTHROTTLED,
+				 &NFS_I(inode)->flags);
+}
+
+/*
+ * A CB_RECALL came in: the server's clock for revoking it is running, and
+ * another client is waiting for the return. If the return is waiting for
+ * writeback already, switch that writeback over here: the recall of a
+ * held delegation doesn't go through the state manager, and the hold may
+ * have handed it the return before the recall was seen. The caller holds
+ * a reference to @inode.
+ */
 static void nfs_delegation_recalled(struct nfs_server *server,
+				    struct inode *inode,
 				    struct nfs_delegation *delegation)
 {
+	bool start = false;
+
 	nfs_delegation_start_return_clock(server, delegation);
+	set_bit(NFS_DELEGATION_RECALLED, &delegation->flags);
+	spin_lock(&delegation->lock);
+	if (delegation->return_wb)
+		start = nfs_delegation_unthrottle(inode, delegation);
+	spin_unlock(&delegation->lock);
+	if (start)
+		nfs_flush_async_start(inode);
 }
 
 /*
@@ -814,9 +863,17 @@ static bool nfs_delegation_defer_return(struct nfs_server *server,
 {
 	struct nfs_delegation_wb *wb;
 	unsigned long deadline, now;
+	bool start = false;
 
-	if (test_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags))
+	if (test_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags)) {
+		spin_lock(&delegation->lock);
+		if (delegation->return_wb)
+			start = nfs_delegation_unthrottle(inode, delegation);
+		spin_unlock(&delegation->lock);
+		if (start)
+			nfs_flush_async_start(inode);
 		return true;
+	}
 	deadline = nfs_delegation_start_return_clock(server, delegation);
 	now = jiffies;
 	if (time_after_eq(now, deadline))
@@ -851,6 +908,7 @@ static bool nfs_delegation_defer_return(struct nfs_server *server,
 	delegation->return_wb = wb;
 	/* No new opens under this delegation: it would collect more data */
 	set_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags);
+	nfs_delegation_unthrottle(inode, delegation);
 	/* The allocation may have slept */
 	now = jiffies;
 	queue_delayed_work(nfsiod_workqueue, &wb->work,
@@ -1337,7 +1395,7 @@ bool nfs4_delegation_held(struct inode *inode, const nfs4_stateid *stateid)
 	      server->nfs_client->cl_mvops->match_stateid(&delegation->stateid,
 							  stateid);
 	if (ret)
-		nfs_delegation_recalled(server, delegation);
+		nfs_delegation_recalled(server, inode, delegation);
 	rcu_read_unlock();
 	return ret;
 }
@@ -1695,7 +1753,7 @@ int nfs_async_inode_return_delegation(struct inode *inode,
 		return -ENOENT;
 	}
 
-	nfs_delegation_recalled(server, delegation);
+	nfs_delegation_recalled(server, inode, delegation);
 	nfs_mark_return_delegation(server, delegation);
 	nfs_put_delegation(delegation);
 
diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
index 44c80b853d5c..6942ee8b953b 100644
--- a/fs/nfs/delegation.h
+++ b/fs/nfs/delegation.h
@@ -48,6 +48,7 @@ enum {
 	NFS_DELEGATION_HOLD_BROKEN,
 	NFS_DELEGATION_RETURN_PENDING,
 	NFS_DELEGATION_RETURN_DEADLINE,
+	NFS_DELEGATION_RECALLED,
 };
 
 int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index 1a6a5d1dcf21..8afa192145c7 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -48,7 +48,8 @@
 			{ BIT(NFS_INO_ODIRECT), "ODIRECT" }, \
 			{ BIT(NFS_INO_FLUSH_ASYNC), "FLUSH_ASYNC" }, \
 			{ BIT(NFS_INO_FLUSH_ASYNC_AGAIN), "FLUSH_ASYNC_AGAIN" }, \
-			{ BIT(NFS_INO_WB_NOTIFY), "WB_NOTIFY" })
+			{ BIT(NFS_INO_WB_NOTIFY), "WB_NOTIFY" }, \
+			{ BIT(NFS_INO_FLUSH_UNTHROTTLED), "FLUSH_UNTHROTTLED" })
 
 #define nfs_show_wb_flags(v) \
 	__print_flags(v, "|", \
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 354cc3901ba1..5a79c032c67b 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -949,7 +949,8 @@ static void nfs_io_completion_commit(void *inode)
 
 /*
  * A flush that stops at write congestion instead of waiting for it:
- * nfs_flush_nowait(), and the work items that finish what it leaves.
+ * nfs_flush_nowait(), and the work items that finish what it leaves. With
+ * @unthrottled, it neither waits nor stops.
  * Writeback has to go through do_writepages(), which maintains the bdi's
  * bandwidth estimate, so nfs_flush_mapping() can only hand this to
  * nfs_writepages() through the inode. It is found by task.
@@ -958,6 +959,7 @@ struct nfs_flush_ctx {
 	struct list_head	list;		/* on nfs_inode->flush_ctxs */
 	struct task_struct	*task;		/* task doing the flush */
 	int			how;		/* FLUSH_* flags to add, as wb_priority() */
+	bool			unthrottled;	/* ignore congestion */
 	struct nfs_client	*congested_clp;	/* set if the flush stopped */
 };
 
@@ -1041,7 +1043,7 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 		nfs_pageio_init_write(&pgio, inode, priority, false,
 				      &nfs_async_write_completion_ops);
 		pgio.pg_io_completion = ioc;
-		pgio.pg_throttle = 1;
+		pgio.pg_throttle = !(ctx && ctx->unthrottled);
 		while ((folio = writeback_iter(mapping, wbc, folio, &err))) {
 			err = nfs_do_writepage(folio, wbc, &pgio);
 			folio_unlock(folio);
@@ -1207,6 +1209,8 @@ static void nfs_flush_async_work(struct work_struct *work)
 		 * lookup is seen by the check below.
 		 */
 		smp_mb__after_atomic();
+		/* A recalled delegation's return waits for this */
+		ctx.unthrottled = test_bit(NFS_INO_FLUSH_UNTHROTTLED, flags);
 		ret = nfs_flush_mapping(inode->i_mapping, &ctx);
 		trace_nfs_flush_async_done(inode, ret);
 		/*
diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
index 060a32fdcf8a..114298d5203a 100644
--- a/include/linux/nfs_fs.h
+++ b/include/linux/nfs_fs.h
@@ -368,6 +368,7 @@ struct nfs4_copy_state {
 #define NFS_INO_FLUSH_ASYNC	(14)		/* async flush queued or running */
 #define NFS_INO_FLUSH_ASYNC_AGAIN (15)		/* async flush requested again */
 #define NFS_INO_WB_NOTIFY	(16)		/* report when writeback ends */
+#define NFS_INO_FLUSH_UNTHROTTLED (17)		/* async flush ignores congestion */
 
 static inline struct nfs_inode *NFS_I(const struct inode *inode)
 {

-- 
2.56.1

