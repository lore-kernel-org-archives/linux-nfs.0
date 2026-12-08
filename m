Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745901;
	b=ufoHYGgnOs/XGqXa3lr8Nntfor9euy2gfIQJR3BpNWoi95yT81Z3pjhCvaNsNm9yH9ae
	 0DiLpx6t+HKZDoWcarMfJ+DE8pb2970QbdM+AQeYuO6+P1khphEKlqITUq2JWfUuUQLTI
	 vgx+dwYUVugUUHMX3PpWzxFYS6qK7c77isHDR1w8UgYdZDQkSlzNR381mYdNCBws8AfFU
	 Myep50pbcPyHJaqpny2D/BYSQqEGCi9hYOzO46+eP9c+ef1Y2TdZSnLVYAzaDq57Cln2Y
	 m8RXD8bEa83n78xYgOdXp+AqW4xLciYnMcqQvPf3f/aDOtRkZCstivDjfihkNdZRjow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iPhg3zioCQ/7+84cId34jsUzPAbAg5yQRAfKbrqWrvE=;
	b=ZElZozVzWKrygKuFGw5vThjSBlOenjbNi98k1i4/ZLOwVhO7wmous3PKvUBRNdpqi3AK
	 +IvcDF5LhKUa57hDJPaWqKxBRKuD8LNuz9IiGHTpdc24JoxxfITfCkeHSNx2z/UQx2nrG
	 EDdQ8eAJunHwgd6lMMOOuZdtVQqTp/8mW6s7o+ozqgFr5GZYhBGGvV9TYqxvqphxEaCXo
	 v2JsEO7lgQ9Awmut3vSY8eUrCS9ocYSEbsOZIy2A7BlzfD7jICwYHb0QEXjGuGweBkT48
	 rWhEuwk067BZSqtu3VSPqOwesftaWSoNYALwyIMQJjPd/7ycIxGfF/YwXKOvLrdorHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=MZgFnc1s;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863DB606A334
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 16:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863DB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=MZgFnc1s
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8451a619da7so6256a34.1
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 08:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796745900; x=1797350700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iPhg3zioCQ/7+84cId34jsUzPAbAg5yQRAfKbrqWrvE=;
        b=MZgFnc1sm+tzNpSdbgoIkQ4bZQm8a1EvFp7ecx9gu4CAYuuiL2oebqjiYLNauFO6+j
         khjSMy1P9H8e+laoQePem0KxALJG7OYfQ73KJpGJ1UB+ORxPV0s59rVEUgh4GZGS72NY
         aKA8doTRGNThELZ8a8G46j/nGbhLPrRmNJul02FSFpOvVtp0d4YpFQsS/kn9x8zSLQg8
         C8RkKyrvS1lc+HbG/uQzjsHC4p/sZ6VpHwPZsTecF88Cpluq+8jk+F5VXOFob3+5jbUt
         zTxzv8x7wNDgVp8prTx1C0wZGe4YK1P07MM+3Q3ZwtNH9/Dm2JJeXsUIupBv/HQ4WbI9
         0/zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745900; x=1797350700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iPhg3zioCQ/7+84cId34jsUzPAbAg5yQRAfKbrqWrvE=;
        b=Uo+jO1Y6aQs7+Y5hRxwIDYuWf9gpX1WgDzpMvlOCaiA9Q6g+7/FwTWGWxVJavU2CCN
         JjDzPuoaI1cRdwo4QdcW/ufZals+5OGVYQdSggIRYU5s83+UJ2uwpg1nTA3dzoj7eln+
         kNF/H/0NiHvO2jvHMMjXC7swvlwSxdey9FKGuX5Se7/BuhcX6dEl2feqq1KX8TRrXtCg
         ZKiPFG0OpuFaTo+DzGFRQxEKCiYfo1eGJKxAaiYpCO55GeZI4Zei7NoGrcOf5nH+JV9B
         XSeUpIPTh4bZr0+PxfgcrKa+7YjT6b+xRFghHdiVNWp4xdY9sgEYG35KRcV+CKnJoJko
         hHKQ==
X-Forwarded-Encrypted: i=1; AL+hErEKM3Zgc/jFnjkWsB+FSho2xXb2oOwIiGQ3l1nXcZDBuj2k0qz53G6AOmO35emP5Zl9klDEEAVGmlc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wzYKEhr5btULdy0tyx8fjywN+ZHiEA7K2OEJZiIlxXvIdxgn9
	+/r3k9guHmF4ojJzs8s7XrLdLhiE+DrjXP1HE4Qz8G3W2lUaYXVgIMTnlIcvWviqRBA=
