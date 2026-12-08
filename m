Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745898;
	b=WNCG51m9XzgEgl4O/56tMW+iNEVCUTvavhswFJ7jnjiqPiy3RZ6SwvbJ3crkQeRmbOB6
	 lpthWCDsFE6PH8rSF0mJVG1IzyMPRGFgN5KI3TPNYz7HMmpfX7EYNZ/sR4IeNpawP1f4o
	 hciCxcGpftPrmfU78EfXc0SrA17iwGVLawpamWHoFjBbMi7mFkWRCywr3cFVX6Q99oDpW
	 0jqs02VTb3/OXwbCT7hfdH4b16m1uFFScQLHe8OpYFT2WEZOhy4iWb/wh5Xa3eMOXQGeh
	 UDngue8ru0j+oqydg+5UMG/pSTj7Ca56TQSuxqQMJQ9LgfxNszKpvKCnTiub6WtLXhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fVD8uR/FewFcZNPARPzN6/ggOljIe9RULDSCOBav7Ao=;
	b=gpoqM02XWS6yUycEJYPz6QH7EuLeHXydifs9ziQQBM00lHTFvznwR15ibhejLNYkIFRB
	 eogv/5NEgwVXVMr7FBs3CT/6UK6N8enHd2ovQ/dHTQFhdGEbNEUBeCCWfv+YdeDW8IKnK
	 ejgoA59U2x9CVk+oaOf5+eIDsJyeKAeMEr9l7GYhys+8NBGA9+y7VqagqJu7KzO5zf9XC
	 MGPvdiqKIDuR39S5/a/7nRZrW7k/1yrdnP30trqyqd8DGzJBd0WDYurDpcUDc4VY86wuL
	 j9iORUarLPiIK5ABDy6VnIX3lm1U4xVEWoyQGBd4I16/ShUR3pSNDlBwOkWrPbT3m0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=oNk+u990;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E49606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 16:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E49606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=oNk+u990
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-844a8bf7e25so7263a34.1
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 08:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796745897; x=1797350697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVD8uR/FewFcZNPARPzN6/ggOljIe9RULDSCOBav7Ao=;
        b=oNk+u990yhq4zXidMoWkkNl0vtWrorNxjlUBTl9cWAzxbU3ZWRkM2fmssM+qFRYQOy
         u+eR7E3JkSAvs38Qj3iMxAbOSQT0cIXoIRTOOgybVqeYSJNSWvedHhL5LpQgvqxKUU+G
         ogWph2HYFw/TE93P55YvPEsmN+kCEafXj46X3b26yVElevjEKE0wbL5O+LmKljcqE4hz
         HANpdRG7+P615Hh6Zq6oygERWHpvMs3iebZV5eDTA20Ooh5EBiJ4h78Na3gaEe/6Z1UU
         ElzLD9lun4/qbUhJZmlp6kf1gbiE5jd8GgQH7LLXWZAPXp3V+pl8pokdHfpq3wnlbElZ
         iGOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745897; x=1797350697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fVD8uR/FewFcZNPARPzN6/ggOljIe9RULDSCOBav7Ao=;
        b=ZKPqMCP+lsWXimtDkAyFJ/USb84Q6MhBVgcchA/8DIgZwDxyeGZlhp+yTuoDFxP9U9
         XLs92jSxI21yXKAOIa0VQ+OQqQOuQwlurvdzSXIt5fXyo7k1TOHeIVnUBaWnJNuYlJyF
         C4ahHEFQwCrVU5ezXr9m8y5FsZ7AipAuB4l3olEAAjMXytwrynr6SybPgm1osQc4SN/B
         BrNs1NZu2br+oZdoAt+R7TFtOPDEM9HUYSWfF/y04X3d7fEbKDauL6J41RfcrnLySQYj
         005CidwpGkStx6mtKb0Dc5QdgJBBb1LuhaJBh1Kj5/oj9s22b591g0RUQFsW7uhATxdm
         4/oQ==
X-Forwarded-Encrypted: i=1; AL+hErHSFy3lFP/kR+bewJtj0sLVpVgdB8jhQD4NA5r3IAemw9IrKjCg+h4yeSOrIZPFnehaAYyeFYfd2o4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+v9JPkNmU2QG1oVklTrD++KFbrc1PL0aJmZaYDmYKeAUNVE+KE
	EYKAVm/Fnl5x0Q+D9Im/E7yEeokFJLqlC6y8rZX91+mYOr+wS/LFCmsgJWHNDR/R5//ydAooU2L
	1CaZi
