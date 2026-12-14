Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236491;
	b=SI5YQ5fH36dOMZ95ZnwE2PDq6pBlR0yAsaml/rHiAhMgn2ZyJ255U2abn+SFdJ30AFvh
	 Kod9MGEF3UWq4W9BhbkKFj1CAwsiEo7tES4IZizH/+5B6TfURjrggzKO7R0S3bKMui2uD
	 MVVDxVTWyi9OwbUuHXwQT1pGU7+aDpq+UmWSBjQVerL7p9RyvXm36YE/wQpXhWdlB4bJ1
	 ebtINJSwL2PhVoDzxWHEA4ULZId0YJ1vadLE5WPr3XuS5guSa/ymtRJPqsMxpu/uYOYe8
	 PzKd4qvvJejziQUxBYBybBUeb+uF7ozJu1pcp1fUdZh2gxoDz4YD04M/6M5fsINbKqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j71uP0PI1Wcu8uqaR9oDxwOy8SqVnTBBj9la0Pc/vOE=;
	b=tlJEomNI9dIhXvMaR3Oam7VXi6htffoS70knF/7+87mHTovdJil39Al72dHYjDNbqLwJ
	 mxuq3JssH3yX07m6ORmI6fDPABFjVx5Bbh93O5GWluOJBcTUwOVuFFROLj1KTnntYgjKx
	 oeUrI5yTmsb/TxmRFv/meG72fHq73cuz18wijGm4d8hfOTWyTgy7B0pe3ZI/+aHrL4Jrw
	 cgQUneliqti5e9ToVnD+hkhZQJlsba4vRQD6h9NVEWknTyQoCWrMdFIEbvjOkPaZezBkr
	 lhr6Xej8Sonqsonn0pTVEhe6KYF2QMsn5H5runan/XGNI60lO/vpr4h3Be1S9mhm5iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p3CqOkz/";
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AA6606A327
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 08:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AA6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3CqOkz/
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so1320414c88.1
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 00:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236490; x=1797841290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j71uP0PI1Wcu8uqaR9oDxwOy8SqVnTBBj9la0Pc/vOE=;
        b=p3CqOkz/AOPeqHn97DVbcafrGyJPAJcm5ObBiwfEBc0+axsBWe+Fboh9oykwNNXkha
         L6w3CK/KnafTv1V9+Bw+GqTf/lhzQ4OEOrYfIE4wCL/phqO19Xghxu3jOQoGAVhI6Vmm
         3+BmSQqNoa/rzQxVRUjxBSCkHD1yEtUsIqsPWyyLcWpDhJNsWLg9NGVxqLATl4ow8Ivr
         8osa/+FxV+NEjYbxbviExKzdjPRJv1KGp8lfe98RfnyZs7slXXKSwwCEpBvYYWv85b3u
         tFiSlZfN44szLR7kENATMlhm0+LeIuDtZwY9EPP3jlX77zkjI9DqghszzeEvVqRpbhdY
         lPyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236490; x=1797841290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j71uP0PI1Wcu8uqaR9oDxwOy8SqVnTBBj9la0Pc/vOE=;
        b=yz21lFcjDBLoy/ZJ+tQ1weE7NFYHgy0qgP8m6cCOXpBX2Z2byAuvIRYxrB7Q11AKAT
         R5SydYC7F/TFVxew+nUmodvMdYSHMYpsFtYiM/pWQVtIHyhBde78nQOXtFCq/FxEZqMJ
         OPPLhC9mXVioo6SUxdT1TASrhChCv0+4UHF60S4Yu+bqh18MI9kT24Qkc0LnYh0gJE8x
         6U3RYr2tcoWou3d9ICT2BWO6GyZ1TMtzZHuq5vFGkcVVw/gm5Hm4QMaOZkjVnAYoCJy7
         QmuEellPp8q1mwJz897KU9/EJxaCLCJlqeLOwI5Iic+DY5U9qcJw+6AnMEQfxmjJdNrK
         N+uw==
X-Forwarded-Encrypted: i=1; AL+hErGr3Crh6Au7ctRpZDXkEU29l0qekcdKEKiTdBzAqcSDBtlECtOYWD0QqSZJi3a6VDTpfM2TnGkPWCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8bcBPmAd7rHlCAPUPE2XEv8V93aRpkc80XQ7m7vOmNKVcWGBr
	vYjhMEKsBuMRHFSIQbhrRWY9xR84jUEPeM57adMUNHI1tvZJrYUEqENH
