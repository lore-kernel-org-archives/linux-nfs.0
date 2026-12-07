Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664428;
	b=JE7om96/gJETZD+e+mBMbN4LGzJwogwREoiMh7dKZTEAlUUdjsKqQFUR9YE9P82ip6mt
	 KCbBtlgCFTHr/iPBPKn6rGkG0kekWYH3AIwu6Ts6E/JSmcwTV6T83BPkuBqFKHgBt3TV3
	 Pt0u4aqQ7XXTp2uQ7LrA9VOoaK9WzHoz4GzBcEfGk5OBNcHrpM7Q0tVw/SZ2GgHWpLzNy
	 827zcfjDCwIfsUvF/iwPNUPPX+YYUbm2O2ay6hfjXmE2qY5qlxybAgGBF8n+KtxaaFe5B
	 m15cE9vv5ca48105nIi76VlEPAPNWmzzskcFUIgK1vtWDya3LrI6mFBUyLTe/afcWgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664428;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sKmdr8de45ixs6AdOSydDypPdIfbZUUY8RkIy4tBM98=;
	b=lbmlLHJZaAdfhnoJMl8d7Bo0pZH/ONxqP/FArrgk5UKdEua7L5lPkko+VWo0CNer8PN5
	 QO5LIuvVWfgL/nXz3/ohV2iiP6mBg9XstWwqHeK2WdEp7s2OvZJ2gd6K385P7M0PMFIn4
	 ih1G1p7TdsKRfIWapDeLV1OoqEj0Rl3vwyjx/9AybvB5DL7eftwtywyB/Dq5j6Qm6B8QD
	 yyEzyV/Q9iiWSphZK8CHv0IDrsR46O+GeUHai+WJ4MVZNfHGSi6uuo35kocajIiaP94OG
	 7x1SxxNRIuEfwDFERB1O9YG+m2LYae7mei1NlToY3ZiE1kqxbBsTfm95cFkdK0XC/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8tz65Jc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9250A606A31F
	for <linux-nfs@vger.kernel.org>; Mon,  7 Dec 2026 17:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8tz65Jc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE67D1F00A12;
	Mon,  7 Dec 2026 17:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664428;
	bh=sKmdr8de45ixs6AdOSydDypPdIfbZUUY8RkIy4tBM98=;
	h=From:Date:Subject:To:Cc;
	b=F8tz65Jc9oEwqVZsJE1ld8pojUE0y364bJjN41AZUd05ckxd5WSrJy86vEboxDlpB
	 /eTGyN75o/EP5qojzrzHLb8xpbhcoX8JsGq/tAiw9k/XSN+/UWdn4+ceW0ojvaC/6J
	 8/AY6UajwfAjltRVS8gtMVj/gaDbtCLzR+QBNeHQZbVQ3cq66hEF1MYlLf0AOvRHha
	 ZCjUHolpr9x0iNlS3/VKKjWFuxWFeSx61haarxnPaI8HWYFf525LDY8JVuLVNM5Rvy
	 4Te+xJpJd+bOzquKqccoSTaxsowoQhFXTyio4iznLvp+Kx0Z6ezu5fWrf4kEGYkIf7
	 TI/F6kmonOC7Q==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 07 Dec 2026 12:26:44 -0500
Subject: [PATCH pynfs] pynfs: test a CB_RECALL the client rejects as
 unknown
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-deleg-recall-rejected-v1-1-826ee5549605@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MMQqEMBQFryK/NmBSRNeriMXf5Kl/CVESERfx7
 garYYqZizKSIFNfXZRwSJY1FtF1RW7hOEOJL06mMVabplUeAbNKcBxCwQ9uh1cfZotW247dl0q
 7JUxyvt+Btn+cMo33/QCLY11IbgAAAA==
