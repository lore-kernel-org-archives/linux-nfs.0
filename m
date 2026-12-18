Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598025;
	b=lNbOzGaUbcoCe7sVAlyxB0FZmt9/txCncQKzeFrRHhDk/qC8aIQucde7Cz+wYLxinkPX
	 kPzrORk5EBwT98gfM4kwo3MLKpyQOIkWL9KfUiWGDAdlWueIRGORvEDRYSzRDwpFF2YDh
	 tAhAMiA8Ir9YjQUaUyZkv3kfmJskvmDpts1/EhEfSNRlgcxI/lhiVrpv2+9lQ3dl7jv1q
	 7nlsAkon4qDzD7z0wo6mQtK9Uot7RfBzlQCWLjMtljNb+bVdey7TplOqqHMn8mxNG/kd7
	 1+b6egOLN0Fqzqej5/NvxslOla3oFp9QN/A0KCxeFh6cE4g4Z3v7Lb/zuuAkFD9eOhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598025;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Cxf8H9iXkIaJfinAZPqsW7DtjS5JdXQfnFwGEDoNBdE=;
	b=IkOVQTDX2VeEt9gNnN2Dze61TgMW6U7+9gq6u6zYhBCyvU6m5ibhE1HuKZ96jFpWmCGb
	 Y2MRMGOMUsGvKeXSd31wwYPDguMXn2MDUTXpD5DZ14JqelCBUcftU6XDmXcZPYaq+VzzH
	 qZEOvdgyVq9SGaitQq5D8oI0O1KF/GThic3vyyJoixeEf1fMJ4habLyyB+DhnhimsAE5j
	 8Sgx1yxRvm4I35FtZysX/kmdHRF2oNtxIwN6wa4k9lgs9T1S3dSc581t/7TzhvgVHeVk3
	 N91IoraLLeQt6fuFw+RglHo1gzJ3krTU4F+fjdsvQFScMqCPUSvyEo4rfmRCxztq9PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJxTEr1Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00857606A69B;
	Fri, 18 Dec 2026 12:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJxTEr1Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0A3C1F000DB;
	Fri, 18 Dec 2026 12:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598024;
	bh=Cxf8H9iXkIaJfinAZPqsW7DtjS5JdXQfnFwGEDoNBdE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mJxTEr1YjgCnDugS1XSMtpMKEBxGmWAVIVejfyCrwVtWelY8ShfFv5ZUmJjk0HiMG
	 9SinMZsPUrq8ziN7W1CI9muTUAqf5GbKl4lrFKbQizpoZaoM09swxbtmHZCPf/WV5m
	 0XdUD83FrpyNuzjsGrKCQHxllPjKtXjnsRzneT3impHGS6sgTb7CSEjHUeBLSA1sZC
	 NcPp6YNIvRbyiBLhjeMYf4pX84i4OamIkW8NyeZC3uLMzKd9asqWMq7mtFOFbXvrBV
	 PCeM3z2rMDuv1OCS6c66mRyqc3G1APGANMdk6BMKpZCrGbpTUDQ3DjsxnA6LlepOlH
	 RwFDZEBTgPU2Q==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:34 -0500
