Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597997;
	b=KBkev2Td2fA7bgG97X0El8kkyIC6ZOlWGKI/Ujp5qmHfTMAmKTK97FG9cmMdF4nQUjwS
	 69jA5tMal7z0BDpX7cmh4L6qx3HiejIigLLINC/Li1+nRUee46tFTsYUhHolqq70R5pL5
	 dCiMfFjxCbhT94Y62K6LOlNMbWE1RmU0Vu1X1JT9CpGbBKh4McBYgHPrWAXGr017E9TLt
	 f2VjI8hJNhH464hrp7gcmKqFvFoxmf6zmna0zl8imCp3RjhguAJFQN0geZd4X9t/0KwO2
	 BFTCLy1MGUQro0J0KLXs0aET8ZA6EXafP2avlx4esgznbENqq5Z+Xu61axjaGkEo/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597997;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Crl/J4jTz6RGBfs/hRTt5bWJV3nHSfAyA7gMOlQlBbg=;
	b=m5JhmsiCtAbyRVEEd9vTcP9K9zGyGTVKktJI/IzLXuwjjvKxAuPUsaX5A4c1oX5/y06b
	 9ENRGZXP1iFrXuszQ30jkRNQRwHlz9E9cgRjE4IFiZAtXSMJ0DxgLCHAyjJJlvIU6ACov
	 ExDVrHX3b8okf+ERemMMJqOsYxzBdpuG1H4sgc/uC/4F+hFB6bkDOI8pX21/yeWrf7Qjf
	 MwKym+5baPJoILaqi7O2HqYOaYrwz7n+vhqiEn6t2nWdVAUGIRwM2ExV9fBtk95aP+77C
	 1BBK63sDjyAt6hZtvrj8WdZRjzXokZRtJqsuVKVfLVqLIDznlBcRqERyp7AtVW1PwhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvBJMNhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF50A606A336;
	Fri, 18 Dec 2026 12:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvBJMNhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9871F000DA;
	Fri, 18 Dec 2026 12:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597997;
	bh=Crl/J4jTz6RGBfs/hRTt5bWJV3nHSfAyA7gMOlQlBbg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UvBJMNhn+9C7LvKIIQKVoPXHGfnLSSjSwQQKM9LrbWT0QwJl7qYyUQeQ1TAyOEaad
	 vu+UpTO3B1igoCdgVHwPvhNw3oGx9BQ+elT56uZCTFf5LC865FyOeX4kfXEyZMlqGQ
	 FqL6BZc3tS2fMI9Ib9XdCuXCC650zlXHvdZW1x+1RX8uUHmUxIPvGtHnSue8dlaX2L
	 xwYN/djV8EVSoYVL8+ynjlfSiFLGwoA+vWXOBkrxM1ye92mMEFSsTPvsnpwdrijgHq
	 GbOL4G2rXDdzysgHFF4szmrfsacSrAQJL5pI73cDZUbL0wGm3rP6xwbaR8AMJ/ErXw
	 rR7+qf2MgTsVg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:11 -0500
Subject: [PATCH v3 02/26] NFS: add tracepoints for write congestion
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
Message-Id: <20261218-nfs-write-congestion-v3-2-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11372; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=bwpgf9bzaykKqKKcu9PBtcZ3XIIq0emB77+uPrp/K9o=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSskWzBu0H74xho17r2Q6nRt6f+rhXuAuhvjz
 L+MvcX5PEWJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJAAKCRAADmhBGVaC
 FSYLD/92ZlZaL7qgfOhh/euAx1V5z29HGakbaA6JWs4GdJjTncqrISy10hvh9vwz2A0VjOAbuAc
 OD47d2LSJp3eFIUoWLmIaVdaMc+egj9GDna1GyZbkk6tnYienczJbgzDIVV+5rdJO9VvEjV8t2Q
 rFiRRN6CYEDcwA02mLHmXfxO1PHyTQYDLZLJI+WjxG5Lq5DaAFD/iQPUFUUrNxPpyI/HA3OM4ap
 8ehFbiYwkPS4fwaICgAlrhQZkBW0A9En2EwwG1y2QVDHyHfsGsGiOddhFmiV6KmAnK2Q+sGWMez
 7dZ3Wt44YzIwOZu5aU4fktmif6a0hYfokO4ElSxlJyduDuQoKOSRULKdjk0sTByuKa7Yx7lVo1f
 OmaE0K3yZ6gcP0IsMlh9ykswZKXt/CO+CNPWQ5MeJmpcCgR6PtRVwjzqiC5kSy/YNYLUOwthvMQ
 4GRov0hg7+yBVdTK+nLRJAQfSSV/xIvUsp3G90sYAWMW3y48Wldx2NfolxuPSiWUOcZq1eZ75RX
 xHlTgZ6Hhr2S8D5jxF8jLZ8O4y7sHjfhZZp+V84o6/piajnkgdqMAPtBozwmOiMmRqSRjX0R6k2
 jKUF/y3Ff2n01/m9M+/minXwsbhy6jHeyZf4EKPKLWVG691rgbkqt1usrfxwZOILDbvuUh3QTXa
 D9jtRDWzbGY6q+w==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

