Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598022;
	b=iqdwtukHAroRtBSCBnNtl55a9TcRmO2YhCO3Sp9YBbA60bCIIpGNfwGNreTMH4ujEc3Q
	 QQbXjQB3iCJUdRwP7HR9cxjP6zkNKFUXFt6V+oBEIa+rKn9D2yFatW7LzMycebWBcq0XH
	 C7Mc+IMnoWfMfkSYLXDPioMpo7c6Z50A9R8kQ7HQnllLtLHSqJJm2iYlVl+enSzPpZiVW
	 ZyPts11QBQLoYwpELh490uk26h3k1XLqslJn1asvau2C/9Z1yj/zg58+NdEKp8FKOjZz3
	 59q8gL48IpnpxpSOyKgrUR/E7w/LSr+/vjfVOHMtPe6KXsmHA6a+k0zrT5tXBpUgBAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598022;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vtIA9goCgfn+/VcAkgVB4IcyrXGGm6i08fgvj2anuHk=;
	b=iI9V0T/5fQf2KEgClF1OGVg6Yzosgzl536NIl+Ima5otmhOyvhhO1Tu5/tK2bsnQ6+DN
	 GTMBEGjgN8OOG00amxsqU138+gM5AWwheUeHPJ8gGZ8kvwPTBR5FDmIP9Xj5brpNTyF+4
	 UKpTy2jHk9uMd/3UlJ/8kAdZig1RtUvL38NU+N1ch/vtEkBk+iCHPvcaof+g/0xzlRqFn
	 fbhO1nVi5fPjl/aNo2Yn/EV4n5wrwRrq2WAJGUAqtovbH15vQodXsdqcQrZOw10gK1WYT
	 Df1HaGo74ppyKrkwrHvLmLUdYiwYVdmGHPijQrYZ+ba5zwmnveBNQ14ABnmVHggibRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPAPtPkr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E25606A681;
	Fri, 18 Dec 2026 12:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPAPtPkr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850581F000E4;
	Fri, 18 Dec 2026 12:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598022;
	bh=vtIA9goCgfn+/VcAkgVB4IcyrXGGm6i08fgvj2anuHk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WPAPtPkrn6Mul3dQIBOB0LSa7Zn654D/EE+DhyYf39D7ST9n/WtxTQJuyxe85a61J
	 Nk4rJ4inptT5nxRaP/yBvUeMbxyc3QzvXWRuV3vrkyXXtNSNdgQ4G0wiCR6fT5rWr/
	 P493ogYW79oN82ZK/GamLxt4T6nAFz+cBBIhXbvxIMh4IE4g7TnOuValYhnBLEeClK
	 961wi60/8ISMeu2lINT+Urx60+q0Oys0N3kZPXf3pR82D5BIg98vNLtC+fF1yN7Mgl
	 4mN8FhUFsOQLN9Do0fVGVDNL9JsQIwUAto/SWiskDhdwEaa+Gg10uB6X9/N6dHrwbu
	 CAmEMRULuVLIQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:32 -0500
Subject: [PATCH v3 23/26] NFS: write back before returning a write
 delegation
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
Message-Id: <20261218-nfs-write-congestion-v3-23-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=27844; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=cCRot/HMhiRi2DVJGQ/91IppR5ko5K04c/SaFf15Sds=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSspgTwGGbSmCnVRL7+PEMR2T7azZ50mE6v5K
 hzQTkjyP3yJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrKQAKCRAADmhBGVaC
 FT50D/9jbQpZPWRmal1NYETsWjtzqLh39Wy+7cXDNkPJBBOXgB/VZZ37No4KJQwAT+9Tl1S3TI0
 YUxTgSBOvT/HEsfxHiJ/9ltD4LOIZPMrzE7IgZX8CxJcyhzCbNjKcXYO1Zxuag6Z+SusVw7/nJ+
 HYfO4eYoUK5+CHuIgQ8lRh1L9R0ACwQs+HKgJ2S+f/bmGZLwPJk2KAB5s/cfrzujIlfRn/nSWSQ
 iEpLTEovEjLIgIsxcdzvgr+2wj+JJMgZrgUSBP1ijePzqEFnM/Q+DxhwHi+bCJyWsndTVM8JQdK
 bozRgX7YGSRyDQoGPSJtdlLvMkITZaFJmN2CwlZU9bTeoUyCNorkzi0bVHBaKIWn7FyOM/xZisx
 Ulz5QcI3dUOtdBLrGY3WbdkF6grrXOxU5M2MpC2LifrLRHxIeLJOemW5CoZ5EHn0ghVUURRq48h
 OtBotLAp+wCFQzdonBml9VQPXHfuiV9q6/veJ/7ncglx4RyIsrixKjENMNN8PAkLo6B9oLzPSv1
 b7WobMbbU7avER2+XjLRuiPajXOnDW+InNjjcbkqP+jEO4JraA7ydIMQACiDXqoyNPojEXu1FEm
 IbnXWOcYKsUQsirzcpD6/Wak1E+Gv64JoS/hDvWiia9qeqv59yOO8VjuoLzXwgLv5apfUn8uV2q
 1DVakP1gOMl3qgw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Once a write delegation is returned, another client can open the file.
