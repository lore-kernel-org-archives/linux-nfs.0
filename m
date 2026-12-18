Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598020;
	b=DQex2hSp7lA9ZD6l3TMn8MlaZs19K2WwENhXeEIXdwzCSWY9X8Bmc10Kta++tmCnQm39
	 Gdc6gbpwuPh8GYZxXPUiNMIVHhmJxfrnH6oQQ3n7IPlr1AnWjDRetY79u5Q4yKrMCIqva
	 eJi9QoMBIbFMPSybQb90kIGV/Gvj31J7c8Gfm2MR+daLPWh4nPHlQxWtU48hbCk3we+ZO
	 yPgnbYUdU+pCvQ2mbUNJu0tC5aEVoWmzdCzQWPtcBRpzlVSpFks9S+qk4RiVV3jEfBALV
	 lZVohGnZNYFckh9D+xMcFWIoBlsCJ3LUBy4+3vbwQYRHGk9x1L3jhNTXv22lydOjFFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598020;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+gpwNXevaCLrceeMHpMomuLZbcD6tcZDG+4cHZWbzPU=;
	b=blmgcsuwFB4KEBQW1myNvS0LJxv5ZhtxsUvNbMyyA9J/BaDJuinBrtEs+bDRXB/FuTGk
	 2KLwvjiP2dU1OYaTl08nuLEJQq//ZFpThuIrcQMdRcTj99/qAB957qSOMEw8ubE1i7nz7
	 ZhW6Ww2DyWqchyZ4qkXsw5X2c0R59JCEW7oo7AGCcbna6zU+THwBb7XQRJIyWM6kWM2GR
	 yjLpSnqkDjZ5ShrKIzhZTk7T+z6FM4fJMUQcww5wWp0rb1JGIdBM5omskVvTEnMLtzP1I
	 6N73bbcObsuv4UTdITKbFAcjSvg0uudEDDnuaCUmJ9lkAd+aAWu9F90niSMI3h5K7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsjbV6fj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43517606A33B;
	Fri, 18 Dec 2026 12:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsjbV6fj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F72A1F000DA;
	Fri, 18 Dec 2026 12:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598020;
	bh=+gpwNXevaCLrceeMHpMomuLZbcD6tcZDG+4cHZWbzPU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dsjbV6fjtOkNZTxYAO2c4YvnEKMjA+fFYEe8H0WqEQCAQ3onVkp9YV2OIg3KfexkF
	 9sf8S8xAhnQD6HDEJS4FOPxO4QNrhWJwaEDmJmnQrqaShY9zwHfV0uB8BSVwznzKuV
	 5teO6E9t2fmcwdAeUEldYppTISJNFrcm1Hg6W5Mh6h0gvQqcBytfRvvinez9PZRB9j
	 Od0l/+rBJ62cZtUJwFBQ1ry12g4Un3DCuCACcnY1ZGgFetRMbsD9Z8cAysq44CK0OW
	 AOcrnVXezTIze/5eCP09wVTfxCJT751aeZL/l/LpCLKJ+eG+V8PFmg28b9H5xxc9qf
	 pOiMLCe/mSEuw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:30 -0500
