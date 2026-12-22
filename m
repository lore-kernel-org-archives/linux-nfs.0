Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935650;
	b=FCtwS7/xdJ8KM+KrMe5Kzup9IKCP83pS2ES6dciRXf4UaNdME6wuvEoDcsj/rJTUxJXC
	 cNwXNj/wvJnVvDEhAWcUS8B+S8WwpBb86B9wzOgTM7HC7QsVzhlgSFz/Ptv/2YKAftrMh
	 xmVJ34EkLBJpTQDT1TRcISCG6mnZnIvU4GcPGtRMdmEUgXsG9AcZVIOsp1793oLH3ZVZl
	 zaW5Wse41mYbKpoGoV7NsRtSIOL6ukzPzV+VomWu9Pb7r8Z4Oj560tP159xoLzCFSVRwo
	 J1QaonHyY/Guk9ADl2hJdYB5ve7ovS1WOYgwz4NZc2ZNL0c4mAhCREo9RzDKd1viCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xrKfrItuJvtAnMXsFzNhPHjgxNNu83HumecZ6OJHtW8=;
	b=N3HOHReQQIY21daV9eyk5gApjZ7/8MrekBdy+2+Nz1WhU89XRZxAum4eQK4/tQ1wzntX
	 rDmGDVxhdBL3OP9LHNjJb/1+YFmJIp+uek1nCL+MH8fzZH3UTlJHOz7IRto6w3qJVxGAo
	 0XLQKDWfJ8BENr+5zksXaOVwbKRgFjx1wZu4dCJePGqTTwWh/IwFSM+HLNYh9hJlWPIxT
	 ibPOU5qqSDZyMmogAuZT0vDrbNMUIPuOlKQojZrm+O7gJb585mzgXS6RZ8rrDxUANHwcp
	 XDJ6Foe1SXGbpg+ED+yr8qDWEWgRlI8qjVocPTmrnOdFVc0mvdHrX3TKIVCTOu4pUCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6B3UEfd;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03AB606A333
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 10:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03AB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6B3UEfd
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so957806a12.0
        for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 02:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935648; x=1798540448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrKfrItuJvtAnMXsFzNhPHjgxNNu83HumecZ6OJHtW8=;
        b=G6B3UEfdwDEpdpP0wndO00af/ZGF/v+j00pnoELXHsd1xEGDBGLX/XWiRLzc2On2Or
         GJ7W0+MIKYqWa8Zn80EDHIBVm8do2hJk7irr7xe2wSfWNsUyIg4b/DodBktzplsRRhq+
         CUmYnbF54jlyytP1P5f+3XiwB7DGMz+gbMVk1Umcqr2a0dHP2s8i1+qa0sx6MwpYO2EW
         Tep2b1qpIHAQEEWPP7eSHQm4exIyvqM+BtzZodC4r9qE/RSuKwL35ELG3bsYWyankTqj
         b6FDkILFM2k1AyyDVZOke6p89BKsxUEGnzAkEpHpmBItQqPBkDnx9Q138fADPiv5YKS2
         +8ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935648; x=1798540448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrKfrItuJvtAnMXsFzNhPHjgxNNu83HumecZ6OJHtW8=;
        b=D2LAoEEGdcL7vAoGXMmZtctXwx7Pd4zZld/bs/P0qGXv/XN9BFO9GQg9VYPgYIazdL
         Ch1LTuF4FrRoH0io2DxXNDzZH2FL1zlHd/V6kuED40uGsCIxaNsbOb+qldvE8PVZigzL
         y7DK1PUuCBIA5SsMJMkq95b23/qu3nIlt8MyenQ8wqabGzKzTQoGYvrA4cA4Lx11dTXp
         63uRt5N/4hUuFMQLNgmUkgHRZZB/Lx2o3cVh/47Pq2mOsCfVV6LI2yVHOXfYP8raQNH+
         YUtsUfdRgoVsTu8oosPj8G8P6aRT2p3q5blLEa7J65MSCQ+Q138uxU/U8+8rN3/uTZt0
         4Obg==
X-Forwarded-Encrypted: i=1; AL+hErFs2PnDxHvGeaiAKNA91RAATI/K6h59/pDlQT/TQAv23j9TynLvnAaGbn0u9QSyjM5kPVnb0lL/LRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnJKvqq4dcg+ypSIfzGqVjFCFdlrciN8OBlgrKbSv4oshklx8h
	XNlX6h4W7w4PkvYJ2bmul6rkVP7r3eMDgaNynr+QRHrB2506zlPc0fGY
X-Gm-Gg: AZFdTZfj4x7pha7K6+JuZj0Yp0GVOp/DJ24tQW3jgF+aoKyfo4Crnv62Gy0h1rkc0YU
	p0TMFfJ6w5uD1XSVFf2XjUC7OH+dY8GpsnGkvfaovhO0wGSkxCPIX8MRWAmSV5sZj2HGQSmdP3o
	feZVaJqp/xPfxgqmreSattDbFv3dbPNVR04p6JD5ENKKfPp0l2WeydWBqr4VEAYfD2LHTr7WGoK
	OSABpryeYhZOoqNjCb4jItAwwQvqpBCRN84eQl2xJHTR8YlmzSRmeVQhOAUbS+mm1UngzwxuxcE
	9HKPHK8jDWHKHOMjLfDSqWmjpmvINb8/2aa4pSEOfxuWBunhX3ph8PdBkpg5gralwdzEC+biRIU
	O7rW/9uqJ/dtuNlxYBx2VL+SEMiUFgBkCn5+dkBFC/U0zE/808Ub1YQHPCTJlhv29GHFPN2AefH
	4xyQQXF2bCwD7Q2PSK3mdp/lgM9VEjNLbnEmewT7C0SstKHJ5bDI5ADHLxKI12LtLtEdhxhITH8
	QX6gIy7e9iwqPYd+/k8W0lqfQdMrMDlQtSTv39MP8agitAnPgXMaSzehBneIBZ/bkwsk3FMG86u
	MFHjzqJv8F8Q4f6JwThzcR4MmtcgfjiO94wCz1MjOr9tgYVwJQGHY1vgfRAMDg==
