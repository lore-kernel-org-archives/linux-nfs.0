Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745900;
	b=vpxKdAIB08Gk+M+/bE5qCWwsi3Oa+dLVMQzJ2ooUoEPlxb2c0ifhMVpS3Qei/rVE9Dzh
	 OOQwqMmgTAHlPvDZpXg0ENkXbJm02o5z7PuF7PcRCmvyOMr7VqXE08+xR3c4lV40FYRig
	 ckqPwXVrAApe0QH1wcfaazZOBgqw16547RteePBO3cvOVutaXsKHxJojyUhNJpyh3O/qQ
	 EH+bYHmT8t3XV4F4G+WkQrxPxAkM5R9F5cSTfFBliUh/e7mNs9Afe+9gJyZIkxWLXeAF8
	 ZoyFegy0XDOOfcAq9W3jEBPkXrwoYp/ZY/L52nDBwj/yNgbv16709SSd0bg3UqX/n8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4O5cLdhqSpTgpCWEqFzkK8o1aLPKzTUVAz9xuXABcFI=;
	b=BecF287ZJK/EU3UsXjp+aqJfCyTRG6wM7bntmPWkIhuX4ovsnHKs0JCB4IDZPWOBpFq+
	 FFkUiYImnAZSSpNDwfzmiLcPfuTijmyzR+Rzzrme2li//50ujF8PW00IxJUuWCPYujtTg
	 HFaMlkPIv/+9X8kjqxPhM+/Za1HTrJesomFrOJiGsPM11dBG+L8yOPPA5fQdB6woL0h3l
	 xhsq5hEM/1FWMdRJmfvpND3udk5Oqo1hbPvFZT5an+jSIeNI9B6aKfYsGKwsu31gkZaI3
	 D68chfDefL90QxbLiyxI0n0HbaQ9sW9OoTY4DiqcVvhJP84q2Z97Ff/HnCrVx1y7lxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=TPYAv6EP;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7C2606A33F
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 16:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7C2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=TPYAv6EP
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8629c7cc36eso2824584a34.3
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 08:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796745899; x=1797350699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4O5cLdhqSpTgpCWEqFzkK8o1aLPKzTUVAz9xuXABcFI=;
        b=TPYAv6EPdduFfA6YNOJTQbBjjyBHLwav0bOMaKVWddVMuQ5jLP7A8MxrOlXAOGCoGJ
         FTXCxn/dedffIF3W7HrymOhpmNbz4AwzpdBguCtSwHkwIEIxT0wmOalXjQRUAfTw76sA
         DORlICzJtf5kAkjVQGqvCcxWaCgDDz6yTXrU9fP5jPhATA5gWTurN6M0YM2x/GufDYrJ
         gQozdiN72sbJVhslMPTVbF45A3YbqsMnYzMrSR6sQ3tMu/NHLy7iTmSMqfAql5bgX58/
         ClpXx1ljT9PgNoy96ucfnARTKxE1Oq6x3qb9LhiwWv1J5ALUfInB0eVZQhoXw6WZCbSQ
         777g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745899; x=1797350699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4O5cLdhqSpTgpCWEqFzkK8o1aLPKzTUVAz9xuXABcFI=;
        b=LZxzk7JAJNyajLLBb069stGREvbeaMz2UCSFJGM5Dj8khd1kuQJy6uB8wP7phE7XzR
         gH76/Fx4dFtXHcFXy0arJngWAr9mVfdiTwWiGVWtI7jbALzodbVCEWkS24rpmOaR/NGI
         AurrWcSgAGmDSSyBG/2cmk2lGTfmwEvjeY2UEasEDKED5fvmyvdCq3m04BUAfsSryn9a
         s2iCWFIgeKozApAXjKZWFv1Uk/oKKrogDxeNv5PXCmw8UE0wShfycKNymgd8qlFzX4ow
         3/Svd/6cTRIYiU4NEd19gvwqPLzR8qzArXn2Z1hjFVIazRRcIGLDEggYhWi2ZoFJ9mQj
         ftFA==