If that open comes after the last close() here, close-to-open
consistency says it must see the data written before that close(). A
recalled delegation holds the other client's OPEN off with
NFS4ERR_DELAY until DELEGRETURN, but the return only starts writeback,
and after an LRU, watermark or CB_RECALL_ANY return a later OPEN isn't
held off at all.

So hold the return until the data written before the last close() under
the delegation is on the server, written FILE_SYNC or committed. When
nfs_return_one_delegation() finds requests from before such a close()
(nfs_requests_before_close()), it defers the return, and nothing waits
for it: nfs_flush_notify() starts the writeback, and its
->writeback_done(), the new nfs4_inode_writeback_done(), queues the
return again once that data is on the server. The state manager then
returns the delegation, or defers it again if another close() has left
data to it meanwhile.

The return waits for the COMMITs too, as close() without a delegation
does. Otherwise, if the server lost the data in a reboot after the
return, the client would write it again, over anything that another
client had written since.

nfs4_delegation_defer_close() marks a close() under the delegation's
lock, and only while the delegation isn't being returned. Now
nfs_return_one_delegation() looks again under that lock before it sets
NFS_DELEGATION_RETURNING. So either the return sees the data of the
close(), or the close() sees the return and flushes, as it does without
a delegation.

While the return is pending, NFS_DELEGATION_RETURN_PENDING keeps new
opens from using the delegation, so that it stops collecting dirty data;
they send an OPEN to the server instead, as they do while a delegation
is being returned. WRITEs still use the delegation stateid. A recall
that comes in while the return is pending doesn't start another.

A server may revoke a recalled delegation that isn't returned within a
lease period, so the wait is bounded. The clock starts when the recall
arrives, even if the delegation is held over a REMOVE or RENAME then,
or when the return is first deferred, and the delayed work item
that queues the return runs anyway after two thirds of a lease, as the
lease renewal does, leaving time for DELEGRETURN and for reclaiming
opens. The writeback carries on; WRITEs that race the DELEGRETURN are
retried with a fresh stateid by the existing stateid-change handling.
If the delegation is detached in the meantime, because it was returned
some other way or revoked, the work item runs at once and doesn't queue
a return, and leaves the inode's NFS_INO_WB_NOTIFY alone, as a new
delegation may have asked for it. A reclaim after a server reboot, or a
new grant of a revoked delegation, resets the clock: the server has
forgotten any recall, and an old deadline would make every later return
of that delegation skip the wait.

A mount with nocto has given up close-to-open consistency. There the
writeback is started but not waited for, as before.

The work item holds references to the delegation, the inode and the
superblock, so the superblock outlives it after an unmount. It runs on
nfsiod, not on a system workqueue, as its final iput() can evict the
inode; nfsiod already releases the last reference to an open context,
which drops the same references.

The state manager can already put a return off: when
nfs_end_delegation_return() gets -EAGAIN, the delegation goes on
server->delegations_delayed, and the state manager sleeps for a second
and tries again. That isn't used here, because it polls, it ties up the
state manager, and so the recovery of every other file of the client,
while the writeback runs, and it has no deadline.

