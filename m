Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745903;
	b=KUW8/VkBbshBeuE8jaqiUMKTpbVB3dmYHKxWa5HQ7qo8oOdQQxYUYDM5BBPDc2gdSgZy
	 G19w/7UR54h/Aa00h8UpnnCEIau2OVImY0A+7xandG9MEaBcPeKr5r3lfCg/kuwb4PWvH
	 t+g8nikme8FKR0uNCcbN9Gja4GL+rlztC3Gm6cArJDidZWhu1Fc4XwlNNtTcXTpgAP399
	 vQt+mxB0NJiaq5+04F8X4r//YCzdePbrvP8HQMk1eZIO+Qym2uKNqdAbhh92+RajPjKUh
	 ltT5MAxIyanCUSMiALr3X2ftNAFC8LR2Kt2WlJqaqbkuIGG09+hofp+DY4GYh3Gco3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6QHRr/3f7YvH9lz6QxhQIcbOlC1VsycF2bJ+FjKaCDQ=;
	b=pw9flGG051FyjFrgQXw+liNkrCSVUA3xArtx/+63+vomiiWX2KaQ8xy+WoAXvo2TrYax
	 g1oFwzu1/dPi39oTU9JH7w4tZO2qo78Xt6Nz82md5b3PqkCClteCN0xzyodrZDU/pgiur
	 Y0sCg8D2kcn20HfvTuh51qLRvylPXt+ATL/4O8sXM90aymjGDKI0HYc6s0rxiCJ6SaZWT
	 MQC4X9Hz2TdyQ3+rR9QJ4dpU7qpxpf0Eyhb+RQQR5ahFRfOlPu2ZFkGIievkyQaUpRfvG
	 6W44teBdH1TPnOOIt1gbpN+c8VwkjQFCZAzqeWQvHbLAVz5WrGvlx4D742+SFMP/MQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=A93Wh79L;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E3F606A334
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 16:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E3F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=A93Wh79L
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8633b750a12so2437a34.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 08:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796745901; x=1797350701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QHRr/3f7YvH9lz6QxhQIcbOlC1VsycF2bJ+FjKaCDQ=;
        b=A93Wh79LzKUJrs8v4LNgbS1Yt1Me9LtuEuEHGK+kQn3EYHlPyufS1O+oEQu4urJCc/
         Fr8UOds5PSbWkGG7axNNfzCM2L7/2hDHNkvAR45F4y8LNFW+qbTYmjlwyLAuuLO9ZELn
         AhQ+9wwN7MCLq+e6s2nqsVp4lTx3p+SpZhA6nOWXPasUxZR2ivM1zLaWV7K+V6PyPaJr
         r8SRYcsXSN4+b6puFVqeF9mjAkrYkVPlPISe9iblTf+7biq6oi/BuBZKR3tjp2Du5qvt
         j7oXDSNAlu1Th+UruZoIAytIU287z9rvtiOwx66apvL8JOSSw8gEMM34Err8IRbOIF4T
         qxzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745901; x=1797350701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6QHRr/3f7YvH9lz6QxhQIcbOlC1VsycF2bJ+FjKaCDQ=;
        b=VnAcFn/WmWckCfd3EK4OHxTDw/+DgDrCM7l7I0xHrmVqp0BOl2SlDPh+c2QaQYxfyi
         FRYFICR2RMeubmxRlO+tchigcKlQrsl7/TRnxDzLXCAbhBbFy0VdvMHBqEH+niBP7h6u
         0TZ6XNrrKfS+TSLxllIWw+5VEUsSWVkTIJ/e803UY4Mkg2/gN4QGpMqL5PmcoLh0V24X
         eI7uSTszNY+3EbRnmXZdzizaEL05wFna6apd+WhXapThJYQoHeDX+s9UJGHcj+Hfbymo
         pq0vUD1B/OzuBYqpifx/MgPvdGNlkMttNIpe+HB2AfJjmgVDym3qlXK6xfKm64SvA3Ej
         N1/w==
X-Forwarded-Encrypted: i=1; AL+hErFcojtGy6F1KeKrQYfA/uLGEOVCo+tOZOt6Mw8X7/hnmGYCyBuvCNCJljRQ63aiDVC2daEr5iUA9vs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jgcvlyWqrCN1Zh5KMTFPThhNGxtCwczRHqmWfarncxSip7UpC
	Ec+PwrxyKth8sm2i0R/S5KJGMjhbtZEEUm6LfJiKE9nHnvJqGlUgXujSpdiTXACv/+7ePgjZKvd
	kERal
