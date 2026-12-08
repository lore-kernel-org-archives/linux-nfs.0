Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734713;
	b=3q/rKW4bUodQytc1/47L8oRH7ruQBr9BhTnPKjHnowAM8t5J4gzAdIPI4el17tnF7Fb+
	 TWnUuHt8GRKhR2bAAlW44q+cPUpbU3NuBLK443ThRgcHOzLh0Ux71E6JgdCgfLlt7BnQo
	 ITsET5Ezw2S6Q0MHAs+juxeAfpWwOdpLOL3LZBa0UXEn9YE/p5UVQFNFttX7wVKKZUg7b
	 LxmXMD66oL0sNUPSrU0pNOeJDEgNMazQcmZxNks2veXp0lTwf9F9VcTJx0mWfE446UCAA
	 FDm9lQ6e4iwNyQk+x/D4Ldl/jxBp5chqPznKalqVIg69QDryYdIdsZMYJnsoN5uBAig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FRL5T+iPF+y/rnaQ3TBsXudXfoMS4eBfjKFXtyyApIc=;
	b=xshjBQkc+GlB6atGo9Pcm4BrInaFSQqnOcz7IYlXgPgUhVPlymnYTrbxjNXYlx9WcVrU
	 3ZvGwjyd3vNtjcocPqleNM/eFgRR5IX2Uqmsd+diwJB1G7Bsh81iifSHZvqN2V6k7qg7r
	 AiLGG0NDEMQx2Y5sx+2tsgKXDhJV38zMnxZ4PYVqWlvh/lOmyek9+/Z9tDQnh2Y6AUfbU
	 Q5egdSSzo1jJag3vaimz3iyT3qZIUsS54b0UlzB6UaLeWWBr/8Fj+LRKQes+7CL4reftc
	 +Ffb4nyoh8XI6JLtc41rrBZaK37w/q4i+2augzbMwcXKTfYq3lnpGHkrVaU1Xa3VoXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=UT+oUmzR;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54ADF606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54ADF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=UT+oUmzR
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862b3938d98so2231914a34.3
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734712; x=1797339512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FRL5T+iPF+y/rnaQ3TBsXudXfoMS4eBfjKFXtyyApIc=;
        b=UT+oUmzR9s6Q95srf+8ol1jnE9pFF1ojf8NTnHHfdXG0s8WwOUcLgs2oCALOOwcMr3
         vPVVAxgVGu7qMH4KA3fSlhpxKMHUMO0Id0xrPTp0VRv0vsMvM5kvxi3/T2jS1XcTwkJ8
         0K6Ef0vVt7BIOKhsRK14nRK2r18qfwTooFdgBX8TCF6qwdJxDpafBAbHn4A+TN9y7E37
         mM9wEVUFuySZxU3OXUeaIKVhOTsYkfdPEh7QqtaZrUxeY3YFJLpkOPQaq0HBERE8fKFY
         wjuDHZmnzHZ8jNfyyHMfdHVwCdJbaIa0lNaVjw8IvWTJ2VG4K73XK8JSm8xATeAbl4TC
         mEzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734712; x=1797339512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FRL5T+iPF+y/rnaQ3TBsXudXfoMS4eBfjKFXtyyApIc=;
        b=Ac5yvnpyDhi/MBXlRmGG5dPpGs2DU1rKhPjwC4A6f7B6HZljR+82hnTVnXXxAYViVK
         +tAnVC5lM9/f98D8J5C9Ar2GLOXcd65Y8N6b9xQOCDgD9ZfXWzJCzCDRTj75uDSlm8iH
         cXyH8lSyliNBE1fYLwsHRz1n+gyq9KziArRUr8MyTg0SFoRXcJJz+Kf4vnCuua4/e9FD
         RaTTZVB7b4BEFAp1r5a63s6zrGd0RXkUyQaArxuFf33BP4XwJNeb3NGuJuYGIXp0d8ka
         7sIr3X0uqxvmv2SiwXxDx5E7M4Hf+5hyQ8TlzQDFQe8JYBjhd+T/n3WQubYcnslLjxAx
         eS4g==
X-Forwarded-Encrypted: i=1; AL+hErFtX9kEqEvhHNUCEDoHZeFkOOBdQtMEPNXZPZRiaFQJy1BJPjJxn7LYUREbDsdmhDwmpuTSxWyj7bo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+R+t5R5DjhQoX52LpswHHah3tC+ka8wPMqFhWv5s3d08yDmkG
	IlfSzuU5G+/F7FXo2gQU7mronRsZ7hnZnUB4vPCBerEI0ji7wkQKtG9ihuv55RJEmgt9RYcDa1U
	atnNp