Subject: [PATCH v3 21/26] NFS: start writeback when a write delegation is
 returned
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
Message-Id: <20261218-nfs-write-congestion-v3-21-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11031; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=2bJGBw7PTbV7rvVqh95DpV5Cd57CSulUC2to1RZfunI=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsoTfi1hQLu1NMbkfeMS28WRTOSZa329DYkm
 3oKX4GlzYOJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrKAAKCRAADmhBGVaC
 FTt3D/4uhbBJzCBR4VtQw4+nECrPbx9sCd1pkVPQM0kyP2ac+YzSOPEhxF8gNFPmqFjd2Ezpv+Z
 0vQuZClF79XIbt75UZWHvzbXj8v9WVWtn04TvI35qRAcKk/6KFORBuRANBp43aH2meT7YG86I0p
 nRZyvC71/AY1chZ0hVHykH4YQR9YA+M+H4U0C7TyifjuhwxblEBdPzyXA0QLQoI5Lg6j30yOggU
 TBc6se+jc8b/a+6OxlaMyxGHSPuznmFLLIuXHsVJIBsHBhpnNkAxAHXJCgzH+ZHQpoULaAs2osP
 jawpnyQWwguve9GnkoLa43RNQp1lqYWi9FlvqT6cQPBaL4OJ/rHFFvYytaFboApJ8Fp2/y3M5IC
 pDz9j3wylj/vQOjQFGLLvFtB6TA9EGC9MXO2kFDWWLAddo01EchnY2t/kwlbS1q/Z47tdEgA1bY
 dOvyHeZjodzVliuYGQjf605FmQtYufmrkDbxPi9ju1Q5JQAona/6P1Y5hHNeIu4ipbIOK/icZrK
 nyMcGGgtw5c97a/48ePJC2/QQpQSQp+Scp+iLNu0N741J+B5zhkRuhQzx+XQPcCEVv8vo4t+25/
 m9IGB9cpZbLwGTBjIvxWTB+D7S68nZ1uRS8Z6pU3+v5L5DD2DTAIbh2ULHspC3AZydKbhs3dppA
 vpTunWE+WfIrgFQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