X-Change-ID: 20261207-deleg-recall-rejected-9aa6e7168acb
To: Calum Mackay <calum.mackay@cdmnet.org>
Cc: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=9449; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=0W2aX/XA8XdfLcTIqEqbjK61SsGX0JoWPxw4oeXk2pQ=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrFuxnykJb2W+hR2KqbGGdPTuiZtiRBQ4esud/G
 84jSsD+IEyJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxbsZwAKCRAADmhBGVaC
 FduFD/9DgDAcnlLe+Tt1nTVQNblMdYhHlzSvCFnEAZkNWwfwPTEaClgYvo8UxsfSzkpHyu4z3H9
 Z0ad5zxgMQ2xWUPvM6FSTLQpA+gh8/oI8s0Ux0kqBQiM1rwu1/cfvRc73Ki56GD9cqH5lrqucmJ
 Q2pBpjHfsNHR64iIhJaIs+8rMVB6wOtWjZWD6D/EJyJsyUFWlRrVqW2bYqAH8d236Jf3b/Rxvaz
 79hLCe1sxIyfTVfsyk3qRnvJH9mCct8BWuc2/DygW5tK+dV7E54BtYzQcIZXC62g1kJSI4lT0NG
 QDQwn4DJhzy1rltO+xQ1etLTwE8jQmIv04oEuOiHIIDtasgcfxvTlDjI4tl0/2xtGyEBQmqAT0N
 TJjWc09fLaY7FM25LrEFtBLrGAsnnRttufMj91wdlhDNvS+O/qRK4EnSRNBIbxVC3tS5E5MMwWX
 XwOMlsk2ElB3CEblsEzL+iHz103Whwt6PbCheS8uB/lbGSKfFWMPyqS+VGNXMimyB652XaDXHZ1
 om0df0yKbPJMH+K9W1iN3uUDIj44awgAPhwaibEe6fiKHxdSh0qYSjHIRu67SHhkqwz6SgTeV7j
 sj72fCKdTQhCOP0ZEibtCDYD1hqD7PWB4U2xjoTiXF+8aVYiRutip4NiaBbyHwbu/D5YROmrVrr
 zxPfsY7xPvQ9y/w==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

