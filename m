Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433675;
	b=4b3shUzEsvmOOAwVQWS9BOtZ2Mxr3uYa9r2QEMj69ac58b50KM4zn5U68epAg4Tge4QL
	 blWtExPK3I97WQuiiOqSEGNsXhSxGAVMv13Fwu6T9IqbWCtgvS5Ja2L3c95f1kSxo0LhC
	 n6HZUbMDjg44ygMUjqV6cNfatuKk0+xWRO6WnjD720Nj+APVXtTAjohNp9xW9LnTYwjsD
	 MIU7iUFXTLzkOjiWPRR65IlXKLfTp0SersYWPT+q3hHPUZsX5ApKczlCJugiUvynvu4GI
	 rjEX5ozAsO6Ifk+/Q/LzX7Eua52k10s/67h6BQBMvfj9AidCb6JB/dJe+KGMacIXZPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bBkWAGnBj1XWPrT9ED5j31AwdOUjg1qcyyEPvI/H7Tk=;
	b=q84aEZnGSkG1687/0JCaGMCk0NDLrzs0gqZl7MYe9QVOrC9dxyopoUAt6qm66pYY0f2d
	 mi8Fvn5XWkfj11Xe+qeH+yQYgrCh7zykRc2GMp6QqCzJhfPe7tZ3IoFJljDy6VS0NF8Z3
	 iUd2GFxS4kZJJUgWfb0E5QE2GJpMinoGxT216i1sm5tmIFEmTWZqMAtJgPW0MFYx88tBV
	 t0Pow3Q1sgf+xFQUmWpjk1zto9pQovXUYlGPfKnc3Evbvvqqi+2DuXVkNo3j2A3VHJBJj
	 IlyvKkSnUmmglYrru7d3VmJmJ74B8wrUMy+PQ9E5QICZRX0AACZsqhgYu/x8q/TB+RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zl79foQZ;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FFF60A382C
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FFF60A382C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zl79foQZ
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38748027e51so618927eec.0
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433674; x=1798038474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBkWAGnBj1XWPrT9ED5j31AwdOUjg1qcyyEPvI/H7Tk=;
        b=zl79foQZmj8UeRyqwRoP+MNIpNmSCFQWc1D0349ZcqMvpPxzcNsr1gk3mYf1H4nRp1
         fnpiNyK39vycsRjOjnRonNgbnGNbUTBBlDNTk1rZdPb40DKmNZ+4oIlVeJIIUR3yryfi
         E+x6RlJxo+m2UGFu5exP4Ap8aDQgfk61/btypuRgbkna7jo2ZoYoB8aJo+SGtla7UHAx
         9onIr5HxlXYYdT7Y2/51CFklk1DGcrS79d30nC22IPu5bwMgdv4q7ZIiypAx/Ezw1c+p
         lmowBDsP7T6d1jnFSiZ1OptDh7pDtcROmai1zuecC3ZwRpEZu5jTPFOsIUZaq2VDAFfu
         T4uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433674; x=1798038474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bBkWAGnBj1XWPrT9ED5j31AwdOUjg1qcyyEPvI/H7Tk=;
        b=qIjPEybsT8wcqhWzeYF+bFOZSW+DyHR+PhZJtQNndZ565XA9AtuVuC/iQb9Ii6BodE
         oRQoGmTtGAW3fSBoYIJlLzVAxx+cttLrvcqa2B5PAN7oaydziB35q4Ckh2mo2EP3qBIL
         kPG8WFOgNfn7z0Up5ObpQY75uiIFrXhWmJh8Oip4XEBh8gkykRkFqaoPSWuV5C75waxP
         mjlbRiA+eOYN8jpQR3iqcsdZhT/V37TBGOBBdGGQUtgjulpSd2o7v+PX1QyHZyAtXZ3k
         lkGteiLcbVYUjFBElLxz7HOkfa1qF8jwJqxxughgDyb+SxXL1wP87yCOSScyyi1LY55B
         8i5Q==
X-Forwarded-Encrypted: i=1; AL+hErGStAHaUyM1RPcomkHVZ1ey6jP8+z6+ZVBOc1R11ykbG6U6/4HoF4fvTpbo6pKjSbDkEmfF7q9Vv4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVqvBn5YDxO4gL1mx6i2WbcxouQ6hRsg+LexKeap15DizmKUAe
	KHhz/65uAimC/F93jrCNfhaymxdtTi4ciSlGkhjHnbynjXZBXg+QHJFB
X-Gm-Gg: AZFdTZcmnAojS1BgV5i4sqx/PAw8uyesbb2IjkAYtuhN7HvwFF/b6pC+tyN7/hmEM98
	RY1kWcoaIsWnBaT7R5weIC8ljcv+I2v0UQ3ewLZ5hO5pv6fo9QmLoVgwAG2puq0+cvbgrFzYS90
	2/nJEba5N80wBaY7BLUBiMozCB7I0sfId1pBQ+cDwySHmgh54OQwjARTxR7elvG0txtMtdWnLN5
	JOv2fU62bbmKrUf6SFGRdJiAG0XAv4dd8DVYy9n7y/sVgw24h6oudcwBoDtni9umc0kpAD0yAEz
	VdIjKM2tv3LMvAps18Hd0zHdqEEkWwtqLlesjZIVGeXL6rK+5GTGDOUgoW98/OxRRivBifFLxXt
	hlEKT3tUMHXEj1ncjD2SewyGMLs/RFf8gZ8EXdqv1tF7vAIO1A7CrcOBr2ot04SueF+yekumVVV
	fagzCDOgp9W4E0KdEE+CKd51rmizMgSkWUBKZtoRkKbwYelPJMpfZgxRACBDdxqoAdf09ey/gjE
	ONQzFFEjhJ5AO+G1HsoxcLWEHAZhHIz41a1i+uP1thQxlaNfSWFtglltlqu2eQ0iwawBnzxfOBk
	g5SBuQ0zEia0vkC9WUMgBhUUAcp93A6MOy1UAUcG31NfjTVyxqmsI0bQqk5Ep3VzViy1Bc6j3W2
	R5eF2CK379GkN7K5k3csGSjLzJ5IFyYwN2Ox15wvuA7UFkF7iYu5OqdyiKpTiN0jKkQouxsLIOF
	5f8eON
