Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306237;
	b=wu/7ucefZdnZ/tmTp7CyDKAMoJPx6RL7Gc4Whx6VnvnXyYb/aCjqp0fAaVRXiXINqvok
	 YgVCtDhyiQdXsqszwFiDAvPBOOazmWRilaeriMnyoCJCXYmK5oP1RqSwW+edsujmMfSVH
	 fraMewsnzIRTZOjU2O1A53zaL6xckSNexAHwmMsZO4nO50H2ftXEh4m5abR6N2sUTZ8HH
	 wiD+s9xTAiCwO+hg9fOHV9v9gg+keUT/mmBiUMwEjyPw0+b0NIpb2tPofAnEzdfLYFjPB
	 kdY2cKf4Vlxocl4ods6hfI67UsDkPiXxTqSyL6OmQvbeq542JaSOC7IO3yIJDJ9ktqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2hBZX6LIz425IQmjNlbKu7yxcSfT/ESp9X6lG3UtDI=;
	b=oatBuxlbCBdO9DQOMuALv4qkRCaXFSGyYKrd+/TAWXxpfozBD7NRoug1aprHPK2nuCbt
	 qYAmmCP5fJAbkC2fz6qfErH/sWO8sVLn3+pQMD8vlkyyyNDX9Q+zV/nV2ZNUJ37DcOX0/
	 9W5W78QzUqcNzrqSTZrlhFZlci+FnthI/ti5ekEqiYtc1w88xp2MtdqhBHg4+oKQLgYge
	 Tb7xUTPSsXWTPovZ7zV/O7k1GcCi+z5k8+cXMGjgD7F/n2AWtzAPTEYfGr97sInmvrp/g
	 qJ16j0tnXPRJtYXsEErxTUgEmxy1nfcPGFTUCEVZC0AIsh6UHBc8xejbOvLvieQ7Amw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=Hqyo4jv9;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1332606A32C
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 13:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1332606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=Hqyo4jv9
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57e47de950fso5381100b6e.0
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 05:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796306236; x=1796911036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H2hBZX6LIz425IQmjNlbKu7yxcSfT/ESp9X6lG3UtDI=;
        b=Hqyo4jv9TvVZTeExRP/Vg6OGXQe+4zjEvUWx1Xd2sA1Zam9C0udb7M7AQFrL1h1BXp
         X4n/5y4TbdEmHt4WbAKeXpMFN2mL9hOVIp66nMbeaOJi8bjPyYWvOx35tTtc5bL6QxWm
         7ejRwlsgcRphlKXQ+3KFfs/IVpt6SPSdC1BmeYNy1w+nFCWiMSAgNkQXXhT9BLutXUCH
         G5zpRNa9/GjM879rpbmBGs9IVhhsj1bbS4gUfjBuXp8j7ROn3+xQd8uOFDf4Oddm8hNl
         B40g/7Qmlyj1JrI+2LhMo4wd5u4vaBDzUxpiAOPA7doPCVqIexJAHex3avb92RNlETa+
         rixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306236; x=1796911036;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H2hBZX6LIz425IQmjNlbKu7yxcSfT/ESp9X6lG3UtDI=;
        b=2w+GX11ly6ir+RJxk1Lj+UR6S8HX8NlmzvpjQpC1wrc5w9Ihr2Tv9/f+D0bkY+8w26
         GVwHCnnFAkEKpFVP1rTetGZBLjMXP4Lcr1/uDcDhfSPpOUNXtfwpDe+n41COicBjRr//
         P+AIKKl0IRMrXgt0qnAzVhHHAwQ12u+Vqh1XpQLXjoVRZsV5/SFgt9c9vIoRlrKttMQ4
         PlWt3A8y/KcKuKi6eHnP+/e3/BmCZBW4JS0LJqEMEbQ54DdZk35SWp4w07AMqxpVqnFU
         jj++ms11qPH9eqT/rq7LKhUZyyoT3WkflneJI1wJ+r11PcDFXZno/kEbZttlQf+XcQzH
         Er4A==
X-Forwarded-Encrypted: i=1; AL+hErETfj2NF1Kv2yohHh4v4ascz8AtQ/U/hCrarvt7nfSvumXSs90dTkWASHoYWh4HON91tFhaFS2Nddk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/OUYBMVDufjW6OMiP1mu0qxEgC9tHWfmDnQfaQ2YM74bg+LQC
	asuO2f/fGHhE0SMnV3EnTtk2fFkAsH9EhavWh6ARMM0KPgbXqoYR4v1MoAem56vQaMZCB8u0agd
	ALB4Q
X-Gm-Gg: AZFdTZdizQjvSCpGR2/AHHgPats5onjX6IguxKUWrO40C3WwfNa3t6ARC/vYMQaSUOx
	q8jBxZmwQUBYn9wILvbQZsMik4tY264RyenKmnzfP74vmT4c+/bV/bE9xuOpLd9rZtxmkyJklfx
	YpbtlLJaKbQN8ylCl8e0Jksw/TSo1oC7KAKm19HFk8vF2loOu8D01HHrAkyG+PONyxI3CQ978/5
	/ZONKZTrGfsKoeuJBC7xoAshoe1Z2zOc3mSTV0lwWpaQ5TrMq8XYndzDJRysKAk+fPhw6sz88uC
	VzZDQQARONg18+PtelDp4f78lsclvuzIKxt9R+tYk/1pL6B9Ljm9VSI15QQkWiQewXXJGFlU2Ne
	294d29cdkX955RLfFyrMCdWniwEPeNtA/Pnh9k5VAcArFQYz0HfsqLDPQZiibcTCJ+U0lTEP4q1
	Np5kDFBT56uEePp6ixDHIKNOWzcSXoWJOhCB31ZyrYsHvrd+iueeFou1Bg6W3QCYq98IOAaHkR/
	lSPUcO0Z5/i3A4Wu0nBqDl8cWXkpBaCfx8HJxfpM+X67PutYm5WgOLdUaQ58YJVtpMaUxMlCFyx
	uGAUsnaHv+GrCicMv3PGtD9Td9yWNWbQXbG+fWT9t6iaQJHXKygPawdDsXmmBoJb8/FqrGog