X-Forwarded-Encrypted: i=1; AL+hErGsE8caR1sxAo5oALE7o42YTiv9WmMcbpoNbpkHEI+SmQokPWdc7gY6UmuoSh9ye66pWiUGDTnA3cw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mvZSJrf03768c6+qnjB+0RnT7Y+xc5Cb10ADhgQ0GkMi+LcrN
	5F4rROROwG78Ljfm5sBa+nXXMdNYEYGKU9uOzexfD6BPaor1+2i0ipraNIN5+NYGaDtIUIQ4fKM
	lstsN
X-Gm-Gg: AZFdTZe80nUvPj0BshGGx7WxZMdKx5iu3JWrkUp1G7EurHeIRq8yriv3TJLrOxV8NT8
	4RT7U9w2kfS+phTGr6AjHs98t0Qo3ILjVaiyNGSP4khZOlSIWd025ruC303ytVfVqm+HWFiCxzo
	hqmpEGVw2yqn0oXjTNMj2pa51BjpxrptrXGzwZ/DgUOEBjqcFk0t/VScZOqQVYI0LY4QiG9qqCU
	UQtH5zG4JDG10BpS4SoKf+Y5Dk2VslwfJXDlxF6tlb46eEENbkyvvPeLvWHjjCjzMkgJnCXNxb9
	/hc7cvKjJSuvU/bK8ZQNTCPAQ8axTbWmRwwcXKiKCHPPCsKoQ3bzCwa62o0yidSJK0n2H5ERcc7
	hvoNBXfVmxyPOOeyI3ZBOdOKSJl4reYhw2r8hC8euV45LP6IllH6/x0jec6GjPAoUldEbu7oOOW
	x3fP/6XB+KB0WinYlAfAFcQB0IU1A56Fn4DDbxJpPSquc5lNgoo4wGFiqiUrFrWVtfd3vddUEcR
	89lvB1/GtFASYxW+NCgZJbthR03Bac9DX5csd2IrtfVlMwv8rMVIiVh41+DNt3pcSBnJUgLc5vm
	jDF5ndvJIm0c/sqxOsbvTkVCPsLY6Xe9rjrB6uO6j4djj3j0EeUjlB4jctkwCI+Q6TTU7DS+gWY
	2EYGQ0WLW9BKJZ+BGUA==
X-Received: by 2002:a05:6830:2b0f:b0:862:cfd7:747 with SMTP id 46e09a7af769-863f89105a9mr15212693a34.2.1796745897829;
        Tue, 08 Dec 2026 08:04:57 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm14744034a34.23.2026.12.08.08.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:04:57 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 2/4] pNFS/flexfiles: remove the layout-header NO_IO_THRU_MDS bit
Date: Tue,  8 Dec 2026 11:04:52 -0500
Message-ID: <a989d1b48084254a6f107209f10ca502d8ab0370.1796743872.git.bcodding@hammerspace.com>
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

