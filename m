Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998023;
	b=jsAOKC4I9E8i0WdC4lIE330LuhgEAIXfTNLWvU7/2XSNxeRW0lV3962wgB9XDg/qftyf
	 0C5hQLkC3u85HAOfwbOnXxQYuG6CRcBsB8a5ikVeLzAffhIn5zadYZhnwsvOIijqv1qCO
	 Qw8Z/hRXstdTUVtLtzSoqPEqBGhfB5q9gW4qglFxLLs1l0tPy9FsDFNZyrqSIVuj+y/m6
	 klON8tOX3gH0q5ZeU1AASKsAxVKjwJ2xNZCrGosQVUUzT7EEt2ENkf5Qf1YUfV/aG2gZe
	 kmiw/x+LpalJDKwlRKb29oaPXa0PhaGf8EWPd6kaAD0hnaE802/0FToZCHeqIjW1hsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998023;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=B7nEEfCS0UM7ttDN8WfJt/3ghMwuoHublcR55+fUoa4=;
	b=t70fDvmJVzmqbE8kFMLOa8qKO9HSeY66ro8TY7bxcOd03D6shdYL33RXSeBNBFIHNVn6
	 H99iOaVjvDTlKLzxay7kAq0PUs4oHhU1xFfynErTGlRWXne2GZH0i1OaAzGEw790oAEnT
	 /dmU2DSqUNNqPIV+vFZBg7o2oYwKUHUYi60Qj/ij2dCkrtkMFUqmTSDVuv+YA/seAjCgm
	 39VzAAKpjQlkpMbFEOT3bGJtSQcmam6A9Oy/f3t0Eg3mAF1k8RV11Pv8m/iouy/Fo4SXU
	 WhzdrePqMrPNry4QylfMwDWv8SM03cpDlXAbT6ifXwQZ7d3LbrigYmZAztltsIezF6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIEf7Izj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCF7606A685;
	Fri, 11 Dec 2026 14:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIEf7Izj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399661F00A1C;
	Fri, 11 Dec 2026 14:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998023;
	bh=B7nEEfCS0UM7ttDN8WfJt/3ghMwuoHublcR55+fUoa4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BIEf7IzjJQ322GhgfiuNs7RAMJekKoUDyhYn+c8W15DMJpSDYig74wE2NCiYLF9UM
	 2a5zzjbfQSv34wvBDXaq/T1GIBiZHTqX0QzXS0vhPdf0BbOv9kY5wtr3XS78Bpl4Vv
	 B1jlSq6KtxoH+wTCikRYM2ryiPP+GStFQe7bVhia4qyrSkq8npR390Kh7kELx4ffNH
	 b6QDD1MqrPZuZ/VJsVu/tpPeoA37CKpOsih/wADLLH0ORyAPqNQbvPyI1hGEbFCyJL
	 Bl64KWzM9ScvhkMa7n6fLAZOpHJoS331/Auw7nNPoZ5pyK2GubEr7XTNFjotheI2y6
	 zd55bSP6m7x4Q==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:12 -0500
Subject: [PATCH v2 06/23] NFS: charge write congestion at RPC submission,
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
Message-Id: <20261211-nfs-write-congestion-v2-6-decc926ca54e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12188; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=F5ZQKdr82jtRMkJrPqOKV5RdCrc0dLLsmZ/9cKeBKBw=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN7pvuY56GeIzGd0JQ65fnji5KfXp0f5zFNt
 H6GLvuq+pyJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDewAKCRAADmhBGVaC
 FZjpEAC/IqjazqHf68Cu6FySBE3bJ1xFyriukd5eUDRiExTVbCRQ/bHjv2t+hIosZ2Q2Zlbf3A/
 OI5VRa/tF4qUp08MLRDEllbHdC1BKFmdA6ncpGXNRBlDiePHsLzQqnvjxwBShshe747qKZPjINE
 DyRdwcnkjzhb7sMMBJMC3rlok0KXvz9prCpEoi+IwQ/KXFDIiTDVlz1gNo+4kg4eizOjgaAY2IE
 FveJA3mAkJvAE8jIBvbmxvTKXx1qEijnOlGvC/3Mk6P8ItTDa0SAUFwr+L4QoF43QD5ZloMgVdZ
 ybev05I/OzqZI8v/QLnl7cHeC9Wb1S+2lXHZoBUV9W4JMYpzAsCHixz1dPutc2jfyKNVJY+1RWQ
 bM7Bmd/4GH+nYcs3GyqR0b1sJl9EbBU1PZIXmLAdGgrhwZqKR/6MxwZl4m0vcI1PxwdcGEF1i2p
 a9c/mazCFu4QCWgG8p7buAJsOXYEgYZIGdmLfM5zVHOV/LQ6E/onxc8yw/XUagG3wH481vjqjVU
 SG0SXadaZARBd7kx+yGQ6RJssQFIWwALSb/wEr1BDxDKyHJUhnMoCVnnJ3GrXTH+7LkYF6ZaWUy
 pHv5TaPkQfynX9ef0jJAW6vlnZopJx1j5hTZxXHEPgpV5e92H40CrwOS7faK1LJOk4SboUnxoc5
 O6GvmQ1PVGo6iyw==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Write congestion is accounted per folio: the count goes up in
