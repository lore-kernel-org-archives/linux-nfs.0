Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590657;
	b=VZd0Pd4QrI6K0SQUbRPgru5KTKjU3Gmo7SvCM/a6l3K6C6A0uhbQEJGez2Spa7WgtG+w
	 WLk/F6Bowi7RGIamUcqZudamuKjIx4qzvnlCnB9z6NFG3OyDCjTRSayyk7O8n8vnhcKcY
	 Mp0l9BBEfDmdVhsY5LJqf5bsNLrhYKlApnpLX2ECDb3jtezWuFy4qtNb2NJebbPTUBNDb
	 Z/tp4sNpP5m5jBY7gERZQNHw6nxQ+x9y44dRiITRv6Oxe/aOC7MrHCECT6aZutdABmHqG
	 l1RdlnTLW5gzJ7tTFsB6J1Qpy2V7BQhLcyPua9qnwz2mPhAJb14a7YRuDcuETJFvZ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ezBRkQwQxJQqecm2t0wwF6xoW/aQwaeNoQPhvvUk8c=;
	b=BcMGfuG3kfjK/QV6VcZOgxJHuGXiNt1JEskl/i+/gtuFUTYT5B/3XdVk7hjT+jAkzPVq
	 3bUFnsX936QBt3sQ0cJCq9F4XwVweB9xaf0D5xBt+M+9ee08I8lukuHWN+f+k2vT0+fNW
	 3dQ2oMkoM90KsxQBcsTPxh0WNC/deIOBwEadfkMnpZPfQVHqOUdjAskjMexaQeyHlKahE
	 P+aLioSZFnrSXH5NmjxY5/A22pTUvWLNxXY2NjeNOyAQxfW3IArVeE7r8HSq3Snp3ZSz2
	 eOaQKiL8mWZke81D7B/UAx5l7Cw7EcMUepNqb57qvYRNY9T2LI5l30e82rKf/TJkWvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2QD1PAX;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EAF60A383B
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94EAF60A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2QD1PAX
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so472048eec.0
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590656; x=1798195456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ezBRkQwQxJQqecm2t0wwF6xoW/aQwaeNoQPhvvUk8c=;
        b=f2QD1PAXM1GXVhIJSfGVqAcXwDWrvItc4bNEYMGjWRhY6QGfPZWpWWAvqDZ68xp+WS
         L1SEdcdCLeIw8tmc/WFAUcZhN2fMk5Ht0v0nNwtPRKxnc+BBemFpeEsGLzYntmoiY2Nd
         HHrT6O9B4uneSY/aSsFn2i+Z+LvxklRpUASsFHo/XuaX9y+o3G9qsvzkOyf6PxgEClwT
         9JHwx+1aqYdV6oh5+WA8LKW3UM5CjE4Yqmk33BAI2FtVOlitLrNn7YgJ3MO8NF0pFoxC
         WPTXkT2jec5FyTxoIHU7rU15Oa4LClV/sbyRVXDRWIhOa8yo93Sv0YIhRf/nIMsRd+Pm
         4jTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590656; x=1798195456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ezBRkQwQxJQqecm2t0wwF6xoW/aQwaeNoQPhvvUk8c=;
        b=2ktM28KjNlA2MbRabIKTZlrClsxC7c7V8y5Mrz8dYFrYNmarx2o2mL+EasuIZEw1yF
         /KdnQUg3gCsv0eYLGO+UdPlNpCyzfzFVsd/NtqhU34/6hWKbFXfEukjEqO4JZduB2eNn
         zLBnUah+hgmJZwjDJZZTPLMt1LoEt1lxj0pzfn9YcrN087eIRAAEZEoTDhKDUGiEWmll
         T9Iqj286O49HITtTxLniXkJZnomgiLHmNQSMisgPCj8v+dM6pczXw/z46UPI91coItmn
         KgvMg3GePzmjZq7qTgEDIx+dGYR5rbNVO6zUM2aVYnFy3US1bfGmhdqxOCGnns3kKFzy
         2epw==
X-Forwarded-Encrypted: i=1; AL+hErHzX49t60ErP9Si24whAj7cbpmWOJIRzBHR+OprFFzhT5aMIWedD/jQV2oKD/BFIHnHUjDPNCPQXlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5KUhKxA9sQ06KWRThiW0arWwjBVasldoc1/7xjp2df5M/38Rv
	my8lGrwHzTiI3J3TRGcoD5OuE+RUvCSeoSWCr9nbXBP3Pkti+F03uFNP
