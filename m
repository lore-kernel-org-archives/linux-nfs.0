Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998040;
	b=uhH58p7EQlZo7NGklk96Ec9MjZSam2hL82uPMu4VFXs+nYNK8N7nrLmwUwDtIxaqW1U7
	 R+sE7KxjB08h+Qu79wBc6WdRwaxmrVDQLrU+vCilDkkYCopMcy0V7rM9+RdqbSm7E3ERk
	 FZtXRyhagddjZTmeSfC7kVyhuT4UFSwMDNbA37Jt/VrChRlbZwvb+8fYw16JmSb3q8SaC
	 Z2Rv010frmjk3xcmwZXd0kaiJGdM4eMiC7MiQBgIRrhmas4biub5I8Za9V12tl37xOL5U
	 MBeyV6AKNbj3rPksmb+cVRpyWQJKUF0O4MkUu6h4Mr/e0kdt9bP/bpWWyZzspQ0iCNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998040;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xYfwoFrPJ/BECC42TEjH76NQLHk2plOPXdkzqMcdqZI=;
	b=fN68sgui/qyIPE1Ty/JdTLQK9chQMrALh07dPy8FMEHOAElDIkVX50BJbDKkZvr3O8xv
	 917a62zhE5M+TkGNnjzXsRs0pb5aN91ZkL0ezD3FDy9L7N4LKF7Da3SMcL/chZsMnv/pB
	 gg3Noi6yGH2p91Muo0YnvTdDptn6+v6mOO8+ELC3LfRVvHDLmyaESXDrceUmKfgm6ljTE
	 YGx23LoLyyMLCwS3LEDs55uSqkcYpzAA2XNZ1p5LZAbxF7dhxI0gXYqlUvage1S5RAsMX
	 bOxdSakkLvkncs0H9sGsVbAK2AyFyDQy+cpNJjRyK6jZetnjQmlXTSNbqENExqJLNtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onLqhKNZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D71606A329;
	Fri, 11 Dec 2026 14:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onLqhKNZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38D31F00A1A;
	Fri, 11 Dec 2026 14:07:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998039;
	bh=xYfwoFrPJ/BECC42TEjH76NQLHk2plOPXdkzqMcdqZI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=onLqhKNZ+JORFko/0dbUGvyZbUbDLv7868EQIG0Hi2e63uCYzu2txvI1FFUfr1qhz
	 iLxSxO6GU/FLjN7tdo6O03/DwjwVgSALYbTCEee02Jsvw4NVEhXdl/Fw6UfquwDZv7
	 2fAuaYOJIyxoOU/ysx7YTxkDCiRew9NQ5BoJ4VtDtU/gHR9W+Uoqr7nhahXNlTKI1k
	 q4H25wH1qQx8SAvASNppA1S0iUcmwr7DqKIXcmNpkP7CD4LC+7dME5hGxSilxDBNRn
	 eq/oFLXfyaDa9hfIRlrJp1crPzXi9xccClV7wRGSB4OAyTkzJas4jWo5KUYJPNtxgk
	 C7wQZwH/gC/UA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:28 -0500
Subject: [PATCH v2 22/23] NFS: add tracepoints for delegation returns that
 wait for writeback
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
Message-Id: <20261211-nfs-write-congestion-v2-22-decc926ca54e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5997; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=ISgVUaVzIvvlWJie4EbbdHq/09Jh9wp2IH/t/kNqLcs=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN/3DYp0IBoMTB0SlbA45e+JoJHi6sBAiEW4
 qjC6ERnXgCJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDfwAKCRAADmhBGVaC
 Fa5lD/9jtDR3EhHbcmE2I6A4LH30HR1A6+/37FTaguI4KjIwLpHt2R7cdSIw8XN/40K8sTtHHa6
 baUpqjD3R3NKqcf+oAB4HxLJW8weUt3L7a5XApzLeek8Zt3U6bLvnbYq8LkDcbWswHCMW/IsMAf
 xYSKmDzq6bsqcJTyn4trBqZTCGN9v+THTiijJW3XEF6+RPxjuR4eNNCnUpuy5jyEus061VuYgE9
 ADuVbqNgwcyAWOYsK73B+cEPkZ74xXEF1sMkcJnb0QHrNkGsodqGALNNbt33t5PCNlASGcFODhC
 Ay7dqftbdZ4q7xDZ+BkeEfN3FZqhzmVrFVJXiGlCCm2aelgDwiY3LDYMg+WHfbpvN960G8EBMLv
 LqfJU24RA5xCEtBEQjp2kFDA6PwblClYjG03X84oNenmT8bej2CK3DWBNQlImTfDgW7OXoorUKJ
 ZQ2tJuPqrlXebfGgicknjfVR1Mj90Dleu3DWdcERgdE09p5B91e7/3P0u4eDQu0tseF8BtKX8Vk
 G8TrJxN1zccotA69x1xzpfjGKXodcKWhqPUYFyOpdtUW/MXxfL9t9JV7+znlApkltZYVK1RIALq
 4Zvsr0b7hZf6nfO+g8eaixAFvVWL+aIMEYk+1BNawQNH4cIexdw5q6XQjwG1kryf5aJ9UDQlbsq
 DquML1fs7/SXCzQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Add three tracepoints for returns of write delegations held back until
