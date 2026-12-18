Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590648;
	b=YCWp7j20A2z7FMtZ1nEhciKv66QHUsv6hXzuQtfb2+fGaY0JZ5gk8piAnQojg4/YTLHY
	 IyjHcXa4aZAHMI64QMXVDFY5xavU3qD5ulYkV5EfCcBb+4jIYXqUHaOrffLZZFR7mFR1r
	 J9szOrSeiLDq84KbUUyHDCeE5ZnX6GNehDfhDLfCJWHxVauQyQOhSybN3bZHN/gbpVQBw
	 ySPc8q17kvdjH5Jrtzrsm7z5K/exCOdZ4ESIwoCi3l/mUXKSbczyinBevaKopTqfvt38d
	 w6gQH3AUPodIVVb1Rx8uPXiqiiPGVV+YN77Zsc0jrZruXYJBhe4+0EpLzeI2+/0wgCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vvD1RjNiFrlveO4/wY5VDbB9t4JfkgiAQdTgrzVBB1c=;
	b=32q73QtrzZqUb7ym+H72H7XBorH8Dh8O+TWDeskuFAPlg2Ry1e+GPxTJtmV1p+wwrbTI
	 PdcMV524eL+Q3xfyEqaByrTeo3GMfHo18vqVKJU+gmwP1nxEAo8yWQnHcptEfiF4vIjTm
	 C02ArH2mNLkfLk5QEO18eE3udZh9xdKRd/imqf0tVA7QgaXQLjpBr+u0UghrMhUbnV6q6
	 OSjvl0lnq7Wlrb6vBMgKNt//NT0bbwvdKK9hxisnRe6cGWX4f8I39xm/QPIFF9DOJkLt1
	 JcJKd66WlNKnwAAeH/tct/MT6YvPy99dLivh7l07j/h5t5scAxfdJwMxBMOCkzSHw6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/wWt88q";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AF1606A6AF
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76AF1606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/wWt88q
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so471993eec.0
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590648; x=1798195448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vvD1RjNiFrlveO4/wY5VDbB9t4JfkgiAQdTgrzVBB1c=;
        b=N/wWt88qENXkwX9nisOf1DwkTHgRBFvax11ntcu+eHV43UvCUFiTVsYGxuzcE4rGRc
         vZx5Q5w2dweamEghjR1dpJUy7oN73ITvLWgIUT3qxT/795LtRPvNsatYDbmumJmQ5jt+
         lTlfDxS62+J6KbZwS6sQWJ6+MQXDw+8TWTi6c7qlvdjWX68hdb3bRBo/AO1DZt1fCZnB
         U0iBU/HzggpT6DoE4Ue8TFzIbUtWjNvhLNK2d1fCe7P8JVXNTlPCkNAPhPz3pswMAhdY
         fn3pY56R72YSjWZGfEmE7sZztGwEvlB3elTxUXqX1RUDnWKEO29q0kOGY1w5O9Hpr1gO
         rMkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590648; x=1798195448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vvD1RjNiFrlveO4/wY5VDbB9t4JfkgiAQdTgrzVBB1c=;
        b=V3mc7YKSDMXmh3vcheAP7HYbWaIfg2qg/Q/zQOkdedCZsnGrhVXRv4Vber5W9fj+uh
         Sgtv4JxfchbPuXzC+Ar71phrep+qZoaJKJLIWXadxELWrqo5g4UawnD/4w3hzz4V/zw7
         53xrAXUWUETeKOozN8GdwEnsKeZtb1yo5JVebd3Dm3czx0n+jZi0mpP3w6s8H/MF1bcC
         aDfuhU/ofSIsqaTkYD2RjBhA8WzFjKMrwUElR6s6O157LdIatDs/FqfFAAPsT3aPBudq
         S9Ew3BpX1/8OGtBPLqm0/EH8NN3Hu5rxGPjtZy5gcfLpjVjqPi9tGywm9nhjhzCAdkZl
         JBTg==
X-Forwarded-Encrypted: i=1; AL+hErGs3+MsteeMPyiE2ab7UytnNMYAXelVmY98ex/8lOmFOnRT27+x0ZVdZ8KkKSNhkOSjpbMRSncxeeg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGui0qVs7P/udi41rVptKUXaZQyCRQd9zsgVI9idZ16qO2ubeyJ
	SZWXxCVI4AHEe4vtyGCt2Oogoc+TC9wvSCxh6/3IC7WYs8KYJLxM/eIi
