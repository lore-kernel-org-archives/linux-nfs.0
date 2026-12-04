Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406138;
	b=qbtSP4Zs7VtyR1g5L/8e108FB8Hj+YtuSZq29SOAKrQUCc6xPNC5VnAWgFCyqqpmoFDG
	 S3n3ZDtUuI/bj9ia7Szsx7pjabbYWq5qeu744WYlagBBKSbGvo8oxt3Zwm748bZLHcdbc
	 AFY7Wb11fPVv9+h2AETmlHb3uDxu/37QHeEQJHyjCkZeQ/TFTpKED/vnRHafQYSZHU8lD
	 6aW5zwh3rKKdQCur2y2KDHQaFpEzTKYAXrDfcAkIicEvIItOzX4QdY9/04CaBUqIvS1WR
	 WknqZxRgFQQJR8ixbkS0JQFG3flUigj9p0UZ3IQFz89AaGPflpmvypuPC5fi1SAu90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66EKn9PcfrKF+PlP1QL/9M2gx3lXUWX1VySuaK7DPqo=;
	b=33UT0QrVhOF+ZAO8DRnPsnlsmeKQRq8IAoM+Uqlhfq56j2QbRJiN9bDao8DlAngeKMcS
	 zGRbg9KZX7wAotXtkNPm1YZ2+zdjBvYxTu05OkOZZmpKzbK00Pa6Mv/sX1OxtEDYWMr76
	 D/XBA+Gf6DGM5GQUobt0XCSnNz488pByOtVVWuclLMwIbpKjPeg8o+DGXKT6xH7LWBW/0
	 CPv6Kq/5ioNr4tk5E96HZHixTc6/3H6Or79OIVONuTkF8Bqv8yGD5VWDZ7gQN0FIwuf2X
	 QZG0wansHlSUNFhddmR3CCawKMCqIJ5hsIJMnCijcriLUDXoyKgy2t1+N6taLZtzsRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=OChh1vhL;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941E8606A338
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 17:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941E8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=OChh1vhL
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so422907fac.1
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 09:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796406136; x=1797010936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66EKn9PcfrKF+PlP1QL/9M2gx3lXUWX1VySuaK7DPqo=;
        b=OChh1vhLiIqsJLoBWu1cBeHKb22ZKsr+rfF5O3ct6ubt7zatOCf/lNbeVLQYjSS86J
         mbSYU/R5sLEVYEIfh+1IOEcnJA6bmfeAzbYzT0X3D0Nwor6jNY635NJHZV2XAhhi7M4g
         axo6NwdvH6SGoN8yGFshgkiLEia940QlGbqvvoxMAr3ZcCm+qzsDLGDuhkGL8M9RBiAk
         UzFxAPM96o8O6ZdAl3ZChZUWAEPdvpvQfy/17zdrqAUGajVKWeORIeeU+dZhIHbHpZhC
         hR50yf2nBZPWD1yM9UXRPqR7D5VEX8dKQoaIRPrCVy9IN/kxd9/0D9nLlxUquzBcOFrM
         KyVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406136; x=1797010936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66EKn9PcfrKF+PlP1QL/9M2gx3lXUWX1VySuaK7DPqo=;
        b=dqcNviM/zn4xjAbHwMStDWY9E7M9gXMlc9b1lUjgMmAmHanOO+cYWXPXkEVTo5Y/l6
         lt6g51O4EsiJ/U6zN3zecj1yoT2FMyn/AzBkHiD6Rzmc08GbrCtPuq6YT09nEKYKI9Qs
         hk6w7phLLWjjXOCvzDmNRtnM5uXrddp3J1T+jhN2xPI0pOmn+HgEkxdCrJfg/Py4cw4z
         fP7VG3M4pPjPb/pkeUnQgLjherELQCCSqLuOlm9UuI0XcslWO7ZuS7No15hpHv8UA/fP
         IQniAiDSp4lQZ/KVJIrwpD+wVBJ7qDUih2bGl/kangcwtRjKjI+RtmNGbEC5PYYdxNBI
         MF7A==