X-Gm-Gg: AZFdTZdv4njpDS9KtqXTaPngztFe+O7BzD1cdVq4BxNi1d7BRJA3xHEN8EY31VqP6R/
	Ij6Me57YFPfWyRr/7Yxj8BuQP3yHqhJQ5PcEolpHFeIsMLRQVVwx92mf2yQLPKpRLOGrjBbiEGT
	bw2abs58yQ33JvQ0Rj6hMTmY6xL/SsRIC/UBJjccWe5EFSqpbYN6mfjrz29AlnjjZ21arLN1mx1
	0uaxQl7ydh0X4Avn9FSzIn4pDPbGIyGLwdBM//hBPoeqIySyGH1yWl8T1Huwc0qNJt/n7Gzo33x
	l3rv1NbJEy/QusHlNgPRokPfvJBbfy1zvO2XNFUGqtWnHrZ7ysJ/1xxJRluhPaRng0/6zVOMtiE
	oedkrR+WuNvtzfeR/I1RPEuubnxw5kFBfTuXIGyo6/6UGdlLZA6lVlC8xK8Z3GFkgVPLhK1zadN
	zY42IkGEawX7Dv72FpEbLFNVlTM+OJmrR73xYduQVRAbxvwkRJqpgCGscsczUBXqsrHer8IwNNb
	kjjk9XY73Rcpj/ePVcxGr2UfnRVK2crM7gLXt1bqQ7du7d0Tlv2idizjYEB89hP4YXtCf9DKiaa
	nIT+DOZPpNvudHen/rs5Jf3eo3hJHw6QqjB9cCMhsBJ/m6IedYOwX9NREZPF7ARMrKpaymYEmOd
	EPRRsBTGpZZfQYFQV09VTUzvfSa/9FenSTBRuv5zpVsUKb1o21yihGleXaEg=
X-Received: by 2002:a05:7301:5781:b0:38a:532d:86ac with SMTP id 5a478bee46e88-38a721ef557mr6462971eec.1.1797590655648;
        Fri, 18 Dec 2026 02:44:15 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:15 -0800 (PST)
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
Subject: [PATCH v7 10/10] filelock: keep the delegation bloom filters per superblock
Date: Fri, 18 Dec 2026 10:43:55 +0000
Message-ID: <20261218104355.47010-11-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

The bloom filters are shared by every user, every filesystem and nfsd. A
user who causes many recalls on files of their own, for example on a
tmpfs in their own user namespace, can fill them. nfsd and F_SETDELEG
then refuse delegations on every filesystem for 30 to 60 seconds, and
for as long as the user keeps going.

Give each superblock its own pair of filters. They are allocated the
first time they are needed, where sleeping is allowed: by
generic_add_lease() when a delegation is requested, or by nfsd the first
time it tries to grant a delegation on a file. The superblock holds a
reference to them until it is destroyed. Recording a recall and looking
up a key use the filters of the inode's superblock, so filling the
filters of one filesystem no longer refuses delegations on the others.
Users of the same filesystem still share its filters. If
generic_add_lease() cannot allocate them, the delegation is refused with
-ENOMEM.

nfsd records its own recalls from the recall callback, which can run
after the delegation has been returned and the file closed. The first
time nfsd tries to grant a delegation on a file, it therefore takes a
reference to the filters of the file's superblock along with the key.
It keeps both in nfs4_file until the nfs4_file is freed, so the
callback always records the recall, as before. If the filters cannot be
allocated, nfsd does not grant the delegation.

Suggested-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                     | 124 ++++++++++++++++++++++++++-------
 fs/nfsd/nfs4state.c            |  20 ++++--
 fs/nfsd/state.h                |   1 +
 fs/super.c                     |   2 +
 include/linux/filelock.h       |  21 +++++-
 include/linux/fs/super_types.h |   4 ++
 6 files changed, 141 insertions(+), 31 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 671ee93b2d5b..fd93dd94bf8f 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1491,8 +1491,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
 /*
  * When we recall a delegation, we should be careful not to hand it
  * out again straight away.
- * To ensure this we keep a pair of bloom filters ('new' and 'old')
- * in which the filehandles of recalled delegations are "stored".
+ * To ensure this each superblock keeps a pair of bloom filters ('new' and
+ * 'old') in which the filehandles of recalled delegations are "stored".
  * If a filehandle appear in either filter, a delegation is blocked.
  * When a delegation is recalled, the filehandle is stored in the "new"
  * filter.
@@ -1503,19 +1503,85 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * Each filter is 1024 bits.  We hash the filehandle to 32bit and use the
  * low 30 bits, 10 at a time, as hash-table indices.
  *
- * 'blocked_delegations_lock', which is always taken in block_delegations(),
- * is used to manage concurrent access.  Testing does not need the lock
- * except when swapping the two filters.
+ * The filters of a superblock are allocated the first time they are
+ * needed.  The superblock holds a reference to them, and so can a
+ * caller that records recalls after the inode is gone.
+ *
+ * 'lock', which is always taken in block_delegations(), is used to manage
+ * concurrent access.  Testing does not need the lock except when swapping
+ * the two filters.
  */