With this, close-to-open consistency holds for files written under a
write delegation: no other client can open the file while the
delegation is held, and the return waits until the data written before
the last close() is on the server. The exceptions are mounts with
nocto, and returns that have waited for two thirds of a lease period,
which a later patch reports with a tracepoint. Update the comment in
nfs4_file_flush() and the nfs_congestion_kb documentation to match.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 Documentation/admin-guide/nfs/nfs-client.rst |  42 ++--
 fs/nfs/delegation.c                          | 283 ++++++++++++++++++++++++---
 fs/nfs/delegation.h                          |   8 +
 fs/nfs/nfs4file.c                            |   6 +-
 fs/nfs/nfs4proc.c                            |   5 +-
 5 files changed, 301 insertions(+), 43 deletions(-)

diff --git a/Documentation/admin-guide/nfs/nfs-client.rst b/Documentation/admin-guide/nfs/nfs-client.rst
index c4e7f1ff7884..26488c037da7 100644
--- a/Documentation/admin-guide/nfs/nfs-client.rst
+++ b/Documentation/admin-guide/nfs/nfs-client.rst
@@ -79,25 +79,29 @@ threads as well as to fsync(), close() and sync(). The exception is
 close() of a file under an NFSv4 write delegation whose space_limit lets
 the client keep the data cached: it starts writeback without waiting,
 and once the server is congested it hands the remaining dirty data to a
-background work item, which is throttled as usual. Data that the client
-is still gathering into a WRITE is not counted, and O_DIRECT writes are
-neither counted nor throttled. Writeback of a single page that the
-client starts itself, for example before it reads the page, writes to
-it through another open file, or releases it, is counted but never
-waits. A value of 0 makes each writer wait after every WRITE until all
-WRITEs in flight to that server have completed. If one folio of the
-page cache needs several WRITEs, because it is larger than wsize, the
-writer waits only after the last of them. fsync(), close() and sync()
-don't wait after the last WRITE they send, since they go on to wait for
-their own WRITEs instead, but they can wait just before it, if that
-WRITE finishes a folio whose earlier WRITEs found the server congested.
-On a mount with write=eager, write() starts writeback of the data it
-wrote and does not wait for it, so that writeback waits after its last
-WRITE as well. On such a mount, fsync() and close() do too, if they send
-any WRITEs. Since integrity writeback sends its last WRITE without
-waiting, enough fsync() callers writing small files can keep a server
-congested, so fsync(), close() and sync(), and write() on a write=eager
-mount, wait at most a second at a time before they send another WRITE.
+background work item, which is throttled as usual. When the delegation
+is returned, the data written before the last such close() is written
+back and committed before the delegation goes, so that other clients
+opening the file afterwards see it. On a mount with nocto, the
+delegation is returned without waiting. Data that the client is still
+gathering into a WRITE is not counted, and O_DIRECT writes are neither
+counted nor throttled. Writeback of a single page that the client starts
+itself, for example before it reads the page, writes to it through
+another open file, or releases it, is counted but never waits. A value
+of 0 makes each writer wait after every WRITE until all WRITEs in flight
+to that server have completed. If one folio of the page cache needs
+several WRITEs, because it is larger than wsize, the writer waits only
+after the last of them. fsync(), close() and sync() don't wait after the
+last WRITE they send, since they go on to wait for their own WRITEs
+instead, but they can wait just before it, if that WRITE finishes a
+folio whose earlier WRITEs found the server congested. On a mount with
+write=eager, write() starts writeback of the data it wrote and does not
+wait for it, so that writeback waits after its last WRITE as well. On
+such a mount, fsync() and close() do too, if they send any WRITEs. Since
+integrity writeback sends its last WRITE without waiting, enough fsync()
+callers writing small files can keep a server congested, so fsync(),
+close() and sync(), and write() on a write=eager mount, wait at most a
+second at a time before they send another WRITE.
 
 All mounts of one server that use the same server address, NFS version
 and minor version, transport protocol, network namespace and transport
diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index e3cefffa4141..9aefcd6b6ba4 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -17,6 +17,7 @@
 
 #include <linux/nfs4.h>
 #include <linux/nfs_fs.h>
+#include <linux/nfs_mount.h>
 #include <linux/nfs_xdr.h>
 
 #include "nfs4_fs.h"