X-Received: by 2002:a05:6808:4fe1:b0:4fb:bfc2:1a64 with SMTP id 5614622812f47-57a0b44cd17mr50566856b6e.31.1796306235542;
        Thu, 03 Dec 2026 05:57:15 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a350548ffsm30973955b6e.11.2026.12.03.05.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:57:15 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v4 07/11] pNFS: add a layout segment hold that doesn't keep the layout in use
Date: Thu,  3 Dec 2026 08:57:02 -0500
Message-ID: <f69e7ab5124c14f9294cc74c085946cb300763a0.1796306148.git.bcodding@hammerspace.com>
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

A reference on a layout segment keeps the segment on its layout, so a
recall or a return of the layout waits for every reference holder.

Add a second count, pls_hold, for holders that need the segment to stay
allocated but have no I/O in flight on it.  The references share one hold,
and the layout driver frees the segment when the last hold is released.
A hold also takes a reference on the layout header, which the segment
points to.

Nothing takes a hold yet.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/pnfs.c | 52 ++++++++++++++++++++++++++++++++++++++++++++++++---
 fs/nfs/pnfs.h |  3 +++
 2 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index d2ff78acbed9..58ba779a8711 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -595,19 +595,65 @@ pnfs_init_lseg(struct pnfs_layout_hdr *lo, struct pnfs_layout_segment *lseg,
 	INIT_LIST_HEAD(&lseg->pls_lc_list);
 	INIT_LIST_HEAD(&lseg->pls_commits);
 	refcount_set(&lseg->pls_refcount, 1);
+	refcount_set(&lseg->pls_hold, 1);
 	set_bit(NFS_LSEG_VALID, &lseg->pls_flags);
 	lseg->pls_layout = lo;
 	lseg->pls_range = *range;
 	lseg->pls_seq = be32_to_cpu(stateid->seqid);
 }
 
+/*
+ * pls_refcount keeps a segment on its layout, where a recall or a return
+ * has to wait for it.  pls_hold only keeps the memory: the pls_refcount
+ * references share one hold between them.
+ */
 static void pnfs_free_lseg(struct pnfs_layout_segment *lseg)
 {
-	if (lseg != NULL) {
-		struct inode *inode = lseg->pls_layout->plh_inode;
-		NFS_SERVER(inode)->pnfs_curr_ld->free_lseg(lseg);
+	struct inode *inode;
+
+	if (!lseg || !refcount_dec_and_test(&lseg->pls_hold))
+		return;
+	inode = lseg->pls_layout->plh_inode;
+	NFS_SERVER(inode)->pnfs_curr_ld->free_lseg(lseg);
+}
+
+/**
+ * pnfs_lseg_hold - keep a layout segment allocated without keeping it in use
+ * @lseg: segment the caller has a reference to or holds
+ *
+ * A held segment and its layout header stay allocated, but the hold doesn't
+ * delay a recall or a return of the layout.
+ *
+ * Return: @lseg
+ */
+struct pnfs_layout_segment *pnfs_lseg_hold(struct pnfs_layout_segment *lseg)
+{
+	if (lseg) {
+		refcount_inc(&lseg->pls_hold);
+		pnfs_get_layout_hdr(lseg->pls_layout);
 	}
+	return lseg;
+}
+EXPORT_SYMBOL_GPL(pnfs_lseg_hold);
+
+/**
+ * pnfs_lseg_release - release a hold on a layout segment
+ * @lseg: held segment, or NULL
+ *
+ * Frees the segment if this was the last hold and it has no references.
+ * Takes the inode's i_lock, and can send a LAYOUTRETURN asynchronously.
+ */
+void pnfs_lseg_release(struct pnfs_layout_segment *lseg)
+{
+	struct pnfs_layout_hdr *lo;
+
+	if (!lseg)
+		return;
+	lo = lseg->pls_layout;
+	pnfs_free_lseg(lseg);
+	pnfs_put_layout_hdr(lo);
 }
+EXPORT_SYMBOL_GPL(pnfs_lseg_release);
 
 static void
 pnfs_layout_remove_lseg(struct pnfs_layout_hdr *lo,
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index bbe56b682dc0..2b8e77f0437b 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -77,6 +77,7 @@ struct pnfs_layout_segment {
 	struct list_head pls_commits;
 	struct pnfs_layout_range pls_range;
 	refcount_t pls_refcount;
+	refcount_t pls_hold;
 	u32 pls_seq;
 	unsigned long pls_flags;
 	struct pnfs_layout_hdr *pls_layout;
@@ -286,6 +287,8 @@ extern int nfs4_proc_layoutreturn(struct nfs4_layoutreturn *lrp,
 /* pnfs.c */
 void pnfs_get_layout_hdr(struct pnfs_layout_hdr *lo);
 void pnfs_put_lseg(struct pnfs_layout_segment *lseg);
+struct pnfs_layout_segment *pnfs_lseg_hold(struct pnfs_layout_segment *lseg);
+void pnfs_lseg_release(struct pnfs_layout_segment *lseg);
 
 void set_pnfs_layoutdriver(struct nfs_server *, const struct nfs_fh *, struct nfs_fsinfo *);
 void unset_pnfs_layoutdriver(struct nfs_server *);
-- 
2.53.0

