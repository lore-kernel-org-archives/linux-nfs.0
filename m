Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590652;
	b=Z94Rl9yt+ETNAJt914/fG1qHhszNFa6BnaPobiOSRbfZxNAYLy8/6kikLh6Tz98PA/6v
	 xQJ9QqitHgIJCUTG3Dpz03IP99LJlntn+I4Y6s0avPeBZXn4+eprUEsS1rBKNMbQmDdpk
	 4CD+DiGBYsV1UttpZ3FAOTdIjZgnjRS8HV+uIc46fKa/SgSWd6FV7zaRq6/auZ7o6Q0l1
	 RObfzhB0qYpcqkHV342hXNaRxjgujSUp4j0wcxD9QQs7GhQk5MZeLIGB4djs8NtfO/ps3
	 3/GCCvcOV9elD84R9YIei3+iajoM/bHq1yZhRC4Pe4ciMcSh6hmmZ4Vv3tjHpwNzahw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yhRgLQNmkOlx9alVn0kTvpj8LwmvQ36GsWrS6RQQNI4=;
	b=Ci5lOvCRKsI4e1OvdAM2UkBiaG4Jtyh8wvCwtmQX/dKiCyIOapc9BFBmN+JuBhLZ3Syv
	 IFi4QCc7McnQS/7IxVoFqfDYU1DiPma/QVrc+GPyILQJw0v792BnviFq2FE3kIiDH1Z4/
	 ZA9pkkFiNIntZ03OD0M5z5aibuukoORcd2P47dIDxr7M5qK+RAXJtOZUcTEku+3Z4052k
	 o+zmhvGw01tYhtr8OSDE1B5QT1fimB4kh8O5scdU+Y12GLKOHUHP05BFVJyYfBfRd6KNK
	 Bt400IIKdArPuHiImUQJx9cCwxQBPDLEgf9+AfxAqYf7Hodl83lQbPFmc617S+EDrdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUlol+N4;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D579960A262A
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D579960A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUlol+N4
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so472007eec.0
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590651; x=1798195451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yhRgLQNmkOlx9alVn0kTvpj8LwmvQ36GsWrS6RQQNI4=;
        b=uUlol+N475rJjy93WQA+5W/VBgMWOk6b+gkZUjL0HZPmk3x+WDKvboWG72YqqaKy52
         ogpl2SkImGEFD/GudQwfkSf7q4TEDKNzcDp/FbYlJ++P1F8Bsswj2OhVlmDq+1KDUrtf
         wYr53dcM18pFJxmr7l50lZkJttoaKUE3a1gSEbvB12hmriVvoj/pWs+rD72uZFlZAA5i
         kJASI4UGLpMTk76Cdf+WeLz9C60+OIgJS6LvyF0X7CYc3CexvtYQDJLLenSHxOkF/Wh/
         lB8htaXzc2Vw1W+m1YnhyqY3UDmBtsgwy5jqnn50tD2g3UaWP5Vorc14W4QZUaJSNbuN
         j91w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590651; x=1798195451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yhRgLQNmkOlx9alVn0kTvpj8LwmvQ36GsWrS6RQQNI4=;
        b=X0sxbMgrenmJ4xiZG4XSm8sW8HpMpuGFj3Nokba9m+sQwZaArB7Jdcab/ws6y+KKUd
         CFnJ8CDgR/bnaPheq58i37W/1p+HQhGKomBc0totYdlL7tCb18SEPTytKfS1VxEpsNlN
         dzk97DwV81Jf05rKmdChM5FAM9gztCeOz4AvBJ6a/SfTkJLWLgat++P6TZfpQHMsgsVM
         V3GG7hSp0oeNAmvZgD7oYwFl91f/Nke2gJAth/LySvMgxXSJSV5CQ48oABPxu+syT1O7
         DK7g5e0g5sAIyjfXvPgEwYUKxRq3suZ4nDIRCB/bsylLCX2ePpKccWx0KS5ipgCMQQmv
         2s6A==
X-Forwarded-Encrypted: i=1; AL+hErGhkyCrNxQcNyFzrH7+rLuFIODFq3CgMM36kJyu0clgaF+nNym3+kRh/225TeUj7K74tJq6a4B0uNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2gbPmK+nsNGXK08msVwiJMF+E9gwLMlIF14igxotrfXnQ+SPj
	tWOHClFjeqP1kxmGN3RGc3rHkfTcwqOuYXX5gzOsWQuno4eas1hx/lMZ
X-Gm-Gg: AZFdTZcjE39+a/go/iAKTFqXyAECiv2QguP6MRmtR9qc46noae1cAI+e68jQe3QbhFh
	qUv+4LKn6Qb6dVYZR8JgLbHe+RW5gw3DLZpkEyITLvoKWUyXTk29e/NER+9AegPJQC567t7oUNM
	qV0BckXZmwix0fSQCXlXqzGVq4Z4xkZJdw23XqIZOt7ZD6EZfvS1zyMnSuL8JKKPlDCXY0G6OtU
	IKi8ctoNGJqI9KkBnU55MxJjchd7BOaCAk4I4NZDOpCrVnZHRc1hXHDmu+R4Q9XD+uCarXiUIoF
	PAdsteBl2p9USaX8IYRe69WArheCKfhdhCYALvG6e+2+5DiJIxOFRMa1K6HncGivQWtFf0WPp3p
	/4Fm9cb5R6QJ0wgpXvYEtXeehBwGe6GjKfsk6dTlAxQcUfhw7r2uqbMvhodb7ddkbbgDQqBYGi6
	Q+V4cw830JPlHeutEJVXSZZov+DSW2GbPsuSaYTdk0e6Of3QXzeHDJcZOCZl2//UGSPlmVD0MMK
	46UEu4SkdobRWPhVCDMN8vdij43ZUBTVIR28FEwDoYjDW6m81gQVzydiCsPsqCg4EBm8vqJdChD
	oqxP7RE8d+QoPDRE3Xja/T3cxj3j+7ucCCjVsdAffB8IrqvjW5P6bY84Y4WsFDjzvlrWiwXGPvF
	HTge5nJHC+VYRzCVhSXI3+I+hrfzrn6HMdQ3LLQtkq7y6BzJ1ZAfUP5XAHmQ=
X-Received: by 2002:a05:7301:3c0e:b0:387:428e:611e with SMTP id 5a478bee46e88-38a725fc313mr5779211eec.23.1797590650916;
        Fri, 18 Dec 2026 02:44:10 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:10 -0800 (PST)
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
Subject: [PATCH v7 06/10] filelock: add inode_set_generation() helper
Date: Fri, 18 Dec 2026 10:43:51 +0000
Message-ID: <20261218104355.47010-7-dennylin0707@gmail.com>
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
index 34e613c249e1..87dcb4673d73 100644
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