X-Gm-Gg: AZFdTZfMQgK3VYiqd2fNXNdLl+6zp3kgAOhJtOTBkfpOGGTtpYhwPFczQCETTw3u300
	M3Im0Vz9aIKyaMtyA35T+Jv04as8ZqHR1RUxcBx0jE1bICX3vVWC33hyeVMlSZTjbekmLKtKXyX
	f4o0jvrVguImpvPvqCt/0QLlmAExG7CFMufjucbGvIOsNJOasuaglS3QYk4kPdiFWsXd60/YZBo
	shLd4jKOHnummKySA6R5OXhj3C4M6fsmBts7gcB6m7mR1RdQOsjJjRd334d8Yc4gQ4scBoITx1F
	UOoch6GgS6MgvXlN7aT4+xq4FHY9GkDSEsxDLFVTAPst1BGwhWYWjXsOOX1Q1Q4eaj/x9y4aa2Z
	vLUQmkYg2xYBA/CT1lGNzIR4CARQ9AWVrngR868E4Za15ZDarUmVugwefQZcwWTaEhnWQHp3XL8
	50UgILAN8/SD5muz2ocGxFhBjRRdzwNqOwuD0gX7tfu5xxVVSfOZLwn0Fk+vFRV6LzUlqhah5Xn
	j2H/O/CcIG40uI+Q7J2NfiqTmY70+XqNjk5yEfQORB6TL59o5HERvEA26g2IMsILEGOuzxgKTc5
	2C+mShipiGoEBN5KW/zrd2S/yeR+zR1hMegzbkiFzGcGQcFbPam6n6g59lJ0XGJthfVqbxoeGUf
	ee3Gl6ifHiY+EqRrTfub71DSZMcg+Eun8vhUJ9OegfdF/JrT+rk7Hg8GJ6f+SmC/dSUWt5Ki/8r
	azrwP3
X-Received: by 2002:a05:693c:8808:10b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38a725fbd40mr4777412eec.20.1797590647332;
        Fri, 18 Dec 2026 02:44:07 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:07 -0800 (PST)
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
Subject: [PATCH v7 03/10] filelock: block new delegations after a recalled one is removed
Date: Fri, 18 Dec 2026 10:43:48 +0000
Message-ID: <20261218104355.47010-4-dennylin0707@gmail.com>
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

A VFS operation waiting for a delegation can see it returned and
restart, while the owner obtains a new F_SETDELEG delegation on the same
inode. The new delegation was not recalled, so the operation can keep
waiting for it.

When a breaking delegation is removed, record its key in the shared
bloom filters before clearing the pending break. Check the filters
before adding a new delegation, nfsd's included, so a recall on either
side blocks the other. Both operations hold the inode's flc_lock, so the
new grant cannot slip between removal and lookup.

Computing the key may sleep, so generic_add_lease() computes it before
taking flc_lock and keeps it in a new file_lease field, fl_deleg_hash,
for when the delegation is removed.

After a recall, F_SETDELEG on the file now fails with -EAGAIN for 30 to
60 seconds, also for a holder that returned its delegation at once. As
in nfsd, an unrelated file can share a key, and a user who causes many
recalls can fill the filters, so that F_SETDELEG fails with -EAGAIN on
other files too until the entries age out. With leases disabled it
still fails with -EINVAL.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 10 ++++++++++
 include/linux/filelock.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 502d2ce2b35a..c812316fe207 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1640,6 +1640,9 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 
 	if (error)
 		return error;
+	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
+	    lease_breaking(fl))
+		block_delegations(fl->fl_deleg_hash);
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2055,6 +2058,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (is_deleg && !inode_trylock(inode))
 		return -EAGAIN;
 
+	if (is_deleg)
+		lease->fl_deleg_hash = delegation_hash(inode);
+
 	percpu_down_read(&file_rwsem);
 	spin_lock(&ctx->flc_lock);
 	time_out_leases(inode, &dispose);
@@ -2104,6 +2110,10 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (!leases_enable)
 		goto out;
 
+	error = -EAGAIN;
+	if (is_deleg && delegation_blocked(lease->fl_deleg_hash))
+		goto out;
+
 	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
 	/*
 	 * The check in break_lease() is lockless. It's possible for another
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 4131599a14cb..ed07ede323df 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -150,6 +150,7 @@ struct file_lease {
 	/* for lease breaks: */
 	unsigned long fl_break_time;
 	unsigned long fl_downgrade_time;
+	u32 fl_deleg_hash;
 	const struct lease_manager_operations *fl_lmops; /* Callbacks for lease managers */
 } __randomize_layout;
 
-- 
2.43.0

