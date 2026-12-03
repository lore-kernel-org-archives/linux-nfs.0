Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316881;
	b=4AUkdyRlpBKGT8BEbFozY2Oesx8A38qNWmTdc4zA4BfanRUzPK8nkMscG9mOwyHq4atH
	 xPWq0SOoKHMJXR8uIwJ1BzOhEOAU/Roo09E17ergKXM/UI65QWTD2gOYBoOkUHpaGWxdR
	 vrE9yFjgR1Y31pt8o68jcJ4xk2/sQNbDB0+IPw6YgtGgg1+xVlK7nj2lxzFWtI9X3NGrT
	 PdSH6iX6X0ZWSvWqfsJNjO627Xik3sGkfRtECNJMGnjQDzFBUO6Hy83IP3KuM6JnUuLbo
	 E/ci/HlC8ek9DuqYEas6/bewPYmMVxvzV/fycJV53c0tgVhzLLwjeIRR7+y4J8zbX4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a42FUVElbO1cz3y1tuK7uj6H7ws0qNLTJmvHmCiSpO0=;
	b=aGf0ksFkFMK9/TaLJn+IZzg9lYDjZmxCkJ6VbEfE0K1eT63/Lj67wHJddNc6Lz0xdcfZ
	 cIddHpB3aLtCCLQukxIH6VWUHE4t/QQJeeatdlkDnC71OjhjVuzS4QhY4SpVxR7HFiek4
	 P3ZZ9BimX9ubXa7NQW9pZppKnrTyBL/4xkyJ94l3wHgka9gidQ2KtHTv3kqS2n1I8n/eO
	 6GUcQMEyhXDf8tCraRkMy0X3dZMs5QO2Z06IMIvrZCWGqcMRt35qNb01JDdJt3rnmK+i6
	 VrXdMx1VBA4QYoGyGfkR+m+blaDwD2Wav+L0d53gI6epRypxw8TaDm+LY0Z83cMNeRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=kmMj0Zwd;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F7C606A334
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F7C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=kmMj0Zwd
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862bb0a189aso32627a34.1
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 08:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796316880; x=1796921680; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a42FUVElbO1cz3y1tuK7uj6H7ws0qNLTJmvHmCiSpO0=;
        b=kmMj0ZwdSXGxT/MoEsPnsPNpWTHOguXPaUH6YOf9eT3T+sOTDVK4BS0MJXBuhRGAKs
         iCdb092dZTU83qP1+Z+5+W1xidW54jpWh5xlXlCvWvAZxN+8y7pc25xuTwnt2GjAN/4a
         DvbvcP0oZSaZOw1P2p/u7odO0s2RQGogC0SXB+nPruuHvNbGz9n357K+gEg/9mPy8rDG
         OH2j/VrEpV1QNeV2R8xsU75mjwfgnTX8AL67KTWyr9DP6vCzbbNULeV7oJAxf1KvaHWw
         WUP/TzZujGgoJ+scz4p6QzAmZO7iWvXeaUl/wu2NrsY1d9Mr0jik5163m+HRbQI0bvsh
         50jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316880; x=1796921680;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a42FUVElbO1cz3y1tuK7uj6H7ws0qNLTJmvHmCiSpO0=;
        b=IW6s4WYcHD7nH3E8iKbVwtg1QYu8wCXEPmsTCD9ZURebHrnsFXBq4w0adARI0iHFNl
         vVTq/yooNh78ZWLgwPuLoINTUYl13VPTqC/KLhl+JyiKEAnbT0tYEG47eNQREsVAGkPs
         IAAnPuA/dCrodaVdAJitttTxN2gEQbjwZyWLWFEWYuJsJEfl52GYgsrGTL0qFWSELl9p
         D9165pGruKG0k0qEG+8goOozpSfjzGkorVrO9Mdtx6zAr+ZT53TcYAzuTTzc6vVZ6veB
         VfGCtPmuPBbdJNq27zFE9V0+HaRSrWcn+YVp/7shgiMfbSHsZJj8Y5UxLwHca5maeS4E
         fBlw==
X-Forwarded-Encrypted: i=1; AL+hErHRBeiOZztcz+dR06sGYK8Qu2/A1GGhvQT98XNjk/VBA6jN9IB8xAYoHST4HsEhCgFiRr8yb1I7iPQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ufaLncSGYCBg5TufkpY2k1NI5NbykVTMBcAMGaFib0+72Y5NZ
	+ENbdDK5o44oePYf7l5Zy3LMKUxaX7iZeiasrsIAvHj9TxaYfP7kqikKmpaTOnBvH4c=