A client that answers CB_RECALL with NFS4ERR_BADHANDLE or
NFS4ERR_BAD_STATEID has no record of the delegation. RFC 8881 Section
20.2.4 completes the recall at a reply that is neither NFS4_OK nor
NFS4ERR_DELAY. If the server then revokes the delegation, the client
never sends the FREE_STATEID that clears it. Every SEQUENCE reply
carries SEQ4_STATUS_RECALLABLE_STATE_REVOKED, and a client that
answers the flag with TEST_STATEID loops forever. Linux knfsd did this
until commit bbfa823f624d ("NFSD: Destroy a recalled delegation the
client does not hold").

Add DELEG38 (NFS4ERR_BADHANDLE) and DELEG39 (NFS4ERR_BAD_STATEID).
Each takes a read delegation and reuses the slot that carried the
grant, so the server can tell that the client saw it before the
recall (RFC 8881 Section 2.10.6.3). A second client then opens the
file for write, and the holder rejects the CB_RECALL. Once the
conflicting OPEN succeeds, the tests pass when SEQUENCE does not
report SEQ4_STATUS_RECALLABLE_STATE_REVOKED and TEST_STATEID reports
NFS4ERR_BAD_STATEID for the delegation stateid.

RFC 8881 does not say what becomes of the delegation once the recall
completes, so revoking it is permitted. The tests warn, rather than
fail, when the server revokes it (status bit set, TEST_STATEID
reporting NFS4ERR_DELEG_REVOKED), and when the conflicting OPEN is
still delayed three lease periods after the rejection (Section 10.4.5
makes resolution within a lease period a SHOULD). Any other
combination fails.

Linux v7.1 without bbfa823f624d warns on both tests; with it, both
pass.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
We got bitten by the bug that bbfa823f624d fixes internally, so I
figured it would be a good time to roll a pynfs test for this too.
---
 nfs4.1/server41tests/st_delegation.py | 141 ++++++++++++++++++++++++++++++++++
 1 file changed, 141 insertions(+)

diff --git a/nfs4.1/server41tests/st_delegation.py b/nfs4.1/server41tests/st_delegation.py
index d51675606a61..b13d0bcbf403 100644
--- a/nfs4.1/server41tests/st_delegation.py
+++ b/nfs4.1/server41tests/st_delegation.py
@@ -8,6 +8,7 @@ import nfs_ops
 op = nfs_ops.NFS4ops()
 import nfs4lib
 import threading
+import time
 
 def _got_deleg(deleg):
     return (deleg.delegation_type != OPEN_DELEGATE_NONE and
@@ -986,3 +987,143 @@ def _deleg_times_truncate_checks(t, env, sess1, fh, stateid, delegstateid):
     if not _time_applied(held[FATTR4_TIME_MODIFY], ts):
         fail(f"delegated time_modify not applied: {held[FATTR4_TIME_MODIFY]} != {ts}")
     _check_stat_same(held, after, "after DELEGRETURN")
+
+def _testDelegRecallRejected(t, env, reject_status):
+    """Reject a CB_RECALL with reject_status and wait for the server to
+    reap the delegation.  The recall should not leave the delegation
+    behind as revoked state that the client is expected to free.
+    """
+    recalls = 0
+    def pre_hook(arg, env):
+        # Runs before the CB_RECALL reply is built, so the count is
+        # current by the time the server can act on the rejection.
+        nonlocal recalls
+        recalls += 1
+    def post_hook(arg, env, res):
+        return reject_status
+
+    sess1 = env.c1.new_client_session(b"%s_1" % env.testname(t))
+    res = sess1.compound([op.putrootfh(), op.getattr(1 << FATTR4_LEASE_TIME)])
+    check(res)
+    lease_time = res.resarray[-1].obj_attributes[FATTR4_LEASE_TIME]
+
+    sess1.client.cb_pre_hook(OP_CB_RECALL, pre_hook)
+    sess1.client.cb_post_hook(OP_CB_RECALL, post_hook)
+    fh, stateid, deleg = __create_file_with_deleg(sess1, env.testname(t),
+            OPEN4_SHARE_ACCESS_READ | OPEN4_SHARE_ACCESS_WANT_READ_DELEG)
+    delegstateid = deleg.read.stateid
+
+    # A CB_RECALL can outrun the OPEN reply that granted the delegation,
+    # so a rejection is meaningful only once the client has seen the
+    # grant. Reusing the slot that carried the OPEN reply shows that it
+    # has (RFC 8881 Section 2.10.6.3).
+    res = sess1.compound([])
+    check(res)
+
+    sess2 = env.c1.new_client_session(b"%s_2" % env.testname(t))
+    claim = open_claim4(CLAIM_NULL, env.testname(t))
+    owner = open_owner4(0, b"My Open Owner 2")
+    how = openflag4(OPEN4_NOCREATE)
+    open_op = op.open(0, OPEN4_SHARE_ACCESS_WRITE, OPEN4_SHARE_DENY_NONE,
+                      owner, how, claim)
+    deadline = time.monotonic() + 3 * lease_time
+    while 1:
+        # handle_state_errors=False: retry NFS4ERR_DELAY here, not inside
+        # compound(), so sess1 is renewed every pass even with a short
+        # lease.
+        res = sess2.compound(env.home + [open_op, op.getfh()],
+                             handle_state_errors=False)
+        if res.status == NFS4_OK:
+            break
+        check(res, [NFS4_OK, NFS4ERR_DELAY])
+        if time.monotonic() > deadline:
+            # Best effort: release what sess1 still holds.
+            sess1.compound([op.putfh(fh), op.delegreturn(delegstateid)])
+            close_file(sess1, fh, stateid=stateid)
+            if recalls == 0:
+                # RFC 8881 Section 10.4.4: a conflicting OPEN
+                # necessitates a recall.
+                fail("Conflicting OPEN still delayed %d seconds and no"
+                     " CB_RECALL arrived" % (3 * lease_time))
+            # RFC 8881 Section 10.4.5 only says the server SHOULD resolve
+            # an unreturned delegation within a lease period.
+            t.pass_warn("Conflicting OPEN still delayed %d seconds after"
+                        " the recall was rejected" % (3 * lease_time))
+        # keep sess1's lease alive while the server reaps the delegation
+        res = sess1.compound([])
+        check(res)
+        env.sleep(1)
+    fh2 = res.resarray[-1].object
+    stateid2 = res.resarray[-2].stateid
+
+    # RFC 8881 Section 20.2.4: a CB_RECALL reply that is neither NFS4_OK
+    # nor NFS4ERR_DELAY completes the recall. The client has told the
+    # server it holds no such delegation, so it will never send the
+    # FREE_STATEID that clears revoked state. Leaving the delegation
+    # revoked keeps SEQ4_STATUS_RECALLABLE_STATE_REVOKED set, and a
+    # client chasing that flag with TEST_STATEID loops forever.
+    #
+    # The RFC does not say what becomes of the delegation once the
+    # recall completes, so revoking it is permitted (Section 10.4.5
+    # then requires the status bit). That outcome is a warning, not a
+    # failure.
+    slot, seq_op = sess1._prepare_compound({})
+    res = sess1.c.compound([seq_op])
+    sess1.update_seq_state(res, slot)
+    slot.inuse = False
+    check(res)
+    flags = res.resarray[0].sr_status_flags
+    res = sess1.compound([op.test_stateid([delegstateid])])
+    check(res)
+    stateid_stat = res.resarray[0].tsr_status_codes[0]
+    revoked = bool(flags & SEQ4_STATUS_RECALLABLE_STATE_REVOKED)
+
+    # Clean up before judging, without asserting, so that later tests
+    # don't inherit revoked state and a cleanup error cannot hide the
+    # verdict below.
+    if stateid_stat == NFS4_OK:
+        sess1.compound([op.putfh(fh), op.delegreturn(delegstateid)])
+    elif stateid_stat != NFS4ERR_BAD_STATEID:
+        sess1.compound([op.free_stateid(delegstateid)])
+    close1 = close_file(sess1, fh, stateid=stateid)
+    if close1.status != NFS4_OK:
+        # Section 10.4.6: the open "may remain valid" when the
+        # delegation is revoked, and names no error for when it does
+        # not. Free it in case it was revoked.
+        sess1.compound([op.free_stateid(stateid)])
+    close2 = close_file(sess2, fh2, stateid=stateid2)
+
+    if recalls == 0:
+        fail("Conflicting OPEN succeeded without a CB_RECALL")
+    if revoked and stateid_stat == NFS4ERR_DELEG_REVOKED:
+        t.pass_warn("Server revoked the delegation after the client"
+                    " rejected CB_RECALL with %s; a client that holds no"
+                    " such delegation never frees it, so"
+                    " SEQ4_STATUS_RECALLABLE_STATE_REVOKED stays set" %
+                    nfsstat4[reject_status])
+    if revoked or stateid_stat != NFS4ERR_BAD_STATEID:
+        fail("After the client rejected CB_RECALL with %s (%d CB_RECALL(s)"
+             " seen), SEQ4_STATUS_RECALLABLE_STATE_REVOKED is %s but"
+             " TEST_STATEID on the delegation reports %s" %
+             (nfsstat4[reject_status], recalls,
+              "set" if revoked else "clear", nfsstat4[stateid_stat]))
+    check(close1, msg="CLOSE of the holder's open")
+    check(close2, msg="CLOSE of the conflicting open")
+
+def testDelegRecallBadHandle(t, env):
+    """A delegation whose CB_RECALL the client rejects with
+       NFS4ERR_BADHANDLE should be destroyed, not revoked
+
+    FLAGS: deleg all
+    CODE: DELEG38
+    """
+    _testDelegRecallRejected(t, env, NFS4ERR_BADHANDLE)
+
+def testDelegRecallBadStateid(t, env):
+    """A delegation whose CB_RECALL the client rejects with
+       NFS4ERR_BAD_STATEID should be destroyed, not revoked
+
+    FLAGS: deleg all
+    CODE: DELEG39
+    """
+    _testDelegRecallRejected(t, env, NFS4ERR_BAD_STATEID)

---
base-commit: 5c8718d47ac86b4f17b0e768bded7d798a56726c
change-id: 20261207-deleg-recall-rejected-9aa6e7168acb

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