X-Gm-Gg: AZFdTZdWUDu+yiIjlje7+W+kMKpOv31cgq7vORucWLWwFJ5H8UocSBZmfvNAN1flRSX
	J9gyPVGeNbbPB53ggJeydBDLOwXBX3zNON868DfvKBoJKsHSMXZthjXDqW0kvitI3DrBtCTiim6
	5rleOuxX4s4JHKGkVwt8huj/Jzb5FRKYEjNSCSAPM8kmnSrEH1v6AX+w6A3tosQx4uge819PNfW
	obF4XxACPtRUsjihsDHIjIGVcg35P5pP9OhjNwmUHAE92zcvOJcJsgVhRrRI2qWv8aHGnpiOUTs
	mlN8CAZ/ogS8RDTg2PuSxQXakE1TL+ycNUSh1J3qIBYZIYi0+4r0pl7XZm3dVaOUZ1V/Kdonvrk
	wwZZYlGytS+9T7lKh/+H51XdUqzefaf/jLJl4GL34i6D0x7NA7O0Ka+5sfi3B6njyIVDEtURl6E
	aO6QApFz8s+G9zhCqDDBHfkKIwbTtY7yyBZgWk5DpIEf6cOhHEATCTg/55SDLCoVCLsKTpzB8IW
	YUNSvpWZ6S5K1NN58QI1sEesyzbw3IEH4KXd63/nR8C5ew2a0MWjp9J6WzkFwoP9v2L/FXCBPIH
	yosckU/hTXgZDEKN1Nqah+GoSKvjA2Y8kg3QL36f7g==
X-Received: by 2002:a05:701b:4586:10b0:1b6:137f:e2d3 with SMTP id a92af1059eb24-1b6252f7d13mr4008762c88.41.1797236488354;
        Mon, 14 Dec 2026 00:21:28 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm20385037c88.10.2026.12.14.00.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:21:27 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] SUNRPC: fix out-of-bounds write in rpc_sysfs_xprt_dstaddr_show()
Date: Mon, 14 Dec 2026 16:21:21 +0800
Message-ID: <20261214082121.2819813-1-flashhhhha@gmail.com>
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

rpc_sysfs_xprt_dstaddr_store() keeps whatever is written to the dstaddr
file of a transport as its display address. It only stops at the first
newline, so up to PAGE_SIZE bytes are kept, whether or not rpc_pton()
can parse them. rpc_sysfs_xprt_dstaddr_show() then prints the string
with sprintf() into the PAGE_SIZE sysfs buffer. After a write of 4096
bytes, a read of the file writes the string, a newline and the
terminating NUL, two bytes past the end of the buffer:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0x74e/0x12a0
  Write of size 1 at addr ffff88810b50d000 by task dstaddr_test-st/303
  Call Trace:
   ...
   sprintf+0xcc/0x100
   rpc_sysfs_xprt_dstaddr_show+0x7a/0xe0
   kobj_attr_show+0x50/0x80
   sysfs_kf_seq_show+0x217/0x3f0
   seq_read_iter+0x508/0x12d0
   kernfs_fop_read_iter+0x407/0x570
   vfs_read+0x8dc/0xd00
   ...
  The buggy address belongs to the object at ffff88810b50c000
   which belongs to the cache kmalloc-cg-4k of size 4096

Use sysfs_emit(), which does not write past the end of the page.

The string is also read without rcu_read_lock(), although the store
side replaces it with rcu_assign_pointer() and frees the old one with
call_rcu(). Read it under the RCU read lock, which rpc_peeraddr2str()
also requires from its callers, so that a concurrent write cannot free
it while it is printed. Load the pointer with rcu_dereference_raw(),
as the store side does, since address_strings[] is not marked __rcu.

Fixes: 587bc7255d26 ("sunrpc: add dst_attr attributes to the sysfs xprt directory")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Tested on mainline 09a36f3815fa in a QEMU x86_64 guest with KASAN,
lockdep and PROVE_RCU, with an NFSv4 mount left pending against a TCP
listener that never answers, so that its transport stays in sysfs:
- Before: writing 4096 bytes to dstaddr and reading it back gives the
  KASAN report above and the "OOB write or bad count" warning from
  sysfs_kf_seq_show().
- After: the read returns the first 4095 bytes and nothing is reported.
  Writing and reading back "127.0.0.1" works as before.
- 20 seconds of concurrent writes (a valid address and a 4000 byte
  string, alternately) and reads: no report. I did not reproduce the
  use-after-free on the unpatched kernel; that part comes from reading
  the code.

Limiting what the store side accepts would also avoid the overflow, but
would change which writes succeed. This patch leaves the store side
unchanged.

 net/sunrpc/sysfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/sysfs.c b/net/sunrpc/sysfs.c
index e638b92b7ad1..36cfcc8ad72f 100644
--- a/net/sunrpc/sysfs.c
+++ b/net/sunrpc/sysfs.c
@@ -147,13 +147,17 @@ static ssize_t rpc_sysfs_xprt_dstaddr_show(struct kobject *kobj,
 					   char *buf)
 {
 	struct rpc_xprt *xprt = rpc_sysfs_xprt_kobj_get_xprt(kobj);
+	const char *addr;
 	ssize_t ret;
 
 	if (!xprt) {
 		ret = sprintf(buf, "<closed>\n");
 		goto out;
 	}
-	ret = sprintf(buf, "%s\n", xprt->address_strings[RPC_DISPLAY_ADDR]);
+	rcu_read_lock();
+	addr = rcu_dereference_raw(xprt->address_strings[RPC_DISPLAY_ADDR]);
+	ret = sysfs_emit(buf, "%s\n", addr);
+	rcu_read_unlock();
 	xprt_put(xprt);
 out:
 	return ret;

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.43.0