X-Gm-Gg: AZFdTZdw3SDl03dRnAuZ4qqGpGm4uNQk9O+sCxvwW5Iyh+4xc2+G/5RUtLs7TN1WwKF
	k+QYw85B1mLjcWuJaarG36paYnZDPslHFrJCFZJ+nsmRaNSy03INk9AUoIiudgtC7FcjqT8T//N
	MTtd442YiwISx2qTIOpO1nhgqUMEEQBLnOwrLgq3zuZeuO8HndvvuKW1d5VPDXhaPykA/8yw1DP
	O2a69BKAJSjI5DcKzBdb9XBj5L5068yu6zqvGSHe3l26u7y33PsZ59ar9nC4orSwaB/9CoyViNf
	6SttT1ApNfMgslA0okVV9qqvKtiT1+XShyqEEt8k6ReRDVUNvxG0hCJZQ9BLgZPdkCuNoEC2vw2
	+k3qGNPt+bOkbT3VBVLLaIKgZ4/07u7s6jZ1QF5dBgQRqqsJ2IXNsyk/PhGmqFjdPVKGmssmkD+
	RkMMNW4PydtcOD9CJ8sQPjZ7x8AlNJtWpQTHnydvJW5M2nOLDcksYutO9xAY9gi7cVspWl1HsIj
	L5YjX8UjQgkuhK5dfzkfVHheeBArzLXD73NxGHE1CJjSTRilKZvlrA9mUnt4WZZMy31sAxduE9H
	/Lv/n8BHHYaNTq0H5YJKeBTy8GQQYGYPiWnKoHrRjT5gbDX3zDipOVIJ2/8ZCxVXOKCyvHyk
X-Received: by 2002:a05:6830:4423:b0:862:aa2b:eae4 with SMTP id 46e09a7af769-863f89fe06bmr13923724a34.24.1796745896772;
        Tue, 08 Dec 2026 08:04:56 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm14744034a34.23.2026.12.08.08.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:04:56 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 1/4] pNFS/flexfiles: pace writes that have no layout and can't use the MDS
Date: Tue,  8 Dec 2026 11:04:51 -0500
Message-ID: <d2298777b0ac31ccdbb7d39feead27fee6aea400.1796743872.git.bcodding@hammerspace.com>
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
it resends, after the pass has unlocked its folios and requests.  Other
writeback stops there and leaves the folios dirty for a later pass.  A
fatal signal ends the wait, and writeback checks for one before every
resend.  nfs_wb_folio() and the O_DIRECT resend already wait the same
way.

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
 fs/nfs/write.c                         | 15 +++++
 4 files changed, 79 insertions(+), 26 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 6b61dcaff29f..1a4f92810793 100644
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
@@ -1243,10 +1290,6 @@ static unsigned int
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
@@ -1254,26 +1297,19 @@ ff_layout_pg_get_mirror_count_write(struct nfs_pageio_descriptor *pgio,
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
index fa08602678c7..716b06cd926d 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -660,6 +660,7 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 	unsigned int mntflags = NFS_SERVER(inode)->flags;
 	struct nfs_server *nfss = NFS_SERVER(inode);
 	int priority = 0;
+	bool resent = false;
 	int err;
 
 	trace_nfs_writepages(inode, wbc->range_start, wbc->range_end - wbc->range_start);
@@ -697,6 +698,20 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
 		nfs_pageio_complete(&pgio);
 		if (err == -EAGAIN && mntflags & NFS_MOUNT_SOFTERR)
 			break;
+		if (err == -EAGAIN) {
+			if (resent) {
+				if (wbc->sync_mode != WB_SYNC_ALL) {
+					err = 0;
+					break;
+				}
+				schedule_timeout_killable(HZ);
+			}
+			if (fatal_signal_pending(current)) {
+				err = -ERESTARTSYS;
+				break;
+			}
+		}
+		resent = true;
 	} while (err < 0 && !nfs_error_is_fatal(err));
 	nfs_io_completion_put(ioc);
 
-- 
2.53.0

