Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322377;
	b=2+hmEFCszCc54Zt36PRyFZBzMkqWKZfNyYbss9Nu467NX0xQKkCisMB1Re9sEZwOcKOl
	 75GxjtYYw8C3IL5auLP923kfDda0qsHP8u9ZfqpNyfVBpA6Z15nlMUaKbfTwqJqJQqmaI
	 8vYj7hxa8Ap4HfLQNxflpU8BA3zbfrjArdku7ItqG7PZrFGQ5MUdpsEVy2stwZ5MZM7Mq
	 cZsO5j4oqycNPJHjqSmiHm2ppno2JqVbDBubX9j5STRnCT8DYpd7FCrhxiXKRdLXU8Bq3
	 0OePqzk6AfeeCiTUG8I+xmeDvWM4PaThcxBNSA+0i1PfVolGFJUygUkEslLb93//Zfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
	b=EMQGkhBvaDiPs0/FLRlVRvHCu2lyCxtY+yeXgH8ygLPPlWTrapOOcOZV4F55vwXd98p8
	 N/qJP97U++FWyCJ7nt/BvZ14sxEdg5b9QGEwjTT+rBzSaO9fRrutGB/s77TSeDuaSzodb
	 qxDKSgfVi6Zvb7RV5gcqkArGuXleeysFzdXYvKG4jpRgJn4mHPY1qn3luSoPQ4EsMlqSA
	 jD3NN1mezwfpwKtwGUH1P6GhxJnZKEuyWgHxhGlAPJLjqzLsZsX2EEHrvrEiA9oXvhx36
	 ENQOSErSFcXBHhbFUyTum6j9AqudY+tM9S1ef2OzcD7Z0V47X7tkOimjFKT+umxgkKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQH+GLN+;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB8060A3836
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 08:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB8060A3836
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQH+GLN+
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-386e226acaaso45176eec.0
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 00:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322376; x=1797927176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
        b=DQH+GLN+WbThNXhxERBxKyFZwHeycot9MmMRdDcJiIef0eta2EEvjXtErJ61stP4QZ
         /p5XHbt1KhpIp6t3gVYFXxIzH1rzqIhU+AKMAoz5FtLRbIJiAFelmf2KA3p/RGCUoKrB
         vSw4MUaTRnISv1o9rKOz98G8oZzFT6QWYb/q/ufalP2sNHJ1KCovEgUcM3lxk4TLd7iI
         GUtB+7hCDOD31mWSSUJzgo2T/XE/3EI5IpnVXMoM2nH6+C8BMrK3kdVtW35iZFNUgPzd
         8aR11fTFb1MSzfgsHtXPcoSqk1qY2jBiyHrzrBqYu6nYl3KA1e8NiuNchGRxuKHgVhzS
         dxFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322376; x=1797927176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
        b=bbxtFRZ6d8Tvfc2u4ceeJnqkEV2m9obMoW0lyAXvmUzY645tJj4Ovz4m98zdqQAIsS
         cDzJ3KS9plPYmObI04EqtjG9lS+0ssCN6jueK8bloBScpo5LJdecze5X8iD+1zWNPYws
         MKKdRrmcV+0t6325ph6ShgM+HPENXsO3r15rj+41xZ7kwc7qpLBsARa1JBuv3Atk7ScB
         JA5yA7L/GlCK3fl8FLbLZ21LyCA578OuzV2a/n8abzET+AQlmIp4T6Pv66A0Cwn3Adog
         Y7gqHdLw7AwsTbYQNRSWnvqiYbfDzme4h+GehPzCpBkubZu8gHwpZv3pLK65JrkgcUrh
         Ok+A==
X-Forwarded-Encrypted: i=1; AL+hErHyF1YYdpErzU+1w8F+oWhJH7DXAAhA+atuDUVwisSP2CFsao8ldQ5d8DA4yP9GYRxdoq3p1Uodz20=@vger.kernel.org
X-Gm-Message-State: AB4q+uETKkZlq2TLhZYGUInYaDouCv4B3iM3o4usFoUxT3WmA1sksR8A
	LozwV2JHp2NIu74JXhl6rRMyQ4RIuSeMSEy+Q44nwEpKNuvkaqCGWEjc
