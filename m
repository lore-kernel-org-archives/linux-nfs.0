Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891622;
	b=wmsB2rUxjbrQUGrt04Z05c73ulxwm6lqZdeVHEN8HpGlm0JAW09XgdBPcGYHVANtNGgM
	 HhzmuIcprybMTMwIHikH9DnPDWmhcOjUWIIlFOTaKS96d9+VO5UjMkqxlIt4rf5KxRUiR
	 tiNmrnM0NmfknFEip/hof4veaVG9YKB+lOpcf9Ha8nJq0VZnjRJIgqQv7b5EH19DG4EtF
	 H+b5GbhxG85t6jwjsyRmQCqj0Rk/Xnn9gMUlW23r4R4bLZCMKiZwq2VUqHV1M2GXZr80I
	 RH1eWjYWPrODHkuKFC7+r98ZZB5e0jGbaloKkarF+I7nFkNlqmEHo8FtL5QqAfGqfrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wzHE4tLoeG1nQ1NqV98co0i+lZ/l2PkNbGER6O3OlLE=;
	b=1oQG1v65NPVRkxp7Oi+altvtYzxnqhfSm7YP5OworR3z6tb7VlNwnf2fEnex9mOqHSea
	 mbdmFUdzDLZA0bcwxBIO5cIF9A+8s3VlyqZjR7CfwXIxRdJ0S5XIHoR/CSHDbCxUILshe
	 GJdrFnnB+1dVb3LEMBZL75r1l+eU2UUtcmx3a735nZmijYKTEvjnN28bZKne4zfw8Wftu
	 aVShveQ373yQ/sj1bNDbI+YjeSNARYlK4YGoKGee+12Z5dU5XA2vNL+Ym2zF5rhM2DyqU
	 GIFm2KZmSKpljarAk5VfBr2e/WyfKiqDuXozYZZQ5MZQVtr9dHmJ2jC+0WBSInt0DjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k14LOMcx;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDA2606A31F
	for <linux-nfs@vger.kernel.org>; Sat,  2 Jan 2027 12:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k14LOMcx
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so3809162a12.0
        for <linux-nfs@vger.kernel.org>; Sat, 02 Jan 2027 04:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798891620; x=1799496420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzHE4tLoeG1nQ1NqV98co0i+lZ/l2PkNbGER6O3OlLE=;
        b=k14LOMcxZ04LCqP4jfxK96VBtrRBC3oEp0OHavLy2Ee9h46PZHNbfE2iRMRJto/nUG
         zrkYv54S+C40gnfq7Y1U60qLwMdqky4i/8aApvarljT+42OcE9heIeDSxep3Sv6QQFNV
         DMyhzkoKI1MGSdqFEmeyztFPIVEiEJHoZDDlSyUdlujjJjhDSd5aTroMYKPoSsfdVM6I
         XzEnoHoUxgQyJLlKbFFEEcuMFY3vJi6RcldDtBP3uQLX70wxBDYKnQdFtznk5v4/uHj6
         bj46nxI5bI9y44mBgF0tKq99ln9lsf1EwPEDc4sDAxin9MPauKhySuo79+7RLyILXbe9
         H62Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798891620; x=1799496420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzHE4tLoeG1nQ1NqV98co0i+lZ/l2PkNbGER6O3OlLE=;
        b=wddY90/tCi0t7sH0fsFIqOfY2C7XtdSeCEjUuI4sMsrIJmJtwBWMvz74wFrmAz3tx1
         1VYQOnMEhecqftgiC9yUoviSv0/0G69YBJrqGR5zql8heO1+02bkW0vhBj0MBD1b1NNM
         Ti6lpPa483nJ8cTjMsFgWZ/STKFw8c1zB3gvYRdkfMvFfPhR6rFdqTzSpZT065AhIS5K
         nC13imekwobq97IIthwdeHHBo4Y8400rvL+tfJNpKTpxqqEtePDZ2kJ5zepX+FPGU8gc
         3NfClQkKdg6ZKe4EKf/7l5IhwpnxvYPPyKR8rMrGSnWBXWqhQXyy4iQD9+FKN31y0QyY
         fMNA==
X-Forwarded-Encrypted: i=1; AL+hErGGA5y8fyM620Erl8zsqLeGsPc23tNDsQtyVQkbpRkufunTqHJtyr4YidIBsch5afhTzX1RjAnfT/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj7datSlSahp9gmBLbg2e09D3IW/GOP7rh5w0JdwmO1Sb0hFZH
	3YmPtaRhEHRXMKFLWUswluAhrImXVPTN11xzI/BG0d/IsAQ8rrcNM3eY