Nothing tests NFS4_FF_HDR_NO_IO_THRU_MDS since writes moved to the
inode's NFS_INO_NO_IO_THRU_MDS bit.  Remove it, its helper, and
nfs4_flexfile_layout::flags, which held only that bit.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/flexfilelayout/flexfilelayout.c |  8 ++------
 fs/nfs/flexfilelayout/flexfilelayout.h | 16 ----------------
 fs/nfs/internal.h                      |  8 +++-----
 3 files changed, 5 insertions(+), 27 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 1a4f92810793..dfd7ad44933a 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -643,12 +643,8 @@ ff_layout_alloc_lseg(struct pnfs_layout_hdr *lh,
 	if (!p)
 		goto out_sort_mirrors;
 	fls->flags = be32_to_cpup(p);
-	if (fls->flags & FF_FLAGS_NO_IO_THRU_MDS) {
-		set_bit(NFS4_FF_HDR_NO_IO_THRU_MDS,
-			&FF_LAYOUT_FROM_HDR(lh)->flags);
-		/* Outlives this layout hdr; see NFS_INO_NO_IO_THRU_MDS */
+	if (fls->flags & FF_FLAGS_NO_IO_THRU_MDS)
 		nfs_set_no_io_thru_mds(lh->plh_inode);
-	}
 
 	p = xdr_inline_decode(&stream, 4);
 	if (!p)
@@ -1161,7 +1157,7 @@ ff_layout_pg_init_read(struct nfs_pageio_descriptor *pgio,
 	 * MDS there is no fallback to take, so wait for a layout on the
 	 * same terms as the -EAGAIN above.  The layout hdr that carried
 	 * FF_FLAGS_NO_IO_THRU_MDS may itself be gone by now, which is why
-	 * this asks the inode and not the hdr.
+	 * the flag is kept on the inode.
 	 */
 	if (!ff_layout_inode_no_fallback_to_mds(pgio->pg_inode, IOMODE_READ))
 		goto out_mds;
diff --git a/fs/nfs/flexfilelayout/flexfilelayout.h b/fs/nfs/flexfilelayout/flexfilelayout.h
index 6e3e2a1ac62b..a7520cf47bc4 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.h
+++ b/fs/nfs/flexfilelayout/flexfilelayout.h
@@ -120,16 +120,12 @@ struct nfs4_ff_layout_segment {
 	struct nfs4_ff_layout_mirror	*mirror_array[] __counted_by(mirror_array_cnt);
 };
 
-/* nfs4_flexfile_layout::flags bit indices */
-#define NFS4_FF_HDR_NO_IO_THRU_MDS  0   /* any lseg has had FF_FLAGS_NO_IO_THRU_MDS */
-
 struct nfs4_flexfile_layout {
 	struct pnfs_layout_hdr generic_hdr;
 	struct pnfs_ds_commit_info commit_info;
 	struct list_head	mirrors;
 	struct list_head	error_list; /* nfs4_ff_layout_ds_err */
 	atomic64_t		last_report_time; /* Layoutstat report times */
-	unsigned long		flags;
 };
 
 /*
@@ -193,18 +189,6 @@ ff_layout_no_fallback_to_mds(struct pnfs_layout_segment *lseg)
 	return FF_LAYOUT_LSEG(lseg)->flags & FF_FLAGS_NO_IO_THRU_MDS;
 }
 
-/*
- * Sticky hdr-level mirror of FF_FLAGS_NO_IO_THRU_MDS so callers that have
- * no current lseg (e.g. between LAYOUTRETURN and the next LAYOUTGET) can
- * still honor the no-MDS-fallback policy.
- */
-static inline bool
-ff_layout_hdr_no_fallback_to_mds(struct pnfs_layout_hdr *lo)
-{
-	return test_bit(NFS4_FF_HDR_NO_IO_THRU_MDS,
-			&FF_LAYOUT_FROM_HDR(lo)->flags);
-}
-
 static inline bool
 ff_layout_no_read_on_rw(struct pnfs_layout_segment *lseg)
 {
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 5a5c1b960546..208c83cc1d99 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -557,11 +557,9 @@ static inline bool nfs_file_io_is_buffered(struct nfs_inode *nfsi)
  * FF_FLAGS_NO_IO_THRU_MDS in ff_layout_alloc_lseg()).  The RFC 5661
  * mdsthreshold hint must not be acted on for such a file, since the only
  * thing pnfs_within_mdsthreshold() can ask for is the one thing the
- * layout forbids.  Servers are assumed to be consistent in their
- * no-fallback policy per file, the same assumption
- * ff_layout_hdr_no_fallback_to_mds() already makes; if one were not, the
- * only effect is that its mdsthreshold hint - a SHOULD - stops being
- * honored for an inode that is already in core.
+ * layout forbids.  Flexfiles also retries reads and writes that have no
+ * layout segment instead of sending them through the MDS.  Servers are
+ * assumed to be consistent in their no-fallback policy per file.
  */
 #define NFS_INO_NO_IO_THRU_MDS	(30)
 
-- 
2.53.0