Subject: [PATCH v3 25/26] NFS: add tracepoints for delegation returns that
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
Message-Id: <20261218-nfs-write-congestion-v3-25-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6629; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=sgFaICZxyIwZvpJKJHS8PZuh4fvdXcLZsGmQ4n5Nsh8=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSspQx+iMGpeuN2HDJGY2jHdhGfTMfhSmy9Xw
 VV4rfJrEyaJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrKQAKCRAADmhBGVaC
 FcgED/9f9eCpBZLizdn0JoJ7F7Rul1GGIudZW7wC5Qvl/gUqhVzvqgcQwJi4Reg1MWLlNAXFedv
 ENNKYZph/Bo6kISR+NAu6NxJWI7hMiUXrNZwK/pdX9oocwbeZBSnsuLsLAbtXUmUyWUP1F1LpCk
 lacu7kixDjemLbCUGnXFs5Jwfkn0nNanOCQS0BUZwlKZpr0zxYRKq6uihXq6Rih7nkd/T18ZhcD
 k4VQ6pvwpcOpM8fYEP5vFxzlcTE0n7Xqlf3hPrcZAMS/Ig7ZARk2BqbNL3mNbZczEDBBT+Fh/Cn
 /5aLkowBv+2Z1rgq1pSwjkLJ2D2SEI6rXv4b2eZ8N/xH5l4PohYbdw4ukMZ0TPrOhGfdrFv+t2H
 Xp7XjdLNNvaiyvoPoklY30NLPGzfKWj2JOwciiNF3zfR+bcORGjdELTk1hKyZc2t9Zq82E7eHI/
 YyVaHj8qGPSthoGjPuZiMDyLa9pnkCEvCpHMwgMbS4d9xAeFx7dWjnjs7t3ue0sZHdoMnMQV+Gr
 2SKrwEbmKDe0vcK4CsUiuM49D6Z6uVIFeN9ssNlF9TYd8YWT+Rl0PLTa+bCpqW8G3qS+bcDsVNh
 T5ARNHMEl4N9Po5Jm37oozMjYECRAgms5R0V3ss8kwhxWbT2Yd3mApDRCG/6tiiCL9Cwm4O4reA
 /6PXynxgDThCJRQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Add three tracepoints for returns of write delegations held back until
writeback completes: nfs4_delegreturn_writeback_defer when the return
is deferred, nfs4_delegreturn_writeback_done when the writeback has
completed and the return is queued, and
nfs4_delegreturn_writeback_timeout when the return goes ahead because
two thirds of a lease period have passed. The last one marks a file for
which close-to-open consistency may have been broken, so it fires at
most once per delegation, until a reclaim after a server reboot resets
the return clock.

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
index 0801550f1a7a..0c1172830349 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -285,6 +285,7 @@ static void nfs_delegation_reset_return_clock(struct nfs_delegation *delegation)
 	lockdep_assert_held(&delegation->lock);
 	clear_bit(NFS_DELEGATION_RETURN_DEADLINE, &delegation->flags);
 	clear_bit(NFS_DELEGATION_RECALLED, &delegation->flags);
+	clear_bit(NFS_DELEGATION_RETURN_TIMED_OUT, &delegation->flags);
 }
 
 /**
@@ -715,6 +716,15 @@ static int nfs_end_delegation_return(struct inode *inode,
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
@@ -748,8 +758,12 @@ static void nfs_delegation_wb_work(struct work_struct *work)
 	 * in now that return_wb is clear, so cancel that one.
 	 */
 	cancel_delayed_work(&wb->work);
-
+	/* A revoked delegation doesn't go back, so it has no outcome */
 	if (!detached && !test_bit(NFS_DELEGATION_REVOKED, &delegation->flags)) {
+		if (done)
+			trace_nfs4_delegreturn_writeback_done(inode, delegation);
+		else
+			nfs_delegation_return_timed_out(inode, delegation);
 		nfs_mark_return_delegation(server, delegation);
 		nfs4_schedule_state_manager(server->nfs_client);
 	}
@@ -876,8 +890,10 @@ static bool nfs_delegation_defer_return(struct nfs_server *server,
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
@@ -909,6 +925,8 @@ static bool nfs_delegation_defer_return(struct nfs_server *server,
 	/* No new opens under this delegation: it would collect more data */
 	set_bit(NFS_DELEGATION_RETURN_PENDING, &delegation->flags);
 	nfs_delegation_unthrottle(inode, delegation);
+	/* Before the work item can run and report the outcome */
+	trace_nfs4_delegreturn_writeback_defer(inode, delegation);
 	/* The allocation may have slept */
 	now = jiffies;
 	queue_delayed_work(nfsiod_workqueue, &wb->work,
diff --git a/fs/nfs/delegation.h b/fs/nfs/delegation.h
index 6942ee8b953b..459ecc33a2ea 100644
--- a/fs/nfs/delegation.h
+++ b/fs/nfs/delegation.h
@@ -49,6 +49,7 @@ enum {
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