X-Gm-Gg: AZFdTZc1LIGeVOXPU7zQHBAKSdWVKyF/+TQOJI82G2gknUO38V8YH1OTtZqA0BT7t19
	yJ5LQ6wUXQnG/gsScIS4ddi/RIMHZJnhi5yu8fHPPxUgAQK7I4Y+XZj9I2B+BjKK5iqapFbhRa3
	tN5gmwlQTe3gtuatifizxK8ETBAKHwQS7QWWFtUbbqXNmATrCEzfRhETYDn4P5pC434o+prja/E
	7Geh+uS/SCN3OM7V2E0W9/g1EqmWuxvwYqFrQyE5gWju1SYUYGMa/eH2yxU/2hRkjVw2a1+L2M3
	b2UdSv5Utano6JLYmUrwRCq56knifqUkWhdTCxzdZDEMO0U+NxnUj0hqTZsbHdZPL2p3eGK36/o
	lht9sNPvqsyA0thJ0dInbP8kGbyJ2AN17tss2XNdbTnpIOnrFOfd2dbJ4Lcb1xsda1MC2sEpqcH
	PXixyl6mXApmv0WQ8fqaSBeFjvA8QB6MR6QbZyj5H3KmolM1ArxDbNsyKS43p46ocKWJS25gyhW
	AzaxsygWy45aDInLfoSFlS3jqM7Ghy0Nod604FaDDeuwUBp6hDW03zdFkHTx2tdpFSc8Us3kT2p
	85AHO13N7BtjSsF8cSqDEwa1n85IAXfowxPd+rqO6vDLtAyXhlIvP8XCCZKFuCiwXECGcsUi
X-Received: by 2002:a05:6830:2644:b0:862:9ccf:2905 with SMTP id 46e09a7af769-863f89d0841mr12690180a34.24.1796745899949;
        Tue, 08 Dec 2026 08:04:59 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm14744034a34.23.2026.12.08.08.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:04:59 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 3/4] pNFS/flexfiles: use the MDS when the server has no layout to give
Date: Tue,  8 Dec 2026 11:04:53 -0500
Message-ID: <fb8118d4e07eb5ca2cdbaed3abe99a09fef4b2fc.1796743872.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796743872.git.bcodding@hammerspace.com>
References: <cover.1796743872.git.bcodding@hammerspace.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Benjamin Coddington <bcodding@hammerspace.com>

When LAYOUTGET fails with NFS4ERR_LAYOUTUNAVAILABLE, or with
NFS4ERR_TOOSMALL after the retry at the session's maximum reply size,
pnfs_update_layout() sets the layout's fail bit for that iomode and
returns no layout without sending another LAYOUTGET for the next 120
seconds.  If the file's layouts carried FF_FLAGS_NO_IO_THRU_MDS, reads
and writes wait for a layout the whole time, and then send a LAYOUTGET
that can fail the same way.  On a hard mount that repeats for as long
as the server keeps answering that way.

RFC 8435 says that after NFS4ERR_LAYOUTUNAVAILABLE "the I/O is to go to
the metadata server" (section 5.1.1), and that FF_FLAGS_NO_IO_THRU_MDS
is a hint (section 5.1.2).  Send the I/O through the MDS while the fail
bit is set, in ff_layout_inode_no_fallback_to_mds(), which reads,
writes and the resend after a data server error share.  This also lets
a server deal with a data server the client can't use: the client
reports the failure with LAYOUTERROR (or in LAYOUTRETURN) and returns
the layout, and the server can answer the next LAYOUTGET with
NFS4ERR_LAYOUTUNAVAILABLE.

