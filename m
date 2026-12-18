Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590650;
	b=RG5oevqEBNbMUz0edA1XlfSoxK2CMKBnzTEg8L5Y06iYnAFT685z8JSPjGpoBj+w2Lfm
	 NYq9bhUydBaRUgw7nvTVDNWcinbX6PYnucdORWkJ8ULhDmuu1VJXgXirdEFWBiEvjttMp
	 yEEEh8GoSjy1t9p/igwKn1zPH0BPi5Spg/EvZLl9QGIDkv/WrrPJ/wzOAhPU1uyWgF1n/
	 ohTbQqBaNDgyflf7I+jQmcOuyO4poE70t5mh+UT0OfHT7aXPb9NmzWV6uM6d8myK5X5S/
	 uH+ihNRwkm/Jsk2hC7NNtshA1zgSjiH8UwUjdnA1FP0MaeQDTEjCfz/KcIOBbaOTvkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/DNv7L+3b621QXEJQ5rorGlkbyZK5iBnDEIue7P5dU=;
	b=l7g5a0DI9yBmufR77Ts8kirYi8BaZSytEZDTKMEeYNrWnkUVPD2Fk1uRM8AbZ9F0mryg
	 G9Vpr2EKrO6pf8tDadnPQbVL2Y1LL5M1Wi2fq3aCqSZwTrRPOqwfaglK5kjbGTf0BwHmD
	 8pep/Y57oKS1cLEJy1uBK8xPfWYlnHlUolKpz4dd7MGI/2sedt4B3g8I3fEYKYIqEmyOO
	 tsqVWjowx2SU2rHeqqL0ohiMYfZ2zwMkheU2daiJK4sdU2NZ8RmGhJbVnlTtncVZBieHO
	 5X5l7M28LDAtb8a4voZfLfyC8rtILqGMW7VVTKx9jRXoTP2Jtc73jryPpIRnqkjm72g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjgCQDPi;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9799B60A2617
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9799B60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjgCQDPi
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38a285505cdso35498eec.0
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590650; x=1798195450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/DNv7L+3b621QXEJQ5rorGlkbyZK5iBnDEIue7P5dU=;
        b=VjgCQDPiDf0GeVvhFdiPNxptwsOcCQU8WN99nPbm2/n3Svqxw+YFYtjJwehAyoxfQ1
         uFJ58lbUzu1P+9flOI94Rcn+CmjDiUP7l0N9fbKfwQwW8yMTXBiFcvqhbGw+o1tBRkKs
         dX0W/+eGHNjpcm4UAlhMCxTWlCVnH5ZNgBm0/xWO9zQM80oe7uiBK3qYJYh51NHNVW3x
         lesz2H0HyMWD+PmhA9XnhR17aC/bfs2ATsv7Tk7UyJt+kPbC/PYioALtQSlx8T4bM1yH
         2Z2UU9246ndhIC24qRpVgp6draU8lQ/pFM9SQSk0VOm359Xg5Da8loojz1sUcib0Wn7y
         Qv/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590650; x=1798195450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/DNv7L+3b621QXEJQ5rorGlkbyZK5iBnDEIue7P5dU=;
        b=vKZuYcC+K7G7RuL7L6FAczn6U4a3u07zEmX0bS35uuE4I57V0fkpk8jlyErQSQEb2v
         3qSHOZnbsQdFrzYFrgaDzXyg0xItNJZEkUJLJ+GIcKxTNZGaAnTxtWECtTQu+MI25V2w
         mSpoxdqFhi55Z0VguprHigTlrBH9ZbLjgRVX9Xq2OmkqVF/3M/FKtnCUmpWWfktqiVO8
         vU0WmAVbAhbot3lrMU5moE7jloGm/fMLxz4dZ4To/SGCNnuAczfWqnmvBXpROn+R7mA2
         UD8/8gtajyRUHi/pxCndoZqSS4irG3UrpOrKh3Hf2qdNlLObjh+hUOquk4T8osY7vNGM
         gnCg==
X-Forwarded-Encrypted: i=1; AL+hErGR2NapH2ddENJDO6Ig9NXhl4qnWQOaBVi+2ieVOQK8xOUPWFVBVJel7LlhvfxLMAdDcbYLZJ32cTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaalksAk4JVNgrc0h3JCFXC85LYkWk3XRjzjDbaDxvLzHtG7rC
	MqhCQqDTaVoDGz+y5UhTwWn2zY5Dj5Yd1xqz+OVwk8QfXjiQfQV9hQWp
X-Gm-Gg: AZFdTZfVVoZKQoIx7IwbPvBKptjZs06eJitRXNf0aYo9WpURuT4PWzbDmdD4piWb60K
	AjJjD8nzCshfjM+hE4Mx7UeGzMkAbI25SWGzClntJOlnhXV07IatDHYGJFaGTY+5nORr6mOc0ki
	oRSwkIQryj2vct5etfYOMfSiXqCnLmicLMCE1MDht+FIeqTL5gJUl4mXK3nNPp/K+6be8636M7w
	PajKLl4BIhgVi10Q39BVWF0k1fhsCCOc2Z2xZB41BsG5nyGIO7U4x0STBgYmOyyOOEU/H/8y+Iv
	Ptnf1VGlPpvqm86u+Tt8TDMZ4pmgUyXMcMgKAfd0E5hB+M5B6+MnAEIERoG2K15YXPhYfeP7OHq
	wi41o6Xlrm02h82IUTrrOmFnJSrptgrN0rHb+p2P5qs4QPsmcp8dEM0SLBiMPe/NOgx5Q3Ixdie
	aRWE8FfnRLd4bvfS7jBjbY6TVBS6hLQ5VI3BE3kyoDptpPggc62TRTj7CTVjLbkWLcRwTweWuwg
	hg+tMxBlbEQ2XPC9eg7BV5MJ9Yn2AYNpViIAJYOb2dVJKytqQwfevDihaEQUdDsldXlSg6bunc0
	rmNVkt1FN8r8wwavzhEcoNIOuoXAxouO9OvcwKPicXUSaMvbNSjqgh0KEV/Huu41RTwegTazK43
	9ViJofYEM/2/Aoe/v3ibSDjxT7luE/etV5ta5KVukPWoI4zx4hudhi2UhkNU=