The NFS client throttles buffered writeback once too much data is
under writeback to a server, but nothing reports when that happens.
That makes it hard to tell whether the throttle is doing anything, or
to compare its behaviour across changes.

Add four tracepoints:

- nfs_write_congestion_on: the in-flight count rose above the ON
  threshold and the congested flag was set
- nfs_write_congestion_off: the count fell below the OFF threshold and
  the flag was cleared
- nfs_write_congestion_wait: a writer found the server congested and
  waits for the flag to clear. If it has cleared in the meantime, the
  writer doesn't sleep, so this counts waits started, not sleeps.
- nfs_write_congestion_wait_done: the wait has ended. It reports how
  long the writer waited, in microseconds, and the error if a fatal
  signal ended the wait. With it, a trace shows whether the latency of
  write(), close() or fsync() comes from this throttle or from the RPC
  queue.

All four report the server (the nfs_client's hostname, and whether it
is a pNFS data server) and the in-flight count. The first three also
report the threshold that applied. The two wait events also report the
file, the sync mode of the writeback, and whether it is background,
kupdate or sync(2) writeback, so that a flusher's wait can be told from
one in write() or fsync(), which have none of these flags.

NFSv4.1 data server clients aren't marked NFS_CS_DS, so add
nfs_client_is_ds(), which also checks the role the server reported in
EXCHANGE_ID with is_ds_client(), which now takes a const pointer. Set
and clear the congested flag with xchg() so that only the transitions
are traced. The wakeups and the flag's meaning are unchanged. The flag
change and its event are not done atomically, so two transitions very
close together can be traced in the opposite order.

For now the count is per nfs_server and in pages, and the client
hostname does not distinguish two mounts of one server. Later patches
move the count to the nfs_client and switch it to bytes; the events
keep their names and report the new count.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/internal.h |  18 ++++++
 fs/nfs/nfs4_fs.h  |   2 +-
 fs/nfs/nfstrace.h | 170 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/nfs/write.c    |  28 +++++++--
 4 files changed, 211 insertions(+), 7 deletions(-)

diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index f3ca9be5e08a..3c491c8a9c96 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -226,6 +226,24 @@ void nfs_server_copy_userdata(struct nfs_server *, struct nfs_server *);
 
 extern void nfs_put_client(struct nfs_client *);
 extern void nfs_free_client(struct nfs_client *);
+
+/*
+ * Is @clp used to reach a pNFS data server? NFSv3 data server clients are
+ * marked NFS_CS_DS. NFSv4.1 ones are not, and may be shared with a
+ * metadata server mount, so go by the role the server reported in
+ * EXCHANGE_ID.
+ */
+static inline bool nfs_client_is_ds(const struct nfs_client *clp)
+{
+	if (test_bit(NFS_CS_DS, &clp->cl_flags))
+		return true;
+#if IS_ENABLED(CONFIG_NFS_V4)
+	return is_ds_client(clp);
+#else
+	return false;
+#endif
+}
+
 void nfs_cb_idr_remove(struct nfs_client *clp);
 extern struct nfs_client *nfs4_find_client_ident(struct net *, int);
 extern struct nfs_client *
diff --git a/fs/nfs/nfs4_fs.h b/fs/nfs/nfs4_fs.h
index 2ad2efc43bb9..1bf0b38f7f58 100644
--- a/fs/nfs/nfs4_fs.h
+++ b/fs/nfs/nfs4_fs.h
@@ -398,7 +398,7 @@ is_ds_only_client(struct nfs_client *clp)
 }
 
 static inline bool
-is_ds_client(struct nfs_client *clp)
+is_ds_client(const struct nfs_client *clp)
 {
 	return clp->cl_exchange_flags & EXCHGID4_FLAG_USE_PNFS_DS;
 }
diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index a32c76df72db..dc9851cd747d 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -10,6 +10,7 @@
 
 #include <linux/tracepoint.h>
 #include <linux/iversion.h>