X-Forwarded-Encrypted: i=1; AL+hErFbROq/S7kfmahkDsmgC6eUzmrtE06/U54K7lpA0MIxm32BNe9VI8NGsAZnROvlaXPZWQZHTMituIs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ornlYSzpLbmnKFTgO3UBxI2NYgv59ubUPfvvIJdYsFWUIL3ry
	1+ibMu7a8xkkWNY1H12ZQ4f/xJnQ42C59p5wYv11moo6mEzjDsiXYRgkTcQI9rNRbNw=
X-Gm-Gg: AZFdTZci6W6hMJc0obiRq5bFCHBE87vtmpDmUmkWLhP5fu6RgXx1fLxOfopAdpL02Au
	6AgqOgdJNw87C3T8DNINSwfGDiYCXwMbFI+EEJ2u5R7OOJYSd2oSSptOuZT+3taC/jhy7EPMWf7
	GPWTUtZUIPU0QDAlbnBFtSgxsJZy6ZVtApDBqAQ5AMMHNX82st7GZJKFvZlxyzw+Uj5Ih+WG0Cp
	VQ6YJB5wQsQg3jJizVng+fPCA5GA3gSoY7Z22HR5aF/o3/rUSHLtFarZEMgHJrd77f1vx54E3eV
	qLrKvfiQvLggs7ULAr1KHw59ubx5bi5Y1W5i2E1x4hv4ftFl5ARDiHqZNiJZ1K/uXmiTqB083l3
	U9831yN0K7vDg1X+AuBFO5QQQIcfWXi4jw7gRi6waoNMMnfChWpxH3XrKJ64dQVWfnSgkgoCq92
	rVMIeKH5skm0zbVdIAuUE9ThkRg9mIsk/9dTTcEskiuTP2p7G1Nnxrlu/S1iITbZ8qSPXAz3fBl
	S3rN5W7qBpMKdLGzfb+SqSkjYjn28u0zybrAuWS68jqewvuptZ+rJge3jRxhEoSq3UnX9GbMNmc
	SxQ16UtK8PP2huQFECMVN69eAdIrUYfrpZDOpdgclY9u+0a2jrObSddrpohJ98o7nSwmbku0kPj
	Nx92sXRuF9bHAld/6nQ==
X-Received: by 2002:a05:6820:83d1:10b0:71a:fec1:da3f with SMTP id 006d021491bc7-71bf2071977mr1615867eaf.24.1796406136140;
        Fri, 04 Dec 2026 09:42:16 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3035398eaf.3.2026.12.04.09.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:42:15 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 09/12] pNFS: don't keep a layout in use from an idle pageio descriptor
Date: Fri,  4 Dec 2026 12:42:00 -0500
Message-ID: <6f67536d046da74c65f3bd19ae88e4050cc17662.1796405840.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796405840.git.bcodding@hammerspace.com>
References: <cover.1796405840.git.bcodding@hammerspace.com>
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
O_DIRECT request that pg_init refuses isn't sent again.  That happens in
the submitter, which may be writeback, so the open context reference is
dropped with put_nfs_open_context_async().

The segment may have left the layout by the time pg_init reports a data
server error on it.  nfs42_alloc_layouterror_data() takes its reference
only if the segment still has one, and no LAYOUTERROR is sent otherwise.

pnfs_pgio_update_layout() replaces the open-coded calls to
pnfs_update_layout() that set pg_lseg.  The files layout driver keeps its
own wrapper, which now returns a held segment.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/filelayout/filelayout.c         |   2 +-
 fs/nfs/flexfilelayout/flexfilelayout.c |  33 ++----
 fs/nfs/inode.c                         |   1 +
 fs/nfs/nfs42proc.c                     |   6 +-
 fs/nfs/pnfs.c                          | 146 ++++++++++++++++++++-----
 fs/nfs/pnfs.h                          |   5 +
 6 files changed, 138 insertions(+), 55 deletions(-)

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
index f663dc026347..a003599b4317 100644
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
diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 1d79ee0ce3e3..cd48e3578145 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -1331,6 +1331,7 @@ void put_nfs_open_context_async(struct nfs_open_context *ctx)
 	INIT_WORK(&ctx->free_work, nfs_free_open_context_work);
 	queue_work(nfsiod_workqueue, &ctx->free_work);
 }
