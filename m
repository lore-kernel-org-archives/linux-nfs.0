Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590647;
	b=eCpLTyOxXZiLcIybYXetETp5wZ+yuLdbYLStxdOSuABbcQdMPd1/qCVwrciI/cyZAHpP
	 6vYquzj3zwKMlFx7QanI7vhUANGb6FqDfTzN2Qnmkyfu2ec2+Vg3gyDrLA+Au+d3pAl/R
	 pzaIUTYNt6sikIIKjHRetlzjOX+J+tCfJZ7PgBzTtTOriNvaL7gjsmiHbIkOB9Mr1GH2t
	 hO+zqBmW2pzv6AGdOLB/nmhz6Elnf3ApreP8Q8TSFzvQyRgkZvcRUMyqIIhZv1KC9kabT
	 sn/2JFDrlFgl7v0c2VAOF8A7GQnktRJBxwWC15l6/UB9djs036hkiI4EXwsanytaV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
	b=aZ98PVVSOkhY1YiXX52Rmixp1pFgGVFdBc72A0HbJCDFVO0v34Icz4KTsqPH8rt7Iq0+
	 1NLSwMMfAiHsRlrpVmcAcE7vEvD/lBvUvLAVGkHWlaet4p7amVxmRapFRDut+6ErE8GG5
	 hcL3fqMvFfzrHUVZ0s3OIWIYNpXnT49pK5Cy8oVXonpZso6Psz+I6D6/s7OjJUtOg7TXD
	 VyJLqthD00St3++4BVZ8A0KJc9uV5KCE3yIS1B0ODnmHHpyWg/KuloqknEoZXAxMbD3Df
	 BU5OrFU7ZqVSZWlKb5GHZmDzkM9eF/JvFhMyeycDtxXN71/IMF1+LqmQWVl1QOsRvcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOmfq2OG;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E45606A697
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E45606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOmfq2OG
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso1074835eec.1
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590646; x=1798195446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
        b=kOmfq2OGOCAdHWEBjDeVk034lQqKL/WZqrLhhAsGP9gZ/tQTmh6VbCejxkErNJgiph
         WaYZiv20XQspBDWJGXIVXLLlGOzlT6qjnrTJ/LvjZxxPyzpMwoEbzTzwHWHQVKam7j3e
         p9pC87FaRGTZ6EMHJPQKGCKSiW5EgdwEPdU58/+JD1quxR64r+h4wMN/rOVFNVSh0oyz
         iRxIf7FGZtPJL3RAo3/xZ0dcKf4nTiwdQcTR6YLA/EmOTZzFSfWV7v5KdaWBxFvro3zk
         X4fBU/YPfogvW8mOqFm+ZHYVS6s5XiGDSgf89Wj8Q9GbjjT43A1kNGi/5yGlpHL5YkyK
         5XvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590646; x=1798195446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
        b=riaRDYrafVvnkMN+ZhZl3BFVGeFP3qx7h8hriSiKsp9IPcPF7K9uva7gH55NwnT7KO
         Tp/P8AnqQb1I7zM2GtiT0h7OnNBMFSN5CkIp+bco2EocgGswUORMIoISTHgDNXFF0vYK
         +o0z/V/SDhs0v74cBMpKfKd61YxQD78eirf7QUHfncZvHxoQ2HriSKf5rcnj8Xvh9lmi
         D43T32wieRZY4gqzmWDCxl3RxTreOKlHyhXYLVf+6wKfAFMKk5wPdyivRgshmaSKFQ44
         zPJElFqdPjSrIkSZCxcEtCgVnjWGXgYuo32/ePkZPzsceZFFHMdG0WpDyhqjh6G1gAC4
         v0+g==
X-Forwarded-Encrypted: i=1; AL+hErHMla+ChYD1ZjVi7Pw0mvSU2GAP0rjmO5cr6i3+/v2XJi6GXsDehrDSNzYXuMw5soYm45t9zxXCchk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGj7I5ncd41fuqy6xW2YRdrv4hF6f2Nb9EUvduYetR/Fr7rUdZE
	wM6IGGVlnXo4BGSEmkxKiUVts84MVAy6c3tWOpGVbCFGuv5AFpaArVI5