X-Gm-Gg: AZFdTZfr1MQ9Kothxbw/4aTdT7u5w76EcKS1o/99wAbcd5atMYrd+CNU20Z+VbMKJBp
	aYSvR+oF0BMXdCsvG2ohPEplngeKwmREAY8BpT8xHWYh1NEmlsPttRjSijNRimvca8mfOYsQL4i
	J6I3HZKk078NEMrL3EqzPG7hjN7uIEggLnvnnU8QLOKJZn2ds9noq2N/7sisNXX/JatU1CPIRXw
	6abIixksgqe2kSTMfMQfRIoRQiimu3iQo+RxciyvJGov7V2GEk2UVPwVDs/yh5Mivw3GcO5hzVj
	hnf4qNPxhUqag+9k7UqIxOxSY5Y6iJ8Bsw8ZY/6duVG0TvQ6aCiYLEAN4E+LEE5nQz6VnHJVBNA
	g+xNGz7ChWIHA0gcoFpULLeE4isWeLlNRHvIi0MAgw6+p+IUTMIo6Xs/LILBQQcjSg7C5PhrnP6
	2ImiaqNhDXDgxgWK0Bn3Nv4XXA0m3XMiyAypiYYp8EHjJ6jY0QSvIjVxn3clt/CJhOTBOpTqKaV
	hthwTMKSpT5T48YY47x5BaUoJWO+bu5+MFy0TySpBK5ZeUzTnzfxCN1QLHICK0p09YOqXnOw4k7
	1IcjXnwgRIUXDQ5igFTktpk0kNfiuaKAKHaUtQY4QebSOLDDnHxAj3yWHpOwUsdmij3EKVBv
X-Received: by 2002:a05:6830:4108:b0:862:b109:249d with SMTP id 46e09a7af769-863159f2abbmr57729213a34.31.1796316880198;
        Thu, 03 Dec 2026 08:54:40 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dcf38sm31827030a34.9.2026.12.03.08.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:54:39 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v4 1/4] pNFS/flexfiles: pace writes that have no layout and can't use the MDS
Date: Thu,  3 Dec 2026 11:54:34 -0500
Message-ID: <a14d1e8768087254dccb3bab8d8b46c63f4d3120.1796315321.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796315321.git.bcodding@hammerspace.com>
References: <cover.1796315321.git.bcodding@hammerspace.com>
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

When a write has no layout segment and its file's layouts carry
FF_FLAGS_NO_IO_THRU_MDS, ff_layout_pg_get_mirror_count_write() returns
-EAGAIN.  nfs_writepages() resends it at once, so a writer spins for as
long as pnfs_update_layout() has no layout to give: while
NFS_LAYOUT_BULK_RECALL is set, while LAYOUTGETs are blocked or failing,
and for the 120 seconds after NFS4ERR_LAYOUTUNAVAILABLE.

The check also tests a bit on the layout header.  Once that header has
been freed, a new one starts without the bit and the write goes through
the MDS.  ff_layout_pg_init_write() has no check at all: when
pnfs_generic_pg_check_layout() drops an invalidated segment, the rest of
the descriptor's writes go through the MDS.

Handle both places the way ff_layout_pg_init_read() handles reads: test
the inode's NFS_INO_NO_IO_THRU_MDS bit, return -ERESTARTSYS when the
task sending the write is killed or exiting, and on soft mounts give up
once the next pass would exceed io_maxretrans.

In nfs_writepages() the first resend after -EAGAIN is still immediate.
From the second one on, data-integrity writeback waits a second before
it resends, after the pass has unlocked its folios and requests, and a
fatal signal ends the wait.  Other writeback stops there and leaves the
folios dirty for a later pass.  nfs_wb_folio() and the O_DIRECT resend
already wait the same way.

The test is ff_layout_inode_no_fallback_to_mds(), which
ff_layout_pg_init_read() now uses too, and the refusal is
ff_layout_pg_refuse_write().  Emit the MDS-fallback tracepoint only when
the write does go through the MDS, and a new
pnfs_mds_fallback_write_refused tracepoint when it is refused.  No lseg
pins the layout header that either tracepoint reads, so emit them under
i_lock.

Fixes: 1d62e659c0bf ("NFSv4/flexfiles: honor FF_FLAGS_NO_IO_THRU_MDS in pg_get_mirror_count_write")
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/flexfilelayout/flexfilelayout.c | 88 ++++++++++++++++++--------
 fs/nfs/nfs4trace.c                     |  1 +
 fs/nfs/nfs4trace.h                     |  1 +
 fs/nfs/write.c                         | 13 ++++
 4 files changed, 77 insertions(+), 26 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 0c5004ec1c3b..2360fa787bfd 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -999,6 +999,49 @@ static bool ff_layout_pg_retry_wait(struct nfs_pageio_descriptor *pgio)
 	return true;
 }
 