X-Gm-Gg: AZFdTZdIz9Fr0fYccMZIiQHlilsLyowVz8rRiSPsoApoB9SyrMi/qpzaOcY9cMP0Qfe
	w14I8tNMoeIRblcV4nBTL5GJjJRpukjKizjxkcTmFe0JCd5viJX74XjEaOviN9SNibORdPdso6A
	qaJamsQR0otj84JhyTsuKG8GLdEntv3OksN88TrY9au3mERHJLb+9V4s7BRKyg2C13ACFpX3SsU
	TmqpLZPNmiAffZaSVgsthODnIC4vN4KuXydxvR1b5LL1ThRsCTXenbx9ccK4+pUEd/fttjMJvdn
	b4xT199X4uBRdCwXw1p7RoCPMPJciQ7SyD2cotj67R+w2OomXIyNcaVE8xagU11fhcAbckFmMH7
	Aaf2NKvZhbEmKlBhfyP22psYKeAfZgbki33T+1tqzz/OuHX7tdBuYnkTtGYxYlROBzqSfentLeO
	N/e3vK1MdsZGxqi5sN+NkHFsyQaLOViaD2rAiE+0Nn5v22jMYAeLub1aIkI9Z8rvlChuJLY4Iqy
	QjOaJh5N4BRLV1zldLiGdinJA0yRqUHg8xSuFZYGbAS6XRmuyOrlNPfgdXttt0hXzdH+gIJcaoL
	n10uEKUGh5m7yrA6JCCF+eM5X3e0BKl6m+PT8eh5vBCqJ5Nw2iCHqeVDNLjwhjRa04SJIg==
X-Received: by 2002:a17:90b:4d87:b0:3ac:403d:6239 with SMTP id 98e67ed59e1d1-3bbbb7d4e10mr24253888a91.43.1798891619799;
        Sat, 02 Jan 2027 04:06:59 -0800 (PST)
Received: from hj.. ([163.239.22.29])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm13646716a91.3.2027.01.02.04.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:06:59 -0800 (PST)
From: Hyunjung Ko <hj351016@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Benjamin Coddington <bcodding@hammerspace.com>,
	NeilBrown <neil@brown.name>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hyunjung Ko <hj351016@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] NFS: fix use-after-free of group_info in the access cache
Date: Sat,  2 Jan 2027 21:06:47 +0900
Message-ID: <20270102120647.76459-1-hj351016@gmail.com>
X-Mailer: git-send-email 2.43.0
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

nfs_access_free_entry() drops the entry's group_info reference right
away but frees the entry with kfree_rcu(). nfs_access_get_cached_rcu()
can still pass that entry to access_cmp(), which dereferences
entry->group_info. If the entry held the last reference, this is a
use-after-free:

BUG: KASAN: use-after-free in nfs_access_get_cached+0x308/0xc00
Read of size 4 at addr ffff88810ba1edf4 by task nfs_access_repr/147
Call Trace:
 nfs_access_get_cached+0x308/0xc00
 nfs_do_access+0x5c/0x4c0
 nfs_permission+0x173/0x3c0
 inode_permission+0x382/0x4e0
 link_path_walk+0xa99/0x1550
 path_lookupat+0xeb/0x730
 filename_lookup+0x1a4/0x410
 vfs_statx+0x7f/0x3e0
 vfs_fstatat+0xc4/0xf0
 __se_sys_newfstatat+0x4f/0x260
 do_syscall_64+0x122/0x360
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Drop the group_info reference from the RCU callback as well.

Found with a static analysis tool and confirmed with a reproducer under
KASAN. The fix and this changelog were written with an AI assistant and
reviewed by me.

Fixes: 6238aec83f3f ("NFS: don't store 'struct cred *' in struct nfs_access_entry")
Cc: stable@vger.kernel.org
Assisted-by: Claude:mythos-5.2
Signed-off-by: Hyunjung Ko <hj351016@gmail.com>
---
Tested on v7.4-22496-gf69035c81d74 in QEMU with a loopback NFSv4.2 mount.
The reproducer runs as root (it calls setgroups()): readers with 65536
supplementary groups stat() a file in a loop while a child with the same
groups is forked once a second to stat() the same file and exit. Without
the patch KASAN reports on the first replacement; with it, 200 rounds ran
clean. I can send the reproducer if useful.

 fs/nfs/dir.c |   12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 4643e06b69a9..83937c71eeb3 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2965,10 +2965,18 @@ static unsigned long nfs_access_max_cachesize = 4*1024*1024;
 module_param(nfs_access_max_cachesize, ulong, 0644);
 MODULE_PARM_DESC(nfs_access_max_cachesize, "NFS access maximum total cache length");
 
-static void nfs_access_free_entry(struct nfs_access_entry *entry)
+static void nfs_access_free_entry_rcu(struct rcu_head *head)
 {
+	struct nfs_access_entry *entry =
+		container_of(head, struct nfs_access_entry, rcu_head);
+
 	put_group_info(entry->group_info);
-	kfree_rcu(entry, rcu_head);
+	kfree(entry);
+}
+
+static void nfs_access_free_entry(struct nfs_access_entry *entry)
+{
+	call_rcu(&entry->rcu_head, nfs_access_free_entry_rcu);
 	smp_mb__before_atomic();
 	atomic_long_dec(&nfs_access_nr_entries);
 	smp_mb__after_atomic();