+EXPORT_SYMBOL_GPL(put_nfs_open_context_async);
 
 static void put_nfs_open_context_sync(struct nfs_open_context *ctx)
 {
diff --git a/fs/nfs/nfs42proc.c b/fs/nfs/nfs42proc.c
index c0c4d99d354b..e7dc017c8a7d 100644
--- a/fs/nfs/nfs42proc.c
+++ b/fs/nfs/nfs42proc.c
@@ -1105,9 +1105,11 @@ nfs42_alloc_layouterror_data(struct pnfs_layout_segment *lseg, gfp_t gfp_flags)
 	if (data) {
 		data->args.inode = data->inode = nfs_igrab_and_active(inode);
 		if (data->inode) {
-			data->lseg = pnfs_get_lseg(lseg);
-			if (data->lseg)
+			/* A held segment may have left its layout */
+			if (refcount_inc_not_zero(&lseg->pls_refcount)) {
+				data->lseg = lseg;
 				return data;
+			}
 			nfs_iput_and_deactive(data->inode);
 		}
 		kfree(data);
diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index 58ba779a8711..ff0053ce722b 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -655,6 +655,43 @@ void pnfs_lseg_release(struct pnfs_layout_segment *lseg)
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
+ * has been invalidated.  NFS_LSEG_VALID is cleared before the layout's
+ * reference is dropped, so a recall either finds this reference or keeps
+ * it from being used.
+ */
+static struct pnfs_layout_segment *
+pnfs_lseg_get_io(struct pnfs_layout_segment *lseg)
+{
+	if (!lseg || !refcount_inc_not_zero(&lseg->pls_refcount))
+		return NULL;
+	/* Pairs with the test_and_clear_bit() in mark_lseg_invalid() */
+	smp_mb();
+	if (pnfs_is_valid_lseg(lseg))
+		return lseg;
+	pnfs_put_lseg(lseg);
+	return NULL;
+}
+
 static void
 pnfs_layout_remove_lseg(struct pnfs_layout_hdr *lo,
 		struct pnfs_layout_segment *lseg)
@@ -3320,11 +3357,33 @@ pnfs_generic_pg_check_layout(struct nfs_pageio_descriptor *pgio,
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
@@ -3338,16 +3397,9 @@ pnfs_generic_pg_init_read(struct nfs_pageio_descriptor *pgio, struct nfs_page *r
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
@@ -3361,17 +3413,9 @@ pnfs_generic_pg_init_write(struct nfs_pageio_descriptor *pgio,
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
@@ -3382,7 +3426,7 @@ void
 pnfs_generic_pg_cleanup(struct nfs_pageio_descriptor *desc)
 {
 	if (desc->pg_lseg) {
-		pnfs_put_lseg(desc->pg_lseg);
+		pnfs_lseg_release(desc->pg_lseg);
 		desc->pg_lseg = NULL;
 	}
 }
@@ -3535,6 +3579,35 @@ pnfs_do_write(struct nfs_pageio_descriptor *desc,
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
+	struct nfs_open_context *ctx;
+
+	/*
+	 * The caller may be writeback, which must not release the context,
+	 * and reschedule_io lets go of the requests that keep it.
+	 */
+	ctx = get_nfs_open_context(hdr->args.context);
+	if (!test_and_set_bit(NFS_IOHDR_REDO, &hdr->flags))
+		hdr->completion_ops->reschedule_io(hdr);
+	hdr->completion_ops->completion(hdr);
+	if (ctx)
+		put_nfs_open_context_async(ctx);
+}
+
 static void pnfs_writehdr_free(struct nfs_pgio_header *hdr)
 {
 	pnfs_put_ds_dev(hdr->ds_dev);
@@ -3545,22 +3618,30 @@ static void pnfs_writehdr_free(struct nfs_pgio_header *hdr)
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
 
@@ -3691,16 +3772,27 @@ static void pnfs_readhdr_free(struct nfs_pgio_header *hdr)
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