+/*
+ * Returns true if the inode's layouts forbid I/O through the MDS.
+ */
+static bool ff_layout_inode_no_fallback_to_mds(struct inode *inode, u32 iomode)
+{
+	return nfs_no_io_thru_mds(inode);
+}
+
+/*
+ * Refuse a write that has no layout segment and can't go through the MDS:
+ * -EAGAIN so that the caller resends it, or a hard error when the caller
+ * should give up.
+ */
+static void ff_layout_pg_refuse_write(struct nfs_pageio_descriptor *pgio,
+				      struct nfs_page *req)
+{
+	struct inode *inode = pgio->pg_inode;
+	struct nfs_server *server = NFS_SERVER(inode);
+
+	/* No lseg pins the layout hdr, and it is detached under i_lock */
+	if (trace_pnfs_mds_fallback_write_refused_enabled()) {
+		spin_lock(&inode->i_lock);
+		trace_pnfs_mds_fallback_write_refused(inode, req_offset(req),
+						      req->wb_bytes, IOMODE_RW,
+						      NFS_I(inode)->layout,
+						      NULL);
+		spin_unlock(&inode->i_lock);
+	}
+	if (server->flags & (NFS_MOUNT_SOFT | NFS_MOUNT_SOFTERR) &&
+	    io_maxretrans && req->wb_nio >= io_maxretrans) {
+		if (server->flags & NFS_MOUNT_SOFTERR)
+			pgio->pg_error = -ETIMEDOUT;
+		else
+			pgio->pg_error = -EIO;
+		return;
+	}
+	if (fatal_signal_pending(current) || nfs_current_task_exiting()) {
+		pgio->pg_error = -ERESTARTSYS;
+		return;
+	}
+	pgio->pg_error = -EAGAIN;
+}
+
 static void
 ff_layout_pg_get_read(struct nfs_pageio_descriptor *pgio,
 		      struct nfs_page *req,
@@ -1120,7 +1163,7 @@ ff_layout_pg_init_read(struct nfs_pageio_descriptor *pgio,
 	 * FF_FLAGS_NO_IO_THRU_MDS may itself be gone by now, which is why
 	 * this asks the inode and not the hdr.
 	 */
-	if (!nfs_no_io_thru_mds(pgio->pg_inode))
+	if (!ff_layout_inode_no_fallback_to_mds(pgio->pg_inode, IOMODE_READ))
 		goto out_mds;
 retry_nolseg:
 	/* Retry getting layout segment if lower layer returned -EAGAIN */
@@ -1178,9 +1221,13 @@ ff_layout_pg_init_write(struct nfs_pageio_descriptor *pgio,
 					    IOMODE_RW, false))
 			return;
 	}
-	/* If no lseg, fall back to write through mds */
-	if (pgio->pg_lseg == NULL)
-		goto out_mds;
+	if (!pgio->pg_lseg) {
+		if (!ff_layout_inode_no_fallback_to_mds(pgio->pg_inode,
+							IOMODE_RW))
+			goto out_mds;
+		ff_layout_pg_refuse_write(pgio, req);
+		return;
+	}
 
 	/* Use a direct mapping of ds_idx to pgio mirror_idx */
 	if (pgio->pg_mirror_count != FF_LAYOUT_MIRROR_COUNT(pgio->pg_lseg))