CB_RECALL only kicks the state manager, which sends DELEGRETURN without
touching the page cache, and since commit 4816fdadab9f ("NFSv4: Don't
use synchronous delegation recall in exception handling") no
asynchronous return waits for writeback. Data left dirty under the
delegation then waits for the flusher, while another client can
already open the file and read stale data.

close() under a write delegation whose space_limit lets the client keep
the data cached only starts writeback, so this breaks close-to-open
consistency (CTO) for such servers today. As a first step toward CTO on
return, start writeback of the file's dirty data when the state manager
returns a write delegation. Every asynchronous return goes through
nfs_return_one_delegation(): CB_RECALL, NFS4ERR_OPENMODE and the
do_recall paths in nfs4proc.c, LRU and watermark returns, and
CB_RECALL_ANY. The return-on-close paths need nothing: they return the
delegation only once the inode has no open contexts, and the requests
behind dirty folios pin their context.

CTO only covers data written before a close(), so do this only if some
of that data isn't on the server yet. close() under the delegation, in a
new nfs4_delegation_defer_close(), marks the requests made so far as
made before a close() (nfs_requests_mark_closed()), and the return
starts writeback while any of them are left. Data written since the
last close(), through a file that is still open, is owed nothing yet:
that file's close() flushes, since the delegation is gone by then. This
is also right when one file stays open for write while another one has
been written and closed, which a test for open writers would get wrong.

nfs4_delegation_defer_close() marks the close() under the delegation's
lock, and only while the delegation isn't being returned. Once
NFS_DELEGATION_RETURNING is set, the return may have looked already, so
close() flushes, as it does without a delegation.

The writeback runs from the nfs_flush_async() work item, which
nfs_flush_async_start() now lets other callers queue without a
congested client to wait for first. It can't run in the state manager:
a folio lock holder can be waiting on a WRITE that needs state recovery
(nfs_write_begin() -> nfs_flush_incompatible() -> nfs_wb_folio()), and
writeback_iter() blocks on that folio lock. The work item is throttled
like other writeback, but waits out congestion on the client's
waitqueue rather than in a worker, and a file has at most one such work
item, which a later request makes go round again. Nothing waits for it
here, so DELEGRETURN is not delayed; WRITEs that race it with the
delegation stateid are retried with a fresh stateid by the existing
stateid-change handling.

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/delegation.c | 67 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/nfs/delegation.h |  1 +
 fs/nfs/internal.h   |  1 +
 fs/nfs/nfs4file.c   |  3 ++-
 fs/nfs/write.c      | 32 ++++++++++++++++++-------
 5 files changed, 95 insertions(+), 9 deletions(-)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index 5af918ebeab1..e3cefffa4141 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -658,6 +658,35 @@ static int nfs_end_delegation_return(struct inode *inode,
 	return err;
 }
 
+/* Is data written before a close() under @delegation not on the server yet? */
+static bool nfs_delegation_owes_writeback(struct inode *inode,
+					  struct nfs_delegation *delegation)
+{
+	return S_ISREG(inode->i_mode) && (delegation->type & FMODE_WRITE) &&
+	       nfs_requests_before_close(inode);
+}
+
+/*
+ * A write delegation is going back to the server, and nothing in the return
+ * path writes back the file's dirty data. Close-to-open consistency covers
+ * the data written before a close(), so start writeback of the data written
+ * before the last close() under this delegation (see
+ * nfs4_delegation_defer_close()) now: once the delegation is gone, another
+ * client can open the file. Data written since then is owed nothing yet: a
+ * file still open for write flushes when it is closed, since the delegation
+ * is gone by then.
+ *
+ * nfs_flush_async_start() does the writeback from a work item. It must not
+ * run in the state manager: it takes folio locks, and a folio lock holder
+ * can be waiting on a WRITE that needs state recovery.
+ */
+static void nfs_delegation_return_writeback(struct inode *inode,
+					    struct nfs_delegation *delegation)
+{
+	if (nfs_delegation_owes_writeback(inode, delegation))
+		nfs_flush_async_start(inode);
+}
+
 static int nfs_return_one_delegation(struct nfs_server *server)
 {
 	struct nfs_delegation *delegation;
@@ -680,6 +709,11 @@ static int nfs_return_one_delegation(struct nfs_server *server)
 		spin_unlock(&delegation->lock);
 		goto out_put_delegation;
 	}
+	spin_unlock(&delegation->lock);
+
+	nfs_delegation_return_writeback(inode, delegation);
+
+	spin_lock(&delegation->lock);
 	if (test_bit(NFS_DELEGATION_REVOKED, &delegation->flags) ||
 	    test_and_set_bit(NFS_DELEGATION_RETURNING, &delegation->flags)) {
 		spin_unlock(&delegation->lock);
@@ -1823,6 +1857,39 @@ bool nfs4_copy_delegation_stateid(struct inode *inode, fmode_t flags,
 	return ret;
 }
 
+/**
+ * nfs4_delegation_defer_close - let a delegation return flush for close()
+ * @inode: inode of a file being closed
+ *
+ * If @inode has a write delegation that isn't being returned, mark the
+ * data written so far as data that the return has to write back (see
+ * nfs_delegation_return_writeback()), so that close() can leave it to the
+ * return. Once RETURNING is set, it is too late: the return may have
+ * looked already.
+ *
+ * Return: true if close() can leave the data to the return.
+ */
+bool nfs4_delegation_defer_close(struct inode *inode)
+{
+	struct nfs_delegation *delegation;
+	bool ret = false;
+
+	rcu_read_lock();
+	delegation = rcu_dereference(NFS_I(inode)->delegation);
+	if (delegation && (delegation->type & FMODE_WRITE)) {
+		spin_lock(&delegation->lock);
+		if (delegation->inode &&
+		    !test_bit(NFS_DELEGATION_REVOKED, &delegation->flags) &&
+		    !test_bit(NFS_DELEGATION_RETURNING, &delegation->flags)) {
+			nfs_requests_mark_closed(inode);
+			ret = true;
+		}
+		spin_unlock(&delegation->lock);
+	}
+	rcu_read_unlock();
+	return ret;
+}
+
 /**
  * nfs4_delegation_flush_on_close - Check if we must flush file on close
  * @inode: inode to check
diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
index 26b8d83725ca..f7b89c696a79 100644
--- a/fs/nfs/delegation.h
+++ b/fs/nfs/delegation.h
@@ -89,6 +89,7 @@ void nfs_put_delegation(struct nfs_delegation *delegation);
 void nfs_mark_delegation_referenced(struct nfs_delegation *delegation);
 int nfs4_have_delegation(struct inode *inode, fmode_t type, int flags);
 int nfs4_check_delegation(struct inode *inode, fmode_t type);
+bool nfs4_delegation_defer_close(struct inode *inode);
 bool nfs4_delegation_flush_on_close(const struct inode *inode);
 void nfs_inode_find_delegation_state_and_recover(struct inode *inode,
 		const nfs4_stateid *stateid);
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 90f57d19bc46..089760894f71 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -656,6 +656,7 @@ void nfs_write_congestion_charge(struct nfs_pgio_header *hdr);
 void nfs_write_congestion_uncharge(struct nfs_pgio_header *hdr);
 int nfs_flush_nowait(struct address_space *mapping);
 void nfs_flush_async_init(struct nfs_inode *nfsi);
+void nfs_flush_async_start(struct inode *inode);
 void nfs_request_count(struct inode *inode, struct nfs_page *req);
 void nfs_requests_mark_closed(struct inode *inode);
 unsigned long nfs_requests_before_close(struct inode *inode);
diff --git a/fs/nfs/nfs4file.c b/fs/nfs/nfs4file.c
index f0926b94e1c8..0ff5aee296ba 100644
--- a/fs/nfs/nfs4file.c
+++ b/fs/nfs/nfs4file.c
@@ -126,7 +126,8 @@ nfs4_file_flush(struct file *file, fl_owner_t id)
 	 * to flush the i/o on close. If not, then just start the i/o now,
 	 * without waiting for congestion caused by other files.
 	 */
-	if (!nfs4_delegation_flush_on_close(inode))
+	if (!nfs4_delegation_flush_on_close(inode) &&
+	    nfs4_delegation_defer_close(inode))
 		return nfs_flush_nowait(file->f_mapping);
 
 	/* Flush writes to the server and return any errors */
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 62563ca3033a..bfe5e38a2482 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -1236,14 +1236,15 @@ static void nfs_flush_async_work(struct work_struct *work)
 /*
  * nfs_flush_async - finish a stopped flush from a work item
  * @inode: inode to write back
- * @clp: congested client that stopped the flush; its reference passes
- *	to this function
+ * @clp: congested client that stopped the flush, or NULL; its reference
+ *	passes to this function
  *
- * Once the congestion on @clp clears, write back the whole file from a
- * work item. Like nfs_flush_nowait(), the work item stops when a WRITE
- * goes to a congested client, and then waits for that congestion to clear
- * on the client's waitqueue rather than in a worker, so that an
- * unreachable server can't tie up the workqueue. Each inode has at most
+ * Once the congestion on @clp clears, or right away if @clp is NULL,
+ * write back the whole file from a work item. Like nfs_flush_nowait(),
+ * the work item stops when a WRITE goes to a congested client, and then
+ * waits for that congestion to clear on the client's waitqueue rather
+ * than in a worker, so that an unreachable server can't tie up the
+ * workqueue. Each inode has at most
  * one such work item; a request made while one is queued, running or
  * waiting makes it go round again instead of queueing another.
  *
@@ -1272,7 +1273,7 @@ static void nfs_flush_async(struct inode *inode, struct nfs_client *clp)
 	if (!nfs_sb_active(inode->i_sb))
 		goto out_iput;
 	trace_nfs_flush_async_queue(inode, 0);
-	if (!nfs_flush_async_park(fa, clp))
+	if (!clp || !nfs_flush_async_park(fa, clp))
 		queue_work(nfs_flush_wq, &fa->work);
 	return;
 
@@ -1362,6 +1363,21 @@ unsigned long nfs_requests_before_close(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(nfs_requests_before_close);
 
+/**
+ * nfs_flush_async_start - write back a file from a work item
+ * @inode: inode to write back
+ *
+ * Start writeback of all dirty data in @inode from the work item that
+ * finishes what nfs_flush_nowait() leaves, for callers that can't take
+ * folio locks. It is throttled, but waits for congestion without tying
+ * up a worker. The caller must hold a reference to @inode.
+ */
+void nfs_flush_async_start(struct inode *inode)
+{
+	nfs_flush_async(inode, NULL);
+}
+EXPORT_SYMBOL_GPL(nfs_flush_async_start);
+
 /*
  * Insert a write request into an inode
  */

-- 
2.56.1

