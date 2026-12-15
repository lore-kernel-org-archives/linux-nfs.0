Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322373;
	b=CzWtJEvZOu1tY/KsK1knqEt/rbdNid89KHmZxfX3o8q8wwD2a4zrd2stkOKCxZKIDEgG
	 bZsHkAvWAX0SRmFnkfH00lZggI9/u2bAzfQmoxBERiu+gMob5SvA8Wdf/cbsFJmwi7gYg
	 YApByhm8kr/MZNg5mgzve3jz1cn1Vf2IXuMz6xGoAEPj0pgw0gzyVEyU97Xv/tUTMyAgx
	 s6LpTnYlfmvGtfsShUIpy4yUovBT+jKO7I9CM6oZlGk4k4fiFBCE7Vrs8vDg4UgOuqu9W
	 vAdDKYmZ25vqvS5V1CylOYdB0qLdVykXNmjnFMlBAc7Cb8MpK1Rozhi7+cLbwgbPhMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjJ03/eey3mFcePumB3HGbPKumWcqNiiLDSHCiiOtYI=;
	b=5SryuvOPa31xJWsU01VT0MMdSU/CgEferZls/zB24TiuI0sATEO29PH1gTZMq/wi247H
	 Z5rb7Dkamz7AvC2t/+HBCpUMn8hheXc3QsC8vrRx9GUK3RY46Feka18sFmpSf6v6aR0Oo
	 hRS253QgTzvJ2i2GnYu0RbV++W8Vp74NHzLfNUDIHNc+r7j1yLCd+hxGp2YqLeu7JCFNx
	 nbY30cNQeQT7zqpp6NDL6JqERFFtCxk2HslF9gOstFUu/2diun46NGRAUQvWH26tSAjMe
	 xFQSciNXKZpXb5s4gotNmymeq50fio/L2VSqMMzogz62zu0FsDvKtaNQWpgQQkBDczg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNQcXduD;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE5D60A3808
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 08:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE5D60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNQcXduD
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a285505cdso16094eec.0
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 00:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322372; x=1797927172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kjJ03/eey3mFcePumB3HGbPKumWcqNiiLDSHCiiOtYI=;
        b=aNQcXduDUDcxW1YM0FuGc0RdrAYsBRW+Xn7C+y870oXybJ5RIA6JFvZrisol8g+O5x
         X1qQw4axdg/uoR/qaNxU7povOygNEIWnZSykpPcA863FXZ4V4JA99oDZwk7Qgbl9X/a9
         fHsinPG06pgnxmy1yOC7T8aYxjFH9R46O2V4b5eFC4c0e7SSRO65EpEXXtmJjsezxAJd
         iZziXlrwpTCHyVKjUpICtsiXU3ZiUPC6RBWXIqpsz86JveSh31mDfXI00miSvxIs9qY3
         cA9nHSt2dtFHPhm91uzE22iDkBRESbpZy+BAHuAy/VB9/nuEL+F9hFjkRnCRvVZjtTqb
         DmmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322372; x=1797927172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kjJ03/eey3mFcePumB3HGbPKumWcqNiiLDSHCiiOtYI=;
        b=L5wJvArdDC6YY3l7fn4mYduxgwcT/JKZmMVNBXbPmPge5AOP5hyjBLBOvuUVW8xl4A
         tQp0q7WtQcw+yar2csh9XTi7UZ9UBdhjjeFeXaTwZP+v0INI0qB4/xE5zFxoQBIo8ZHk
         19dKcUGi5Hn1qJLkh16QASRcjyWfpjGmeL+NWXZa1DstnAUBl0mXEGxS+2Pjws1tm1sQ
         elVwevwYC3ppoozVMJiJSwPj7uppaWK/lj3PA2c367faM7Fx/xZAEDydV0dJBexDJAg6
         I/hIF7PR9c9l0An/PALEULvwCWHbTXCG7gmgfOhbN1YiLxVa9cgSDQ3oFmJiJ3VvgPwq
         r4fA==
X-Forwarded-Encrypted: i=1; AL+hErFfnyCUDzxv8mCYw/XYFU+yPN1IZaZL+GPtWcEnF3phedheJm28/sXnVQwWimEat9ja4u1fDHv6GlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFXlIcnNuHDrruvHDl7Wdt/niAKEeFiHHGjLPsmMQ/ncXwTx7V
	D3+wMk0Fev5SZRLz45+1PNRnPBWyMm34rEf133mcBHl66xeikrdW5BTa