writeback completes: nfs4_delegreturn_writeback_defer when the return
is deferred, nfs4_delegreturn_writeback_done when the writeback has
completed and the return is queued, and
nfs4_delegreturn_writeback_timeout when the return goes ahead because
two thirds of a lease period have passed. The last one marks a file for
which close-to-open consistency may have been broken, so it fires at
most once per delegation.

Each reports the file, the delegation stateid, the time since the
return clock started, the lease period, the number of outstanding
write requests, and how many of them hold data written before the last
close(), which the return waits for.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/delegation.c | 22 +++++++++++++++++--
 fs/nfs/delegation.h |  1 +
 fs/nfs/nfs4trace.h  | 62 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 83 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index 3ef467ed33a4..0b5278c14e86 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -659,6 +659,15 @@ static int nfs_end_delegation_return(struct inode *inode,
 	return err;
 }
 
+/* The return stopped waiting for writeback: close-to-open may be broken */
+static void nfs_delegation_return_timed_out(struct inode *inode,
+					    struct nfs_delegation *delegation)
+{
+	if (!test_and_set_bit(NFS_DELEGATION_RETURN_TIMED_OUT,
+			      &delegation->flags))
+		trace_nfs4_delegreturn_writeback_timeout(inode, delegation);
+}
+
 static void nfs_delegation_wb_work(struct work_struct *work)
 {
 	struct nfs_delegation_wb *wb = container_of(to_delayed_work(work),
@@ -681,8 +690,14 @@ static void nfs_delegation_wb_work(struct work_struct *work)
 	 * in now that return_wb is clear, so cancel that one.
 	 */
 	cancel_delayed_work(&wb->work);
-	if (!done)
+	if (done) {
+		if (!detached)
+			trace_nfs4_delegreturn_writeback_done(inode, delegation);
+	} else {
 		clear_bit(NFS_INO_WB_NOTIFY, &NFS_I(inode)->flags);
+		if (!detached)
+			nfs_delegation_return_timed_out(inode, delegation);
+	}
 
 	if (!detached && !test_bit(NFS_DELEGATION_REVOKED, &delegation->flags)) {
 		nfs_mark_return_delegation(server, delegation);
@@ -795,8 +810,10 @@ static bool nfs_delegation_defer_return(struct nfs_server *server,
 	}
 	deadline = nfs_delegation_start_return_clock(server, delegation);
 	now = jiffies;
-	if (time_after_eq(now, deadline))
+	if (time_after_eq(now, deadline)) {
+		nfs_delegation_return_timed_out(inode, delegation);
 		return false;
+	}
 
 	wb = kmalloc_obj(*wb, GFP_NOFS);
 	if (!wb)
@@ -834,6 +851,7 @@ static bool nfs_delegation_defer_return(struct nfs_server *server,
 			   time_before(now, deadline) ? deadline - now : 0);
 	spin_unlock(&delegation->lock);
 
+	trace_nfs4_delegreturn_writeback_defer(inode, delegation);
 	nfs_flush_notify(inode);
 	return true;
 }
diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
index 91924a266b79..f4fd9925cbbc 100644
--- a/fs/nfs/delegation.h
+++ b/fs/nfs/delegation.h
@@ -48,6 +48,7 @@ enum {
 	NFS_DELEGATION_RETURN_PENDING,
 	NFS_DELEGATION_RETURN_DEADLINE,
 	NFS_DELEGATION_RECALLED,
+	NFS_DELEGATION_RETURN_TIMED_OUT,
 };
 
 int nfs_inode_set_delegation(struct inode *inode, const struct cred *cred,
diff --git a/fs/nfs/nfs4trace.h b/fs/nfs/nfs4trace.h
index de26df04da09..3353449543ea 100644
--- a/fs/nfs/nfs4trace.h
+++ b/fs/nfs/nfs4trace.h
@@ -1300,6 +1300,68 @@ DECLARE_EVENT_CLASS(nfs4_inode_stateid_event,
 
 DEFINE_NFS4_INODE_STATEID_EVENT(nfs4_setattr);
 DEFINE_NFS4_INODE_STATEID_EVENT(nfs4_delegreturn);
+
+DECLARE_EVENT_CLASS(nfs4_delegreturn_writeback_event,
+		TP_PROTO(
+			const struct inode *inode,
+			const struct nfs_delegation *delegation
+		),
+
+		TP_ARGS(inode, delegation),
+
+		TP_STRUCT__entry(
+			__field(dev_t, dev)
+			__field(u32, fhandle)
+			__field(u64, fileid)
+			__field(int, stateid_seq)
+			__field(u32, stateid_hash)
+			__field(unsigned int, elapsed_ms)
+			__field(unsigned int, lease_ms)
+			__field(unsigned long, nrequests)
+			__field(unsigned long, owed)
+		),
+
+		TP_fast_assign(
+			__entry->dev = inode->i_sb->s_dev;
+			__entry->fileid = inode->i_ino;
+			__entry->fhandle = nfs_fhandle_hash(NFS_FH(inode));
+			__entry->stateid_seq =
+				be32_to_cpu(delegation->stateid.seqid);
+			__entry->stateid_hash =
+				nfs_stateid_hash(&delegation->stateid);
+			__entry->elapsed_ms = jiffies_to_msecs(jiffies -
+					READ_ONCE(delegation->return_start));
+			__entry->lease_ms = jiffies_to_msecs(NFS_SERVER(inode)->
+					nfs_client->cl_lease_time);
+			__entry->nrequests =
+				atomic_long_read(&NFS_I(inode)->nrequests);
+			__entry->owed =
+				READ_ONCE(NFS_I(inode)->nreq_before_close);
+		),
+
+		TP_printk(
+			"fileid=%02x:%02x:%llu fhandle=0x%08x stateid=%d:0x%08x "
+			"elapsed_ms=%u lease_ms=%u nrequests=%lu owed=%lu",
+			MAJOR(__entry->dev), MINOR(__entry->dev),
+			(unsigned long long)__entry->fileid,
+			__entry->fhandle,
+			__entry->stateid_seq, __entry->stateid_hash,
+			__entry->elapsed_ms, __entry->lease_ms,
+			__entry->nrequests, __entry->owed
+		)
+);
+
+#define DEFINE_NFS4_DELEGRETURN_WRITEBACK_EVENT(name) \
+	DEFINE_EVENT(nfs4_delegreturn_writeback_event, name, \
+			TP_PROTO( \
+				const struct inode *inode, \
+				const struct nfs_delegation *delegation \
+			), \
+			TP_ARGS(inode, delegation))
+
+DEFINE_NFS4_DELEGRETURN_WRITEBACK_EVENT(nfs4_delegreturn_writeback_defer);
+DEFINE_NFS4_DELEGRETURN_WRITEBACK_EVENT(nfs4_delegreturn_writeback_done);
+DEFINE_NFS4_DELEGRETURN_WRITEBACK_EVENT(nfs4_delegreturn_writeback_timeout);
 DEFINE_NFS4_INODE_STATEID_EVENT(nfs4_open_stateid_update);
 DEFINE_NFS4_INODE_STATEID_EVENT(nfs4_open_stateid_update_wait);
 DEFINE_NFS4_INODE_STATEID_EVENT(nfs4_open_stateid_update_skip);

-- 
2.56.1