X-Received: by 2002:a05:7300:6da2:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38a5460dfb5mr4506648eec.14.1797433673564;
        Wed, 16 Dec 2026 07:07:53 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:53 -0800 (PST)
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
Subject: [PATCH v6 10/10] filelock: keep the delegation bloom filters per superblock
Date: Wed, 16 Dec 2026 15:07:30 +0000
Message-ID: <20261216150730.96063-11-dennylin0707@gmail.com>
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

The bloom filters are shared by every user, every filesystem and nfsd. A
user who causes many recalls on files of their own, for example on a
tmpfs in their own user namespace, can fill them. nfsd and F_SETDELEG
then refuse delegations on every filesystem for 30 to 60 seconds, and
for as long as the user keeps going.

Give each superblock its own pair of filters. They are allocated the
first time they are needed, where sleeping is allowed: by
generic_add_lease() when a delegation is requested, or by nfsd when it
hashes a new nfs4_file. The superblock holds a reference to them until
it is destroyed. Recording a recall and looking up a key use the filters
of the inode's superblock, so filling the filters of one filesystem no
longer refuses delegations on the others. Users of the same filesystem
still share its filters. If generic_add_lease() cannot allocate them,
the delegation is refused with -ENOMEM.

nfsd records its own recalls from the recall callback, which can run
after the delegation has been returned and the file closed. Each
nfs4_file therefore takes a reference to the filters of its superblock
when it is hashed and drops it when it is freed, so the callback always
records the recall, as before. If the reference cannot be taken, the
nfs4_file is not hashed and the request fails as for other allocation
failures there.

Suggested-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                     | 124 ++++++++++++++++++++++++++-------
 fs/nfsd/nfs4state.c            |  16 ++++-
 fs/nfsd/state.h                |   1 +
 fs/super.c                     |   2 +
 include/linux/filelock.h       |  21 +++++-
 include/linux/fs/super_types.h |   4 ++
 6 files changed, 138 insertions(+), 30 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 16c387fc9adc..d56f5b8fa508 100644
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
index 317f2cb6574d..144d91301996 100644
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
@@ -5521,6 +5522,7 @@ static void nfsd4_file_init(const struct svc_fh *fh, struct nfs4_file *fp)
 	memset(fp->fi_access, 0, sizeof(fp->fi_access));
 	fp->fi_aliased = false;
 	fp->fi_inode = d_inode(fh->fh_dentry);
+	fp->fi_blocked_delegations = NULL;
 #ifdef CONFIG_NFSD_PNFS
 	INIT_LIST_HEAD(&fp->fi_lo_states);
 	atomic_set(&fp->fi_lo_recalls, 0);
@@ -6151,10 +6153,12 @@ nfsd4_file_hash_insert(struct nfs4_file *new, const struct svc_fh *fhp)
 	struct rhlist_head *tmp, *list;
 	struct nfs4_file *ret = NULL;
 	bool alias_found = false;
+	struct blocked_delegations *bd;
 	struct nfs4_file *fi;
 	int err;
 
 	new->fi_deleg_hash = delegation_hash(inode);
+	bd = blocked_delegations_get(inode->i_sb);
 
 	rcu_read_lock();
 	spin_lock(&inode->i_lock);
@@ -6168,14 +6172,18 @@ nfsd4_file_hash_insert(struct nfs4_file *new, const struct svc_fh *fhp)
 		} else
 			fi->fi_aliased = alias_found = true;
 	}
-	if (ret)
+	if (ret || !bd)
 		goto out_unlock;
 
 	nfsd4_file_init(fhp, new);
+	new->fi_blocked_delegations = bd;
 	err = rhltable_insert(&nfs4_file_rhltable, &new->fi_rlist,
 			      nfs4_file_rhash_params);
-	if (err)
+	if (err) {
+		new->fi_blocked_delegations = NULL;
 		goto out_unlock;
+	}
+	bd = NULL;
 
 	new->fi_aliased = alias_found;
 	ret = new;
@@ -6183,6 +6191,7 @@ nfsd4_file_hash_insert(struct nfs4_file *new, const struct svc_fh *fhp)
 out_unlock:
 	spin_unlock(&inode->i_lock);
 	rcu_read_unlock();
+	blocked_delegations_put(bd);
 	return ret;
 }
 
@@ -6307,10 +6316,11 @@ static void nfsd4_refresh_recall_grant(struct nfs4_delegation *dp)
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
index 51baaadccb68..3bf9cd2cbd6c 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -814,6 +814,7 @@ struct nfs4_file {
 	int			fi_delegees;
 	struct knfsd_fh		fi_fhandle;
 	u32			fi_deleg_hash;
+	struct blocked_delegations *fi_blocked_delegations;
 	bool			fi_had_conflict;
 #ifdef CONFIG_NFSD_PNFS
 	struct list_head	fi_lo_states;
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