X-Gm-Gg: AZFdTZf72KFL8+/u3ur6fRsML/KxTApqoLUabWi0hcmN4JwQiI0aHiaDG4xjY+Ar+/w
	NoA7PMBQfzCFsj4whg84889Ukzjgl62a7yX/iNa8iNviUx7yfQP2w2sxmV5U/muPx2MAa+e4Hww
	3K6VkZl2Q8WDd60ueipHsCJRiULgZmMUQC8uPA3CnEkvuGGYfv/AG2vinY56Ft04Ucy3L0Y4MJn
	8ZG8v1JFTc9m3xURzyi0/Ol4MNQ7XVGFdBVnVDowN1xKlLcYV2fSkwKTKglWLHGxwiyuRTr8Xzq
	Igt1qOQ2zru2t7TYIbTrRBaMLgvCmExG+v8aKiXeimNEOTEhHAkp7YkkaUgK+1DePzHToFYxqwm
	l5VmuFuQKnjPYQomle/6l1bzAP7c7XD5M/nrQcWtuM2jNw76/raaGtfacr60dv9gI0k7FWYXAnh
	eXnS7EXIQwe3j8lIM8oJNPBvX01B4l+HBfGxCQSvJafDPb9EBpdk8tqITJEO2cDla8scJjr5BiJ
	X/PPeNL4JwhY7xDPnas1tnWnvIfqbcsk/uskYraa81f7372eukLARCwDwz2yE49FeD5GEdYzxGG
	GIYyWoSVKGA07aSucubVccjRHzh3kN0l8hWHTMrsMIoJsICSbqymkToBOUKAQI8gtI3G3hrFR13
	//fj2Kc+2EQUe4NXrrjKNSSfyhIYLc/dJD+6sQ7EI90kGoYN4iYvrlfQVIbk=
X-Received: by 2002:a05:7300:8b14:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a4653591dmr832575eec.15.1797322372393;
        Tue, 15 Dec 2026 00:12:52 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:52 -0800 (PST)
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
Subject: [PATCH v5 6/9] filelock: add inode_set_generation() helper
Date: Tue, 15 Dec 2026 08:12:28 +0000
Message-ID: <20261215081231.96219-7-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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
i_generation with FS_IOC_SETVERSION. Since the shared bloom filter
includes the generation in its key, changing it after a recall lets the
owner request a new delegation while a VFS operation is still waiting.

Add inode_set_generation() for filesystems that let userspace set
i_generation. The callers hold i_rwsem, excluding a concurrent
delegation grant; the helper holds flc_lock to serialize the change with
removal of a breaking lease. If the old key is blocked, add the new key
as well. A real generation change starts the 30 to 60 seconds again for
that inode; setting the same value does not. ext2 and ext4 will use it
for FS_IOC_SETVERSION.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 30 ++++++++++++++++++++++++++++++
 include/linux/filelock.h |  6 ++++++
 2 files changed, 36 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 8faeeb3f0695..6675aae2c105 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1614,6 +1614,36 @@ void block_delegations(u32 hash)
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
+ */
+void inode_set_generation(struct inode *inode, u32 generation)
+{
+	struct file_lock_context *ctx = locks_inode_context(inode);
+	u32 hash;
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+	if (inode->i_generation == generation)
+		return;
+	if (!ctx) {
+		inode->i_generation = generation;
+		return;
+	}
+	spin_lock(&ctx->flc_lock);
+	hash = delegation_hash(inode);
+	inode->i_generation = generation;
+	if (delegation_hash_blocked(hash))
+		block_delegations(delegation_hash(inode));
+	spin_unlock(&ctx->flc_lock);
+}
+EXPORT_SYMBOL_GPL(inode_set_generation);
+
 static void lease_clear_pending(struct file_lease *fl, int arg)
 {
 	switch (arg) {
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 4e180337541d..2bf507abc03f 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -237,6 +237,7 @@ int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
 bool delegation_blocked(struct inode *inode);
 void block_delegations(u32 hash);
+void inode_set_generation(struct inode *inode, u32 generation);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
 struct notifier_block;
@@ -453,6 +454,11 @@ static inline void block_delegations(u32 hash)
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