@@ -1235,10 +1282,6 @@ static unsigned int
 ff_layout_pg_get_mirror_count_write(struct nfs_pageio_descriptor *pgio,
 				    struct nfs_page *req)
 {
-	struct inode *inode = pgio->pg_inode;
-	struct pnfs_layout_hdr *lo;
-	bool no_fallback;
-
 	if (!pgio->pg_lseg) {
 		if (pnfs_pgio_update_layout(pgio, req, req->wb_bytes,
 					    IOMODE_RW, false))
@@ -1246,26 +1289,19 @@ ff_layout_pg_get_mirror_count_write(struct nfs_pageio_descriptor *pgio,
 	}
 	if (pgio->pg_lseg)
 		return FF_LAYOUT_MIRROR_COUNT(pgio->pg_lseg);
-
-	trace_pnfs_mds_fallback_pg_get_mirror_count(pgio->pg_inode,
-			0, NFS4_MAX_UINT64, IOMODE_RW,
-			NFS_I(pgio->pg_inode)->layout,
-			pgio->pg_lseg);
-
-	/* No lseg pins the layout hdr, and it is detached under i_lock */
-	spin_lock(&inode->i_lock);
-	lo = NFS_I(inode)->layout;
-	no_fallback = lo && ff_layout_hdr_no_fallback_to_mds(lo);
-	spin_unlock(&inode->i_lock);
-	if (no_fallback) {
-		/*
-		 * FF_FLAGS_NO_IO_THRU_MDS: no current lseg but the server's
-		 * policy forbids MDS fallback.  Surface -EAGAIN so writeback
-		 * retries rather than silently issuing the WRITE via MDS.
-		 */
-		pgio->pg_error = -EAGAIN;
+	if (ff_layout_inode_no_fallback_to_mds(pgio->pg_inode, IOMODE_RW)) {
+		ff_layout_pg_refuse_write(pgio, req);
 		goto out;
 	}
+
+	if (trace_pnfs_mds_fallback_pg_get_mirror_count_enabled()) {
+		spin_lock(&pgio->pg_inode->i_lock);
+		trace_pnfs_mds_fallback_pg_get_mirror_count(pgio->pg_inode,
+				0, NFS4_MAX_UINT64, IOMODE_RW,
+				NFS_I(pgio->pg_inode)->layout,
+				pgio->pg_lseg);
+		spin_unlock(&pgio->pg_inode->i_lock);
+	}
 	/* no lseg means that pnfs is not in use, so no mirroring here */
 	nfs_pageio_reset_write_mds(pgio);
 out:
diff --git a/fs/nfs/nfs4trace.c b/fs/nfs/nfs4trace.c
index 3fdc013f56d8..93a84f546de8 100644
--- a/fs/nfs/nfs4trace.c
+++ b/fs/nfs/nfs4trace.c
@@ -25,6 +25,7 @@ EXPORT_TRACEPOINT_SYMBOL_GPL(pnfs_mds_fallback_read_done);
 EXPORT_TRACEPOINT_SYMBOL_GPL(pnfs_mds_fallback_write_done);
 EXPORT_TRACEPOINT_SYMBOL_GPL(pnfs_mds_fallback_read_pagelist);
 EXPORT_TRACEPOINT_SYMBOL_GPL(pnfs_mds_fallback_write_pagelist);
+EXPORT_TRACEPOINT_SYMBOL_GPL(pnfs_mds_fallback_write_refused);
 EXPORT_TRACEPOINT_SYMBOL_GPL(pnfs_ds_connect);
 
 EXPORT_TRACEPOINT_SYMBOL_GPL(ff_layout_read_error);
diff --git a/fs/nfs/nfs4trace.h b/fs/nfs/nfs4trace.h
index de26df04da09..c756dab2df16 100644
--- a/fs/nfs/nfs4trace.h
+++ b/fs/nfs/nfs4trace.h
@@ -2160,6 +2160,7 @@ DEFINE_PNFS_LAYOUT_EVENT(pnfs_mds_fallback_read_done);
 DEFINE_PNFS_LAYOUT_EVENT(pnfs_mds_fallback_write_done);
 DEFINE_PNFS_LAYOUT_EVENT(pnfs_mds_fallback_read_pagelist);
 DEFINE_PNFS_LAYOUT_EVENT(pnfs_mds_fallback_write_pagelist);
+DEFINE_PNFS_LAYOUT_EVENT(pnfs_mds_fallback_write_refused);
 
 DECLARE_EVENT_CLASS(nfs4_deviceid_event,
 		TP_PROTO(
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index dd41e3bd88aa..b2de95c945c7 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -660,6 +660,7 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 	unsigned int mntflags = NFS_SERVER(inode)->flags;
 	struct nfs_server *nfss = NFS_SERVER(inode);
 	int priority = 0;
+	bool resent = false;
 	int err;
 
 	trace_nfs_writepages(inode, wbc->range_start, wbc->range_end - wbc->range_start);
@@ -697,6 +698,18 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 		nfs_pageio_complete(&pgio);
 		if (err == -EAGAIN && mntflags & NFS_MOUNT_SOFTERR)
 			break;
+		if (err == -EAGAIN && resent) {
+			if (wbc->sync_mode != WB_SYNC_ALL) {
+				err = 0;
+				break;
+			}
+			if (schedule_timeout_killable(HZ) &&
+			    fatal_signal_pending(current)) {
+				err = -ERESTARTSYS;
+				break;
+			}
+		}
+		resent = true;
 	} while (err < 0 && !nfs_error_is_fatal(err));
 	nfs_io_completion_put(ioc);
 
-- 
2.53.0

