Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433670;
	b=qVtpoLl4l6uAKYZiEnkqR4E2nTZQIINn+mchYXfDGokexODOgmrg2kJNghH5hjXqN5/P
	 1LJkK4jQo8qSJ/B8x6MmnDavGU1TTsvobhEfGVX0vZu8wGYr1uc7yHvRqc9l73UcMtpfG
	 X9co+TBKoYMP90teOYgZngYEOLkfj5hr4nal6Uv/Ss/YIFm6uY5FEfPMXXu33tNN9idxo
	 b7g2n2Kmo79blqMrtoefARpoE1u0cV/tmeaYuK53vybHjwWO4m/DEhi7BffD7wwgmCbm+
	 sEXk/pZr/rIYFfkvmZB0T/I02URJJDRHfKIU09LNjwU/uPZKVRom81JVD+f43c+u6aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JEpAWMSWqqTyBcC584CRVzAz7BMo/vsByd/A5vH1r48=;
	b=3zsMNcKKkY3IEfHgK1UHbKnKNgATiO5l7ZG/MtHy3I/BHfC1mzjNLMEULa4YhZQwlP6P
	 okUj7axXWvGf8GCKTysJZlHsRA30ARLlwX4r5AZesxmGYn0LBoiz2pXBdrrSWoUcNGK2E
	 qE1mrXv3/tSEq4Hfqen93vIvJOE9PH1bnrVi0C6cBWELfmoMmfHDGqd9STPzUbklIObRu
	 pjQml9Z+RyZ0MBA0c+02RZnCB5K5Xhzb/2xv9UeZLOuXY9dFpyJjUi8xgxIEo8ywh+vxA
	 8eeh60Ewt0jrja/jhIbZb8HUNDIYktJ1/jTMVKKqd0fQQWfA2kOGqtJ6RrdQYbb3Lpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4Y9krtD;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F54060A2629
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F54060A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4Y9krtD
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso2063948eec.0
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433668; x=1798038468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEpAWMSWqqTyBcC584CRVzAz7BMo/vsByd/A5vH1r48=;
        b=B4Y9krtDBm2PVY95V/STjAEvUA2zmHDp+i+fAF+VPEFzWaX81gpPNS0mPoCmuJkXx7
         XQwwUiGxbASU5DSe4AuQw23kRrEj4x0sf3YL9xuLCh4CNcRucG1G5QRoon8wVzB3AH9X
         WG/lhsq1k85RSTRy4mmcZ1tIzb29/Pt+kguu6V+12mMeEXqut6ZIwPnEaAQ2hfFX1ori
         rFTBmQ0kdjajMnzErM/YVDboaUxQA3J8X2Oe7z5zB2AxFVlzLVa+mBhsNFTLqYtSg2oB
         1/Rsv1SmTApNaPfAcIfhZ6cNGEP8ZycIsE/Hf3eAtQlku4XO9FjqPtpSc3ugiIb7ciI+
         sPSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433668; x=1798038468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JEpAWMSWqqTyBcC584CRVzAz7BMo/vsByd/A5vH1r48=;
        b=0OwiLpNhZW0r23l83kWAJ7toqDp5V1+dkyO2wIAHe6fD/OUpI3qh9kxdv2lFoh60B7
         4Ak+QEVvLVpz+V3h2WA4qBQLzY9l3gEBk9Zs0M3m5q394o++pM05zgHmsShSNr4kZ7G/
         pAWSs+aDHzG51Ol1VGJpS/+rPvy20AL3ZYX1wlAFZSlqtC4aAZ1+XH7b3EcyPlyQDG+O
         VyRa4j4QkENWMSQgYHWwlURpEBIY93SRh306qkC6cu0s7FYu+0gZso9iWwrrraBGLEUp
         ROBaEo5kX261zBl0qubjxcT4Wcl7o1S3xTrRIrTlPRI4KZhGkt0OaRTTz30ahlrF+/mB
         gQHA==
X-Forwarded-Encrypted: i=1; AL+hErGI3XHZ137JxGkd+SFDClCvaxyAD3PLTplmlUYNBFKNMndnBg5CMTaxahz5W+2uWJzLMSbvf5I65+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR9FZpXj8OeI99d0r/PgYmRRlPFMlPYS/aHcq2S3cagUvmFsPi
	DhqD2olrWe46uyzyeMQx/LYrZBIiPYL71jhAmZSArvnlTGDD3EfplSs4