X-Gm-Gg: AZFdTZe0M5oVCDsvYlzIKwIyuWiU6Q0VOxa50uyTI3jFZAm8t3a+v175fdzZs4kMjaM
	xKW95kLk/kKb1NaJlAGrgSO8f+jvsk61/UlBbkPNAFtaBBcwQulWRPvjOgXsqqSaXdab9aXUxZ4
	7t6WIeqyPdIaAFGXdEKOsdLdY3rs1NNfyPBDBSKYjHaCmRe/QIm7T/QfO4SHWFnv/WEp/PDOUM/
	RaCuINZxxTAuVQ3zw03VgSBeU4T5TVIEemycoDPFh+PDh7+AkhRBl0j0MkIW1SyJNHB/FopYsNW
	UBffecJvYXsjV/PuZNlSpggsWC3q6IC+kGTcLuTdK0LSIh9T0UqdmT5031ODWTtnwHp/knpBTLY
	8Vk1LMfvtEKQyGWpZh6xMD0kHMDiU5K6FEsjTnfZMm9MBv4CCVMq5g0TL91LobskRxNeL5B6nlH
	Ts7iBwW4lZC3OB013wmsPE2lXiuqO3u2lCG61W1mcwlXB0/HOgR7onq0CFOb0EPw2FQbB+FYmRn
	ZsIGg8SKUJB2HfmoTwhTu+r4rVG6fm70Hw4vJDKVrTP0VTS6qSBtPyMde41Id1MgDDoRgqA63Vr
	DBOquQRLNAOoGMzD0O3h5QT2ZOcmCVxq9ePySefGw/Rta+W7zHWd4+irJpBwB5niJlylmLC5
X-Received: by 2002:a05:6830:4428:b0:845:156f:58b1 with SMTP id 46e09a7af769-863f89e1b67mr12371887a34.24.1796745900940;
        Tue, 08 Dec 2026 08:05:00 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8351063sm14744034a34.23.2026.12.08.08.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:05:00 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 4/4] pNFS/flexfiles: emit the pg_init MDS-fallback tracepoints under i_lock
Date: Tue,  8 Dec 2026 11:04:54 -0500
Message-ID: <50aa78cb3be4b475d824a587c0301cf51fe17a51.1796743872.git.bcodding@hammerspace.com>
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

ff_layout_pg_init_read() and ff_layout_pg_init_write() pass
NFS_I(inode)->layout to their MDS-fallback tracepoints, which read the
layout stateid from it.  When they get there without a layout segment,
nothing keeps the layout header from being detached and freed before
the tracepoint reads it.

The header is detached under i_lock.  Emit both tracepoints under
i_lock, as pnfs_mds_fallback_pg_get_mirror_count is.

Fixes: d5b9216fd511 ("pnfs/flexfiles: Add tracepoints for detecting pnfs fallback to MDS")
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/flexfilelayout/flexfilelayout.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 6833da9267de..801db6bb1454 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -1179,10 +1179,14 @@ ff_layout_pg_init_read(struct nfs_pageio_descriptor *pgio,
 		return;
 	goto retry;
 out_mds:
-	trace_pnfs_mds_fallback_pg_init_read(pgio->pg_inode,
-			0, NFS4_MAX_UINT64, IOMODE_READ,
-			NFS_I(pgio->pg_inode)->layout,
-			pgio->pg_lseg);
+	if (trace_pnfs_mds_fallback_pg_init_read_enabled()) {
+		spin_lock(&pgio->pg_inode->i_lock);
+		trace_pnfs_mds_fallback_pg_init_read(pgio->pg_inode,
+				0, NFS4_MAX_UINT64, IOMODE_READ,
+				NFS_I(pgio->pg_inode)->layout,
+				pgio->pg_lseg);
+		spin_unlock(&pgio->pg_inode->i_lock);
+	}
 	pgio->pg_maxretrans = 0;
 	nfs_pageio_reset_read_mds(pgio);
 }
@@ -1276,10 +1280,14 @@ ff_layout_pg_init_write(struct nfs_pageio_descriptor *pgio,
 out_mds:
 	if (ff_layout_pg_mirrors_busy(pgio))
 		goto out_eagain;
-	trace_pnfs_mds_fallback_pg_init_write(pgio->pg_inode,
-			0, NFS4_MAX_UINT64, IOMODE_RW,
-			NFS_I(pgio->pg_inode)->layout,
-			pgio->pg_lseg);
+	if (trace_pnfs_mds_fallback_pg_init_write_enabled()) {
+		spin_lock(&pgio->pg_inode->i_lock);
+		trace_pnfs_mds_fallback_pg_init_write(pgio->pg_inode,
+				0, NFS4_MAX_UINT64, IOMODE_RW,
+				NFS_I(pgio->pg_inode)->layout,
+				pgio->pg_lseg);
+		spin_unlock(&pgio->pg_inode->i_lock);
+	}
 	pgio->pg_maxretrans = 0;
 	nfs_pageio_reset_write_mds(pgio);
 	pgio->pg_error = -EAGAIN;
-- 
2.53.0

