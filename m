Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598001;
	b=VIL2R7qdxXu2sB2bX7CGdzEqfMdXou4iPcuSKspD9T/kWz49cwEF9KN7p33wvba7SeXc
	 fucGOCwvNV+1EztZTdfmVjJU3VOLXtXgL0zACi6X1LPoeu7GV2gRnTQqaOEWV9FHr0KVe
	 r1HYdxVNbxBy/nOZ/ePgHfTUjUyabIc/pgZa7XU8zYssDARxcl3LTAijuQPqzRKRpX4sq
	 5X2ui/RVifI1aj+YkepXL3wiPnqhui7i4SnDkrQQtqDx0S5sJM7JDCEdZUeZcU8aREKFp
	 nNIAXo0hoKrp6NJea/YypguaILXoYOiKXhPe3PNDqWEOdDCFI0Irc+VRZJ1B/CxY1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598001;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Dvp19KLnv4ErenvBWZm4JNMSQDd+Xomu8QdsUmqCZWE=;
	b=f/RyHo/P6t6u0R2H/HfAkGRbRN+Vbsr7vnP83fHub47xQY4IHROGuNbeJNZAiO9Cfdtv
	 ACvWY7EioA55W56Ozz0OhngqALSELHxAUh2naEoO7exL45JlK7qcHFjMFJotmMtgvDR0i
	 GNtdpgh+zcBg3UNLO4vPzYqyom9jsZ8EqHlFtw3aRK7oNkfA77OzcCjj56RABuVTSquot
	 dOUhwQ+Uu6lmyRXoChp0IyDssOuVGP1qk4eBvTLmxVqT0pCzlIY/wh/dMtBZMKNWF5T3Z
	 QxGy7EmXkYoVVDWW77UwjZJ1nLgbmxu/Du3SbjvYMZhEueHAVjAbRCEfZZTghjr1f5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQYeewes;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731C8606A692;
	Fri, 18 Dec 2026 12:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQYeewes
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF441F000DC;
	Fri, 18 Dec 2026 12:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598001;
	bh=Dvp19KLnv4ErenvBWZm4JNMSQDd+Xomu8QdsUmqCZWE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MQYeewesGpDTaAOjnvizsyKtr5f3QZB4RFrPQY64O4gwg4FDE8+CjBuAXNxKWXmik
	 w0nnMFy46xRX3zB1mYlrfF4kvGey4TmLGbsEolYQcotWNBPmJ2Oih/FzpldDmAlCNl
	 p60n+6hM3JG06lbQe9kvHfvRkqCnMnMPMvUiUl92AnPsUu9R6vLnvRDlQPHWrN4oB6
	 qos0xAfjXV2Z9nSFunwZB5Y0x2OKApPxLzMTKKXGtIuY220KHROju3dh3/5cU+7hZY
	 GXKzO+jVJu5wV5AxOIBbfdL1nIjJYE3130N+iS9AvYlSbuKN1nApdFwwPBTxeJfTgm
	 vUullNiCYDqFA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:14 -0500
Subject: [PATCH v3 05/26] NFS: charge write congestion at RPC submission,
 per target client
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
Message-Id: <20261218-nfs-write-congestion-v3-5-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=14069; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=eE9iQ+DrD/lrihj4sivytjvHn0Sg+scin9trQ4E0ZVo=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSslkEPDEHQuNwZjU+BOG0RrxzGYtDQXl/ZWN
 oi+2SGJyyWJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJQAKCRAADmhBGVaC
 Fcy9D/sFl57dRjZH/Vc2iEsu+ZCEMzw2n4Gk9EKHfG38yMJdkbHMBRJQsM8E8D5lxXnpdu4hwnE
 Zpruo518Dks/ZJ48QTY8GR1eJTma/cNb+K4oeO4iQWCqccOe3mSiFFvibht+pCKuqvPCiCKHsYq
 d2bYxBCT50AhDDn+L4/aHD/pei2q+4hNGzGJOYYvzdE20BpWfRbwGiSsM2QjZQ9njg57lK70T7b
 6+6F1xvpkAh8THrOvLMBW0uuUDuxIJ8uIRvPWZGgmJRKgNBWEuqB9ID6l7kE3WvffYIhRkZx/kz
 a1hosbm3s73djzSSaYfAzjgzl0+wUAB/Tj+Ky7tdHdYcjn9uTfC70GhlSspcFrvGpFXDRosiHKA
 fsoWLp7npeYa6LyEPywDthjfK1XdM+ogbBPke4zGC/2VqAvmFvEjzzYJO7ACLi/kVKbut5b67xw
 oqr0MQvf2yqcwEz45heZPeu+tw0bryeTxCSYvFrkPxQbhNbFLn1nS/pa3XfGkUKKGVWXhCTTD8P
 f8gtex4rBJFTyKiseyw+8MDgELKkK8CMB+dIfOfXPd+QFe3m3eqFDW0UVWwA+JqIsW3wDd/KAgE
 Nl+62WDjABtoB0UWXP4BWNpKHiGXRnWWThCsT6Ly18TG0IJxo+m7tlB0gffwZlvuILZpIM93QuY
 Pt3Ri58RNWSnx5w==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Write congestion is accounted per folio: the count goes up in