-static DEFINE_SPINLOCK(blocked_delegations_lock);
-static struct bloom_pair {
+struct blocked_delegations {
+	refcount_t ref;
+	spinlock_t lock;
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
 	DECLARE_BITMAP(set[2], 1024);
-} blocked_delegations;
+};
+
+static struct blocked_delegations *sb_blocked_delegations(struct super_block *sb)
+{
+	return READ_ONCE(sb->s_blocked_delegations);
+}
 
-static void age_blocked_delegations(struct bloom_pair *bd)
+static int alloc_blocked_delegations(struct super_block *sb)
+{
+	struct blocked_delegations *bd;
+
+	if (sb_blocked_delegations(sb))
+		return 0;
+	bd = kzalloc_obj(*bd);
+	if (!bd)
+		return -ENOMEM;
+	refcount_set(&bd->ref, 1);
+	spin_lock_init(&bd->lock);
+	if (cmpxchg(&sb->s_blocked_delegations, NULL, bd))
+		kfree(bd);
+	return 0;
+}
+
+/**
+ * blocked_delegations_get - get a reference to the delegation filters of a superblock
+ * @sb: superblock of the inode
+ *
+ * Context: May sleep.
+ * Return: the filters of @sb, or NULL if they cannot be allocated. Drop the
+ * reference with blocked_delegations_put().
+ */
+struct blocked_delegations *blocked_delegations_get(struct super_block *sb)
+{
+	struct blocked_delegations *bd;
+
+	if (alloc_blocked_delegations(sb))
+		return NULL;
+	bd = sb_blocked_delegations(sb);
+	refcount_inc(&bd->ref);
+	return bd;
+}
+EXPORT_SYMBOL_GPL(blocked_delegations_get);
+
+/**
+ * blocked_delegations_put - drop a reference to delegation filters
+ * @bd: filters from blocked_delegations_get(), or NULL
+ */
+void blocked_delegations_put(struct blocked_delegations *bd)
+{
+	if (bd && refcount_dec_and_test(&bd->ref))
+		kfree(bd);
+}
+EXPORT_SYMBOL_GPL(blocked_delegations_put);
+
+/**
+ * locks_free_blocked_delegations - drop the delegation filters of a superblock
+ * @sb: superblock that is being destroyed
+ */
+void locks_free_blocked_delegations(struct super_block *sb)
+{
+	blocked_delegations_put(sb->s_blocked_delegations);
+}
+
+static void age_blocked_delegations(struct blocked_delegations *bd)
 {
 	time64_t age = ktime_get_seconds() - bd->swap_time;
 
@@ -1564,16 +1630,16 @@ u32 delegation_hash(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(delegation_hash);
 
-static bool delegation_hash_blocked(u32 hash)
+static bool delegation_hash_blocked(struct super_block *sb, u32 hash)
 {
-	struct bloom_pair *bd = &blocked_delegations;
+	struct blocked_delegations *bd = sb_blocked_delegations(sb);
 
-	if (bd->entries == 0)
+	if (!bd || bd->entries == 0)
 		return false;
 	if (ktime_get_seconds() - bd->swap_time > 30) {
-		spin_lock(&blocked_delegations_lock);
+		spin_lock(&bd->lock);
 		age_blocked_delegations(bd);
-		spin_unlock(&blocked_delegations_lock);
+		spin_unlock(&bd->lock);
 	}
 	if (test_bit(hash & 1023, bd->set[0]) &&
 	    test_bit((hash >> 10) & 1023, bd->set[0]) &&
@@ -1601,7 +1667,7 @@ static bool delegation_hash_blocked(u32 hash)
  */
 bool delegation_blocked(struct inode *inode, u32 hash)
 {
-	if (!delegation_hash_blocked(hash))
+	if (!delegation_hash_blocked(inode->i_sb, hash))
 		return false;
 	trace_deleg_blocked(inode);
 	return true;
@@ -1610,16 +1676,17 @@ EXPORT_SYMBOL_GPL(delegation_blocked);
 
 /**
  * block_delegations - block new delegations after a recall
+ * @bd: filters of the superblock of the inode, or NULL
  * @hash: key of the inode, from delegation_hash()
  *
- * New delegations with key @hash are refused for the next 30 to 60
- * seconds.
+ * New delegations with key @hash on that superblock are refused for the next
+ * 30 to 60 seconds. Nothing is recorded if @bd is NULL.
  */
-void block_delegations(u32 hash)
+void block_delegations(struct blocked_delegations *bd, u32 hash)
 {
-	struct bloom_pair *bd = &blocked_delegations;
-
-	spin_lock(&blocked_delegations_lock);
+	if (!bd)
+		return;
+	spin_lock(&bd->lock);
 	age_blocked_delegations(bd);
 	__set_bit(hash & 1023, bd->set[bd->new]);
 	__set_bit((hash >> 10) & 1023, bd->set[bd->new]);
@@ -1627,7 +1694,7 @@ void block_delegations(u32 hash)
 	if (bd->entries == 0)
 		bd->swap_time = ktime_get_seconds();
 	bd->entries += 1;
-	spin_unlock(&blocked_delegations_lock);
+	spin_unlock(&bd->lock);
 }
 EXPORT_SYMBOL_GPL(block_delegations);
 
@@ -1661,8 +1728,8 @@ void inode_set_generation(struct inode *inode, u32 generation)
 				fl->fl_deleg_hash = new_hash;
 		spin_unlock(&ctx->flc_lock);
 	}
-	if (delegation_hash_blocked(old_hash))
-		block_delegations(new_hash);
+	if (delegation_hash_blocked(inode->i_sb, old_hash))
+		block_delegations(sb_blocked_delegations(inode->i_sb), new_hash);
 }
 EXPORT_SYMBOL_GPL(inode_set_generation);
 
@@ -1686,7 +1753,8 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 		return error;
 	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
 	    lease_breaking(fl))
-		block_delegations(fl->fl_deleg_hash);
+		block_delegations(sb_blocked_delegations(file_inode(fl->c.flc_file)->i_sb),
+				  fl->fl_deleg_hash);
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2091,6 +2159,12 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (!ctx)
 		return -ENOMEM;
 
+	if (is_deleg) {
+		error = alloc_blocked_delegations(inode->i_sb);
+		if (error)
+			return error;
+	}
+
 	/*
 	 * In the delegation case we need mutual exclusion with
 	 * a number of operations that take the i_rwsem.  We trylock
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 58ca2da9fecc..9f673ea0623c 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -621,6 +621,7 @@ put_nfs4_file(struct nfs4_file *fi)
 		nfsd4_file_hash_remove(fi);
 		WARN_ON_ONCE(!list_empty(&fi->fi_clnt_odstate));
 		WARN_ON_ONCE(!list_empty(&fi->fi_delegations));
+		blocked_delegations_put(fi->fi_blocked_delegations);
 		kfree_rcu(fi, fi_rcu);
 	}
 }
@@ -1194,8 +1195,9 @@ static void nfs4_free_deleg(struct nfs4_stid *stid)
 	atomic_long_dec(&nn->nfsd_delegations);
 }
 
-static void nfsd4_file_set_deleg_key(struct nfs4_file *fp)
+static int nfsd4_file_set_deleg_key(struct nfs4_file *fp)
 {
+	struct blocked_delegations *bd;
 	bool valid;
 	u32 hash;
 
@@ -1203,15 +1205,22 @@ static void nfsd4_file_set_deleg_key(struct nfs4_file *fp)
 	valid = fp->fi_deleg_hash_valid;
 	spin_unlock(&fp->fi_lock);
 	if (valid)
-		return;
+		return 0;
 
 	hash = delegation_hash(fp->fi_inode);
+	bd = blocked_delegations_get(fp->fi_inode->i_sb);
+	if (!bd)
+		return -ENOMEM;
 	spin_lock(&fp->fi_lock);
 	if (!fp->fi_deleg_hash_valid) {
+		fp->fi_blocked_delegations = bd;
 		fp->fi_deleg_hash = hash;
 		fp->fi_deleg_hash_valid = true;
+		bd = NULL;
 	}
 	spin_unlock(&fp->fi_lock);
+	blocked_delegations_put(bd);
+	return 0;
 }
 
 static struct nfs4_delegation *
@@ -1224,7 +1233,8 @@ __alloc_init_deleg(struct nfs4_client *clp, struct nfs4_file *fp,
 	struct nfs4_stid *stid;
 	long n;
 
-	nfsd4_file_set_deleg_key(fp);
+	if (nfsd4_file_set_deleg_key(fp))
+		return ERR_PTR(-ENOMEM);
 	if (delegation_blocked(fp->fi_inode, fp->fi_deleg_hash))
 		return ERR_PTR(-EAGAIN);
 
@@ -5542,6 +5552,7 @@ static void nfsd4_file_init(const struct svc_fh *fh, struct nfs4_file *fp)
 	memset(fp->fi_access, 0, sizeof(fp->fi_access));
 	fp->fi_aliased = false;
 	fp->fi_inode = d_inode(fh->fh_dentry);
+	fp->fi_blocked_delegations = NULL;
 	fp->fi_deleg_hash_valid = false;
 #ifdef CONFIG_NFSD_PNFS
 	INIT_LIST_HEAD(&fp->fi_lo_states);
@@ -6327,10 +6338,11 @@ static void nfsd4_refresh_recall_grant(struct nfs4_delegation *dp)
 static bool nfsd4_cb_recall_prepare(struct nfsd4_callback *cb)
 {
 	struct nfs4_delegation *dp = cb_to_delegation(cb);
+	struct nfs4_file *fp = dp->dl_stid.sc_file;
 	struct nfsd_net *nn = net_generic(dp->dl_stid.sc_client->net,
 					  nfsd_net_id);
 
-	block_delegations(dp->dl_stid.sc_file->fi_deleg_hash);
+	block_delegations(fp->fi_blocked_delegations, fp->fi_deleg_hash);
 
 	/*
 	 * We can't do this in nfsd_break_deleg_cb because it is
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index ae7a1ffb95ad..ff4bf0c72970 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -813,6 +813,7 @@ struct nfs4_file {
 	struct nfsd_file	*fi_rdeleg_file;
 	int			fi_delegees;
 	struct knfsd_fh		fi_fhandle;
+	struct blocked_delegations *fi_blocked_delegations;
 	u32			fi_deleg_hash;
 	bool			fi_deleg_hash_valid;
 	bool			fi_had_conflict;
diff --git a/fs/super.c b/fs/super.c
index c5a0658f7aaf..dc33a1c60d17 100644
--- a/fs/super.c
+++ b/fs/super.c
@@ -35,6 +35,7 @@
 #include <linux/rculist_bl.h>
 #include <linux/fscrypt.h>
 #include <linux/fsnotify.h>
+#include <linux/filelock.h>
 #include <linux/lockdep.h>
 #include <linux/user_namespace.h>
 #include <linux/fs_context.h>
@@ -279,6 +280,7 @@ static void destroy_super_work(struct work_struct *work)
 	struct super_block *s = container_of(work, struct super_block,
 							destroy_work);
 	fsnotify_sb_free(s);
+	locks_free_blocked_delegations(s);
 	security_sb_free(s);
 	put_user_ns(s->s_user_ns);
 	kfree(s->s_subtype);
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 77a9a032c441..e8a511a72234 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -237,7 +237,10 @@ int vfs_setlease(struct file *, int, struct file_lease **, void **);
 int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
 bool delegation_blocked(struct inode *inode, u32 hash);
-void block_delegations(u32 hash);
+struct blocked_delegations *blocked_delegations_get(struct super_block *sb);
+void blocked_delegations_put(struct blocked_delegations *bd);
+void block_delegations(struct blocked_delegations *bd, u32 hash);
+void locks_free_blocked_delegations(struct super_block *sb);
 void inode_set_generation(struct inode *inode, u32 generation);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
@@ -451,7 +454,21 @@ static inline bool delegation_blocked(struct inode *inode, u32 hash)
 	return false;
 }
 
-static inline void block_delegations(u32 hash)
+static inline struct blocked_delegations *
+blocked_delegations_get(struct super_block *sb)
+{
+	return NULL;
+}
+
+static inline void blocked_delegations_put(struct blocked_delegations *bd)
+{
+}
+
+static inline void block_delegations(struct blocked_delegations *bd, u32 hash)
+{
+}
+
+static inline void locks_free_blocked_delegations(struct super_block *sb)
 {
 }
 
diff --git a/include/linux/fs/super_types.h b/include/linux/fs/super_types.h
index b09e8b208725..978234709228 100644
--- a/include/linux/fs/super_types.h
+++ b/include/linux/fs/super_types.h
@@ -16,6 +16,7 @@
 
 struct backing_dev_info;
 struct block_device;
+struct blocked_delegations;
 struct dentry;
 struct dentry_operations;
 struct dquot_operations;
@@ -202,6 +203,9 @@ struct super_block {
 	u32					s_fsnotify_mask;
 	struct fsnotify_sb_info			*s_fsnotify_info;
 #endif
+#ifdef CONFIG_FILE_LOCKING
+	struct blocked_delegations		*s_blocked_delegations;
+#endif
 
 	/*
 	 * q: why are s_id and s_sysfs_name not the same? both are human
-- 
2.43.0

