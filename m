Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590656;
	b=pREZ6roUpJbte0xLW32KJyquuWvZ0dHAUnVQUuH33GzQ6rhTU0MBBzI2Z7yQgLix7i3u
	 j4rll1FSKyxQwiqn2ENglq/W+6RbnmWMfpQV9+FZJNviIALk8vSejEkr1mrpJRsdpASXk
	 AR9F20VfXPrKgXwPH0GJmqbxam2HENcXOLuMzmHbXeTjuVzlqSgfv00ZNdNr8Tk4NHvKr
	 vB0ZtHbz6oY85wsfuiqAxZ7H+22b4rIJWktfUGrJ/Hw7Si+fCpx7Rodfyt4QKkeRWur18
	 W9xMbupUFJg8cIpEmw+crwWm6g9+6HIgGYeTl5Py0RhwLt81TPZVqmVLSXHp0w6I47A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
	b=4uvM7uvVJGjRIoU06ZvuyJNJY2jFoI+huoG0hDPkzDnaZAdzXvg5lXdXERTaiyKBX/WN
	 iNtLEPdef5l0zwzOqyfzqvJlT6RvftY/P2Z5it4gbpx7fC6S+ksqIehxdZgxeAFT12Bt5
	 cph0F5+ulx8ShMWKqYBb1RadsPD8DgymrxujPHjzcgrENNjV3jniIsOBGQ0Rptme0eQTy
	 92LYWx9S5MQ++3fSj0gVvQcMvUOl5ljI2MSRt21c6OU+k5WwA0Sk87Qbt/QJ8YzDA3d/9
	 caxYEKMvJuZeDNT8m6bsZ5aZbUd0uOnV3CkO7aUDeAv9os3pOmCEOZEehyBCTiAfPWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM0bTKZr;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A45060A382E
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A45060A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM0bTKZr
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so1494469eec.1
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590654; x=1798195454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
        b=JM0bTKZrSyweJdWXAhELFSiPlY1QTd6iZWSfYQ6hQi6XzLXJ3wF6FGgPWXVqZPb1eG
         nFWTvPB1YQn2wDUkjwHHZnSPOkvuuvZPytSVKJe4KHvp/hAHF6mzBqAzVWhhgE/pJnZ9
         vc1xF+hAkPNdSEkYWBA1tI8OOV1sl+bPsCgm53jSdXQWrkJnimCj8Pp3uxL+zA5QXikV
         9dFsz7YG+htAFkeA9nOQ2uo7GImakEGwtCK0AJv9/74TfD8sQYj5vGAbVIHh5DW8ypyf
         JirrMfN3upZudadJr72dvuCyVKSERZCuK4QVgOvJpeMmEo14Zj0kDNC+acuRda+PLxAH
         UwQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590654; x=1798195454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
        b=pcWb7T1IogEawSu0oW5CYJnq/OCzFBdLVSnYPlno5tbEkmAUCqLo1LVlyRAS6sYRbL
         PGIHlZotI8bkeeAJEAiem8rhlnUYkFlDZieOMxW0xvQsgwYpgzT5wlGfeFCquAQcMymE
         iNlHtCPQ+j65y7/ykX6xTOjSlVbW7EUxVPNdWffjNeA302SjtegX7OmCS3yy9XJX04ch
         3zeOg+NYsDR9dQGRl5ojVebN+Cx6HedebKy7EjsOmNFlHmlI1ZsPxJQRard4O+N8ZOCF
         z5mc+oI/KiPQ03tlGj7lfb6E7M+bqBiR2ekFwmHW9NTGEIbX+ldpb3WNUrHO5fA1Zz5w
         qmTA==
X-Forwarded-Encrypted: i=1; AL+hErH9295X4XVOCjrB+EiAwx5URJvYt4Q6R1mkTAOFw33Use5q8tHNQUH3n5XnGC443gQwkxa5Taa1g78=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNG2LBQO5gyUqiBLoNXcC0JEmeUxFX/8dIETQKa6gu8sWhwkjM
	ZdNshW0IQ/M7mzxUgkXJIeCIX2R/6AbqKUr/DNxpk2PI2045227rEzxy
X-Gm-Gg: AZFdTZdqwvIcmfK40ebGhO54eHsXR7RhYU35WdUMnKoZ3mo7fzN7zFVXkxF6Fal6wLs
	maSXysw30j2HxmwbVWT4i8Bxh76qefMOKZYOC4k08OknR3mLWBvWC6f5UJ8HFkrB0DLsFfVpT0H
	gLw103vieK9yxG4fNkTOwXlXEzrPFNXCgrJRxYpidaZ+FQXsk2Wowxiv8PwFoSNBtDmEqZKefyd
	M9GWkEKXXgzrzxYpvwyQWPeRqCMrHcSWAHDegjQg3JAvN8vayZTbI4Ygc+XGgB7ZecnNK3u7UsX
	v7tDdFehD/RffSNV9TF2zvkeolLyGdXzIOsuouTcEUHxQJIRRk0Fe1XUqpJYYmcQdCnzkyYGIxL
	eraDwCogMa+cfHpvKQqgy37/jeMgiEXLYdzXBTCFoiWvi+089cGFgwnX2brCpLygk0GDnsYt7nW
	1LBmXwmWrbU/srv/UJu/maICgKxQuUwkOPWGeNs6vSpXinyZShPopXfWDuTdXvul3RAAeaEO86A
	iGn+LHQRRd7rY7WvFbFGY5KLWxkt4UlJb0WV3tT+U1kANeHlTWl6vNPCZA5bEWTVBWqydiAAJQ9
	LdzZQtj0PjwIinhn7QQr/s1hwBL3kPuWSdQrC6CiwF6sPXZQsUAY+gVrabfRsrBuh/eeh+JSgS3
	XJ8WD/jaKCs6ro3MbLTF4a5KVZqCXTqvajf0FiOoB/cuuq/V+yxuWXFUKvEE=
X-Received: by 2002:a05:7301:9f0a:b0:387:7d6:a91e with SMTP id 5a478bee46e88-38a72585252mr6448074eec.6.1797590654464;
        Fri, 18 Dec 2026 02:44:14 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:14 -0800 (PST)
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
Subject: [PATCH v7 09/10] filelock: enlarge the shared delegation bloom filters
Date: Fri, 18 Dec 2026 10:43:54 +0000
Message-ID: <20261218104355.47010-10-dennylin0707@gmail.com>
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
index 87dcb4673d73..671ee93b2d5b 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1500,8 +1500,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * unless both are empty of course.  This results in delegations for a
  * given filehandle being blocked for between 30 and 60 seconds.
  *
- * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
- * low 3 bytes as hash-table indices.
+ * Each filter is 1024 bits.  We hash the filehandle to 32bit and use the
+ * low 30 bits, 10 at a time, as hash-table indices.
  *
  * 'blocked_delegations_lock', which is always taken in block_delegations(),
  * is used to manage concurrent access.  Testing does not need the lock
@@ -1512,7 +1512,7 @@ static struct bloom_pair {
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
+	DECLARE_BITMAP(set[2], 1024);
 } blocked_delegations;
 
 static void age_blocked_delegations(struct bloom_pair *bd)
@@ -1575,14 +1575,14 @@ static bool delegation_hash_blocked(u32 hash)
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
@@ -1621,9 +1621,9 @@ void block_delegations(u32 hash)
 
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

