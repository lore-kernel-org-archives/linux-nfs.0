Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316882;
	b=UiTuggPXLThaMu625USH5JaWnZrdN+XSaC4tfMyCR7e06d94VJh6WV/FSVlGPV3NS7RM
	 wPi4Ipaz6/k5gcJhZoFTBQqfmL1365DWcpPor9uv6YaO9rFeoOCpRX18hwo9wcmSAbZZM
	 TPSzxXqml1um9XVn93EdxYYfTJwx9cnguTd0IUAjElle5G6VDgJtlG7z7A6oNroG2ZN3K
	 /MAxFYfgXb1l6wC8G6F+vOA0WaYU6Sv7PubARh11OcZcbsDcr4ut4sO5xae1Wia6+ANWG
	 I/w41NKAcctJIaKjugl25bKGEPZ4CJutUp+ZMxa4qwRe5xRdMmqvZlld4uD52pp38lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eUgK6nsVJJi6iK3tULkbV75K26A0MbqBsSlgzEn55iU=;
	b=z/F1SbzjeMeorDzAaFWHOOhVK87L0O9QGzAfmzt19wlTyLJAlzpl4GdeHhhHfof1gt/3
	 +4xcUN+y/1IgWmAa3Go/iYCOOHlzGsykb1t32RHDpf/Iffc7pAwkgk33MfA5lgvTfYehS
	 qBJX2WJysTjVhxABMrFQFVSEY5VEmQCcKJ6duO9yTAishq8MZugPXNUc3Xc4OgZVvpNdC
	 ZQ4+fYOinN+EVh925BQOslQa3SH6Fe9SSW+TLomyg5fnOcRg5KfQN9N4/Zw0E2zxlUCWT
	 N9ujQCXBhJUni3f21DHRzie02Gg4kkjE+Gb4cSGn6BO0OTfUD3ajhgRw1bmQ0dwjOTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=fA8pDuGm;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232AA606A339
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 232AA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=fA8pDuGm
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8253bc5a613so59199a34.0
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 08:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796316881; x=1796921681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eUgK6nsVJJi6iK3tULkbV75K26A0MbqBsSlgzEn55iU=;
        b=fA8pDuGmMy4e5/Bt7XkkgfDuf1e8M7DlwQAgVRmF7jdlYTbGRNWfYdm+YcliEmd/lT
         yDpF7063MrRzmzyx6hmYY1zFK3zhlTMN1/uDjZcZ0waz4hAbkzb9soqWycD75YA2kr1y
         FQX73r8qdZnBLvcirqoMS5ZTg2mxGvLSKwf0v1SH8sHaoONWRvoM9HIl2iz8bAauEjZ0
         Kfre64uinUdtVlYmPR9ovw4yRyAmZr0Rf20dPUxONNeWZ2M8BpK5Drt/ufTMY03wRKg4
         kurX6y6nnTPqgJTMqIndBDxCQ9+u9JmAC8V64MqoW+Uj1wNb0NM6HpP7V1ymI1mGRjkq
         1K5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316881; x=1796921681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eUgK6nsVJJi6iK3tULkbV75K26A0MbqBsSlgzEn55iU=;
        b=uhzBIv9QQijOuKEGSiErQPqPFS0uZPUnXKA3FLC5H6X8IRiaVLv43ZGeYAvZK8n3HW
         9WpCVp5Pluh3J4LXUkBLTSlFN+FOtDNxmaiwKfGRbU429pBUPS7IhjWdwLJT4n1nTMpu
         r5iwHGlePaRKj8dG1Wa/OmssyjpcT6jBiU+QNDxdEnEo/U+A+ffPYiESinqb5rLT+WWa
         SZ5nHlwCrd10joZ7nMYYlo6v4Di6WnCCr9xm+0V9nHuK9uItu2q7RPObE22xyLRC62zp
         5Nr/ag+MY5QVevdLS93JezG0vqcIsQidnn5CVuvDdM3Kivl2geGYStaXXjdRXdZcQJSu
         JnpA==
X-Forwarded-Encrypted: i=1; AL+hErGurrGRu3jeKrwE6l2gepFusEyzJzAfBk3v5L7UgXr4bEKvawOyeOMtYiXFy93ZErDJU7FepvX8/o4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FQOHPwl3uui/0C6Hku6uz+ZBahu9ostcY5PNDtRC2l/WLE0Iw
	Yj4+T65147Q93fVXym1uw5699Dm2v5QQdTe4v+QGo1vdL12O4l5BK8wLFG+sIqyL7J4=
X-Gm-Gg: AZFdTZedzU/TawDR8ECSOB8UlOHjNw1iO+uCtjXRJImQESvxiO3Luv9a1qQt2h/ZvRC
	FKL2xQ5A79zp6EqXwkYXN5i/+XnA1Cd/AHkb299dU7fKpY0LZXIzMCPaFLtytn/0N4nCEPE6hhd
	Z4MQTd3riN9otto27FFnW93e+3YHgvGoG1boG9vt3ERwlFAJ9vchUtwY/miWlPjjxB8MI/4xcyR
	hWXkKFH57QY19riYamuNL1FQJ60cmD0c6xLTx60LfjDUpx6szMJNCqoX3PFkT8nifVJMtedVyIa
	lhifsiPChU2y/Cn80TryLHElhCGBD/6CL4DHyvxHNEDsywhpYIlTZV845m0dj3SjwN8HZOui3p6
	bgcpROPlH4Pnm9kgr9Ew7hLl/wABPttgUtLOMQa4/Q9NHny8t/nwLzYhtYvXaxtnFJmaDkoU05M
	n8lRXW+baloXmZ5UDK5GlRNAObQSqoyGg1WjDFflFvU46fqA2nkpTgmmrmgd63bIUsKktseXxMg
	UgkN8Syryxjdf55RWKRV9+717omDrUNKk4Y/zC73cGWC4LiQDviglQY76eUojB3+BvPUQ2AxrMK
	qncvxTEyq4nCWktoEiDT/r7fkRmNGbzVHN1pMwFAe8BreGEVUERY3ar57EGfORJrkq3nvw1cunD
	KrkA8luSZUQFwimCb+w==
X-Received: by 2002:a05:6830:a1cc:20b0:863:2172:f8ec with SMTP id 46e09a7af769-8632172fc04mr27739920a34.14.1796316881000;
        Thu, 03 Dec 2026 08:54:41 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dcf38sm31827030a34.9.2026.12.03.08.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:54:40 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v4 2/4] pNFS/flexfiles: remove the layout-header NO_IO_THRU_MDS bit
Date: Thu,  3 Dec 2026 11:54:35 -0500
Message-ID: <536867a9059eed62970567ddb30c63618e98fc20.1796315321.git.bcodding@hammerspace.com>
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
index 2360fa787bfd..2b9ca3cac73c 100644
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