nfs_do_writepage() when the folio is marked for writeback and down
when writeback ends. That has two problems.

First, the count goes up before the request is sent. Requests queued
in a pageio descriptor are counted even though they are not in flight,
so throttling inside the writeback loop is not safe: N writers whose
queued requests together exceed the OFF threshold could all wait and
never be woken.

Second, all of it is charged to the MDS (NFS_SERVER(inode)->nfs_client)
wherever the data goes, so every pNFS data server shares one cap and
one waitqueue with the MDS.

Count bytes in WRITE RPCs instead. Charge hdr->args.count in
nfs_initiate_pgio(), which MDS writes and file and flexfiles data
server writes all go through, to hdr->ds_clp if set and otherwise to
the MDS client. Record the client (with a reference) and the byte count
in the header, and uncharge in nfs_pgio_header_free(), which every
header goes through. Short writes and rpc_restart_call() reuse the
header and are not charged again; resends to another DS or the MDS
build a new header and charge the new target. Each flexfiles mirror
has its own header, so each mirror DS is charged. Charging is skipped
for a header that is already charged.

Folio writeback goes back to plain folio_start_writeback() and
folio_end_writeback_no_dropbehind().

Not counted any more:

- Requests queued in a descriptor but not yet sent. That is what makes
  a wait inside the writeback loop safe, which a later patch adds.
- Block and SCSI layout writes. They submit bios directly and never
  call nfs_initiate_pgio(); the block layer applies its own
  backpressure.

Still not counted: O_DIRECT. It also goes through nfs_initiate_pgio()
but is never throttled, so charging it would let O_DIRECT hold a
client above the OFF threshold indefinitely while buffered writers
wait. Localio writes through the page cache are charged like any
other write.

nfs_congestion_kb is now converted to bytes, and a value of zero or
less is treated as zero. The byte count is 64 bits wide even on 32-bit.
The throttle doesn't bound it: integrity writeback isn't throttled yet,
and even after a later patch throttles it, an fsync() that gets a fatal
signal goes on sending without waiting. The count can then pass 2GB,
and a long count would wrap and clear the congested flag.

Waiters are released once the count drops to the OFF threshold instead
of below it, so that a limit of zero no longer leaves them waiting
forever.

The tracepoints now report bytes.

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/internal.h         |  2 +
 fs/nfs/nfstrace.h         | 30 +++++++--------
 fs/nfs/pagelist.c         |  4 ++
 fs/nfs/write.c            | 98 +++++++++++++++++++++++++++++++++--------------
 include/linux/nfs_fs_sb.h |  2 +-
 include/linux/nfs_xdr.h   |  2 +
 6 files changed, 94 insertions(+), 44 deletions(-)

diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 3c491c8a9c96..bf2a166ff2d7 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -643,6 +643,8 @@ int  nfs_show_stats(struct seq_file *, struct dentry *);
 int  nfs_reconfigure(struct fs_context *);
 
 /* write.c */
+void nfs_write_congestion_charge(struct nfs_pgio_header *hdr);
+void nfs_write_congestion_uncharge(struct nfs_pgio_header *hdr);
 extern void nfs_pageio_init_write(struct nfs_pageio_descriptor *pgio,
 			struct inode *inode, int ioflags, bool force_mds,
 			const struct nfs_pgio_completion_ops *compl_ops);
