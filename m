Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433665;
	b=0LUwQPqabxtf6rpiMvPIOj1gZh14er2P/YCZx7ylPqkrfvKlP4lMb0npdCJgffQZgraV
	 a7Ad1NuX0aWS5dM0236rMJbmWx1oi5NEb+PKVT8xgeIv5uC2LDysLVU6TqTesHaFtf6UF
	 4rSNWhHUSQigDWqiA3Ry+tfId3XD3G1bGXJ/wpgkPwPZAsACJzoLKKjwUWTGEA3bnVDBg
	 s2fA3PavXw1K0yGFGhUm+KudcD3eAqjMnYYG9Dl8QUjLcqn9+rwK2V+dp8s9wjsThgQ/+
	 FMXlONfkj8XhRkliLZ9q7uBakc0MxrTWd0WRPYY6GCkL9nB1T5ajprjE3KIG2Qa8kLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
	b=gCl0RD9tQRlsU6dyl61TUX3goSeK8vFxxehM5u5wij9UNJtdJOimPLAynZuufBICVyA9
	 McdD/Zav39g8MYs/hSPn02PU8aRF+eviMAuK8qhagFY8En0/2B7hxD07bDxyeoPZvcZs0
	 xYBXY0WGPuNOKPQTjr0LfehbCuLCBdjUlBZ5C1754c+5E7cpYC7xSSj9+glS2umkDuTQf
	 eblEkyJnig8zYGQbzMWSRo6BQ4dvkP9xnaSa1mzuSQO/EyDINFmEU+Eo2VCg7xkqaPeU1
	 MfQ5aG529yKVhm8OX8MEPpROweAeOj5qwTH3Ju2HyGctydBvTY5e4eun/09TmiqjaCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKw7mLFQ;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C24606A690
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C24606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKw7mLFQ
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so401945eec.0
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433663; x=1798038463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
        b=AKw7mLFQ3VPT5bom8knOOLE0EGl8HA2hVVNtrWuXKEHTfYKaYN1jxghrZbJ9m3TsAf
         rNGDmIrnWB4IpqsZl4kS7lqTkslGlBLy6pILOQQ2Up5DqFUEbwl6udTobhPcUBdutmd3
         3o2VC6fKfzKzXjBS8Yk8EnIuRvIb4/UiIrdKyXhGtADQe2/81fwn+tr8c3I7CgZIleFt
         9uIlghniocWzMnsiGaRlPl8mBnTwdYaZ+PPjX0VidmjNXpaZvyu5PM8yFsZ00YpJLWZ5
         oymNAU9kmHXQmAD2Mjix8NR5nzci4pS09YDNw2w6wgJEulvWeCRZHfS2oVy/EUc+oUeH
         HC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433663; x=1798038463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
        b=F0DetOW0GLvU4tGvsc4+CRbEmbm91MVAKvr1PixTbpjSX+kP0sDe/K47IHN0R6fk3S
         TWnaayEpMpQlRrUxCQMvAqpn+k0ebwFtsqqh7ZpufquBATrclGAkU9ATRzffakxUCp/l
         /3o+gOL8nWSbgtrIWs8EXHqOf4A2WmmiHieQ5FfjNo3mQknP9lIuEZBzVWka+dsKOQra
         ApgSsGd9ErcgWhK5oo9SUG7rjsSuVj9wi4r6u93sHtbEW71mGRetpuscKt4RCQEz09Ni
         retvTUQjyuOoOli1toVYCcbl8alu7/xdQtfDuaJW88XsE5FAgXttnKDDbbuF9VqZuWlT
         eipA==
X-Forwarded-Encrypted: i=1; AL+hErEYbmLkRHEl5CFBpui4BI2Ub5yKvpbmymesEoZQzPW/B57IktkYe3iGeSQvnfk8lcOfBbT0KmEQZQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu17wEq1uLmIDosrGMfpXu7eyYg45TKMDOWG/jpRI/2cn694a4
	JdxqASqlY/BCzryMFrgsEce9PgBoLpcuRKQntG6vJgje4KYxeFzBwhge
X-Gm-Gg: AZFdTZfsr2NBrXskcXNIJaeE5932O8+/shIedrlpNEhB0aViR95CKvFdb3HhEDjrbGw
	mAanQ7RFvp8CWO95CQgf67Cg8BkzXfNaahrxkW3ImSD8//m4iH49pKIaGTcjHxraom9sMzrdMuP
	PrbseOT/QBs+K4pByt2PWgWeLW9hLR1lGll3DQkGp8iHjS0apGiEkAGOW/rsAC3ReAgZBrMqo9A
	bdpI8aigQp3QzhirTPYDq/pi3/lpre/ar996XgPbMGHDH5lpveKKiFpuPnzewJ4CnehgdFgbbUh
	dfuvy+VCy1REsF2h4b0pl7MQi0tYJzTThVaomXCFTMKBBqsVgEFFJwGZiA/NMNZoFg8ZIgSYr8y
	buofrqRPIKwAobjJmFt9nEYo6ONyq63Uko75OboKzf4csYTs3XdMzttyCwGDoEfX7LxbCF8aj5f
	e6cx+qMgOaZMMbEyIH7aeslViJ4TzBE5Jc3Ovf7Re5ncQfmklQAeftWTB7Qv3+71cfALFfx+LI2
	bJ8DHBwUafTDZSCqOp3c6rTJb+g12VhOakFRD7DSAr4FjtiKwHwP4EpHeC2sdljxU3ZlrMR6/7X
	TX64lT809SBG19Xsl1C2QIBZVXO+Cj04DV+yRAWzMYnMLNLGz/GlrYT5T8wufyP7vJgDIlUp/Aq
	DbuV5lGCiJHRwsscISGgeCKIBdZe539eMicFc/5LRBJ3fYCWqjHfsxHvVqE4=
X-Received: by 2002:a05:7300:220b:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a543773b8mr4729558eec.10.1797433663401;
        Wed, 16 Dec 2026 07:07:43 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:43 -0800 (PST)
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
Subject: [PATCH v6 02/10] filelock: age delegation bloom filters by elapsed time
Date: Wed, 16 Dec 2026 15:07:22 +0000
Message-ID: <20261216150730.96063-3-dennylin0707@gmail.com>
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
index 98bbe5a99d4b..61f33e70c873 100644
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

