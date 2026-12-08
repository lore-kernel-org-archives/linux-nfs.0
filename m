Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736341;
	b=Y3bQRwPSo3ginmYxFJZsjZumnSqSdD69PdDIma4IT/6XTgafFp9+FsRfejpvrv8MmHpv
	 OzemMUfqzTfs/0sTwPsSnc0ZfAm/ETjreEpYBn7dw85ZG4XyOrxIOuXvwHJp8k/s2EA3q
	 71uDEmCM8r6Pbm4lWEX7w6zHCF8r5ztKyVVZFWyRzlMLFfUXALg2gdF1K4ze0QX7hUq1f
	 VAfKF3ZeQbXmltBHtYuxVu9kT6IlUyu9Ck+WbG9JJ4IX4slfb7weHIcQdBytx7RzJhMBc
	 kZSfD/d7m9dxoG4cyyjQPNmO98kb0j0hwNzolW/clD2HTJv3QFzeinrgN/es1/VBflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736341;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=AwklhIzgoUqBI81Yp8wjExKvW1qMKF72IZOXKBGrtoI=;
	b=PVO+KaXP4dcQp5DMrISGvLL4S38V9sXSOrxjnupQbasZC8ChTVTU0gWfV62DEOYj+U7P
	 Zy/fV0cQ1k2CC713Ns+dYeT2cygna5X99bsptiagxh2iq9C58i6bKD5a1m+aiRk57sxFp
	 mOShpeXA/iY5vxka6TJ+Ea+AST0R7ATtiR3VvUW4csQHlPwGydFK3fc2LSRLX1LcfRK33
	 uutObrskGmsM3R98J/z1/W50wRXCitRqjn0E3LnKH8ndwnpdhy3SuoVDa2gvEPLFhkfEO
	 7YF8ruRDsm4R7Jut/QZl0ybTI0rEr7jpqgiGB7I4QiQ0FD/IbAQ6aV2bjQe85V+6HRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=IlRWEh4y;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7D3606A33E;
	Tue,  8 Dec 2026 13:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F7D3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=IlRWEh4y
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jkKTr0VxFzKnnT;
	Tue, 08 Dec 2026 14:25:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796736337;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=AwklhIzgoUqBI81Yp8wjExKvW1qMKF72IZOXKBGrtoI=;
	b=IlRWEh4yUCrHsCB39XkCbbD+i+Rqs4oN0DZy0QGhDwjnkGUaR/YXiwOyHYI1vH0FObD4iV
	LyvITl0WoU5TpGiJQAP7lJOTwMOGjyE9NepWCjxKXOrHL4XXk7yI77tlziZyQMWE6MxXGC
	iA7Ba57Zvx2b9WOBFPUi1I51Edet87JNNvrNaXR4lP2+wojH3G4j7pJ1kWqrpymAiAGoPh
	MpVLZNSkDHzkAvMJzb1hFTys0MyDmmGsMdtANRAEXOdcjfwZJujAqcAodbcrHY5NY3TzDv
	Z4fVC1mlt32SMG5vK9g/eFCAZ8m5l4Kb+t5WOJ/46RzE0vCoZPAIFkVB6NOKwg==
From: Qing Ming <a0yami@mailbox.org>
To: trondmy@kernel.org,
	anna@kernel.org
Cc: olga.kornievskaia@gmail.com,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	a0yami@mailbox.org
Subject: [PATCH] nfs4: only remove switch members in nfs4_test_session_trunk
Date: Tue,  8 Dec 2026 21:25:21 +0800
Message-Id: <20261208132521.1098556-1-a0yami@mailbox.org>
X-Mailer: git-send-email 2.34.1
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
X-MBO-RS-META: h4m7z8tjxqkm8u6fw4enr96muwzseebw
X-MBO-RS-ID: 48e847937729fc59446

A malicious or compromised NFSv4.1 pNFS flexfile server can serve
layouts that name 2 data server devices with overlapping but
non-identical address sets.  The client creates 2 nfs4_pnfs_ds objects
for them, both resolve to the same nfs_client, and the 2 connection
flows race in rpc_clnt_add_xprt() to add a transport for the same
address.