X-Gm-Gg: AZFdTZd8x1Z0arhB5MczA/o14LPHDicVJCyZBBWgf9B4TXz4vY7M8Cz2t9vO0oQh7OQ
	D67cboSY8YtUjLZ03+DRIHN5defoyDB2g1dhcHGxK+r2nmugZI92wtRydMuYmVDeOSh9tScl31N
	BRoE9qGHZ8iN9RFHCgeOVfQ71w4qDDYM9HDf7eF4b8SZl4Qcste9Lj6z8hnK/CdsBcVxYKRK9ji
	pBk/EYFZSVD6xnp0729yBVLZmw+HmF1ipzrd5F6HRvVn2Qj0egGPxZQJwq5WkpK4yJgeAXFU3MP
	uKbhifS1k1P5ualmsdIsvCiVcvBoo6QM5P/mNNAqNPQDaFdZfyTvN/y2rktsmMxiLJpDqsRd+vZ
	KasOSyM2xDufvkGdO3w0UH8Susgzo8Q6oQr3EvyPLcp0XIlyWTynMI5hxVk/I9FiL1zDg/vbSzw
	EK3671UNhCw0/11F0wDyOAPMohDi1TqTYpuKRi2drCi4Q+nfL+3a4McC9TbUldIN/YZiQI125pQ
	eJPXQ1RTFMlo+z7AmlLxV0U+HNCT0lwZQYPyApMWcm372+Pfg44/2TSdFc9PRAWQb9Fe8yk9FoE
	qiuv866MuJ91Uss6Fh9BQ9C5TqLDShJiFkaVZIvnGPVA1opKyEoMTvdURt2+A4I1VilcSzHpng=
	=
X-Received: by 2002:a05:6830:6814:b0:862:bda5:b874 with SMTP id 46e09a7af769-863f89a1b51mr15098062a34.10.1796734711974;
        Tue, 08 Dec 2026 04:58:31 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:31 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 06/14] pNFS/flexfiles: don't switch a busy mirrored write descriptor to the MDS
Date: Tue,  8 Dec 2026 07:58:14 -0500
Message-ID: <ba430727c86effd3c9c30fa3121bbb219611624b.1796732784.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796732784.git.bcodding@hammerspace.com>
References: <cover.1796732784.git.bcodding@hammerspace.com>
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

nfs_pageio_reset_write_mds() replaces pg_ops before it completes the
descriptor, so the completion sees only mirror 0.  Requests queued on the
other mirrors are never sent or cleaned up, the mirror array they are
linked on is freed, and their folios never leave writeback.

ff_layout_pg_init_write() falls back to the MDS from a later pg_init while
other mirrors still hold requests: when the layout segment is gone, or when
a mirror's DS cannot be prepared.  After the previous patch the mirrors are
sent together, so this happens when one mirror's request is retried during
completion while the others still hold theirs, or when pg_init fails
partway through the mirror copies of a request.  In that case return
-EAGAIN as for a mirror count change, so error cleanup redirties the
queued requests, or requeues them for an O_DIRECT write, with the
flexfiles ops still in place; the next pg_init starts from an empty
descriptor and can switch safely.

ff_layout_write_pagelist() returning PNFS_NOT_ATTEMPTED has the same
problem through pnfs_write_through_mds().  For a mirrored layout, handle
the failure the way FF_FLAGS_NO_IO_THRU_MDS already does: mark the layout
for return with the failing device and return PNFS_TRY_AGAIN.  RFC 8435
section 7 asks the client to retry with a new layout before falling back to
the MDS, and section 8.2.3 leaves it to the server to decide, in that
layout, whether the errant mirror stays.  The retry's pg_init then uses the
new layout, or goes to the MDS if the server has none to give.  A fatal
error preparing the DS, such as -ENOMEM or a signal, is no evidence against
the device, so retry that one without returning the layout: pg_init
prepares the DS again and falls back to the MDS if that fails too.  With
FF_FLAGS_NO_IO_THRU_MDS such an error no longer returns the layout either;
pg_init waits and prepares the DS again.

A failure to create the DS RPC client comes after the DS is prepared, so
pg_init has nothing to wait for and the write would be refused again at
once.  Return the layout for that failure whenever the write doesn't go to
the MDS, including when another DS is available, so that the retry waits
for a new layout.  A single-mirror descriptor keeps using
PNFS_NOT_ATTEMPTED, now also when the RPC client can't be created:
pnfs_write_through_mds() switches it safely, since its only mirror is not
freed.

Fixes: d67ae825a59d ("pnfs/flexfiles: Add the FlexFile Layout Driver")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/flexfilelayout/flexfilelayout.c | 56 ++++++++++++++++++++------
 1 file changed, 43 insertions(+), 13 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 09b5f8c8257a..49fa1894d1a0 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -1150,6 +1150,22 @@ ff_layout_pg_init_read(struct nfs_pageio_descriptor *pgio,
 	nfs_pageio_reset_read_mds(pgio);
 }
 
