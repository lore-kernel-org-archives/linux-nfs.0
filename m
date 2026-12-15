Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322372;
	b=EGsdXivOc6pFuwOGK/SmyCfAWo9IgFwnPVMf0lDFLYg80JQ6vzF5l3uz0hJtNVdF+kzJ
	 2GZj8FqaYFTPAXjSQNfIrNGMs+tqpKdtJQAGe7S2zLwb8Y1qk3kZe9Ms9rbAciGvU9/hD
	 16tN9ZqH/q2/E7SwOwLhJJYtw6rizUc/iMXoKFKdURY3lSk+2aUwnYYXCjwVuUGkfIALS
	 BXIsaDysntq6omF15KcQZEumOfYbLqu9O6Lc5N+OTOmsRCYzjV+ajUxR0Lnmb5Zn8EuxP
	 bAt8rfdHnaq9Xd4BXVBQ/QSL/yyMS7a/HkHaciSXrzX9ZZlI0J0P4K9UvKA4EBqlUqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
	b=tB5+DvMUeRoHHbIhDf4VVNBRXQpp0/eh72C/kVYAjKK6Gs0g8gszO/XKkXhVP0mEJYqw
	 sSIB2tt7kPD3LWyCr+4l1vGTwtXwA77LSCia92fDCJr4lnil4Zxivw/45BfjhHFNg5Qmz
	 ukLPI4hvpuU6x5oklkODCbKqLGZtcM2t3bR9tWKZJJ64+SHFN0T1GJXBncYYk8O5oYnM3
	 eSlJk1aUzJ8FmA9Y2BcuWm8lOBlGyydzTxrlFRDHrQDpBvm27EGNlIQOLWAPGnxOwQTqL
	 c19adpvxID7Pw7uA1LLoNIMe/TutfZERLY8OOZwzDiTh321f6Zxl8CjiOAVaNUB8OtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xW2ruRl/";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DB960A2629
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 08:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DB960A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xW2ruRl/
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso301981eec.1
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 00:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322371; x=1797927171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
        b=xW2ruRl/lQ/fbP0HHdMfAOWWrm3WsgpwFqQs5mzPBaUqnCmAZLR4/mXuQTkH0RiDM7
         6EZ3UEJc8IUsYcVIaA5vzrvIA1eiCc3FAGIjJmR2SdIJdo+AVVivnFbh+q4+Bd0sKp27
         W2E1pnXLahP1iRF5PzLNof18CjqwNpqloRMI+aNQa0CrE6YtiVaZc1J6+40l1JrHD79q
         gXekHREMYrzgJT7wk8n/fGms5YBNUAGpmkfJ7XE5cx2JJx2lkAyPuhOWk4YKKZB0rTqz
         5sjlwlzl/fkSBwonKXqwXeOV+IX6yb7XVWoJvTnh/leWrar3rkplUc03atZ6oekwF+T7
         eaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322371; x=1797927171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
        b=ZONQydumA4wc1NwJAjflZRNbAnWwr6MmHmUOThpNvpbny0p9BvQzQ/q9UasSRffv72
         cB/GVquy0DMk2L89VroL414M5u8bcujkItALKTxWP24VH8pQd64kqe0rFd5pfCtm2Z+D
         6leGwH7zXdjnbQF0dOUM8fBd3P2SRSLmmoIAPR0Als6HxO2VW3rBaAGmPrA1EWAO3ccz
         a6NQWepRFVvBWW4YCkFnHPVxL/Uw8aR9UKi6DFTM0yHltJMWRwgzUv0WcbqcBrZmyBoP
         LOJh9ciaQJWkm/TpY9Dk4L7peTCY/fynpMc3OsZ5oc6NzLr2jAuysSWhzAn4IGAlKGTB
         ZK9A==
X-Forwarded-Encrypted: i=1; AL+hErFxTXH9vjEjctWAPFzvMEgawxH2rDLkhp6h4ezBAcpH0FGjO3h3gwHrzT751ifyoTKvMLzsRCoVFWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqF4LEVnof4XhWLm0R7d1Txsoz9B+TQ2pcvxs5TBPgrrywnCYz
	vzZpyQT7hkQIIG+wMBYqooe92I5RxwFUDe75fbLAN85T+maLzCOSowKF
X-Gm-Gg: AZFdTZfynFHnezHyaopiCopFGcT/3j1K8ivUwxXJGfmoGg8slzsFxNY+d196Cx6g8ZV
	VjY+qGl/v/UHLTjF1EODstARgLMwMg26GpdEpQeYO9CQeO5/B+gm7CySTas5wmrquMLkcAwSqDH
	uhidJt2KkWXev72pP5KA09rcaR0l+3Erh3euQW1qmoRnh3ZA056vJILbONqghnUSq2Tub09S9FL
	9a4EfkkGRWwZOjwLa9llQTUxTzX26SBt0Z68BQtJmFi2ucjSfYvTy7RVXOria8Ucsx1Xf8OE/q3
	IB9Bj/dHGnOEi5NwQZd3JHM+pHa1CSS8K/oXckwz/MW5tJx+OIVrer0OpzkBaSvC4gwJxZ7stjB
	GqlDvOrECh+1adxIBhz2vMe1srjR52AaneG/6EqvBLfnsXfjuP6wBRZKCiPI6IboFRaruyVLLr6
	QdFK6Jwh63qDfs2Wi8kziYGfpnNvUZnBfe88LvKUetk+ZjJpfAspvyfNPT68ymMGWBbnc5GvakD
	P5za0W/xS/Wf001GwAoPL8FQtMqcCPNMwLiyYBnduTj5ZoUY8jSzpRhmfw1jTL3IJQ2lz+1N7Ai
	UEjtP1ie2ZhY73Plg1B0czYzUcfzmbDLMbgOiF8zL/R70o74kBzdN6zmYri82Q0T+Dx9q3zJWjM
	R7CFsn9Kim0THYnSMBvpCRER8hIvKvigU4XRQORzIlEXc1Sb8EvHEAsN7ppdu
X-Received: by 2002:a05:7300:2153:b0:386:e392:5031 with SMTP id 5a478bee46e88-389fc93bf25mr12471201eec.14.1797322371259;
        Tue, 15 Dec 2026 00:12:51 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:50 -0800 (PST)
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
Subject: [PATCH v5 5/9] filelock: trace delegation grants blocked by the bloom filter
Date: Tue, 15 Dec 2026 08:12:27 +0000
Message-ID: <20261215081231.96219-6-dennylin0707@gmail.com>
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

The shared filter can refuse requests from both nfsd and F_SETDELEG.
Add a tracepoint at the common lookup result so each refusal caused by
a filter hit is reported once, with the device and full inode number.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                      |  5 ++++-
 include/trace/events/filelock.h | 20 ++++++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/fs/locks.c b/fs/locks.c
index 62d89d133ef7..8faeeb3f0695 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1585,7 +1585,10 @@ static bool delegation_hash_blocked(u32 hash)
  */
 bool delegation_blocked(struct inode *inode)
 {
-	return delegation_hash_blocked(delegation_hash(inode));
+	if (!delegation_hash_blocked(delegation_hash(inode)))
+		return false;
+	trace_deleg_blocked(inode);
+	return true;
 }
 EXPORT_SYMBOL_GPL(delegation_blocked);
 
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