nfs_do_writepage() when the folio is marked for writeback and down
when writeback ends. That has three problems.

First, the count goes up before the request is sent. Requests queued
in a pageio descriptor are counted even though they are not in flight,
so throttling inside the writeback loop is not safe: N writers whose
queued requests together exceed the OFF threshold could all wait and
never be woken.

Second, the thresholds are in pages but the count is in folios, and
regular files use large folios. The effective limit is loose by up to
the folio size.

Third, all of it is charged to the MDS (NFS_SERVER(inode)->nfs_client)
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

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/internal.h         |  2 +
 fs/nfs/nfstrace.h         | 14 +++----
 fs/nfs/pagelist.c         |  4 ++
 fs/nfs/write.c            | 96 ++++++++++++++++++++++++++++++++++-------------
 include/linux/nfs_fs_sb.h |  2 +-
 include/linux/nfs_xdr.h   |  2 +
 6 files changed, 86 insertions(+), 34 deletions(-)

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
index b49f75b615be..f002fc7e2518 100644
--- a/fs/nfs/nfstrace.h
+++ b/fs/nfs/nfstrace.h
@@ -1090,15 +1090,15 @@ DEFINE_NFS_FOLIO_EVENT_DONE(nfs_writepages_done);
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
@@ -1111,7 +1111,7 @@ DECLARE_EVENT_CLASS(nfs_write_congestion_event,
 		),
 
 		TP_printk(
-			"dstaddr=%s%s inflight=%ld limit=%ld",
+			"dstaddr=%s%s inflight=%lld limit=%lld",
 			__get_str(dstaddr), __entry->ds ? " (DS)" : "",
 			__entry->inflight, __entry->limit
 		)
@@ -1121,8 +1121,8 @@ DECLARE_EVENT_CLASS(nfs_write_congestion_event,
 	DEFINE_EVENT(nfs_write_congestion_event, name, \
 			TP_PROTO( \
 				const struct nfs_client *clp, \
-				long inflight, \
-				long limit \
+				s64 inflight, \
+				s64 limit \
 			), \
 			TP_ARGS(clp, inflight, limit))
 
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
index 475742f2afbb..dd0cf9eb1306 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -275,59 +275,103 @@ static int wb_priority(struct writeback_control *wbc)
 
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
-	writeback = atomic_long_inc_return(&wcong->inflight);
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
-	long writeback;
+	struct nfs_client *clp = hdr->wcong_clp;
+	struct nfs_write_congestion *wcong;
+	s64 inflight, limit;
 
-	folio_end_writeback_no_dropbehind(folio);
-	writeback = atomic_long_dec_return(&wcong->inflight);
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
@@ -618,7 +662,7 @@ static int nfs_do_writepage(struct folio *folio, struct writeback_control *wbc,
 		return PTR_ERR(req);
 
 	trace_nfs_do_writepage(req);
-	nfs_folio_set_writeback(folio);
+	folio_start_writeback(folio);
 	WARN_ON_ONCE(test_bit(PG_CLEAN, &req->wb_flags));
 
 	/* If there is a fatal error that covers this write, just exit */
@@ -686,7 +730,7 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 	/* Wait with writeback until write congestion eases */
 	if (wbc->sync_mode == WB_SYNC_NONE && nfs_write_congested(clp)) {
 		trace_nfs_write_congestion_wait(clp, nfs_write_inflight(clp),
-						NFS_CONGESTION_OFF_THRESH);
+						nfs_congestion_off_thresh());
 		err = wait_event_killable(clp->cl_wcong.wait,
 					  !nfs_write_congested(clp));
 		if (err)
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

