Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316884;
	b=iX2l/AZaxrnj6/b+4SgFRdJqjAOHZXaB5J8v6mebC5S5W38dDPbzrM0XrJr9/2Xq7MM7
	 flqixwZMDf8GieO+B1fJiuZLp3NFlqYE5Z5xSoiQcwA7VoBkBL+TPbOq1CkptA3qALmsR
	 LTunxb+pKKnraGo1kPpJcXtPERbwXyyTL3aewrpkMsOnDSNTq+Xv+/8gepvrzMWCCqboR
	 RWXJ57TPgPkMXX9AN5teXCcpf0vEOTbFeSD/q+JjCsh1ejJlleC85DDvVEklydXlOQ6LP
	 X0gr8shmPO/tBObjgCFN8nJJl8vVznWHpv/H+WQHUzC9I8fAU63fzGuOEjiSReNQ3/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g+FX/1LEyR6sew6US0SzIvwtntx4BqOtFEdhld3g9l0=;
	b=gwTjT+eU1M9qbvK6f0CLg0jCMdjLjplyqpgoAR/jOO5oubY/vHChFdUFM5UCBo3Xp6Qm
	 8qmTzJRcPubkmJ9rfXmEsGqCSZIf7rP/A/QG1FbeuJouR1KpgDuzB/dSCrBbcgQxg7Oba
	 3q3l7Ug0IEO0opLkRt0i0aL1BkHYizrwtOwt+z1f29IxVQxleCokElde0irSpysDh2VC5
	 iHYBB5KCDqoo2ytsORRYzH5nk5tEttOPOpDEqDBD/yUL+Z5jpCYxIIvBkNE3xtz8YFfpu
	 k/PnVI7v6iyv5v63Frx9iVKvb0If83y2HwofDtSiLWdVJREMlQLxWoPEY863eFhKBFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=gM8ObtW+;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD07606A337
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 16:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD07606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=gM8ObtW+
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862b3938d98so30436a34.3
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 08:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796316883; x=1796921683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+FX/1LEyR6sew6US0SzIvwtntx4BqOtFEdhld3g9l0=;
        b=gM8ObtW+8weIeFzs93ht3pX0ufYpvcMScrIu5E1xnd8+EYSQjsmVnFV2VkQCFhsrzc
         xSwI74YSHS1XOztAZUZfIrm6jM0lGf0cmW4tBDIfUjZ1ChSoBtzIhkFIYEDFndromB2t
         j/vWey63bA3CoH63S369fuAvKanJ/LA/r6LqxYRydRSbuEP/ZeglM/K+cyHTcMcySIej
         F/qpKzKqdGoFBxg4Pf6T0iNZPFE8KcJAHRLCPNJSK6Vnsj7HoK6Qc5mQKy6AaZjuwfZJ
         IcNlrmBa8cnXncpLzSAgcfcTHE08zqVSmdRKMoDZrL9ZYaEASfScZ9zk9ptKGvLluf/N
         ukkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316883; x=1796921683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g+FX/1LEyR6sew6US0SzIvwtntx4BqOtFEdhld3g9l0=;
        b=c7YCi+KU1nYUX0Krhznx6vXEtDpdJMNxx2k/2HRyA4YuIFPsyITUD8glHZwShXEklH
         gTxyPM6xewa+QzTQbKwKMfavkhUZZBXGEisnR8IFo0PEu+ZqDrzS5OP4PER9ofn35sTp
         a5wJEf8wB9iYB7PmShCPItYHUPkE7H3aOk8+bv2HQorf9L/obk31W7p2+zxKaswz4XY7
         PsfreUtPRF8gHGSt9+wlGgqfQrCN/gR9AgXObGCmFcyreZMJgI9DvxMmvmMHTBG08lJn
         41VxTTTLwlqUd1Sj3gh3t9TZWAT04SHEJrpHyTfWjdBmoN8vwsuEp6wW7QaTAmx+oy0X
         G03A==
X-Forwarded-Encrypted: i=1; AL+hErFCrSCKvxp7AzrIPUijQQj/nPGeOGdn6UfryWDPeqU9znhSRjsAy7hoB/lQnGA5NCCdMADWtA6xc/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mjc7bkAHLLR19l4AZDaoUtLR5E2O6N7Z5pACMVoCU17REA5G7
	RNi1zd38992qRW9tt+ebzvZZHvGF87GD4026qBlzy91Ewq1ATNTq/f6aDlLgF4fgqko=
X-Gm-Gg: AZFdTZcfTo0RJ4pH5JKZBp66qAzoZ94RqSzzB1PLXuAOldgL79baOYFNSeEJR2wJmVh
	woWOaZadkFY4XAntoPTXqdh/gR6fEmbH9mUJWNTdKJLMyKl1SwyKLnpwwYEEXQgyk8208kWF6WM
	MwL7bJgkpr33PYKfP2OANFPoWq3f1mfxfwM+VQcs4jIorLQGD0Afzgbf/ocUMSCx+l1In8fyuzc
	ovKXNHIYyfbYI0nbGEh/aoQr9G+RJw18dPxFEoC3rRI9g5Q/Jvz+g3G6M6HsJwSZHil1Us7cdP2
	spZzM83V3ciLYBwb0Lv9Oq/5aAmIzwkGP3V1+rrjR7+3zWXbK5BI91gfHPqSkVR3/XKbbz3O/u2
	qHtJ5bS94AabN8grZl5ngz2/TwSunA9gjTcdMtgGRO3Wa18Bat1rRqNWzkl10U0B0OrZoZmnmst
	rF51Pc3+KD9P4NRHiDpRmL1pRN3Qq9ZzMsg+CiB5SuSW5kTwfbZPsmaxTLDz6guqJcPfDRAJhvs
	zuNqEi2DhFCQRiAl1m0JY+0T9kXZCVJ/eW7zhbIE8M/6DWJnmBYZFrYPmJ17uMz3Ij/CaQKEn6v
	fDwjLCUkSxyEuTYRl+Vb/nsqP8Kfsh6CV5ANuOwlmw159boL+J08P5qzTa6+6XWjd+k+4Mw/
X-Received: by 2002:a05:6820:628:b0:71a:f035:824d with SMTP id 006d021491bc7-71b7a55f4damr28194372eaf.37.1796316882902;
        Thu, 03 Dec 2026 08:54:42 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168dcf38sm31827030a34.9.2026.12.03.08.54.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:54:42 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v4 4/4] pNFS/flexfiles: emit the pg_init MDS-fallback tracepoints under i_lock
Date: Thu,  3 Dec 2026 11:54:37 -0500
Message-ID: <22d43054f09d788a94699479b92e6d36ef5d4154.1796315321.git.bcodding@hammerspace.com>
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
index 0402725a84a6..28d2aaf237d3 100644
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
@@ -1268,10 +1272,14 @@ ff_layout_pg_init_write(struct nfs_pageio_descriptor *pgio,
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

