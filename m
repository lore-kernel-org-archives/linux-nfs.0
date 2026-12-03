Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306238;
	b=cEvEF2D3ULg6D6/jWXhSyl9aGQVdGVzlrLv7v/XMr0q+lXxz36wiN0E7rGX1Ixqw6TvI
	 unEFHIbV/kjNi7LEtsgL3VVLEZWl3gjwLFVLvgUVafafmAhSbKsgngHEe+KunbcvzNFFQ
	 gS1bYTJ++MJiTKBdjqccftjDM33Uahk4VDgBFjXMr1PPTQb1XuT42gk9d3Ftq++jmclB1
	 spk97qYy6rvMWL3UWWlbFO3K857pS/CiWXVO6MNmeQvrb1Ge0B7CPK53Yw4VVcYT03iAR
	 yLf6dnXJ7R09gb7VpBFzJa91Lwzw9tMg2Htxlpgd9uN9pDYV6Otd+b35FpYcxTWhzRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8aGb2Zhvdx2W/fEJ4uad0z1v86zJ8X+lijvMJVBmGXg=;
	b=KWcp0RQOY4hBxkgfMgPq9+5uIAhgUktBgaCK/PuzlNCB/n15Iy9I/22p69vzjCPYTuIY
	 dtBosyApX/NYHz/9sumLzEB+qJw06L2BYruzwwTrlC3v2RBgMrctei+yEUkADaWCGbN2i
	 kbvPUW+63i6epMBVe5cSfHRbamhdOGmjs4Rmg7OzJjYz+r/ryTIcgKaM2FLI4v3cqB+w0
	 IzFTLemZYWoO2k4JZoqoxgercZ8ES48Qm3CwmmUsjTHR8K6VgcvqZSOrlqZ2kkuodaa89
	 tRxOcyhThxH9Z2E9V8WkIXxykeke19g566m4wXwf2oln+v0bmtTdxqRhDI0HCqfveLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b="gJzZf/+v";
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9E8606A335
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 13:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9E8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=gJzZf/+v
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57f16997391so74326b6e.1
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 05:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796306237; x=1796911037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8aGb2Zhvdx2W/fEJ4uad0z1v86zJ8X+lijvMJVBmGXg=;
        b=gJzZf/+vwUSfXoxSFhl86FFcss+XgIY4H0yV/Sy5J7vvMBjmJV/W1rsYslcH8IlEE3
         FJB+ngG1gs1SxR/B1+x4IPeKIfkjKOzF2r2DZkoGTrkzpbYcccdbwWCXPb6i2Vn+ah2n
         jEZjo3a4BFLEbe0Vr/K/3uWVR8caJaRJCStXLaT+ruUKaLc9Zs3y/CqnEbdi2T/sq6NY
         7SKZHo4IHlIq3X+OveTaF+abNfwFgGDQvvsCHVWLOxe5uJ2PdwNYUKOUcWNyGjc198G0
         fDt99M5BzQ5l0rezVM1iyACrd+WyXJP9SL9O6y+pjLtFU/FGh3Y5Iv86EuExFw27qrSK
         qhiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306237; x=1796911037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8aGb2Zhvdx2W/fEJ4uad0z1v86zJ8X+lijvMJVBmGXg=;
        b=OPOaqoqxnSwxy0Gag7B6foXfNeivQp9b1rUJzPypwLinmrJu3fGjLQwM5ATCmmmfqd
         cMpcxDPnNWSEEDI2DRThCf/cQMj2d1mb9fKZIkMeShQXbtKHfYqdLaTM6oKy4GgfSYeR
         ZVV+i7E61FT6mynjvII3ESSlHsJW/Msn27WQVrXhn3pEuOWvyUe9ggX/9+LCHVxps1Wv
         QLJxgb2n4gCbly+fES4RvTWtM24Jv9Uos/vUymRSZbuajC4fFoMQRZ/rMRbvm4UUUnM+
         ZfF5NTmvyxqcCGfgqrHppX7TlWRDlDAIX4XUamBEaw7lmpnz6NYlh4xPzh80cIoUdEKu
         eZCg==
X-Forwarded-Encrypted: i=1; AL+hErFRhRsBCMtwxBWuQNtrW4smfJDStjJ02HeY1i/D0Fyevvncl45oovOdBJ6mmKkYuIz6v628zK5iors=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BnM4H4JB2ot51dSMuS8PtsqsWkPyPEDqTdQxl2ry4bJPEKtPu
	OxVWzeE8Z/gjTbNsQSrN8eomzx4N070wvR8rtVTf4z7tO80kzc5FS3cdEMTBuZNqbt/XZx5U7Mk
	kD4vx