@@ -272,6 +273,19 @@ static void nfs_inode_invalidate_nlink(struct inode *inode)
 	spin_unlock(&inode->i_lock);
 }
 
+/*
+ * The server has forgotten any recall of @delegation, and the clock that
+ * came with it: the delegation has been reclaimed after a server reboot,
+ * or a revoked one has been granted again. A return that is waiting for
+ * writeback when its old deadline passes defers again, with a new one.
+ * Called with delegation->lock held.
+ */
+static void nfs_delegation_reset_return_clock(struct nfs_delegation *delegation)
+{
+	lockdep_assert_held(&delegation->lock);
+	clear_bit(NFS_DELEGATION_RETURN_DEADLINE, &delegation->flags);
+}
+
 /**
  * nfs_inode_reclaim_delegation - process a delegation reclaim request
  * @inode: inode to process
@@ -326,6 +340,7 @@ void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 	}
 	clear_bit(NFS_DELEGATION_NEED_RECLAIM, &delegation->flags);
 	nfs_delegation_break_hold(delegation);
+	nfs_delegation_reset_return_clock(delegation);
 	if (test_and_clear_bit(NFS_DELEGATION_REVOKED, &delegation->flags))
 		atomic_long_inc(&NFS_SERVER(inode)->nr_active_delegations);
 	spin_unlock(&delegation->lock);
@@ -397,6 +412,36 @@ nfs_start_delegation_return(struct nfs_inode *nfsi)
 	return delegation;
 }
 
+/*
+ * A return held until the data written before the last close() is on the
+ * server. The work item queues the return, either when nfs_flush_notify()
+ * reports that it is (nfs4_inode_writeback_done()), or at a deadline,
+ * after which the delegation goes back anyway. It holds references to the
+ * delegation, the inode and the superblock, which an inode reference
+ * doesn't keep alive.
+ * delegation->return_wb points to it until it runs, under delegation->lock.
+ */
+struct nfs_delegation_wb {
+	struct delayed_work	work;
+	struct nfs_delegation	*delegation;
+	struct inode		*inode;
+	bool			done;		/* writeback ended in time */
+};
+
+/* Run the work item now. Called with delegation->lock held */
+static void nfs_delegation_wb_kick(struct nfs_delegation *delegation,
+				   bool done)
+{
+	struct nfs_delegation_wb *wb = delegation->return_wb;
+
+	lockdep_assert_held(&delegation->lock);
+	if (!wb)
+		return;
+	if (done)
+		wb->done = true;
+	mod_delayed_work(nfsiod_workqueue, &wb->work, 0);
+}
+
 static bool
 nfs_detach_delegations_locked(struct nfs_inode *nfsi,
 		struct nfs_delegation *delegation,
@@ -415,6 +460,8 @@ nfs_detach_delegations_locked(struct nfs_inode *nfsi,
 	list_del_rcu(&delegation->super_list);
 	delegation->inode = NULL;
 	rcu_assign_pointer(nfsi->delegation, NULL);
+	/* A return waiting for writeback has nothing left to wait for */
+	nfs_delegation_wb_kick(delegation, false);
 	spin_unlock(&delegation->lock);
 	clear_bit(NFS_INO_REQ_DIR_DELEG, &nfsi->flags);
 	return true;
@@ -463,6 +510,7 @@ nfs_update_inplace_delegation(struct nfs_server *server,
 			delegation->change_attr = update->change_attr;
 			nfs_update_delegation_cred(delegation, update->cred);
 			nfs_delegation_break_hold(delegation);
+			nfs_delegation_reset_return_clock(delegation);
 			/* smp_mb__before_atomic() is implicit due to xchg() */
 			clear_bit(NFS_DELEGATION_REVOKED, &delegation->flags);
 			atomic_long_inc(&server->nr_active_delegations);
@@ -513,6 +561,7 @@ int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
 		delegation->flags |= BIT(NFS_DELEGATION_DELEGTIME);
 	}
 	delegation->test_gen = 0;
+	delegation->return_wb = NULL;
 	spin_lock_init(&delegation->lock);
 
 	spin_lock(&clp->cl_lock);
@@ -658,7 +707,161 @@ static int nfs_end_delegation_return(struct inode *inode,
 	return err;
 }
 
-/* Is data written before a close() under @delegation not on the server yet? */
+static void nfs_delegation_wb_work(struct work_struct *work)
+{
+	struct nfs_delegation_wb *wb = container_of(to_delayed_work(work),
+					struct nfs_delegation_wb, work);
+	struct nfs_delegation *delegation = wb->delegation;
+	struct inode *inode = wb->inode;
+	struct super_block *sb = inode->i_sb;
+	struct nfs_server *server = NFS_SERVER(inode);
+	bool done, detached;
+
+	spin_lock(&delegation->lock);
+	delegation->return_wb = NULL;
+	clear_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags);
+	done = wb->done;
+	detached = !delegation->inode;
+	/*
+	 * Nobody waits for the notification any more. But once the
+	 * delegation has been detached, a new one may have asked for it:
+	 * leave the bit, which nfs_flush_notify_done() clears once the
+	 * data is on the server.
+	 */
+	if (!done && !detached)
+		clear_bit(NFS_INO_WB_NOTIFY, &NFS_I(inode)->flags);
+	spin_unlock(&delegation->lock);
+	/*
+	 * A kick that came in while we ran queued us again. None can come
+	 * in now that return_wb is clear, so cancel that one.
+	 */
+	cancel_delayed_work(&wb->work);
+
+	if (!detached && !test_bit(NFS_DELEGATION_REVOKED, &delegation->flags)) {
+		nfs_mark_return_delegation(server, delegation);
+		nfs4_schedule_state_manager(server->nfs_client);
+	}
+	iput(inode);
+	nfs_sb_deactive(sb);
+	nfs_put_delegation(delegation);
+	kfree(wb);
+}
+
+/**
+ * nfs4_inode_writeback_done - writeback that a return waits for has ended
+ * @inode: inode passed to nfs_flush_notify()
+ *
+ * Called once the data written before the last close() under the
+ * delegation is on the server, from WRITE or COMMIT completion, or from
+ * wherever the last such request goes, so this mustn't sleep.
+ */
+void nfs4_inode_writeback_done(struct inode *inode)
+{
+	struct nfs_delegation *delegation;
+
+	rcu_read_lock();
+	delegation = rcu_dereference(NFS_I(inode)->delegation);
+	if (delegation) {
+		spin_lock(&delegation->lock);
+		nfs_delegation_wb_kick(delegation, true);
+		spin_unlock(&delegation->lock);
+	}
+	rcu_read_unlock();
+}
+
+/*
+ * Start the clock on how long a return may wait for writeback, if it isn't
+ * running yet, and return the deadline. A server may revoke a recalled
+ * delegation that isn't returned within a lease period; stop waiting
+ * after two thirds of one, as the lease renewal does, to leave time for
+ * DELEGRETURN and for reclaiming opens.
+ */
+static unsigned long
+nfs_delegation_start_return_clock(struct nfs_server *server,
+				  struct nfs_delegation *delegation)
+{
+	unsigned long lease = READ_ONCE(server->nfs_client->cl_lease_time);
+	unsigned long deadline;
+
+	spin_lock(&delegation->lock);
+	if (!test_bit(NFS_DELEGATION_RETURN_DEADLINE, &delegation->flags)) {
+		delegation->return_start = jiffies;
+		delegation->return_deadline = jiffies + 2 * lease / 3;
+		set_bit(NFS_DELEGATION_RETURN_DEADLINE, &delegation->flags);
+	}
+	deadline = delegation->return_deadline;
+	spin_unlock(&delegation->lock);
+	return deadline;
+}
+
+/* A CB_RECALL came in: the server's clock for revoking it is running */
+static void nfs_delegation_recalled(struct nfs_server *server,
+				    struct nfs_delegation *delegation)
+{
+	nfs_delegation_start_return_clock(server, delegation);
+}
+
+/*
+ * Hold the return of @delegation until the data written before the last
+ * close() is on the server, so that a client let in by the return reads
+ * it. Returns true if the return was deferred, or already is, as when a
+ * recall comes in during an LRU return; the work item queues the return
+ * when the writeback is done.
+ */
+static bool nfs_delegation_defer_return(struct nfs_server *server,
+					struct inode *inode,
+					struct nfs_delegation *delegation)
+{
+	struct nfs_delegation_wb *wb;
+	unsigned long deadline, now;
+
+	if (test_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags))
+		return true;
+	deadline = nfs_delegation_start_return_clock(server, delegation);
+	now = jiffies;
+	if (time_after_eq(now, deadline))
+		return false;
+
+	wb = kmalloc_obj(*wb, GFP_NOFS);
+	if (!wb)
+		return false;
+	/* Keep the superblock alive too: an inode reference doesn't */
+	if (!nfs_sb_active(inode->i_sb)) {
+		kfree(wb);
+		return false;
+	}
+
+	spin_lock(&delegation->lock);
+	if (delegation->return_wb || !delegation->inode ||
+	    test_bit(NFS_DELEGATION_REVOKED, &delegation->flags) ||
+	    test_bit(NFS_DELEGATION_RETURNING, &delegation->flags)) {
+		bool pending = delegation->return_wb;
+
+		spin_unlock(&delegation->lock);
+		nfs_sb_deactive(inode->i_sb);
+		kfree(wb);
+		return pending;
+	}
+	ihold(inode);
+	wb->inode = inode;
+	refcount_inc(&delegation->refcount);
+	wb->delegation = delegation;
+	wb->done = false;
+	INIT_DELAYED_WORK(&wb->work, nfs_delegation_wb_work);
+	delegation->return_wb = wb;
+	/* No new opens under this delegation: it would collect more data */
+	set_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags);
+	/* The allocation may have slept */
+	now = jiffies;
+	queue_delayed_work(nfsiod_workqueue, &wb->work,
+			   time_before(now, deadline) ? deadline - now : 0);
+	spin_unlock(&delegation->lock);
+
+	nfs_flush_notify(inode);
+	return true;
+}
+
+/* Does the return have to wait for data written before a close()? */
 static bool nfs_delegation_owes_writeback(struct inode *inode,
 					  struct nfs_delegation *delegation)
 {
@@ -669,28 +872,46 @@ static bool nfs_delegation_owes_writeback(struct inode *inode,
 /*
  * A write delegation is going back to the server, and nothing in the return
  * path writes back the file's dirty data. Close-to-open consistency covers
- * the data written before a close(), so start writeback of the data written
- * before the last close() under this delegation (see
- * nfs4_delegation_defer_close()) now: once the delegation is gone, another
- * client can open the file. Data written since then is owed nothing yet: a
- * file still open for write flushes when it is closed, since the delegation
- * is gone by then.
+ * the data written before a close(), so write back the data written before
+ * the last close() under this delegation (see nfs4_delegation_defer_close()),
+ * and wait until it is on the server, written FILE_SYNC or committed,
+ * before the delegation goes: once it is gone, another client can open the
+ * file without a recall to hold it off. Data written since then is owed
+ * nothing yet: a file still open for write flushes when it is closed,
+ * since the delegation is gone by then.
+ *
+ * The writeback runs from the nfs_flush_async() work item: it can't run in
+ * the state manager, since it takes folio locks, and a folio lock holder
+ * can be waiting on a WRITE that needs state recovery. Nothing waits for
+ * it: WRITE and COMMIT completion report when it has ended.
+ *
+ * A mount with nocto has given up close-to-open consistency, so there the
+ * writeback is started but not waited for. So it is once the return has
+ * waited for two thirds of a lease period.
  *
- * nfs_flush_async_start() does the writeback from a work item. It must not
- * run in the state manager: it takes folio locks, and a folio lock holder
- * can be waiting on a WRITE that needs state recovery.
+ * Sets @owed if the return has to wait. Returns true if it has been
+ * deferred until the writeback is done.
  */
-static void nfs_delegation_return_writeback(struct inode *inode,
-					    struct nfs_delegation *delegation)
+static bool nfs_delegation_return_writeback(struct nfs_server *server,
+					    struct inode *inode,
+					    struct nfs_delegation *delegation,
+					    bool *owed)
 {
-	if (nfs_delegation_owes_writeback(inode, delegation))
-		nfs_flush_async_start(inode);
+	*owed = nfs_delegation_owes_writeback(inode, delegation);
+	if (!*owed)
+		return false;
+	if (!(server->flags & NFS_MOUNT_NOCTO) &&
+	    nfs_delegation_defer_return(server, inode, delegation))
+		return true;
+	nfs_flush_async_start(inode);
+	return false;
 }
 
 static int nfs_return_one_delegation(struct nfs_server *server)
 {
 	struct nfs_delegation *delegation;
 	struct inode *inode;
+	bool owed;
 	int err = 0;
 
 	spin_lock(&server->delegations_lock);
@@ -711,14 +932,26 @@ static int nfs_return_one_delegation(struct nfs_server *server)
 	}
 	spin_unlock(&delegation->lock);
 
-	nfs_delegation_return_writeback(inode, delegation);
+again:
+	if (nfs_delegation_return_writeback(server, inode, delegation, &owed))
+		goto out_put_inode;
 
 	spin_lock(&delegation->lock);
 	if (test_bit(NFS_DELEGATION_REVOKED, &delegation->flags) ||
-	    test_and_set_bit(NFS_DELEGATION_RETURNING, &delegation->flags)) {
+	    test_bit(NFS_DELEGATION_RETURNING, &delegation->flags)) {
 		spin_unlock(&delegation->lock);
 		goto out_put_inode;
 	}
+	/*
+	 * A close() may have left data to the return since we looked. Once
+	 * RETURNING is set, a close() flushes itself: it checks under this
+	 * lock (see nfs4_delegation_defer_close()).
+	 */
+	if (!owed && nfs_delegation_owes_writeback(inode, delegation)) {
+		spin_unlock(&delegation->lock);
+		goto again;
+	}
+	set_bit(NFS_DELEGATION_RETURNING, &delegation->flags);
 	spin_unlock(&delegation->lock);
 
 	nfs_clear_verifier_delegated(inode);
@@ -1086,12 +1319,14 @@ void nfs4_inode_return_held_delegation(struct inode *inode, bool discard)
  * nfs4_inode_hold_delegation()) is returned when the hold ends, so a
  * recall of it can be accepted without starting another return. RFC 8881
  * Section 20.2.4: the DELEGRETURN, not the reply, completes the recall.
+ * If the hold then hands the return to the state manager, that is the
+ * return of a recalled delegation.
  *
  * Return: true if @stateid is @inode's delegation and it is held.
  */
 bool nfs4_delegation_held(struct inode *inode, const nfs4_stateid *stateid)
 {
-	struct nfs_client *clp = NFS_SERVER(inode)->nfs_client;
+	struct nfs_server *server = NFS_SERVER(inode);
 	struct nfs_delegation *delegation;
 	bool ret;
 
@@ -1099,7 +1334,10 @@ bool nfs4_delegation_held(struct inode *inode, const nfs4_stateid *stateid)
 	delegation = rcu_dereference(NFS_I(inode)->delegation);
 	ret = delegation &&
 	      test_bit(NFS_DELEGATION_HELD, &delegation->flags) &&
-	      clp->cl_mvops->match_stateid(&delegation->stateid, stateid);
+	      server->nfs_client->cl_mvops->match_stateid(&delegation->stateid,
+							  stateid);
+	if (ret)
+		nfs_delegation_recalled(server, delegation);
 	rcu_read_unlock();
 	return ret;
 }
@@ -1457,6 +1695,7 @@ int nfs_async_inode_return_delegation(struct inode *inode,
 		return -ENOENT;
 	}
 
+	nfs_delegation_recalled(server, delegation);
 	nfs_mark_return_delegation(server, delegation);
 	nfs_put_delegation(delegation);
 
@@ -1862,10 +2101,10 @@ bool nfs4_copy_delegation_stateid(struct inode *inode, fmode_t flags,
  * @inode: inode of a file being closed
  *
  * If @inode has a write delegation that isn't being returned, mark the
- * data written so far as data that the return has to write back (see
- * nfs_delegation_return_writeback()), so that close() can leave it to the
- * return. Once RETURNING is set, it is too late: the return may have
- * looked already.
+ * data written so far as data that the return has to write back first
+ * (see nfs_delegation_return_writeback()), so that close() doesn't have
+ * to wait for it. Once RETURNING is set, it is too late: the return may
+ * have looked already.
  *
  * Return: true if close() can leave the data to the return.
  */
diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
index f7b89c696a79..44c80b853d5c 100644
--- a/fs/nfs/delegation.h
+++ b/fs/nfs/delegation.h
@@ -13,6 +13,8 @@
 /*
  * NFSv4 delegation
  */
+struct nfs_delegation_wb;
+
 struct nfs_delegation {
 	struct hlist_node hash;
 	struct list_head super_list;
@@ -27,6 +29,9 @@ struct nfs_delegation {
 	refcount_t refcount;
 	spinlock_t lock;
 	struct list_head entry;
+	unsigned long return_start;	/* jiffies, for return_deadline */
+	unsigned long return_deadline;	/* stop waiting for writeback */
+	struct nfs_delegation_wb *return_wb;	/* return waits for it */
 	struct rcu_head rcu;
 };
 
@@ -41,6 +46,8 @@ enum {
 	NFS_DELEGATION_HELD,
 	NFS_DELEGATION_RETURN_OK,
 	NFS_DELEGATION_HOLD_BROKEN,
+	NFS_DELEGATION_RETURN_PENDING,
+	NFS_DELEGATION_RETURN_DEADLINE,
 };
 
 int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
@@ -52,6 +59,7 @@ void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 void nfs4_inode_return_delegation(struct inode *inode);
 bool nfs4_inode_hold_delegation(struct inode *inode);
 void nfs4_inode_return_held_delegation(struct inode *inode, bool discard);
+void nfs4_inode_writeback_done(struct inode *inode);
 bool nfs4_delegation_held(struct inode *inode, const nfs4_stateid *stateid);
 void nfs4_inode_return_delegation_on_close(struct inode *inode);
 void nfs4_inode_set_return_delegation_on_close(struct inode *inode);
diff --git a/fs/nfs/nfs4file.c b/fs/nfs/nfs4file.c
index 0ff5aee296ba..5750955fb672 100644
--- a/fs/nfs/nfs4file.c
+++ b/fs/nfs/nfs4file.c
@@ -124,7 +124,11 @@ nfs4_file_flush(struct file *file, fl_owner_t id)
 	/*
 	 * If we're holding a write delegation, then check if we're required
 	 * to flush the i/o on close. If not, then just start the i/o now,
-	 * without waiting for congestion caused by other files.
+	 * without waiting for congestion caused by other files. No other
+	 * client can open the file until the delegation is returned, and
+	 * the return waits until the data written before this close() is
+	 * on the server, except on a nocto mount or after most of a lease
+	 * period.
 	 */
 	if (!nfs4_delegation_flush_on_close(inode) &&
 	    nfs4_delegation_defer_close(inode))
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index ae63b47a88c2..ee66b9b9abc1 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -1555,7 +1555,8 @@ static bool can_open_delegated(const struct inode *inode, fmode_t fmode,
 	delegation = nfs4_get_valid_delegation(inode);
 	if (!delegation)
 		return false;
-	if ((delegation->type & fmode) != fmode)
+	if ((delegation->type & fmode) != fmode ||
+	    test_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags))
 		goto out_put_delegation;
 
 	switch (claim) {
@@ -1867,6 +1868,7 @@ int update_open_stateid(struct nfs4_state *state,
 	spin_lock(&deleg_cur->lock);
 	if (!deleg_cur->inode ||
 	   test_bit(NFS_DELEGATION_RETURNING, &deleg_cur->flags) ||
+	   test_bit(NFS_DELEGATION_RETURN_PENDING, &deleg_cur->flags) ||
 	    (deleg_cur->type & fmode) != fmode)
 		goto no_delegation_unlock;
 
@@ -10997,6 +10999,7 @@ const struct nfs_rpc_ops nfs_v4_clientops = {
 	.return_delegation = nfs4_inode_return_delegation,
 	.hold_delegation = nfs4_inode_hold_delegation,
 	.return_held_delegation = nfs4_inode_return_held_delegation,
+	.writeback_done	= nfs4_inode_writeback_done,
 	.alloc_client	= nfs4_alloc_client,
 	.init_client	= nfs4_init_client,
 	.free_client	= nfs4_free_client,

-- 
2.56.1