Fixes: 2f007ba074ad ("pNFS/flexfiles: don't read through MDS when previous layout forbid it")
Fixes: 1d62e659c0bf ("NFSv4/flexfiles: honor FF_FLAGS_NO_IO_THRU_MDS in pg_get_mirror_count_write")
Fixes: ec906cf7bee6 ("pNFS/flexfiles: don't reset to MDS for v4 error when previous layout forbid it")
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/flexfilelayout/flexfilelayout.c | 40 +++++++++++++++-----------
 fs/nfs/internal.h                      |  6 ++--
 fs/nfs/pnfs.c                          | 22 ++++++++++++++
 fs/nfs/pnfs.h                          |  1 +
 4 files changed, 50 insertions(+), 19 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index dfd7ad44933a..6833da9267de 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -997,10 +997,14 @@ static bool ff_layout_pg_retry_wait(struct nfs_pageio_descriptor *pgio)
 
 /*
  * Returns true if the inode's layouts forbid I/O through the MDS.
+ * FF_FLAGS_NO_IO_THRU_MDS is a hint (RFC 8435, section 5.1.2), so set it
+ * aside while a failed LAYOUTGET for @iomode (NFS4ERR_LAYOUTUNAVAILABLE or
+ * NFS4ERR_TOOSMALL) keeps pnfs_update_layout() from sending another.
  */
 static bool ff_layout_inode_no_fallback_to_mds(struct inode *inode, u32 iomode)
 {
-	return nfs_no_io_thru_mds(inode);
+	return nfs_no_io_thru_mds(inode) &&
+	       !pnfs_layout_get_failed(inode, iomode);
 }
 
 /*
@@ -1151,13 +1155,12 @@ ff_layout_pg_init_read(struct nfs_pageio_descriptor *pgio,
 	}
 	/*
 	 * No segment, and no error to report either: pnfs_update_layout()
-	 * simply has nothing to give (NFS_LAYOUT_BULK_RECALL, a failed
-	 * pnfs_layout_io_test, blocked LAYOUTGETs, a layout being
-	 * returned).  If the server forbids reading this file through the
-	 * MDS there is no fallback to take, so wait for a layout on the
-	 * same terms as the -EAGAIN above.  The layout hdr that carried
-	 * FF_FLAGS_NO_IO_THRU_MDS may itself be gone by now, which is why
-	 * the flag is kept on the inode.
+	 * simply has nothing to give (NFS_LAYOUT_BULK_RECALL, blocked
+	 * LAYOUTGETs, a layout being returned).  If the server forbids
+	 * reading this file through the MDS there is no fallback to take,
+	 * so wait for a layout on the same terms as the -EAGAIN above.  The
+	 * layout hdr that carried FF_FLAGS_NO_IO_THRU_MDS may itself be
+	 * gone by now, which is why the flag is kept on the inode.
 	 */
 	if (!ff_layout_inode_no_fallback_to_mds(pgio->pg_inode, IOMODE_READ))
 		goto out_mds;