X-Gm-Gg: AZFdTZc33ew6XjQEQPcFiNsf9mZ6drkDqjAsAGMGVNYYa2+ujMgKOX6hStRaDeZunqq
	TQlR/hj2XInEbw8+zcF7lufVDR/SPAc2gs2t0xcASlsizXcbcNmbtAvSFbG6Dq5h5zsl2jAYTVw
	xZFUa6+MAKlnr2AW05L3giNxdba6ZcsbrMm6dxcju0gY1xh5nvdLzSXdIMREC+/bUeInd/OzMXq
	WPEcszyJ9TWkolm9BiKs0QISg6YuuapLr2pStHcFSO+660aFOsUVSzdh1uf/Qna5Bh20SBx3fo6
	ZiTFDSUmwGBqkkOZBjjnK6UHsH51vC9qCzb2LGkQnugmy0uO8BxQ5tYQIa+nMLbCrt8zyjMfAoH
	iPvRTQHLD2L/bUlDa/18ERBX4rZlRLrcb5Bqj+6Fz/qLNQl9N24buSg/++yqcQLolf4C/DCpKMA
	6Cpz3P1ON/IHu3Zb3VdxjHU2kBV5iftAoZ+DBLjMvUFRuoJHfRRPL8BaRhmZbl0vtBwZWu7w/Gt
	radZAVBTaqBV34hXaaX0fFCeGtcGcPUZEJrskFyGRR4kY4P6Grf3AXiQ1zq0FIeBhoHFdkzPzHv
	T5jOneHVF/fAbh/0HqnMs556IKuusDl9h5vCoKn+NuaA4yM4wa9luUR6PP1DaVi5bl0U5GfO
X-Received: by 2002:a05:6809:349:10b0:57e:cf09:f756 with SMTP id 5614622812f47-57ecf09f811mr8973136b6e.27.1796306236640;
        Thu, 03 Dec 2026 05:57:16 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a350548ffsm30973955b6e.11.2026.12.03.05.57.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:57:16 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v4 08/11] pNFS: don't keep a layout in use from an idle pageio descriptor
Date: Thu,  3 Dec 2026 08:57:03 -0500
Message-ID: <98ecd9b180478b27ea74afb1e43f8c54201dce19.1796306148.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796306148.git.bcodding@hammerspace.com>
References: <cover.1796306148.git.bcodding@hammerspace.com>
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

A pageio descriptor keeps a reference on its layout segment from pg_init
until pg_cleanup, or until the next pg_init finds the segment invalid.  In
between it may have no I/O on the wire and be blocked: on a folio lock in
writeback, or in a page fault on the user buffer of an O_DIRECT write.  A
recall of the layout can't complete until the descriptor lets go, and what
the descriptor waits for may itself be waiting for a new layout.

Make the descriptor hold its segment instead.  When it sends I/O,
pnfs_generic_pg_readpages() and pnfs_generic_pg_writepages() take the
reference that the I/O keeps until it completes.

If the segment has been invalidated since pg_init, the requests are
coalesced again, so that pg_init gets another segment and they are sent in
the same pass.  Mirrored and O_DIRECT writes are handed to reschedule_io
instead, as they are when the flexfiles driver refuses to send them on an
invalid segment: pg_init replaces the segment for every mirror, and an
O_DIRECT request that pg_init refuses isn't sent again.

pnfs_pgio_update_layout() replaces the open-coded calls to
pnfs_update_layout() that set pg_lseg.  The files layout driver keeps its
own wrapper, which now returns a held segment.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/filelayout/filelayout.c         |   2 +-
 fs/nfs/flexfilelayout/flexfilelayout.c |  33 ++----
 fs/nfs/pnfs.c                          | 139 ++++++++++++++++++++-----
 fs/nfs/pnfs.h                          |   5 +
 4 files changed, 126 insertions(+), 53 deletions(-)

diff --git a/fs/nfs/filelayout/filelayout.c b/fs/nfs/filelayout/filelayout.c
index 53808e42546a..4b466c57d75d 100644
--- a/fs/nfs/filelayout/filelayout.c
+++ b/fs/nfs/filelayout/filelayout.c
@@ -863,7 +863,7 @@ fl_pnfs_update_layout(struct inode *ino,
 		lseg = NULL;
 	}
 out:
-	return lseg;
+	return pnfs_lseg_ref_to_hold(lseg);
 }
 
 static void
diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 309f50b29ccd..0c5004ec1c3b 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -1004,15 +1004,10 @@ ff_layout_pg_get_read(struct nfs_pageio_descriptor *pgio,
 		      struct nfs_page *req,
 		      bool strict_iomode)
 {
-	pnfs_put_lseg(pgio->pg_lseg);
-	pgio->pg_lseg =
-		pnfs_update_layout(pgio->pg_inode, nfs_req_openctx(req),
-				   req_offset(req), req->wb_bytes, IOMODE_READ,
-				   strict_iomode, nfs_io_gfp_mask());
-	if (IS_ERR(pgio->pg_lseg)) {
-		pgio->pg_error = PTR_ERR(pgio->pg_lseg);
-		pgio->pg_lseg = NULL;
-	}
+	pnfs_lseg_release(pgio->pg_lseg);
+	pgio->pg_lseg = NULL;
+	pnfs_pgio_update_layout(pgio, req, req->wb_bytes, IOMODE_READ,
+				strict_iomode);
 }
 
 static bool
@@ -1179,15 +1174,9 @@ ff_layout_pg_init_write(struct nfs_pageio_descriptor *pgio,
 retry:
 	pnfs_generic_pg_check_layout(pgio, req);
 	if (!pgio->pg_lseg) {
-		pgio->pg_lseg =
-			pnfs_update_layout(pgio->pg_inode, nfs_req_openctx(req),
-					   req_offset(req), req->wb_bytes,
-					   IOMODE_RW, false, nfs_io_gfp_mask());
-		if (IS_ERR(pgio->pg_lseg)) {
-			pgio->pg_error = PTR_ERR(pgio->pg_lseg);
-			pgio->pg_lseg = NULL;
+		if (pnfs_pgio_update_layout(pgio, req, req->wb_bytes,
+					    IOMODE_RW, false))
 			return;
-		}
 	}
 	/* If no lseg, fall back to write through mds */
 	if (pgio->pg_lseg == NULL)
@@ -1251,15 +1240,9 @@ ff_layout_pg_get_mirror_count_write(struct nfs_pageio_descriptor *pgio,
 	bool no_fallback;
 
 	if (!pgio->pg_lseg) {
-		pgio->pg_lseg =
-			pnfs_update_layout(pgio->pg_inode, nfs_req_openctx(req),
-					   req_offset(req), req->wb_bytes,
-					   IOMODE_RW, false, nfs_io_gfp_mask());
-		if (IS_ERR(pgio->pg_lseg)) {
-			pgio->pg_error = PTR_ERR(pgio->pg_lseg);
-			pgio->pg_lseg = NULL;
+		if (pnfs_pgio_update_layout(pgio, req, req->wb_bytes,
+					    IOMODE_RW, false))
 			goto out;
-		}
 	}
 	if (pgio->pg_lseg)
 		return FF_LAYOUT_MIRROR_COUNT(pgio->pg_lseg);
diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index 58ba779a8711..3c01acca147a 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -655,6 +655,45 @@ void pnfs_lseg_release(struct pnfs_layout_segment *lseg)
 }
 EXPORT_SYMBOL_GPL(pnfs_lseg_release);
 
+/**
+ * pnfs_lseg_ref_to_hold - trade a reference on a layout segment for a hold
+ * @lseg: result of pnfs_update_layout()
+ *
+ * Return: @lseg, to be released with pnfs_lseg_release() unless it is NULL
+ * or an error.
+ */
+struct pnfs_layout_segment *
+pnfs_lseg_ref_to_hold(struct pnfs_layout_segment *lseg)
+{
+	if (!IS_ERR_OR_NULL(lseg)) {
+		pnfs_lseg_hold(lseg);
+		pnfs_put_lseg(lseg);
+	}
+	return lseg;
+}
+EXPORT_SYMBOL_GPL(pnfs_lseg_ref_to_hold);
+
+/*
+ * Take a reference on a held segment to do I/O with, unless the segment
+ * has been invalidated.  mark_lseg_invalid() runs under the i_lock, so a
+ * recall either finds this reference or keeps it from being taken.
+ */
+static struct pnfs_layout_segment *
+pnfs_lseg_get_io(struct pnfs_layout_segment *lseg)
+{
+	struct pnfs_layout_segment *ret = NULL;
+	struct inode *inode;
+
+	if (!lseg)
+		return NULL;
+	inode = lseg->pls_layout->plh_inode;
+	spin_lock(&inode->i_lock);
+	if (pnfs_is_valid_lseg(lseg))
+		ret = pnfs_get_lseg(lseg);
+	spin_unlock(&inode->i_lock);
+	return ret;
+}
+
 static void
 pnfs_layout_remove_lseg(struct pnfs_layout_hdr *lo,
 		struct pnfs_layout_segment *lseg)
@@ -3320,11 +3359,33 @@ pnfs_generic_pg_check_layout(struct nfs_pageio_descriptor *pgio,
 	    (test_bit(NFS_LSEG_VALID, &pgio->pg_lseg->pls_flags) &&
 	    pnfs_lseg_request_intersecting(pgio->pg_lseg, req)))
 		return;
-	pnfs_put_lseg(pgio->pg_lseg);
+	pnfs_lseg_release(pgio->pg_lseg);
 	pgio->pg_lseg = NULL;
 }
 EXPORT_SYMBOL_GPL(pnfs_generic_pg_check_layout);
 
