Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468362;
	b=ozppA/+ST5Z8Ck1Rcru3QeNQ+GASN4HI/wAos0pZM3eiQp81zYVTl6wz5sg5gqE7tOV9
	 A1BRZJ18W9MjoSGcRo6uSeCNIODtxm/LyaOizUGJucasdqwrloUmfTpLdXL9r50pERE9u
	 4C82JFDpQV0uwDBVc6vEy+LRyi8tJI0qYoOxTRBGA2BySR21GtuKI8+4HSPrk/xU4YEae
	 C1Vc/WacAKBR5Li2dzzHs1s55kJQo8WekX15T0537E2J6u53kscupGkyrXeuGSE58i6w6
	 ddCQho3wPXCZjnfbdHca+dB9dejAkZpqyaJ71koPIY4QO3whtNgo4a/hTqc99O90g2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t/kgQRQPZtQZgw7MOitogL0k/j07i02NLniq3f4XSRE=;
	b=NUEpOFgNdQjACVCXZKu+RYArWOAzouvgAmijj8LGSIcQ909YLGr4wGEGHIMEMxGBO7p3
	 cj/93sTaRRSTUFQZvcSlW7f6aW6fVbeZFIuz0pM4RiMN/o6uRkwCyA+1Kbt0nV6VMWq6L
	 tXQ6SO0fddIK6A4p7aKndnM+VLdEFQS5HEmBCYIYrw5prHLlpMBiIETv1gq8U7sS+2stC
	 e91oCbmVnaDVO1kEp4XkmgKJIkMEMWUVs99OqwptxPagTJVb1NnMzEIqb8Xs92h3pcIXL
	 0ycdu8h76Lr65iKsCOf5A1J473YXahNwD7KIvR74zJEHvgUYKyE0giVNQdSab9yEM6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUji5iAa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C23B606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 14:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUji5iAa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7AF1F000D9;
	Mon, 28 Dec 2026 14:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468361;
	bh=t/kgQRQPZtQZgw7MOitogL0k/j07i02NLniq3f4XSRE=;
	h=From:To:Cc:Subject:Date;
	b=UUji5iAapI1tO6jGodqkWQky7pi45TMj07H9Udu9B6ZJit3ZtQDPSe6tNuZk1c/7P
	 tnoMZz/fx/DHnLVvoAAMnrh3LY7mD/2lRpsYbXOfl45qs0zR99A/HWs3gXyHHK3RvE
	 tv8ZlxPod/WG4Kq+1KN1sRxkE2UdWuju1tkQKSbCvHqUbSzt5BrRa6rX7nsE0wh7sn
	 RhLBgSdleyGGxBv3UlPlCnNDq7fHKdrni/wUkXW46wjPFFujBIMLnC+L4nC/LLCtmA
	 uVTsaYkI9pJE5O+/BRsSvf0Y3agMY/NF/Ns5qc1vlmynHHhLAVio+p314BFj/t6PXO
	 D6BBs66w7YF0g==
From: Zorro Lang <zlang@kernel.org>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org
Subject: [pynfs RFC PATCH] server41tests: test CREATE_SESSION forechannel slot minimums
Date: Mon, 28 Dec 2026 22:32:38 +0800
Message-ID: <20261228143238.2810738-1-zlang@kernel.org>
X-Mailer: git-send-email 2.52.1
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

Add min_slots-gated tests for servers enforcing a minimum forechannel
slot count, plus a backchannel case in the create_session all group.

Per RFC 8881 Section 18.36.3 a server may change the forechannel
ca_maxrequests value in either direction, so a server enforcing a
minimum raises a request for zero or one slot to at least two instead
of rejecting it:

 * CSESS30 (zero slots): NFS4_OK with ca_maxrequests >= 2
   (min_slots flag).
 * CSESS31 (one slot): NFS4_OK with ca_maxrequests >= 2
   (min_slots flag).
 * CSESS32 (two slots): NFS4_OK with ca_maxrequests == 2, guarding
   against a server that ignores ca_maxrequests entirely
   (min_slots flag).
 * CSESS33 (one backchannel slot): NFS4_OK with
   CREATE_SESSION4_FLAG_CONN_BACK_CHAN set and a backchannel
   ca_maxrequests == 1 (create_session all flag); Linux clients
   request one backchannel slot by default, so a server must not
   over-restrict the backchannel.

Signed-off-by: Zorro Lang <zlang@kernel.org>
---