+#include <linux/writeback.h>
 
 #include <trace/misc/fs.h>
 #include <trace/misc/nfs.h>
@@ -1087,6 +1088,175 @@ DEFINE_NFS_FOLIO_EVENT_DONE(nfs_write_end_done);
 DEFINE_NFS_FOLIO_EVENT(nfs_writepages);
 DEFINE_NFS_FOLIO_EVENT_DONE(nfs_writepages_done);
 
+DECLARE_EVENT_CLASS(nfs_write_congestion_event,
+		TP_PROTO(
+			const struct nfs_client *clp,
+			long inflight,
+			long limit
+		),
+
+		TP_ARGS(clp, inflight, limit),
+
+		TP_STRUCT__entry(
+			__field(long, inflight)
+			__field(long, limit)
+			__string(dstaddr, clp->cl_hostname)
+			__field(bool, ds)
+		),
+
+		TP_fast_assign(
+			__entry->inflight = inflight;
+			__entry->limit = limit;
+			__assign_str(dstaddr);
+			__entry->ds = nfs_client_is_ds(clp);
+		),
+
+		TP_printk(
+			"dstaddr=%s%s inflight=%ld limit=%ld",
+			__get_str(dstaddr), __entry->ds ? " (DS)" : "",
+			__entry->inflight, __entry->limit
+		)
+);
+
+#define DEFINE_NFS_WRITE_CONGESTION_EVENT(name) \
+	DEFINE_EVENT(nfs_write_congestion_event, name, \
+			TP_PROTO( \
+				const struct nfs_client *clp, \
+				long inflight, \
+				long limit \
+			), \
+			TP_ARGS(clp, inflight, limit))
+
+DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_on);
+DEFINE_NFS_WRITE_CONGESTION_EVENT(nfs_write_congestion_off);
+
+TRACE_DEFINE_ENUM(WB_SYNC_NONE);
+TRACE_DEFINE_ENUM(WB_SYNC_ALL);
+
+#define show_wb_sync_mode(mode) \
+	__print_symbolic(mode, \
+			{ WB_SYNC_NONE, "NONE" }, \
+			{ WB_SYNC_ALL, "ALL" })
+
+/* Which writeback asked for the wait, in the wbc_flags field */
+#define NFS_TRACE_WBC_BACKGROUND	0x1
+#define NFS_TRACE_WBC_KUPDATE		0x2
+#define NFS_TRACE_WBC_SYNC		0x4
+
+#define nfs_trace_wbc_flags(wbc) \
+	(((wbc)->for_background ? NFS_TRACE_WBC_BACKGROUND : 0) | \
+	 ((wbc)->for_kupdate ? NFS_TRACE_WBC_KUPDATE : 0) | \
+	 ((wbc)->for_sync ? NFS_TRACE_WBC_SYNC : 0))
+
+#define show_nfs_trace_wbc_flags(flags) \
+	__print_flags(flags, "|", \
+			{ NFS_TRACE_WBC_BACKGROUND, "BACKGROUND" }, \
+			{ NFS_TRACE_WBC_KUPDATE, "KUPDATE" }, \
+			{ NFS_TRACE_WBC_SYNC, "SYNC" })
+
+TRACE_EVENT(nfs_write_congestion_wait,
+		TP_PROTO(
+			const struct nfs_client *clp,
+			const struct inode *inode,
+			const struct writeback_control *wbc,
+			long inflight,
+			long limit
+		),
+
+		TP_ARGS(clp, inode, wbc, inflight, limit),
+
+		TP_STRUCT__entry(
+			__field(dev_t, dev)
+			__field(u32, fhandle)
+			__field(u64, fileid)
+			__field(int, sync_mode)
+			__field(unsigned int, wbc_flags)
+			__field(long, inflight)
+			__field(long, limit)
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
+			__entry->inflight = inflight;
+			__entry->limit = limit;
+			__assign_str(dstaddr);
+			__entry->ds = nfs_client_is_ds(clp);
+		),
+
+		TP_printk(
+			"fileid=%02x:%02x:%llu fhandle=0x%08x sync_mode=%s "
+			"wbc_flags=0x%x (%s) dstaddr=%s%s inflight=%ld limit=%ld",
+			MAJOR(__entry->dev), MINOR(__entry->dev),
+			(unsigned long long)__entry->fileid,
+			__entry->fhandle,
+			show_wb_sync_mode(__entry->sync_mode),
+			__entry->wbc_flags,
+			show_nfs_trace_wbc_flags(__entry->wbc_flags),
+			__get_str(dstaddr), __entry->ds ? " (DS)" : "",
+			__entry->inflight, __entry->limit
+		)
+);
+
+TRACE_EVENT(nfs_write_congestion_wait_done,
+		TP_PROTO(
+			const struct nfs_client *clp,
+			const struct inode *inode,
+			const struct writeback_control *wbc,
+			long inflight,
+			ktime_t start,
+			int error
+		),
+
+		TP_ARGS(clp, inode, wbc, inflight, start, error),
+
+		TP_STRUCT__entry(
+			__field(dev_t, dev)
+			__field(u32, fhandle)
+			__field(u64, fileid)
+			__field(int, sync_mode)
+			__field(unsigned int, wbc_flags)
+			__field(int, error)
+			__field(long, inflight)
+			__field(s64, elapsed)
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
+			__entry->error = error;
+			__entry->inflight = inflight;
+			__entry->elapsed = ktime_us_delta(ktime_get(), start);
+			__assign_str(dstaddr);
+			__entry->ds = nfs_client_is_ds(clp);
+		),
+
+		TP_printk(
+			"error=%d fileid=%02x:%02x:%llu fhandle=0x%08x "
+			"sync_mode=%s wbc_flags=0x%x (%s) dstaddr=%s%s "
+			"inflight=%ld elapsed=%lldus",
+			__entry->error,
+			MAJOR(__entry->dev), MINOR(__entry->dev),
+			(unsigned long long)__entry->fileid,
+			__entry->fhandle,
+			show_wb_sync_mode(__entry->sync_mode),
+			__entry->wbc_flags,
+			show_nfs_trace_wbc_flags(__entry->wbc_flags),
+			__get_str(dstaddr), __entry->ds ? " (DS)" : "",
+			__entry->inflight, __entry->elapsed
+		)
+);
+
 DECLARE_EVENT_CLASS(nfs_kiocb_event,
 		TP_PROTO(
 			const struct kiocb *iocb,
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 715ff14ca6db..a221123609b6 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -286,22 +286,30 @@ int nfs_congestion_kb;
 static void nfs_folio_set_writeback(struct folio *folio)
 {
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
+	long writeback;
 
 	folio_start_writeback(folio);
-	if (atomic_long_add_return(folio_nr_pages(folio), &nfss->writeback) >
-	    NFS_CONGESTION_ON_THRESH)
-		nfss->write_congested = 1;
+	writeback = atomic_long_add_return(folio_nr_pages(folio),
+					   &nfss->writeback);
+	if (writeback > NFS_CONGESTION_ON_THRESH &&
+	    !xchg(&nfss->write_congested, 1))
+		trace_nfs_write_congestion_on(nfss->nfs_client, writeback,
+					      NFS_CONGESTION_ON_THRESH);
 }
 
 static void nfs_folio_end_writeback(struct folio *folio)
 {
 	struct nfs_server *nfss = NFS_SERVER(folio->mapping->host);
 	long nr_pages = folio_nr_pages(folio);
+	long writeback;
 
 	folio_end_writeback_no_dropbehind(folio);
-	if (atomic_long_sub_return(nr_pages, &nfss->writeback) <
-	    NFS_CONGESTION_OFF_THRESH) {
-		nfss->write_congested = 0;
+	writeback = atomic_long_sub_return(nr_pages, &nfss->writeback);
+	if (writeback < NFS_CONGESTION_OFF_THRESH) {
+		if (xchg(&nfss->write_congested, 0))
+			trace_nfs_write_congestion_off(nfss->nfs_client,
+						       writeback,
+						       NFS_CONGESTION_OFF_THRESH);
 		wake_up_all(&nfss->write_congestion_wait);
 	}
 }
@@ -668,8 +676,16 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 
 	/* Wait with writeback until write congestion eases */
 	if (wbc->sync_mode == WB_SYNC_NONE && nfss->write_congested) {
+		ktime_t start = ktime_get();
+
+		trace_nfs_write_congestion_wait(nfss->nfs_client, inode, wbc,
+						atomic_long_read(&nfss->writeback),
+						NFS_CONGESTION_OFF_THRESH);
 		err = wait_event_killable(nfss->write_congestion_wait,
 					  nfss->write_congested == 0);
+		trace_nfs_write_congestion_wait_done(nfss->nfs_client,
+				inode, wbc, atomic_long_read(&nfss->writeback),
+				start, err);
 		if (err)
 			goto out_err;
 	}

-- 
2.56.1