+/*
+ * Switching to the MDS discards the mirror array, so it must not happen while
+ * any mirror still holds requests.
+ */
+static bool ff_layout_pg_mirrors_busy(struct nfs_pageio_descriptor *pgio)
+{
+	u32 i;
+
+	if (pgio->pg_mirror_count == 1)
+		return false;
+	for (i = 0; i < pgio->pg_mirror_count; i++)
+		if (!list_empty(&pgio->pg_mirrors[i].pg_list))
+			return true;
+	return false;
+}
+
 static void
 ff_layout_pg_init_write(struct nfs_pageio_descriptor *pgio,
 			struct nfs_page *req)
@@ -1223,6 +1239,8 @@ ff_layout_pg_init_write(struct nfs_pageio_descriptor *pgio,
 	pgio->pg_error = -EAGAIN;
 	return;
 out_mds:
+	if (ff_layout_pg_mirrors_busy(pgio))
+		goto out_eagain;
 	trace_pnfs_mds_fallback_pg_init_write(pgio->pg_inode,
 			0, NFS4_MAX_UINT64, IOMODE_RW,
 			NFS_I(pgio->pg_inode)->layout,
@@ -2429,6 +2447,7 @@ ff_layout_write_pagelist(struct nfs_pgio_header *hdr, int sync)
 	u32 idx = hdr->pgio_mirror_idx;
 	u32 dss_id;
 	bool ds_fatal_error = false;
+	bool ds_clnt_error = false;
 
 	mirror = FF_LAYOUT_COMP(lseg, idx);
 	dss_id = nfs4_ff_layout_calc_dss_id(
@@ -2445,8 +2464,10 @@ ff_layout_write_pagelist(struct nfs_pgio_header *hdr, int sync)
 
 	ds_clnt = nfs4_ff_find_or_create_ds_client(mirror_ds, ds->ds_clp,
 						   hdr->inode);
-	if (IS_ERR(ds_clnt))
+	if (IS_ERR(ds_clnt)) {
+		ds_clnt_error = true;
 		goto out_failed;
+	}
 
 	ds_cred = ff_layout_get_ds_cred(mirror, &lseg->pls_range, hdr->cred,
 					mirror_ds, dss_id);
@@ -2499,21 +2520,30 @@ ff_layout_write_pagelist(struct nfs_pgio_header *hdr, int sync)
 
 out_failed:
 	nfs4_ff_layout_put_deviceid(mirror_ds);
-	if (ff_layout_avoid_mds_available_ds(lseg) && !ds_fatal_error)
+	/*
+	 * The DS is already prepared when its RPC client can't be created,
+	 * so a retry on this layout would fail the same way at once.
+	 */
+	if (ff_layout_avoid_mds_available_ds(lseg) && !ds_fatal_error &&
+	    !ds_clnt_error)
 		return PNFS_TRY_AGAIN;
-	if (ff_layout_no_fallback_to_mds(lseg)) {
-		/*
-		 * FF_FLAGS_NO_IO_THRU_MDS: force fresh LAYOUTGET,
-		 * never fall through to MDS I/O.
-		 */
+	if (!ff_layout_no_fallback_to_mds(lseg) &&
+	    FF_LAYOUT_MIRROR_COUNT(lseg) == 1) {
+		trace_pnfs_mds_fallback_write_pagelist(hdr->inode,
+				hdr->args.offset, hdr->args.count,
+				IOMODE_RW, NFS_I(hdr->inode)->layout, lseg);
+		return PNFS_NOT_ATTEMPTED;
+	}
+	/*
+	 * FF_FLAGS_NO_IO_THRU_MDS forbids MDS I/O, and
+	 * pnfs_write_through_mds() cannot switch a mirrored descriptor, so
+	 * retry.  A fatal error is no evidence against the DS: keep the
+	 * layout then, and let pg_init of the retry prepare the DS again.
+	 */
+	if (!ds_fatal_error)
 		pnfs_error_mark_layout_for_return(hdr->inode, lseg,
 						  &mirror->dss[dss_id].devid);
-		return PNFS_TRY_AGAIN;
-	}
-	trace_pnfs_mds_fallback_write_pagelist(hdr->inode,
-			hdr->args.offset, hdr->args.count,
-			IOMODE_RW, NFS_I(hdr->inode)->layout, lseg);
-	return PNFS_NOT_ATTEMPTED;
+	return PNFS_TRY_AGAIN;
 }
 
 static struct nfs_fh *
-- 
2.53.0