+/*
+ * The descriptor holds the segment it gets.  Returns zero, with pg_lseg NULL
+ * if there is no segment to use, or the error it set pg_error to.
+ */
+int pnfs_pgio_update_layout(struct nfs_pageio_descriptor *pgio,
+			    struct nfs_page *req, u64 count,
+			    enum pnfs_iomode iomode, bool strict_iomode)
+{
+	struct pnfs_layout_segment *lseg;
+
+	lseg = pnfs_update_layout(pgio->pg_inode, nfs_req_openctx(req),
+				  req_offset(req), count, iomode,
+				  strict_iomode, nfs_io_gfp_mask());
+	if (IS_ERR(lseg)) {
+		pgio->pg_error = PTR_ERR(lseg);
+		return pgio->pg_error;
+	}
+	pgio->pg_lseg = pnfs_lseg_ref_to_hold(lseg);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(pnfs_pgio_update_layout);
+
 void
 pnfs_generic_pg_init_read(struct nfs_pageio_descriptor *pgio, struct nfs_page *req)
 {
@@ -3338,16 +3399,9 @@ pnfs_generic_pg_init_read(struct nfs_pageio_descriptor *pgio, struct nfs_page *r
 			rd_size = nfs_dreq_bytes_left(pgio->pg_dreq,
 						      req_offset(req));
 
-		pgio->pg_lseg =
-			pnfs_update_layout(pgio->pg_inode, nfs_req_openctx(req),
-					   req_offset(req), rd_size,
-					   IOMODE_READ, false,
-					   nfs_io_gfp_mask());
-		if (IS_ERR(pgio->pg_lseg)) {
-			pgio->pg_error = PTR_ERR(pgio->pg_lseg);
-			pgio->pg_lseg = NULL;
+		if (pnfs_pgio_update_layout(pgio, req, rd_size, IOMODE_READ,
+					    false))
 			return;
-		}
 	}
 	/* If no lseg, fall back to read through mds */
 	if (pgio->pg_lseg == NULL)
@@ -3361,17 +3415,9 @@ pnfs_generic_pg_init_write(struct nfs_pageio_descriptor *pgio,
 			   struct nfs_page *req, u64 wb_size)
 {
 	pnfs_generic_pg_check_layout(pgio, req);
-	if (pgio->pg_lseg == NULL) {
-		pgio->pg_lseg =
-			pnfs_update_layout(pgio->pg_inode, nfs_req_openctx(req),
-					   req_offset(req), wb_size, IOMODE_RW,
-					   false, nfs_io_gfp_mask());
-		if (IS_ERR(pgio->pg_lseg)) {
-			pgio->pg_error = PTR_ERR(pgio->pg_lseg);
-			pgio->pg_lseg = NULL;
-			return;
-		}
-	}
+	if (!pgio->pg_lseg &&
+	    pnfs_pgio_update_layout(pgio, req, wb_size, IOMODE_RW, false))
+		return;
 	/* If no lseg, fall back to write through mds */
 	if (pgio->pg_lseg == NULL)
 		nfs_pageio_reset_write_mds(pgio);
@@ -3382,7 +3428,7 @@ void
 pnfs_generic_pg_cleanup(struct nfs_pageio_descriptor *desc)
 {
 	if (desc->pg_lseg) {
-		pnfs_put_lseg(desc->pg_lseg);
+		pnfs_lseg_release(desc->pg_lseg);
 		desc->pg_lseg = NULL;
 	}
 }
@@ -3535,6 +3581,26 @@ pnfs_do_write(struct nfs_pageio_descriptor *desc,
 	}
 }
 
+/*
+ * The segment was invalidated after pg_init.  Coalescing again sends the
+ * requests in this pass, but it runs pg_init, which replaces the segment for
+ * every mirror, and an O_DIRECT request that pg_init refuses isn't sent again.
+ */
+static bool pnfs_pgio_recoalesce_write(struct nfs_pageio_descriptor *desc)
+{
+	if (!desc->pg_lseg || desc->pg_mirror_count != 1 || desc->pg_dreq)
+		return false;
+	nfs_pgio_current_mirror(desc)->pg_recoalesce = 1;
+	return true;
+}
+
+static void pnfs_write_reschedule(struct nfs_pgio_header *hdr)
+{
+	if (!test_and_set_bit(NFS_IOHDR_REDO, &hdr->flags))
+		hdr->completion_ops->reschedule_io(hdr);
+	hdr->completion_ops->completion(hdr);
+}
+
 static void pnfs_writehdr_free(struct nfs_pgio_header *hdr)
 {
 	pnfs_put_ds_dev(hdr->ds_dev);
@@ -3545,22 +3611,30 @@ static void pnfs_writehdr_free(struct nfs_pgio_header *hdr)
 int
 pnfs_generic_pg_writepages(struct nfs_pageio_descriptor *desc)
 {
+	struct pnfs_layout_segment *lseg;
 	struct nfs_pgio_header *hdr;
 	int ret;
 
+	lseg = pnfs_lseg_get_io(desc->pg_lseg);
+	if (!lseg && pnfs_pgio_recoalesce_write(desc))
+		return 0;
 	hdr = nfs_pgio_header_alloc(desc->pg_rw_ops);
 	if (!hdr) {
+		pnfs_put_lseg(lseg);
 		desc->pg_error = -ENOMEM;
 		return desc->pg_error;
 	}
 	nfs_pgheader_init(desc, hdr, pnfs_writehdr_free);
 
-	hdr->lseg = pnfs_get_lseg(desc->pg_lseg);
+	hdr->lseg = lseg;
 	ret = nfs_generic_pgio(desc, hdr);
-	if (!ret)
+	if (ret)
+		return ret;
+	if (hdr->lseg)
 		pnfs_do_write(desc, hdr, desc->pg_ioflags);
-
-	return ret;
+	else
+		pnfs_write_reschedule(hdr);
+	return 0;
 }
 EXPORT_SYMBOL_GPL(pnfs_generic_pg_writepages);
 
@@ -3691,16 +3765,27 @@ static void pnfs_readhdr_free(struct nfs_pgio_header *hdr)
 int
 pnfs_generic_pg_readpages(struct nfs_pageio_descriptor *desc)
 {
+	struct pnfs_layout_segment *lseg;
 	struct nfs_pgio_header *hdr;
 	int ret;
 
+	if (WARN_ON_ONCE(!desc->pg_lseg)) {
+		desc->pg_error = -EIO;
+		return desc->pg_error;
+	}
+	lseg = pnfs_lseg_get_io(desc->pg_lseg);
+	if (!lseg) {
+		nfs_pgio_current_mirror(desc)->pg_recoalesce = 1;
+		return 0;
+	}
 	hdr = nfs_pgio_header_alloc(desc->pg_rw_ops);
 	if (!hdr) {
+		pnfs_put_lseg(lseg);
 		desc->pg_error = -ENOMEM;
 		return desc->pg_error;
 	}
 	nfs_pgheader_init(desc, hdr, pnfs_readhdr_free);
-	hdr->lseg = pnfs_get_lseg(desc->pg_lseg);
+	hdr->lseg = lseg;
 	ret = nfs_generic_pgio(desc, hdr);
 	if (!ret)
 		pnfs_do_read(desc, hdr);
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index 2b8e77f0437b..e05f37bdb916 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -289,6 +289,11 @@ void pnfs_get_layout_hdr(struct pnfs_layout_hdr *lo);
 void pnfs_put_lseg(struct pnfs_layout_segment *lseg);
 struct pnfs_layout_segment *pnfs_lseg_hold(struct pnfs_layout_segment *lseg);
 void pnfs_lseg_release(struct pnfs_layout_segment *lseg);
+struct pnfs_layout_segment *
+pnfs_lseg_ref_to_hold(struct pnfs_layout_segment *lseg);
+int pnfs_pgio_update_layout(struct nfs_pageio_descriptor *pgio,
+			    struct nfs_page *req, u64 count,
+			    enum pnfs_iomode iomode, bool strict_iomode);
 
 void set_pnfs_layoutdriver(struct nfs_server *, const struct nfs_fh *, struct nfs_fsinfo *);
 void unset_pnfs_layoutdriver(struct nfs_server *);
-- 
2.53.0