@@ -1453,7 +1456,8 @@ static int ff_layout_async_handle_error_v4(struct rpc_task *task,
 					   struct nfs4_state *state,
 					   struct nfs_client *clp,
 					   struct pnfs_layout_segment *lseg,
-					   struct nfs4_deviceid_node *devid)
+					   struct nfs4_deviceid_node *devid,
+					   u32 iomode)
 {
 	struct pnfs_layout_hdr *lo = lseg->pls_layout;
 	struct inode *inode = lo->plh_inode;
@@ -1542,8 +1546,9 @@ static int ff_layout_async_handle_error_v4(struct rpc_task *task,
 		return -NFS4ERR_RESET_TO_PNFS;
 reset:
 	/*
-	 * FF_FLAGS_NO_IO_THRU_MDS: never resend through the MDS.  The
-	 * caller would do so with force_mds set (ff_layout_reset_read(),
+	 * FF_FLAGS_NO_IO_THRU_MDS: don't resend through the MDS (see
+	 * ff_layout_inode_no_fallback_to_mds()).  The caller would do so
+	 * with force_mds set (ff_layout_reset_read(),
 	 * ff_layout_reset_write(hdr, false) -> pnfs_*_done_resend_to_mds()),
 	 * which builds a descriptor out of the plain MDS page ops and so
 	 * consults no layout at all -- this is the last point at which the
@@ -1553,7 +1558,7 @@ static int ff_layout_async_handle_error_v4(struct rpc_task *task,
 	 * pnfs_destroy_layout().  Having done so they can no longer ask the
 	 * layout hdr about the flag, hence the inode.
 	 */
-	if (nfs_no_io_thru_mds(inode)) {
+	if (ff_layout_inode_no_fallback_to_mds(inode, iomode)) {
 		dprintk("%s Retry through pNFS, no MDS fallback. Error %d\n",
 			__func__, task->tk_status);
 		return -NFS4ERR_RESET_TO_PNFS;
@@ -1638,7 +1643,8 @@ static int ff_layout_async_handle_error(struct rpc_task *task,
 					struct nfs4_state *state,
 					struct nfs_client *clp,
 					struct pnfs_layout_segment *lseg,
-					struct nfs4_deviceid_node *devid)
+					struct nfs4_deviceid_node *devid,
+					u32 iomode)
 {
 	int vers = clp->cl_nfs_mod->rpc_vers->number;
 
@@ -1658,7 +1664,7 @@ static int ff_layout_async_handle_error(struct rpc_task *task,
 						       lseg, devid);
 	case 4:
 		return ff_layout_async_handle_error_v4(task, op_status, state,
-						       clp, lseg, devid);
+						       clp, lseg, devid, iomode);
 	default:
 		/* should never happen */
 		WARN_ON_ONCE(1);
@@ -1792,7 +1798,7 @@ static int ff_layout_read_done_cb(struct rpc_task *task,
 	err = ff_layout_async_handle_error(task, hdr->res.op_status,
 					   hdr->args.context->state,
 					   hdr->ds_clp, hdr->lseg,
-					   hdr->ds_dev);
+					   hdr->ds_dev, IOMODE_READ);
 
 	trace_nfs4_pnfs_read(hdr, err);
 	clear_bit(NFS_IOHDR_RESEND_PNFS, &hdr->flags);
@@ -2002,7 +2008,7 @@ static int ff_layout_write_done_cb(struct rpc_task *task,
 	err = ff_layout_async_handle_error(task, hdr->res.op_status,
 					   hdr->args.context->state,
 					   hdr->ds_clp, hdr->lseg,
-					   hdr->ds_dev);
+					   hdr->ds_dev, IOMODE_RW);
 
 	trace_nfs4_pnfs_write(hdr, err);
 	clear_bit(NFS_IOHDR_RESEND_PNFS, &hdr->flags);
@@ -2053,7 +2059,7 @@ static int ff_layout_commit_done_cb(struct rpc_task *task,
 
 	err = ff_layout_async_handle_error(task, data->res.op_status,
 					   NULL, data->ds_clp, data->lseg,
-					   data->ds_dev);
+					   data->ds_dev, IOMODE_RW);
 
 	trace_nfs4_pnfs_commit_ds(data, err);
 	switch (err) {
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 208c83cc1d99..ee79d522de9a 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -558,8 +558,10 @@ static inline bool nfs_file_io_is_buffered(struct nfs_inode *nfsi)
  * mdsthreshold hint must not be acted on for such a file, since the only
  * thing pnfs_within_mdsthreshold() can ask for is the one thing the
  * layout forbids.  Flexfiles also retries reads and writes that have no
- * layout segment instead of sending them through the MDS.  Servers are
- * assumed to be consistent in their no-fallback policy per file.
+ * layout segment instead of sending them through the MDS, unless a
+ * LAYOUTGET for that iomode has failed with NFS4ERR_LAYOUTUNAVAILABLE or
+ * NFS4ERR_TOOSMALL.  Servers are assumed to be consistent in their
+ * no-fallback policy per file.
  */
 #define NFS_INO_NO_IO_THRU_MDS	(30)
 
diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index d537138c1492..58fafcb29e8a 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -586,6 +586,28 @@ pnfs_layout_io_test_failed(struct pnfs_layout_hdr *lo, u32 iomode)
 	return true;
 }
 
+/*
+ * Returns true if a LAYOUTGET for @iomode failed with an error, such as
+ * NFS4ERR_LAYOUTUNAVAILABLE, in the last PNFS_LAYOUTGET_RETRY_TIMEOUT.
+ * pnfs_layout_io_test_failed() clears an expired fail bit only when
+ * pnfs_update_layout() gets that far, so check the time here too.
+ */
+bool pnfs_layout_get_failed(struct inode *inode, u32 iomode)
+{
+	struct pnfs_layout_hdr *lo;
+	unsigned long now = jiffies;
+	bool ret = false;
+
+	spin_lock(&inode->i_lock);
+	lo = NFS_I(inode)->layout;
+	if (lo && test_bit(pnfs_iomode_to_fail_bit(iomode), &lo->plh_flags))
+		ret = time_in_range(lo->plh_retry_timestamp,
+				    now - PNFS_LAYOUTGET_RETRY_TIMEOUT, now);
+	spin_unlock(&inode->i_lock);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(pnfs_layout_get_failed);
+
 static void
 pnfs_init_lseg(struct pnfs_layout_hdr *lo, struct pnfs_layout_segment *lseg,
 		const struct pnfs_layout_range *range,
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index 94bf24eaa0dc..bb66c637d287 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -308,6 +308,7 @@ int pnfs_generic_pg_writepages(struct nfs_pageio_descriptor *desc);
 size_t pnfs_generic_pg_test(struct nfs_pageio_descriptor *pgio,
 			    struct nfs_page *prev, struct nfs_page *req);
 void pnfs_set_lo_fail(struct pnfs_layout_segment *lseg);
+bool pnfs_layout_get_failed(struct inode *inode, u32 iomode);
 struct pnfs_layout_segment *pnfs_layout_process(struct nfs4_layoutget *lgp);
 void pnfs_layoutget_free(struct nfs4_layoutget *lgp);
 void pnfs_free_lseg_list(struct list_head *tmp_list);
-- 
2.53.0