X-Received: by 2002:a05:7301:1686:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38a72603cadmr7235257eec.10.1797590649665;
        Fri, 18 Dec 2026 02:44:09 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:09 -0800 (PST)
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
Subject: [PATCH v7 05/10] filelock: trace delegation grants blocked by the bloom filter
Date: Fri, 18 Dec 2026 10:43:50 +0000
Message-ID: <20261218104355.47010-6-dennylin0707@gmail.com>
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

The shared filter can refuse requests from both nfsd and F_SETDELEG.
Add a tracepoint at the common lookup result so each refusal caused by
a filter hit is reported once, with the device and full inode number.
delegation_blocked() now takes the inode along with its key for this.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                      | 33 +++++++++++++++++++++------------
 fs/nfsd/nfs4state.c             |  2 +-
 include/linux/filelock.h        |  4 ++--
 include/trace/events/filelock.h | 20 ++++++++++++++++++++
 4 files changed, 44 insertions(+), 15 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 18242eea32e4..34e613c249e1 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1564,17 +1564,7 @@ u32 delegation_hash(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(delegation_hash);
 
-/**
- * delegation_blocked - check whether delegations with a key are blocked
- * @hash: key of the inode, from delegation_hash()
- *
- * Other inodes can share the key, so this can also return true for an
- * inode that never had a delegation recalled.
- *
- * Return: true if a delegation with key @hash was recalled in the last
- * 30 to 60 seconds.
- */
-bool delegation_blocked(u32 hash)
+static bool delegation_hash_blocked(u32 hash)
 {
 	struct bloom_pair *bd = &blocked_delegations;
 
@@ -1597,6 +1587,25 @@ bool delegation_blocked(u32 hash)
 
 	return false;
 }
+
+/**
+ * delegation_blocked - check whether delegations on an inode are blocked
+ * @inode: inode to check
+ * @hash: key of @inode, from delegation_hash()
+ *
+ * Other inodes can share the key, so this can also return true for an
+ * inode that never had a delegation recalled.
+ *
+ * Return: true if a delegation with key @hash was recalled in the last
+ * 30 to 60 seconds.
+ */
+bool delegation_blocked(struct inode *inode, u32 hash)
+{
+	if (!delegation_hash_blocked(hash))
+		return false;
+	trace_deleg_blocked(inode);
+	return true;
+}
 EXPORT_SYMBOL_GPL(delegation_blocked);
 
 /**
@@ -2114,7 +2123,7 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 		goto out;
 
 	error = -EAGAIN;
-	if (is_deleg && delegation_blocked(lease->fl_deleg_hash))
+	if (is_deleg && delegation_blocked(inode, lease->fl_deleg_hash))
 		goto out;
 
 	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index e383c2ceebc3..58ca2da9fecc 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1225,7 +1225,7 @@ __alloc_init_deleg(struct nfs4_client *clp, struct nfs4_file *fp,
 	long n;
 
 	nfsd4_file_set_deleg_key(fp);
-	if (delegation_blocked(fp->fi_deleg_hash))
+	if (delegation_blocked(fp->fi_inode, fp->fi_deleg_hash))
 		return ERR_PTR(-EAGAIN);
 
 	n = atomic_long_inc_return(&num_delegations);
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index ed07ede323df..2bb0c489ddc3 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -236,7 +236,7 @@ int kernel_setlease(struct file *, int, struct file_lease **, void **);
 int vfs_setlease(struct file *, int, struct file_lease **, void **);
 int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
-bool delegation_blocked(u32 hash);
+bool delegation_blocked(struct inode *inode, u32 hash);
 void block_delegations(u32 hash);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
@@ -445,7 +445,7 @@ static inline u32 delegation_hash(struct inode *inode)
 	return 0;
 }
 
-static inline bool delegation_blocked(u32 hash)
+static inline bool delegation_blocked(struct inode *inode, u32 hash)
 {
 	return false;
 }
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..b9a04be37aae 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -275,6 +275,26 @@ TRACE_EVENT(leases_conflict,
 		show_fl_type(__entry->b_fl_type))
 );
 
+TRACE_EVENT(deleg_blocked,
+	TP_PROTO(struct inode *inode),
+
+	TP_ARGS(inode),
+
+	TP_STRUCT__entry(
+		__field(u64, i_ino)
+		__field(dev_t, s_dev)
+	),
+
+	TP_fast_assign(
+		__entry->s_dev = inode->i_sb->s_dev;
+		__entry->i_ino = inode->i_ino;
+	),
+
+	TP_printk("dev=0x%x:0x%x ino=0x%llx",
+		  MAJOR(__entry->s_dev), MINOR(__entry->s_dev),
+		  __entry->i_ino)
+);
+
 #endif /* _TRACE_FILELOCK_H */
 
 /* This part must be outside protection */
-- 
2.43.0