X-Received: by 2002:a05:6402:1f0b:b0:6d0:af82:896e with SMTP id 4fb4d7f45d1cf-6d268370da5mr1728265a12.21.1797935647865;
        Tue, 22 Dec 2026 02:34:07 -0800 (PST)
Received: from localhost.localdomain ([179.253.227.1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1796593a12.5.2026.12.22.02.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:34:06 -0800 (PST)
From: Haibo Zeng <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/4] pnfs/blocklayout: Enforce topological volume ordering and non-empty concat
Date: Tue, 22 Dec 2026 18:33:21 +0800
Message-ID: <20261222103322.8260-4-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222103322.8260-1-coderzeng@gmail.com>
References: <20261222103322.8260-1-coderzeng@gmail.com>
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

RFC 5663 Section 2.2.2 and RFC 8154 Section 2.3.2 require compound
volumes (slice, concat, stripe) in a device address to reference lower
indices in the volume array. bl_parse_slice(), bl_parse_concat(), and
bl_parse_stripe() pass decoded child indices directly to
bl_parse_deviceid() without bounds or ordering checks, which permits
out-of-bounds reads on volumes[] and cyclic recursion.
bl_parse_concat() also accepts volumes_count == 0 and allocates
ZERO_SIZE_PTR for d->children.

Change idx to u32, check that every child index is strictly less than
idx before recursing, and reject empty concat volume lists before
allocating d->children.

Found by static analysis (Invar Verifier).

Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Changes in v2:
- Preserved the existing two-tab parameter indentation in
  bl_parse_deviceid() and bl_parse_slice(), and dropped the unrelated
  re-indentation of the recursive bl_parse_deviceid() calls in
  bl_parse_concat() and bl_parse_stripe() (Christoph Hellwig).
- v1: https://lore.kernel.org/linux-nfs/20261214104059.215469-3-coderzeng@gmail.com/

Follows up on Piyus Kedia and Kapil Vaswani's Dec 7 bounds-check patch
(https://lore.kernel.org/linux-nfs/20261207170716.2905979-1-piyus@iiitd.ac.in/),
which noted that cyclic self-references still needed a separate check.

Verification summary:
  Entry:    bl_parse_slice() (:490), bl_parse_concat() (:513), bl_parse_stripe() (:548)
  Property: 0 <= child_idx < idx < nr_volumes and v->concat.volumes_count > 0
  Path:     unchecked XDR child index -> bl_parse_deviceid() -> volumes[idx] (:573)

Tested on 7.4.0-rc6 in QEMU (CONFIG_KASAN=y): out-of-bounds child
indices in slice/concat/stripe, forward references
(vol[2]->vol[0]->vol[1]), self-cycles (vol[1]->vol[1]), and empty
concat volumes all return -EINVAL.

 fs/nfs/blocklayout/dev.c | 30 +++++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
index b966186bd..6a415061c 100644
--- a/fs/nfs/blocklayout/dev.c
+++ b/fs/nfs/blocklayout/dev.c
@@ -301,7 +301,7 @@ static bool bl_map_stripe(struct pnfs_block_dev *dev, u64 offset,
 
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask);
+		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);
 
 #ifdef CONFIG_PNFS_BLOCK_LAYOUT
 static int
@@ -482,11 +482,14 @@ bl_parse_scsi(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	struct pnfs_block_volume *v = &volumes[idx];
 	int ret;
 
+	if (v->slice.volume >= idx)
+		return -EINVAL;
+
 	ret = bl_parse_deviceid(server, d, volumes, v->slice.volume, gfp_mask);
 	if (ret)
 		return ret;
@@ -498,11 +501,19 @@ bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	struct pnfs_block_volume *v = &volumes[idx];
 	u64 len = 0;
-	int ret, i;
+	u32 i;
+	int ret;
+
+	if (!v->concat.volumes_count)
+		return -EINVAL;
+	for (i = 0; i < v->concat.volumes_count; i++) {
+		if (v->concat.volumes[i] >= idx)
+			return -EINVAL;
+	}
 
 	d->children = kzalloc_objs(struct pnfs_block_dev,
 				   v->concat.volumes_count, gfp_mask);
@@ -530,14 +541,19 @@ bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	struct pnfs_block_volume *v = &volumes[idx];
 	u64 len = 0;
-	int ret, i;
+	u32 i;
+	int ret;
 
 	if (!v->stripe.chunk_size || !v->stripe.volumes_count)
 		return -EINVAL;
+	for (i = 0; i < v->stripe.volumes_count; i++) {
+		if (v->stripe.volumes[i] >= idx)
+			return -EINVAL;
+	}
 
 	d->children = kzalloc_objs(struct pnfs_block_dev,
 				   v->stripe.volumes_count, gfp_mask);
@@ -568,7 +584,7 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	d->type = volumes[idx].type;
 
-- 
2.43.0