X-Gm-Gg: AZFdTZfDlDFsMnlYqRMZ6+p3gLPI8mL62QzYLx8Ria/wyZhw+NUoMTdPEUAdeYnyeCc
	oGqM2nLkmxQNPGFovl1kIK46G9e7HP3ckN0h0rER9Bc4EpkzbOs+32ylW6Xl01R7UwH5kdpWt2c
	p2uLYTeLPRzir7uLhn+7Ol2AC9+akEdGc38fAoPJY8uHT5aNul+xQt9SalpaPcwekn60dIPGGWG
	drxF9TJYYu+8k0qDkA98t5roK//r/3CZ/88jjXyt3tQESY1AkkksnPGJErlRwWU7vtIN+h0h6fo
	91MmB8AVYW1ajAyfZR25fFMKNuRfpQ/y58dHfJ7UA67XUFx2DZdWq3cbdIj0xcERpAfPtzdl6uo
	v7xU1pJyRCD8yQmfGkBI3meddDkOxo2qXYFrnBheyrj3LQt3OQrDdzqvGRn0LMaPKL1hLdBsusr
	uf/kulwgieigiHg7rg2jGart3fegpSDoozo7I7EOpHDZ/c+9kMqgq9x71ZBJ6mdPD5CjpmcjxhK
	Ouxz2TjI4GMXoYiYdeK7I8tVNRvYmq2HyBMIcTYgy72Nq51x2DbMG6A8GhhtNqL/C7p4XsDllYt
	oiRxVtKmoFPcT7zaDAw91YgiV76s3kc3x/f6BHkksa1DSQ42eYdHJwNJTatgTo/qZ/NeojjoQmY
	16ATpF1MJ9b7Zza1rMciqxIYGl+NCfg5g5sxpAI0YgxGMi+Lfoak7NGJVDX8M2s+3JjzSPMjWLJ
	feg311
X-Received: by 2002:a05:7301:9c95:b0:387:702a:f166 with SMTP id 5a478bee46e88-389fc949f5amr9807028eec.18.1797322376056;
        Tue, 15 Dec 2026 00:12:56 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:55 -0800 (PST)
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
Subject: [PATCH v5 9/9] filelock: enlarge the shared delegation bloom filters
Date: Tue, 15 Dec 2026 08:12:31 +0000
Message-ID: <20261215081231.96219-10-dennylin0707@gmail.com>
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

The filters now receive recalls from F_SETDELEG as well as nfsd. With
256 bits per filter, unrelated inodes can be refused after a modest
number of recalls.

Grow each filter to 1024 bits and use three 10-bit slices of the 32-bit
hash as indices. This raises the two filters' combined size from
64 to 256 bytes without increasing the number of bit probes per lookup.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 6675aae2c105..e9de9830368a 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1499,8 +1499,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * unless both are empty of course.  This results in delegations for a
  * given inode being blocked for between 30 and 60 seconds.
  *
- * Each filter is 256 bits.  We hash the inode to 32bit and use the
- * low 3 bytes as hash-table indices.
+ * Each filter is 1024 bits.  We hash the inode to 32bit and use the
+ * low 30 bits, 10 at a time, as hash-table indices.
  *
  * 'blocked_delegations_lock', which is always taken in block_delegations(),
  * is used to manage concurrent access.  Testing does not need the lock
@@ -1511,7 +1511,7 @@ static struct bloom_pair {
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
+	DECLARE_BITMAP(set[2], 1024);
 } blocked_delegations;
 
 static void age_blocked_delegations(struct bloom_pair *bd)
@@ -1560,14 +1560,14 @@ static bool delegation_hash_blocked(u32 hash)
 		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
-	if (test_bit(hash&255, bd->set[0]) &&
-	    test_bit((hash>>8)&255, bd->set[0]) &&
-	    test_bit((hash>>16)&255, bd->set[0]))
+	if (test_bit(hash & 1023, bd->set[0]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[0]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[0]))
 		return true;
 
-	if (test_bit(hash&255, bd->set[1]) &&
-	    test_bit((hash>>8)&255, bd->set[1]) &&
-	    test_bit((hash>>16)&255, bd->set[1]))
+	if (test_bit(hash & 1023, bd->set[1]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[1]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[1]))
 		return true;
 
 	return false;
@@ -1604,9 +1604,9 @@ void block_delegations(u32 hash)
 
 	spin_lock(&blocked_delegations_lock);
 	age_blocked_delegations(bd);
-	__set_bit(hash&255, bd->set[bd->new]);
-	__set_bit((hash>>8)&255, bd->set[bd->new]);
-	__set_bit((hash>>16)&255, bd->set[bd->new]);
+	__set_bit(hash & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 10) & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 20) & 1023, bd->set[bd->new]);
 	if (bd->entries == 0)
 		bd->swap_time = ktime_get_seconds();
 	bd->entries += 1;
-- 
2.43.0