diff --git a/fs/nfs/nfstrace.h b/fs/nfs/nfstrace.h
index dc9851cd747d..47d50179d2d3 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -1091,15 +1091,15 @@ DEFINE_NFS_FOLIO_EVENT_DONE(nfs_writepages_done);
 DECLARE_EVENT_CLASS(nfs_write_congestion_event,
 		TP_PROTO(
 			const struct nfs_client *clp,
-			long inflight,
-			long limit
+			s64 inflight,
+			s64 limit
 		),
 
 		TP_ARGS(clp, inflight, limit),
 
 		TP_STRUCT__entry(
-			__field(long, inflight)
-			__field(long, limit)
+			__field(s64, inflight)
+			__field(s64, limit)
 			__string(dstaddr, clp->cl_hostname)
 			__field(bool, ds)
 		),
@@ -1112,7 +1112,7 @@ DECLARE_EVENT_CLASS(nfs_write_congestion_event,
 		),
 
 		TP_printk(
-			"dstaddr=%s%s inflight=%ld limit=%ld",
+			"dstaddr=%s%s inflight=%lld limit=%lld",
 			__get_str(dstaddr), __entry->ds ? " (DS)" : "",
 			__entry->inflight, __entry->limit
 		)
@@ -1122,8 +1122,8 @@ DECLARE_EVENT_CLASS(nfs_write_congestion_event,
 	DEFINE_EVENT(nfs_write_congestion_event, name, \
 			TP_PROTO( \
 				const struct nfs_client *clp, \
-				long inflight, \
-				long limit \
+				s64 inflight, \
+				s64 limit \
 			), \
 			TP_ARGS(clp, inflight, limit))
 
@@ -1159,8 +1159,8 @@ TRACE_EVENT(nfs_write_congestion_wait,
 			const struct nfs_client *clp,
 			const struct inode *inode,
 			const struct writeback_control *wbc,
-			long inflight,
-			long limit
+			s64 inflight,
+			s64 limit
 		),
 
 		TP_ARGS(clp, inode, wbc, inflight, limit),
@@ -1171,8 +1171,8 @@ TRACE_EVENT(nfs_write_congestion_wait,
 			__field(u64, fileid)
 			__field(int, sync_mode)
 			__field(unsigned int, wbc_flags)
-			__field(long, inflight)
-			__field(long, limit)
+			__field(s64, inflight)
+			__field(s64, limit)
 			__string(dstaddr, clp->cl_hostname)
 			__field(bool, ds)
 		),
@@ -1191,7 +1191,7 @@ TRACE_EVENT(nfs_write_congestion_wait,
 
 		TP_printk(
 			"fileid=%02x:%02x:%llu fhandle=0x%08x sync_mode=%s "
-			"wbc_flags=0x%x (%s) dstaddr=%s%s inflight=%ld limit=%ld",
+			"wbc_flags=0x%x (%s) dstaddr=%s%s inflight=%lld limit=%lld",
 			MAJOR(__entry->dev), MINOR(__entry->dev),
 			(unsigned long long)__entry->fileid,
 			__entry->fhandle,
@@ -1208,7 +1208,7 @@ TRACE_EVENT(nfs_write_congestion_wait_done,
 			const struct nfs_client *clp,
 			const struct inode *inode,
 			const struct writeback_control *wbc,
-			long inflight,
+			s64 inflight,
 			ktime_t start,
 			int error
 		),
@@ -1222,7 +1222,7 @@ TRACE_EVENT(nfs_write_congestion_wait_done,
 			__field(int, sync_mode)
 			__field(unsigned int, wbc_flags)
 			__field(int, error)
-			__field(long, inflight)
+			__field(s64, inflight)
 			__field(s64, elapsed)
 			__string(dstaddr, clp->cl_hostname)
 			__field(bool, ds)
@@ -1244,7 +1244,7 @@ TRACE_EVENT(nfs_write_congestion_wait_done,
 		TP_printk(
 			"error=%d fileid=%02x:%02x:%llu fhandle=0x%08x "
 			"sync_mode=%s wbc_flags=0x%x (%s) dstaddr=%s%s "
-			"inflight=%ld elapsed=%lldus",
+			"inflight=%lld elapsed=%lldus",
 			__entry->error,
 			MAJOR(__entry->dev), MINOR(__entry->dev),
 			(unsigned long long)__entry->fileid,
diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
index 88944a210bec..72dbb5adab08 100644
--- a/fs/nfs/pagelist.c
+++ b/fs/nfs/pagelist.c
@@ -712,6 +712,7 @@ static void nfs_pgio_data_destroy(struct nfs_pgio_header *hdr)
  */
 void nfs_pgio_header_free(struct nfs_pgio_header *hdr)
 {
+	nfs_write_congestion_uncharge(hdr);
 	nfs_pgio_data_destroy(hdr);
 	hdr->rw_ops->rw_free_header(hdr);
 }
@@ -809,6 +810,9 @@ int nfs_initiate_pgio(struct rpc_clnt *clnt, struct nfs_pgio_header *hdr,
 		hdr->args.count,
 		(unsigned long long)hdr->args.offset);
 
+	/* The hdr may be freed as soon as the I/O is started */
+	nfs_write_congestion_charge(hdr);
+
 	if (localio) {
 		int ret = nfs_local_doio(NFS_SERVER(hdr->inode)->nfs_client,
 					 localio, hdr, call_ops);
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 6fa16acc778d..fd67029efd45 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -275,61 +275,103 @@ static int wb_priority(struct writeback_control *wbc)
 
 /*
  * NFS congestion control
+ *
+ * Each nfs_client counts the bytes in WRITE RPCs it has outstanding. The
+ * count is charged when a WRITE is sent (nfs_initiate_pgio()) and
+ * uncharged when its header is freed. Above nfs_congestion_kb the client
+ * is marked congested, and buffered writers to it wait until the count
+ * drops back to three quarters of the limit.
  */
 
 int nfs_congestion_kb;
 
-#define NFS_CONGESTION_ON_THRESH 	(nfs_congestion_kb >> (PAGE_SHIFT-10))
-#define NFS_CONGESTION_OFF_THRESH	\
-	(NFS_CONGESTION_ON_THRESH - (NFS_CONGESTION_ON_THRESH >> 2))
+static s64 nfs_congestion_on_thresh(void)
+{
+	int kb = READ_ONCE(nfs_congestion_kb);
+
+	if (kb <= 0)
+		return 0;
+	return (s64)kb << 10;
+}
+
+static s64 nfs_congestion_off_thresh(void)
+{
+	s64 on = nfs_congestion_on_thresh();
+
+	return on - (on >> 2);
+}
 
 static bool nfs_write_congested(struct nfs_client *clp)
 {
 	return test_bit(NFS_WCONG_CONGESTED, &clp->cl_wcong.flags);
 }
 
-static long nfs_write_inflight(struct nfs_client *clp)
+static s64 nfs_write_inflight(struct nfs_client *clp)
 {
-	return atomic_long_read(&clp->cl_wcong.inflight);
+	return atomic64_read(&clp->cl_wcong.inflight);
 }
 
-static void nfs_folio_set_writeback(struct folio *folio)
+/**
+ * nfs_write_congestion_charge - account a WRITE against its target client
+ * @hdr: header of the WRITE about to be sent
+ *
+ * Charge the WRITE's byte count to the client it is sent to: the pNFS
+ * data server if there is one, otherwise the MDS. O_DIRECT writes are
+ * not charged, and neither is a header that has been charged already.
+ */
+void nfs_write_congestion_charge(struct nfs_pgio_header *hdr)
 {
-	struct nfs_client *clp = NFS_SERVER(folio->mapping->host)->nfs_client;
-	struct nfs_write_congestion *wcong = &clp->cl_wcong;
-	long writeback;
+	struct nfs_write_congestion *wcong;
+	struct nfs_client *clp;
+	s64 inflight, limit;
 
-	folio_start_writeback(folio);
-	writeback = atomic_long_add_return(folio_nr_pages(folio),
-					   &wcong->inflight);
-	if (writeback > NFS_CONGESTION_ON_THRESH &&
+	if (!(hdr->rw_mode & FMODE_WRITE) || hdr->dreq || hdr->wcong_clp ||
+	    !hdr->args.count)
+		return;
+
+	clp = hdr->ds_clp ?: NFS_SERVER(hdr->inode)->nfs_client;
+	refcount_inc(&clp->cl_count);
+	hdr->wcong_clp = clp;
+	hdr->wcong_bytes = hdr->args.count;
+
+	wcong = &clp->cl_wcong;
+	inflight = atomic64_add_return(hdr->wcong_bytes, &wcong->inflight);
+	limit = nfs_congestion_on_thresh();
+	if (inflight > limit &&
 	    !test_and_set_bit(NFS_WCONG_CONGESTED, &wcong->flags))
-		trace_nfs_write_congestion_on(clp, writeback,
-					      NFS_CONGESTION_ON_THRESH);
+		trace_nfs_write_congestion_on(clp, inflight, limit);
 }
 
-static void nfs_folio_end_writeback(struct folio *folio)
+/**
+ * nfs_write_congestion_uncharge - release the charge taken for a WRITE
+ * @hdr: header being freed
+ */
+void nfs_write_congestion_uncharge(struct nfs_pgio_header *hdr)
 {
-	struct nfs_client *clp = NFS_SERVER(folio->mapping->host)->nfs_client;
-	struct nfs_write_congestion *wcong = &clp->cl_wcong;
-	long nr_pages = folio_nr_pages(folio);
-	long writeback;
+	struct nfs_client *clp = hdr->wcong_clp;
+	struct nfs_write_congestion *wcong;
+	s64 inflight, limit;
 
-	folio_end_writeback_no_dropbehind(folio);
-	writeback = atomic_long_sub_return(nr_pages, &wcong->inflight);
-	if (writeback < NFS_CONGESTION_OFF_THRESH &&
+	if (!clp)
+		return;
+	hdr->wcong_clp = NULL;
+
+	wcong = &clp->cl_wcong;
+	inflight = atomic64_sub_return(hdr->wcong_bytes, &wcong->inflight);
+	limit = nfs_congestion_off_thresh();
+	if (inflight <= limit &&
 	    test_and_clear_bit(NFS_WCONG_CONGESTED, &wcong->flags)) {
-		trace_nfs_write_congestion_off(clp, writeback,
-					       NFS_CONGESTION_OFF_THRESH);
+		trace_nfs_write_congestion_off(clp, inflight, limit);
 		wake_up_all(&wcong->wait);
 	}
+	nfs_put_client(clp);
 }
 
 static void nfs_page_end_writeback(struct nfs_page *req)
 {
 	if (nfs_page_group_sync_on_bit(req, PG_WB_END)) {
 		nfs_unlock_request(req);
-		nfs_folio_end_writeback(nfs_page_to_folio(req));
+		folio_end_writeback_no_dropbehind(nfs_page_to_folio(req));
 	} else
 		nfs_unlock_request(req);
 }
@@ -620,7 +662,7 @@ static int nfs_do_writepage(struct folio *folio, struct writeback_control *wbc,
 		return PTR_ERR(req);
 
 	trace_nfs_do_writepage(req);
-	nfs_folio_set_writeback(folio);
+	folio_start_writeback(folio);
 	WARN_ON_ONCE(test_bit(PG_CLEAN, &req->wb_flags));
 
 	/* If there is a fatal error that covers this write, just exit */
@@ -691,7 +733,7 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 
 		trace_nfs_write_congestion_wait(clp, inode, wbc,
 						nfs_write_inflight(clp),
-						NFS_CONGESTION_OFF_THRESH);
+						nfs_congestion_off_thresh());
 		err = wait_event_killable(clp->cl_wcong.wait,
 					  !nfs_write_congested(clp));
 		trace_nfs_write_congestion_wait_done(clp, inode, wbc,
diff --git a/include/linux/nfs_fs_sb.h b/include/linux/nfs_fs_sb.h
index c46604f2f4f2..89aa08eae571 100644
--- a/include/linux/nfs_fs_sb.h
+++ b/include/linux/nfs_fs_sb.h
@@ -28,7 +28,7 @@ struct nfs41_impl_id;
  * a client, and all users of a pNFS data server, share one budget.
  */
 struct nfs_write_congestion {
-	atomic_long_t		inflight;	/* folios under writeback */
+	atomic64_t		inflight;	/* bytes in WRITE RPCs */
 	unsigned long		flags;
 #define NFS_WCONG_CONGESTED	0		/* writers should wait */
 	wait_queue_head_t	wait;		/* wait until congestion eases */
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index c0e29b4dfa62..4acf649aa122 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -1694,6 +1694,8 @@ struct nfs_pgio_header {
 	u32			ds_commit_idx;	/* ds index if ds_clp is set */
 	u32			pgio_mirror_idx;/* mirror index in pgio layer */
 	struct nfs4_deviceid_node *ds_dev;	/* device node ref held across the I/O */
+	struct nfs_client	*wcong_clp;	/* client charged for this WRITE */
+	unsigned int		wcong_bytes;	/* bytes charged to wcong_clp */
 };
 
 struct nfs_mds_commit_info {

-- 
2.56.1