nfs4_test_session_trunk() is the add_xprt_test() callback for that add
path and for rpc_xprt_probe_trunked().  When the trunking test fails with
a non DELAY error it removes the tested transport if
rpc_clnt_xprt_switch_has_addr() finds any transport with the same address
in the xprt switch.  The check runs on the address while the removal runs
on the tested transport.  The race needs 3 conditions that a malicious
server controls: device address sets that overlap without being
identical, 2 connects that pass the has_addr precheck in
rpc_clnt_setup_test_and_add_xprt() before either transport is added,
and a trunking test that fails after the winner has added its
transport.  The server holds the window open with NFS4ERR_DELAY and
fails the retry:

	CPU0 (ds1 connect)               CPU1 (ds2 connect)
	------------------               ------------------
	add_xprt(B1) test
	  has_addr(B) false
	                                 add_xprt(B2) test
	                                   has_addr(B) false
	  EXCHANGE_ID -> NFS4ERR_DELAY
	  ssleep(1)
	                                 EXCHANGE_ID ok, add B2
	  EXCHANGE_ID -> error
	  has_addr(B) true
	  remove_xprt(B1), never added
	  xprt_put at out_put_xprt -> underflow

B1 never joined the switch, so the removal drops a reference the switch
never took.

The issue was found in a static audit of the xprt switch reference
counting.  The bug is reachable from unprivileged reads on an NFS mount
of such a server.  A reproducer with 2 concurrent read processes over 2
files triggered it on the first round in 4 of 4 runs, and the same
trigger fired on every one of 667 rounds of later runs.  The harness
stayed silent for 8 rounds when the 2 devices were served the same
address set, and 8 rounds on a kernel with the guard reached the same
decision point without a report.  KASAN reports the use of the freed
transport:

  [  100.384354] BUG: KASAN: slab-use-after-free in xprt_put+0x2f/0x80
  [  100.387645] Write of size 4 at addr ffff888009d05000 by task dd/951
  [  100.392236] Call Trace:
  ...
  [  100.392347]  xprt_put+0x2f/0x80
  [  100.392392]  rpc_clnt_add_xprt+0x3eb/0x4e0
  [  100.392440]  _nfs4_pnfs_v4_ds_connect+0x6d4/0x8a0
  [  100.392573]  nfs4_pnfs_ds_connect+0x33d/0x420
  [  100.392588]  nfs4_ff_layout_prepare_ds+0x249/0x6f0

The transport is destroyed while rpc_clnt_add_xprt() is still using it,
and the final xprt_put() at out_put_xprt writes to the freed object and
underflows the kref.

Require the tested transport itself to be a member of the xprt switch
before removing it.

Fixes: e818bd085baf ("NFSv4.1 remove xprt from xprt_switch if session trunking test fails")
Cc: stable@vger.kernel.org
Signed-off-by: Qing Ming <a0yami@mailbox.org>
---
 fs/nfs/nfs4proc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 6759fa61b9b45d44e4f3bb55fb727e5d685f5d1a..6025a84d05e33fa0773afdb41e4de9ceb06218f6 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -9006,8 +9006,10 @@ void nfs4_test_session_trunk(struct rpc_clnt *clnt, struct rpc_xprt *xprt,
 	}
 	if (status == 0)
 		rpc_clnt_xprt_switch_add_xprt(clnt, xprt);
-	else if (status != -NFS4ERR_DELAY && rpc_clnt_xprt_switch_has_addr(clnt,
-				(struct sockaddr *)&xprt->addr))
+	else if (status != -NFS4ERR_DELAY &&
+			rpc_clnt_xprt_switch_has_addr(clnt,
+				(struct sockaddr *)&xprt->addr) &&
+			!list_empty(&xprt->xprt_switch))
 		rpc_clnt_xprt_switch_remove_xprt(clnt, xprt);
 
 	rpc_put_task(task);

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1