RFC: the companion kernel patch ("NFSD: Require at least two slots
for new NFSv4.1+ sessions") is still under review, and the min_slots
cases assert behavior a server only exhibits with that patch, so
please wait for the kernel patch to be accepted before deciding
whether to merge this change.

Link: https://lore.kernel.org/linux-nfs/20261228135211.2799814-1-zlang@kernel.org/

The CSESS30/31/32 cases are gated behind the min_slots flag, so they
do not run against servers without a forechannel slot minimum;
CSESS33 (one backchannel slot) is in the create_session all group.

Testing against a Fedora Rawhide VM running nfsd-testing plus the
companion kernel patch:

 * min_slots (CSESS30/31/32): 3/3 PASS.
 * NFSv4.1 "all" (including CSESS33): 245/245 PASS, 0 skipped,
   0 failed, 0 warned.

Thanks,
Zorro

 nfs4.1/server41tests/st_create_session.py | 94 +++++++++++++++++++++++
 1 file changed, 94 insertions(+)

diff --git a/nfs4.1/server41tests/st_create_session.py b/nfs4.1/server41tests/st_create_session.py
index 740f8bf..41b285c 100644
--- a/nfs4.1/server41tests/st_create_session.py
+++ b/nfs4.1/server41tests/st_create_session.py
@@ -539,3 +539,97 @@ def testDRCMemLeak(t, env):
                                           fchan_attrs, bchan_attrs,
                                           123, [])], None)
     check(res, NFS4_OK)
+
+
+def testZeroForeSlots(t, env):
+    """CREATE_SESSION requesting zero forechannel slots: a server
+       enforcing a minimum of two forechannel slots must raise the
+       request to at least two.  RFC 8881 Section 18.36.3 has no error
+       condition for a zero ca_maxrequests and permits the server to
+       use a different value.
+
+       Gated behind the min_slots flag: a server with no forechannel
+       slot minimum may grant a different value.
+
+    FLAGS: min_slots
+    CODE: CSESS30
+    """
+    c = env.c1.new_client(env.testname(t))
+    chan_attrs = channel_attrs4(0, 8192, 8192, 8192, 128, 0, [])
+    sess1 = c.create_session(fore_attrs=chan_attrs)
+    if sess1.fore_channel.maxrequests < 2:
+        fail("Expected at least 2 forechannel slots, got %i" %
+             sess1.fore_channel.maxrequests)
+
+
+def testOneForeSlot(t, env):
+    """CREATE_SESSION requesting a single forechannel slot: a server
+       enforcing a minimum of two forechannel slots must raise the
+       request to at least two (RFC 8881 Section 18.36.3 permits the
+       server to change the forechannel ca_maxrequests value in either
+       direction; this is not an error case).
+
+       Gated behind the min_slots flag: a server with no forechannel
+       slot minimum legitimately grants the single slot.
+
+    FLAGS: min_slots
+    CODE: CSESS31
+    """
+    c = env.c1.new_client(env.testname(t))
+    chan_attrs = channel_attrs4(0, 8192, 8192, 8192, 128, 1, [])
+    sess1 = c.create_session(fore_attrs=chan_attrs)
+    if sess1.fore_channel.maxrequests < 2:
+        fail("Expected at least 2 forechannel slots, got %i" %
+             sess1.fore_channel.maxrequests)
+
+
+def testTwoForeSlots(t, env):
+    """CREATE_SESSION requesting two forechannel slots: a server
+       enforcing a minimum of two forechannel slots must grant
+       exactly two.
+
+       Gated behind the min_slots flag: a server without the minimum
+       may grant fewer than two slots.
+
+    FLAGS: min_slots
+    CODE: CSESS32
+    """
+    c = env.c1.new_client(env.testname(t))
+    chan_attrs = channel_attrs4(0, 8192, 8192, 8192, 128, 2, [])
+    sess1 = c.create_session(fore_attrs=chan_attrs)
+    if not nfs4lib.test_equal(sess1.fore_channel.maxrequests, 2, "count4"):
+        fail("Expected 2 forechannel slots, got %i" %
+             sess1.fore_channel.maxrequests)
+
+
+def testOneBackSlot(t, env):
+    """CREATE_SESSION requesting a single backchannel slot must be
+       accepted: Linux clients request one backchannel slot by
+       default, so a server must not over-restrict the backchannel.
+
+    FLAGS: create_session all
+    CODE: CSESS33
+    """
+    c = env.c1.new_client(env.testname(t))
+    fore_attrs = channel_attrs4(0, 8192, 8192, 8192, 128, 8, [])
+    back_attrs = channel_attrs4(0, 8192, 8192, 0, 2, 1, [])
+    csr = None
+    try:
+        res = c.c.compound([op.create_session(c.clientid, c.seqid,
+                                              CREATE_SESSION4_FLAG_CONN_BACK_CHAN,
+                                              fore_attrs, back_attrs,
+                                              123, [])], None)
+        check(res)
+        csr = res.resarray[0]
+        if not csr.csr_flags & CREATE_SESSION4_FLAG_CONN_BACK_CHAN:
+            fail("Reply does not set CREATE_SESSION4_FLAG_CONN_BACK_CHAN")
+        if not nfs4lib.test_equal(csr.csr_back_chan_attrs.ca_maxrequests, 1,
+                                  "count4"):
+            fail("Expected 1 backchannel slot, got %i" %
+                 csr.csr_back_chan_attrs.ca_maxrequests)
+    finally:
+        # the raw compound does not register the session with the
+        # client, so destroy it explicitly
+        if csr is not None:
+            res = c.c.compound([op.destroy_session(csr.csr_sessionid)], None)
+            check(res)
-- 
2.52.1