X-Gm-Gg: AZFdTZcwbOXOZ2fGVZ7H22dNRQBCX+x4EfwJAqEkyI0ySlrGDTLSuWqUYfNEOw1QEAd
	Igl90hiCda7jzq8nzrY3DaWs+9V4TbCHYdlvQvT0EM4/pIXqTW4E3Crb7YcwSSXtPKEt6QkmnF+
	an03DbrG6IBd7amWfx0DoQyjfVOintZ4qceiZ/m7PZAhDmAYR0htRqhPldMosX9dT7q8RhltjH6
	1iwbM401Yd2EKg+UyhtPb90bhPbW3pUvF1Fyuh6xlefp94+AHlGwlZT2Wa5MNdx4xaSNYJQOy6u
	C9TqePqLxJuBMz2cAVijUQYeSI0buMbMSKTWXMQIQ18I8rw5hzmph+siCtSJb/iI5ipvTuhlYuO
	hQ9UBSGYUOULzaDwEUDildEl6bll+DentLlg2vetIlcXYy7zv3Z0qNzqBN8CrURJp4naenYBQFL
	AjidcetNITlnT+KBj6kuf1178Tqj9LjzWeZRygz6hZKxMr7C6sXQZOoTk7DR7u06W5bj/roINKJ
	RaKAthGtcbLBHDMcPC3IWf8CVGeISx+mWeQj4rQRzWZZ2C9y62CurOJYTK0DeWW8bBnezHp3vCp
	Wb/nxH7owLAnC43OGkiT+mH2ayj6PQv3Fx9fWjCsRr1D8zTppenaBTk3RbqvTcibJ/uIWr+SiPC
	MAlU5Dnec7XJNDmfeYgpm23kI6Av3ZxNyQCJsYe3VczQLWSx3Xab/tVTOtwYq
X-Received: by 2002:a05:7300:7b91:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-38a721ec95dmr6798544eec.1.1797590646140;
        Fri, 18 Dec 2026 02:44:06 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:05 -0800 (PST)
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
Subject: [PATCH v7 02/10] filelock: age delegation bloom filters by elapsed time
Date: Fri, 18 Dec 2026 10:43:47 +0000
Message-ID: <20261218104355.47010-3-dennylin0707@gmail.com>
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

The filters inherited from nfsd are swapped only once on the next
lookup after a quiet period, and swap_time is reset to the current
time. If more than two 30-second periods have passed, entries can
remain set longer than intended.

Age the filters on both lookup and insertion. Swap the filters after
more than 30 seconds; after more than 60 seconds, clear both. Advance
swap_time by one period when swapping, so a delayed lookup does not
restart the interval.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index af00c9f6ccc9..502d2ce2b35a 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1515,6 +1515,24 @@ static struct bloom_pair {
 	DECLARE_BITMAP(set[2], 256);
 } blocked_delegations;
 
+static void age_blocked_delegations(struct bloom_pair *bd)
+{
+	time64_t age = ktime_get_seconds() - bd->swap_time;
+
+	if (age > 60) {
+		bd->entries = 0;
+		bd->old_entries = 0;
+		memset(bd->set, 0, sizeof(bd->set));
+	} else if (age > 30) {
+		bd->entries -= bd->old_entries;
+		bd->old_entries = bd->entries;
+		bd->new = 1 - bd->new;
+		memset(bd->set[bd->new], 0,
+		       sizeof(bd->set[0]));
+		bd->swap_time += 30;
+	}
+}
+
 /**
  * delegation_hash - return the key of an inode in the delegation filters
  * @inode: inode to get the key of
@@ -1564,14 +1582,7 @@ bool delegation_blocked(u32 hash)
 		return false;
 	if (ktime_get_seconds() - bd->swap_time > 30) {
 		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
+		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
 	if (test_bit(hash&255, bd->set[0]) &&
@@ -1600,6 +1611,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