X-Gm-Gg: AZFdTZePANsqa1HwY+CiJ78BD4CsnZTYyj49E7G9sz0g8KNAMSucC2zS1+aBICxcihw
	Vg2lbZwsxvyR+jykS5BgnKjNsPbMhfTlNaDaPXQ62D95NI1k/tRHWGG4LDdMReLngkWNeLvg7EU
	xeKHobvK0trzHvIimBwlruoZodEeu+ptUCwkBN6QSDnJy/v9Bs0r61vc/3i7mlZqLIkifNNXdpV
	clvUrN0p2BSM3n4aiNdx61B0qjsEs28defk4uASBSwQcLD7H+eChbFJnCfJMpjo90T7hmCDcuXc
	qPs4SXIioI5KWmu5VEmb+QHfGQb3FgekpemvslukGsMETvrTNzvNA73TdWkfBne/nx62ZOLv6sY
	LpAqhVzZ/jKD1dAdUTycSRBFp5dT1sBeb6gEsMMnT2WPhhJJLMIz7oX8/OiB2YmgmhCMMF+O+UZ
	bX5KPNh2QIIa2jT1hpXRP7pS05XTERaRn401Lif+AursOoHRfBTSem3yrwMOhxGAn1hoL9GJURH
	V2KCbnRbqZ5DIXhRBDlR2Eekcl0IUk6dxw8EFV06UAQcT8/2U8M1rUVdVFx+40hOhmI542uw6dg
	4PwwlAylrVajk8uibxBcosfTmxPK+UDhWnSmrJv7RSqm5SEDOWXXaq+R5DMkuw7pSKY2yvpYAI7
	U/5FvPWToIpyrSx9u0nYu9OltaZIjTijkmGRm5fO7NMh6GNImswoUIGm/EUY=
X-Received: by 2002:a05:7301:5f09:b0:387:464a:9778 with SMTP id 5a478bee46e88-38a5766a375mr3318703eec.13.1797433668414;
        Wed, 16 Dec 2026 07:07:48 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:48 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 06/10] filelock: add inode_set_generation() helper
Date: Wed, 16 Dec 2026 15:07:26 +0000
Message-ID: <20261216150730.96063-7-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

On ext2, and on ext4 without metadata_csum, a file owner can change
i_generation with FS_IOC_SETVERSION. The filehandle, and so the key in
the shared bloom filters, contains the generation, so changing it after
a recall lets the owner request a new delegation while a VFS operation
is still waiting.

Add inode_set_generation() for filesystems that let userspace set
i_generation. The callers hold i_rwsem, excluding a concurrent
delegation grant. The helper computes the key before and after the
change and gives the delegations on the inode the new key under
flc_lock, so that removing one later records the new key. It then adds
the new key if the old one is blocked; a removal that recorded the old
key before the update is seen by that lookup. A real generation change
starts the 30 to 60 seconds again for that inode; setting the same value
does not. ext2 and ext4 will use it for FS_IOC_SETVERSION.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 35 +++++++++++++++++++++++++++++++++++
 include/linux/filelock.h |  6 ++++++
 2 files changed, 41 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 0c905a340a93..1e7795a430d4 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1631,6 +1631,41 @@ void block_delegations(u32 hash)
 }
 EXPORT_SYMBOL_GPL(block_delegations);
 
+/**
+ * inode_set_generation - change the generation of an inode
+ * @inode: inode to change
+ * @generation: new generation
+ *
+ * Filesystems that let userspace set i_generation should use this, so that
+ * an inode blocked from new delegations stays blocked under its new
+ * generation. The caller must hold the inode lock.
+ *
+ * Context: May sleep.
+ */
+void inode_set_generation(struct inode *inode, u32 generation)
+{
+	struct file_lock_context *ctx = locks_inode_context(inode);
+	struct file_lease *fl;
+	u32 old_hash, new_hash;
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+	if (inode->i_generation == generation)
+		return;
+	old_hash = delegation_hash(inode);
+	inode->i_generation = generation;
+	new_hash = delegation_hash(inode);
+	if (ctx) {
+		spin_lock(&ctx->flc_lock);
+		list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
+			if (fl->c.flc_flags & FL_DELEG)
+				fl->fl_deleg_hash = new_hash;
+		spin_unlock(&ctx->flc_lock);
+	}
+	if (delegation_hash_blocked(old_hash))
+		block_delegations(new_hash);
+}
+EXPORT_SYMBOL_GPL(inode_set_generation);
+
 static void lease_clear_pending(struct file_lease *fl, int arg)
 {
 	switch (arg) {
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 2bb0c489ddc3..77a9a032c441 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -238,6 +238,7 @@ int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
 bool delegation_blocked(struct inode *inode, u32 hash);
 void block_delegations(u32 hash);
+void inode_set_generation(struct inode *inode, u32 generation);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
 struct notifier_block;
@@ -454,6 +455,11 @@ static inline void block_delegations(u32 hash)
 {
 }
 
+static inline void inode_set_generation(struct inode *inode, u32 generation)
+{
+	inode->i_generation = generation;
+}
+
 struct files_struct;
 static inline void show_fd_locks(struct seq_file *f,
 			struct file *filp, struct files_struct *files) {}
-- 
2.43.0

