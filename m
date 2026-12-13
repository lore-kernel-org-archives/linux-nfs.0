Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199708;
	b=vxrtw/OaEslVqBpidccr3vKryVwnsM4uKZN+43cCZYR1Vt4ak5FOZ0K+ftKFNXYhKeoO
	 0KMozWgBA4CFN+tjHpQ5ko/vmYAshN87qVf8dhWqiHwoNzQSqqcTsoIZDOhCJUJ7nbqiP
	 8L53I8Xx9damBUj2w3rQTUCH41eClYnCjCrz4O9XBVZ6KxR5+8mLNTdK1eSkpKo6rjU3O
	 xEj5vLI1bDLNhmnmop+NUSoolUsaN37ecRJMoSW5lSFvfJpHIKLHAR3iCz4HnRcAZDy/j
	 +pv03eEng1C4buNFYdsHHVyxcaZxI1kBl46NODPtOgj/zxIp/dtP6/wh8iNYJSyTm2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MilNAtSHO0ctHAoxgRPjG9U6w6tkm/gxDgMkR2aBiLM=;
	b=eGTf2zndDXTzK6fJ+Q46PWaYUD7+XAr09UjLWhcF0qCoE4N6UJHHD+aUWd2pvrqTLDOF
	 HStR9hS/r0+Cu/09fUwtOwaaf00J+ZEjWoBquEJtVofXvfwpGN5aAiCUpm8uZAfNWqMoY
	 7uorIhvD4KurBDQEugc8x4UP8PE+66j4ZXYAqTYMVBsSsuqYRKe01PRo0d6+ghM7ei6WJ
	 M6U46pSWZCNcI0Y8Xgk/Ki+9RFmeIa7/PGb8Y7u+eWP6HQfGdmf6u97q+3XIfB5bfnEfy
	 /I64hv7/ZzFDlmFwlw9rMv5pER3Y3NvaiMkgSTagwJvC6dv/KcIsi3nRJnqqQFkmcsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsDmaei5;
	arc=none smtp.remote-ip=74.125.229.130
Received: from mail-dl2-f2.google.com (mail-dl2-f2.google.com [74.125.229.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0503F606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0503F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsDmaei5
Received: by mail-dl2-f2.google.com with SMTP id a92af1059eb24-1b61ec6e4e4so590587c88.0
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199706; x=1797804506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MilNAtSHO0ctHAoxgRPjG9U6w6tkm/gxDgMkR2aBiLM=;
        b=zsDmaei5wKLagFHAXxS1pgPM9OKOudW0Std0AdNH0rpwDXVY1+K0DNgbAtjuIYe1fd
         fZAfUwlE4/izgDp0JZdYPBiDaC2+/ymkpqWaOmZCbmzhrgZm93ZEKqo43CQLg2KJJ+cI
         rPtWadQwXXDZLtyLrj3Zx6dbW15hteeu0PvrhscHEwhFjEW7eEqZgWJyfG2bNbKGrn7H
         E/HlaQz56Lrp2TKkTbxaFxKz2/yLk6VxUPlLkpGKM2kbseI47zw0ilJg01wXFP+qvUNl
         T3sKRRpaX5FUI2wrm1adRGf9hqs3k4GOX1nW0NdFXMjpAdcX09puWUCGGf6xfHIfTawh
         rZ7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199706; x=1797804506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MilNAtSHO0ctHAoxgRPjG9U6w6tkm/gxDgMkR2aBiLM=;
        b=Bv7nmaNWIt4foI9Z7EfRO2C3CcZBnl2tsD7noW4GHw7dhpCkbHypaoel9mazGr3gAb
         Pd4GdaP5QhvveZ5CJlqKg8q9SCY/T8qstOnSAEAr5GwyS62yQSsV7oFynhr4Vzj6BgUX
         mQfRdYMVfPydGw9D4BiRNB2Zjazattoy3HpzJh9RMlvnuLBvYynOdKR62oEe/ToGfjzc
         lbaQE+jLo4+bKQUaCKrvC3mObtOP037zJn6QU0zXkLV7cUldy4A4rcuw65O/AjwUpL6D
         Qdp/GH2JSu9e3XmtRuDA09J6I58ZrJR1pjg9BPKWAFUoiIHecL7u7b/JvyNmmQ9/UQcu
         mPVg==
X-Gm-Message-State: APuU4Z9cyDgDg9X7Egaaux5jKpJEfAsolkpVljl5aX9BZCKc5FtlRNVB
	PAIoDuwXWzs6Yb3GAC556jyzyge1cPgjZU8w3Btky2H2wy3IDubWwIcA
X-Gm-Gg: AZFdTZeA54ezOUNkUDl4reIjae9Udx4ru44ZSE+8oSgZ+DtG0W5dG4Bhl2JfUZucN60
	I1NroOL7hMONPhOdmKuSTtgTNganTjNG+ia5HKjvz48I38V42tCwoaQqEKtPsxhsRNHkO3AHIDM
	WSWovizssMDOXXeNjoLQwRY7GiKw2geMfOZcsLDyZ3a3oXxAiqC+Y7Ompd8oEOkqfEZeBc5nDzI
	26Uw1DUeR8Ge+2tFAVjRDKNwaxWUhoSmBEbWhHDtEOzvrEz6TlaX9Jhx1hglTctQXh60HqDWLPb
	pyLYvco3wS/E938dgPFXuXTGj5jVGrvkO6iVpsnASGDjqGIKLZsQFQevMDITa3FQHN9KfmOss/3
	SqiT1KIJ8i5l76YgYqy196D9cnpOyy8PLdD0OIbFFxQjFeoGaiNk6BchHq5t+SzO5B/HgNhvnCF
	JLV5G/GF1CR7zcCtxCn+oIWsqnSQcSFJecr+lisH1IqSd6+6V7kz85amgKfjRxdO3u0ZQHec5Y8
	b8NvjkVFKupdAB7R0r8KMQA00PtWEC/H+0X6hhVWa00ReabLh6oKh2VHUhjzr8a/tGtTmI0u4m2
	hgA5GEJYw7fSuOxucOoIJdAcXazGz/lCFhoS1dvjtX4UkGRiPjZN58I6nL8i1BuqmRzM9juoI35
	JWzOB9mHg4BelhNqEv/PpQR8TF56xNzu/6r1FL/Xd/xEVhJDwbLH9NhDN5phSzUsrYjFxwiGx7R
	yI3EVjsEl+j5VCyQ==
X-Received: by 2002:a05:701b:451c:10b0:1b2:4e29:92f4 with SMTP id a92af1059eb24-1b621bb9c84mr3551128c88.39.1797199705690;
        Sun, 13 Dec 2026 14:08:25 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:25 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 08/12] server41tests: port the delegation tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:33 +0800
Message-ID: <20261213220737.5175-9-evan.champion31@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213220737.5175-1-evan.champion31@gmail.com>
References: <20261213220737.5175-1-evan.champion31@gmail.com>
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

Port the 4.0 delegation tests to st_delegation.py with the ported40 flag.
They keep their 4.0 codes. A 4.0 code that st_delegation.py already uses
gets the suffix -40 (DELEG2-40, DELEG4-40, DELEG5-40, DELEG7-40 and
DELEG8-40). A comment in the file lists the 4.0 tests that are not ported
and why.

The 4.0 tests expect a recall through the 4.0 callback interface. Wrap
ported40 so that both clients get a 4.0 callback server, and set
want_deleg on the client, because compat40 otherwise asks for no
delegation.

Add seven tests that have no 4.0 original. DELEG43 and DELEG44 check that
an OPEN denying reads and a SETATTR of time_modify recall another client's
read delegation. DELEG45 checks that a conflicting OPEN recalls a read
delegation whose holder has a lock. DELEG46 checks that a client with no
backchannel is granted no delegation. DELEG47 to DELEG49 check the
attributes GETATTR returns after CB_GETATTR, and that the change attribute
increases on each GETATTR of a file modified under a write delegation.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/st_delegation.py | 1121 ++++++++++++++++++++++++-
 1 file changed, 1109 insertions(+), 12 deletions(-)

diff --git a/nfs4.1/server41tests/st_delegation.py b/nfs4.1/server41tests/st_delegation.py
index e60efb3..addc30d 100644
--- a/nfs4.1/server41tests/st_delegation.py
+++ b/nfs4.1/server41tests/st_delegation.py
@@ -8,6 +8,10 @@ import nfs_ops
 op = nfs_ops.NFS4ops()
 import nfs4lib
 import threading
+import functools
+import os
+import time
+from .compat40 import ported40
 
 def _got_deleg(deleg):
     return (deleg.delegation_type != OPEN_DELEGATE_NONE and
@@ -376,7 +380,7 @@ def _retry_on_delay(sess, res, ops):
         res = sess.compound(ops)
     return res
 
-def _testCbGetattr(t, env, change=0, size=0):
+def _testCbGetattr(t, env, change=0, size=0, extra=[], getattrs=1):
     cb = threading.Event()
     cbattrs = {}
     def getattr_post_hook(arg, env, res):
@@ -432,24 +436,37 @@ def _testCbGetattr(t, env, change=0, size=0):
 
     # create a new client session and do a GETATTR
     sess2 = env.c1.new_client_session(b"%s_2" % env.testname(t))
-    ops = [op.putfh(fh), op.getattr(1<<FATTR4_CHANGE | 1<<FATTR4_SIZE |
-                                    1<<FATTR4_TIME_ACCESS | 1<<FATTR4_TIME_MODIFY)]
-    slot = sess2.compound_async(ops)
+    ops = [op.putfh(fh),
+           op.getattr(nfs4lib.list2bitmap([FATTR4_CHANGE, FATTR4_SIZE,
+                                           FATTR4_TIME_ACCESS,
+                                           FATTR4_TIME_MODIFY] + extra))]
+    results = []
+    for i in range(getattrs):
+        cb.clear()
+        slot = sess2.compound_async(ops)
 
-    # wait for the CB_GETATTR
-    completed = cb.wait(2)
-    res = sess2.listen(slot)
-    if completed:
-        res = _retry_on_delay(sess2, res, ops)
+        # wait for the CB_GETATTR
+        completed = cb.wait(2)
+        res = sess2.listen(slot)
+        if completed or i > 0:
+            res = _retry_on_delay(sess2, res, ops)
+        # Only the first GETATTR has to produce a CB_GETATTR.  A server
+        # may answer a later one from what it learned the first time.
+        if i == 0:
+            first_completed = completed
+        if not first_completed or res.status != NFS4_OK:
+            break
+        results.append(res.resarray[-1].obj_attributes)
     res2 = sess1.compound([op.putfh(fh), op.delegreturn(deleg.write.stateid)])
     check(res2)
-    if not completed:
+    if not first_completed:
         fail("CB_GETATTR not received")
     check(res, msg="PUTFH+GETATTR that triggered CB_GETATTR")
-    attrs2 = res.resarray[-1].obj_attributes
     res = close_file(sess1, fh, stateid=stateid)
     check(res)
-    return attrs1, attrs2
+    if getattrs == 1:
+        return attrs1, results[0]
+    return attrs1, results
 
 def testCbGetattrNoChange(t, env):
     """Test CB_GETATTR with no changes
@@ -1621,3 +1638,1083 @@ def testWantCancel(t, env):
     if deleg.ond_why != WND4_CANCELLED:
         t.pass_warn("Got ond_why %s, expected WND4_CANCELLED" %
                     why_no_delegation4.get(deleg.ond_why, deleg.ond_why))
+
+def _testDelegBreak(t, env, access, break_ops, before=None):
+    """Get a delegation on a new file with sess1, then send break_ops(fh)
+    from sess2 and check that the delegation is recalled.
+
+    before(sess1, fh, stateid), when given, runs between getting the
+    delegation and sending break_ops, and returns the stateid to close
+    at the end, or None when it has closed the file itself.
+    """
+    recall = threading.Event()
+    def pre_hook(arg, env):
+        recall.stateid = arg.stateid # NOTE this must be done before set()
+        env.notify = recall.set # This is called after compound sent to queue
+    def post_hook(arg, env, res):
+        return res
+    sess1 = env.c1.new_client_session(b"%s_1" % env.testname(t))
+    sess1.client.cb_pre_hook(OP_CB_RECALL, pre_hook)
+    sess1.client.cb_post_hook(OP_CB_RECALL, post_hook)
+    fh, stateid, deleg = __create_file_with_deleg(sess1, env.testname(t), access)
+    if deleg.delegation_type == OPEN_DELEGATE_READ:
+        delegstateid = deleg.read.stateid
+    else:
+        delegstateid = deleg.write.stateid
+    if before is not None:
+        stateid = before(sess1, fh, stateid)
+
+    sess2 = env.c1.new_client_session(b"%s_2" % env.testname(t))
+    slot = sess2.compound_async(break_ops(fh))
+    completed = recall.wait(2)
+    # Getting here means CB_RECALL reply is in the send queue.
+    # Give it a moment to actually be sent
+    env.sleep(.1)
+    res = sess1.compound([op.putfh(fh), op.delegreturn(delegstateid)])
+    check(res)
+    res = sess2.listen(slot)
+    if not completed:
+        fail("delegation not recalled")
+    check(res, [NFS4_OK, NFS4ERR_DELAY])
+    if stateid is not None:
+        res = close_file(sess1, fh, stateid=stateid)
+        check(res)
+    return sess2, res
+
+def testDenyReadOpenRecallsReadDeleg(t, env):
+    """An OPEN that denies reads recalls another client's read delegation
+
+    The holder closes its open first, so it holds only the delegation.
+    RFC 8881 section 18.16.4: for a read delegation, an open is
+    conflicting if "The value of share_deny specifies
+    OPEN4_SHARE_DENY_READ or OPEN4_SHARE_DENY_BOTH", and "the
+    delegation(s) MUST be recalled".
+
+    FLAGS: open deleg all
+    CODE: DELEG43
+    """
+    def close_open(sess1, fh, stateid):
+        res = close_file(sess1, fh, stateid=stateid)
+        check(res)
+        return None
+    def deny_read_open(fh):
+        claim = open_claim4(CLAIM_NULL, env.testname(t))
+        owner = open_owner4(0, b"My Open Owner 2")
+        how = openflag4(OPEN4_NOCREATE)
+        return env.home + [op.open(0, OPEN4_SHARE_ACCESS_READ,
+                                   OPEN4_SHARE_DENY_READ, owner, how, claim),
+                           op.getfh()]
+    sess2, res = _testDelegBreak(t, env, OPEN4_SHARE_ACCESS_READ |
+                                 OPEN4_SHARE_ACCESS_WANT_READ_DELEG,
+                                 deny_read_open, before=close_open)
+    if res.status == NFS4_OK:
+        res = close_file(sess2, res.resarray[-1].object,
+                         stateid=res.resarray[-2].stateid)
+        check(res)
+
+def testSetattrRecallsReadDeleg(t, env):
+    """A SETATTR of time_modify recalls another client's read delegation
+
+    RFC 8881 section 18.30.4: "If the object whose attributes are being
+    changed has a file delegation that is held by a client other than
+    the one doing the SETATTR, the delegation(s) must be recalled".
+    Section 10.4 lets only time_access change under a read delegation.
+
+    FLAGS: setattr deleg all
+    CODE: DELEG44
+    """
+    sess = env.c1.new_client_session(env.testname(t))
+    res = sess.compound(env.home + [op.getattr(1 << FATTR4_SUPPORTED_ATTRS)])
+    check(res)
+    if not res.resarray[-1].obj_attributes[FATTR4_SUPPORTED_ATTRS] & \
+       (1 << FATTR4_TIME_MODIFY_SET):
+        t.fail_support("time_modify_set not supported")
+    def set_mtime(fh):
+        return [op.putfh(fh),
+                op.setattr(env.stateid0, {FATTR4_TIME_MODIFY_SET:
+                                          settime4(SET_TO_SERVER_TIME4)})]
+    _testDelegBreak(t, env, OPEN4_SHARE_ACCESS_READ |
+                    OPEN4_SHARE_ACCESS_WANT_READ_DELEG, set_mtime)
+
+def testLockHolderDelegRecall(t, env):
+    """A conflicting OPEN recalls a read delegation whose holder has a lock
+
+    The delegation holder takes a read lock on the file, then a second
+    client opens the file for writing.  RFC 8881 section 18.16.4: an
+    open with OPEN4_SHARE_ACCESS_WRITE conflicts with a read delegation,
+    and "the delegation(s) MUST be recalled".  The holder's lock does
+    not change that.
+
+    FLAGS: open deleg all
+    CODE: DELEG45
+    """
+    # The holder releases the lock and closes the file at the end, so
+    # lock_file returns None and _testDelegBreak does not close it.
+    state = {}
+    def lock_file(sess1, fh, stateid):
+        otlo = open_to_lock_owner4(0, stateid, 0, lock_owner4(0, b"lock1"))
+        locker = locker4(open_owner=otlo, new_lock_owner=True)
+        res = sess1.compound([op.putfh(fh),
+                              op.lock(READ_LT, False, 0, NFS4_UINT64_MAX,
+                                      locker)])
+        check(res)
+        state.update(sess1=sess1, fh=fh, stateid=stateid,
+                     lock_stateid=res.resarray[-1].lock_stateid)
+        return None
+    def write_open(fh):
+        claim = open_claim4(CLAIM_NULL, env.testname(t))
+        owner = open_owner4(0, b"My Open Owner 2")
+        how = openflag4(OPEN4_NOCREATE)
+        return env.home + [op.open(0, OPEN4_SHARE_ACCESS_WRITE,
+                                   OPEN4_SHARE_DENY_NONE, owner, how, claim),
+                           op.getfh()]
+    sess2, res = _testDelegBreak(t, env, OPEN4_SHARE_ACCESS_READ |
+                                 OPEN4_SHARE_ACCESS_WANT_READ_DELEG,
+                                 write_open, before=lock_file)
+    if res.status == NFS4_OK:
+        res = close_file(sess2, res.resarray[-1].object,
+                         stateid=res.resarray[-2].stateid)
+        check(res)
+    sess1, fh = state['sess1'], state['fh']
+    res = sess1.compound([op.putfh(fh),
+                          op.locku(READ_LT, 0, state['lock_stateid'], 0,
+                                   NFS4_UINT64_MAX)])
+    check(res)
+    res = close_file(sess1, fh, stateid=state['stateid'])
+    check(res)
+
+def testNoDelegWithoutBackchannel(t, env):
+    """No delegation is granted to a client without a backchannel
+
+    The client's only session is created without
+    CREATE_SESSION4_FLAG_CONN_BACK_CHAN, so the server cannot recall a
+    delegation.  RFC 8881 section 10.2: "A server avoids delegating
+    responsibilities until it has determined that the backchannel
+    exists."
+
+    FLAGS: deleg all
+    CODE: DELEG46
+    """
+    c = env.c1.new_client(env.testname(t))
+    sess = c.create_session(flags=0)
+    res = sess.compound([op.reclaim_complete(FALSE)])
+    check(res)
+    access = OPEN4_SHARE_ACCESS_READ | OPEN4_SHARE_ACCESS_WANT_READ_DELEG
+    res = create_file(sess, env.testname(t), access=access)
+    check(res)
+    fh = res.resarray[-1].object
+    stateid = res.resarray[-2].stateid
+    deleg = res.resarray[-2].delegation
+    if not _got_deleg(deleg):
+        # Some servers grant a delegation only on a second open
+        res = open_file(sess, env.testname(t), access=access)
+        check(res)
+        stateid = res.resarray[-2].stateid
+        deleg = res.resarray[-2].delegation
+    if _got_deleg(deleg):
+        if deleg.delegation_type in (OPEN_DELEGATE_READ,
+                                     OPEN_DELEGATE_READ_ATTRS_DELEG):
+            delegstateid = deleg.read.stateid
+        else:
+            delegstateid = deleg.write.stateid
+        res = sess.compound([op.putfh(fh), op.delegreturn(delegstateid)])
+        check(res)
+        fail("Granted a delegation to a client with no backchannel")
+    res = close_file(sess, fh, stateid=stateid)
+    check(res)
+
+def _checkCbGetattrAllAttrs(t, env, change, size):
+    extra = [FATTR4_TYPE, FATTR4_MODE, FATTR4_NUMLINKS, FATTR4_FILEID]
+    attrs1, attrs2 = _testCbGetattr(t, env, change=change, size=size,
+                                    extra=extra)
+    missing = [nfs4lib.bitnum2attr.get(a, str(a)) for a in
+               [FATTR4_CHANGE, FATTR4_SIZE, FATTR4_TIME_MODIFY] + extra
+               if a not in attrs2]
+    # pynfs takes the strictest reading.  RFC 8881 section 5.8.2 lists
+    # mode, numlinks and fileid as RECOMMENDED, so a server need not
+    # support them, and this check does not read supported_attrs.
+    # There is no 4.0 original.
+    if missing:
+        fail("GETATTR after CB_GETATTR did not return %s" % ", ".join(missing))
+
+def testCbGetattrAllAttrsNoChange(t, env):
+    """GETATTR after CB_GETATTR returns every requested attribute
+
+    The holder reports that it has not modified the file.  RFC 8881
+    section 18.7.3: "The server MUST return a value for each attribute
+    that the client requests if the attribute is supported by the server
+    for the target file system."  type, mode, numlinks and fileid are
+    supported by every server that runs the maketree setup.
+
+    FLAGS: deleg all
+    CODE: DELEG47
+    """
+    _checkCbGetattrAllAttrs(t, env, change=0, size=0)
+
+def testCbGetattrAllAttrsWithChange(t, env):
+    """GETATTR after a CB_GETATTR that shows a change returns every attribute
+
+    As DELEG47, but the holder reports that it has modified the file.
+
+    FLAGS: deleg all
+    CODE: DELEG48
+    """
+    _checkCbGetattrAllAttrs(t, env, change=1, size=5)
+
+def testCbGetattrChangeIncreases(t, env):
+    """Each GETATTR of a file modified under a write delegation gets a new change
+
+    A second client sends GETATTR twice.  Both times the holder answers
+    the CB_GETATTR with a change attribute that shows modified data.
+    RFC 8881 section 10.4.3: "the server must assume that the file has
+    been modified yet again, and MUST take care to ensure that the new
+    nsc it constructs and returns is greater than the previous nsc it
+    returned."
+
+    FLAGS: deleg all
+    CODE: DELEG49
+    """
+    attrs1, results = _testCbGetattr(t, env, change=1, size=5, getattrs=2)
+    if len(results) < 2:
+        fail("second GETATTR failed or got no CB_GETATTR")
+    first = results[0][FATTR4_CHANGE]
+    second = results[1][FATTR4_CHANGE]
+    if second <= first:
+        fail("change attribute did not increase: %d then %d" % (first, second))
+
+#
+# Tests ported from nfs4.0/servertests/st_delegation.py.  The tests keep
+# their 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.  A 4.0 code that this file already uses gets the
+# suffix -40.  These 4.0 tests are not ported:
+# - DELEG1 and DELEG11 recall a read and a write delegation with a
+#   conflicting OPEN.  DELEG1 and DELEG2 of this file do the same.
+# - DELEG3a and DELEG13a answer CB_RECALL with NFS4ERR_RESOURCE, which
+#   NFSv4.1 does not define (RFC 8881 section 15.1).
+# - DELEG6 sends RENEW and DELEG9 sends SETCLIENTID.  NFSv4.1 servers
+#   MUST NOT implement either (RFC 8881 section 15.2).
+#
+
+# The 4.0 client shares one reply unpacker between threads, and _lock
+# keeps _recall from using it during a conflicting operation.  The 4.1
+# client unpacks each reply on its own, and its COMPOUND retries
+# NFS4ERR_DELAY itself, so holding a lock across the conflicting
+# operation would keep _recall from sending DELEGRETURN.  The ported
+# tests use a lock that never blocks.
+class _NoLock(object):
+    def acquire(self):
+        pass
+
+    def release(self):
+        pass
+
+_lock = _NoLock()
+
+# The 4.0 tests talk to a callback server of their own.  c.cb_server
+# counts CB_RECALLs (opcounts), set_cb_recall() names a function to run
+# and a status to return when a recall arrives, and get_recall_res()
+# gives back what the function returned.  The tests tell their client
+# IDs apart by callback_ident (c.cbid).  NFSv4.1 sends callbacks over
+# the session backchannel, and callback_ident "is superfluous in NFSv4.1
+# and MUST be ignored by the client" (RFC 8881 section 2.10.2.1).
+# _CBServer40 offers the 4.0 interface through the 4.1 callback hooks,
+# with hooks for each client ID, and this file's ported40 adds it to c1
+# and c2.
+
+class _Holder40(object):
+    """A client as it was when it got its delegation: COMPOUNDs go to the
+    session of that client ID, which owns the delegation stateid"""
+    def __init__(self, c, sess):
+        self._c = c
+        self._sess = sess
+
+    def compound(self, ops, **kwargs):
+        return self._sess.compound(ops, **kwargs)
+
+    def __getattr__(self, attr):
+        return getattr(self._c, attr)
+
+class _CBServer40(object):
+    """The 4.0 suite's CBServer interface, over the 4.1 callback hooks"""
+    def __init__(self):
+        self.lock = threading.Lock()
+        self.opcounts = {OP_CB_GETATTR: 0, OP_CB_RECALL: 0}
+        self.recall_funct = {}
+        self.recall_return = {}
+        self.recall_res = {}
+
+    def set_cb_recall(self, cbid, funct, ret):
+        with self.lock:
+            self.recall_funct[cbid] = funct
+            self.recall_return[cbid] = ret
+
+    def get_recall_res(self, cbid):
+        with self.lock:
+            return self.recall_res.get(cbid, None)
+
+    def hook(self, c, cbid):
+        """Answer CB_RECALLs to the current client ID of c as cbid"""
+        holder = _Holder40(c, c.sess)
+        def pre_hook(arg, env):
+            with self.lock:
+                self.opcounts[OP_CB_RECALL] += 1
+                funct = self.recall_funct.get(cbid, None)
+                self.recall_funct[cbid] = None
+            if funct is not None:
+                res = funct(holder, arg, cbid)
+                with self.lock:
+                    self.recall_res[cbid] = res
+        def post_hook(arg, env, res):
+            with self.lock:
+                status = self.recall_return.get(cbid, NFS4_OK)
+                self.recall_return[cbid] = NFS4_OK
+            return status
+        c.sess.client.cb_pre_hook(OP_CB_RECALL, pre_hook)
+        c.sess.client.cb_post_hook(OP_CB_RECALL, post_hook)
+
+def _set_recall40(c, method):
+    """Accept the 4.0 set_recall arguments of create_file and open_file"""
+    @functools.wraps(method)
+    def wrapper(*args, set_recall=False, recall_funct=None,
+                recall_return=NFS4_OK, **kwargs):
+        if set_recall:
+            c.cb_server.set_cb_recall(c.cbid, recall_funct, recall_return)
+        return method(*args, **kwargs)
+    return wrapper
+
+def _add_cb_server(c):
+    c.want_deleg = True
+    c.cb_server = _CBServer40()
+    c.cbid = 0
+    init_connection = c.init_connection
+    def init_connection40(id=None, verifier=None, cb_ident=None):
+        res = init_connection(id, verifier, cb_ident)
+        c.cbid += 1
+        c.cb_server.hook(c, c.cbid)
+        return res
+    c.init_connection = init_connection40
+    c.create_file = _set_recall40(c, c.create_file)
+    c.open_file = _set_recall40(c, c.open_file)
+
+def ported40(test, _ported40=ported40):
+    """compat40's ported40, plus the 4.0 callback interface on c1 and c2"""
+    @functools.wraps(test)
+    def with_cb(t, env):
+        _add_cb_server(env.c1)
+        _add_cb_server(env.c2)
+        return test(t, env)
+    return _ported40(with_cb)
+
+class _handle_error(object):
+    def __init__(self, c, res, ops):
+        self.c = c
+        self.res = res
+        self.ops = ops
+
+    def run(self):
+        if self.res.status != NFS4_OK:
+            time.sleep(2)
+            _lock.acquire()
+            try:
+                self.c.compound(self.ops)
+            except Exception as e:
+                print("CALLBACK error in _recall:", e)
+                pass
+            _lock.release()
+
+def _recall(c, thisop, cbid):
+    # Note this will be run in the cb_server thread, not the tester thread
+    ops = [op.putfh(thisop.opcbrecall.fh),
+           op.delegreturn(thisop.opcbrecall.stateid)]
+    _lock.acquire()
+    try:
+        res = c.compound(ops)
+    except Exception as e:
+        print("CALLBACK error in _recall:", e)
+        res = None
+    _lock.release()
+    if res is not None and res.status != NFS4_OK:
+        t_error = _handle_error(c, res, ops)
+        t = threading.Thread(target=t_error.run)
+        t.setDaemon(1)
+        t.start()
+    return res
+
+def _cause_recall(t, env):
+    c = env.c2
+    c.init_connection()
+    sleeptime = 1
+    while 1:
+        # need lock around this to prevent _recall from
+        # calling c.unpacker.reset while open is still unpacking
+        _lock.acquire()
+        res = c.open_file(b'newowner', c.homedir + [t.word()],
+                          access=OPEN4_SHARE_ACCESS_WRITE,
+                          deny=OPEN4_SHARE_DENY_NONE)
+        _lock.release()
+        if res.status == NFS4_OK: break
+        check(res, [NFS4_OK, NFS4ERR_DELAY], "Open which causes recall")
+        env.sleep(sleeptime, 'Got NFS4ERR_DELAY on open')
+    return c.confirm(b'newowner', res)
+
+def _verify_cb_occurred(t, c, count, cbid=None):
+    # The 4.0 original always uses c.cbid.  Under NFSv4.1 a test can call
+    # init_connection() again to send the conflicting operation from a new
+    # client ID, which changes c.cbid, so such a test passes the cbid of
+    # the client ID that held the delegation.
+    if cbid is None:
+        cbid = c.cbid
+    newcount = c.cb_server.opcounts[OP_CB_RECALL]
+    if newcount <= count:
+        t.fail("Recall for callback_ident=%i never occurred" % cbid)
+    res = c.cb_server.get_recall_res(cbid)
+    if res is not None:
+        check(res, msg="DELEGRETURN")
+
+def _get_deleg(t, c, path, funct=None, response=NFS4_OK, write=False,
+               deny=OPEN4_SHARE_DENY_NONE):
+    time.sleep(0.5) # Give server time to check callback path
+    if write:
+        access = OPEN4_SHARE_ACCESS_WRITE
+        deleg = OPEN_DELEGATE_WRITE
+        name = "write delegation"
+    else:
+        access = OPEN4_SHARE_ACCESS_READ
+        deleg = OPEN_DELEGATE_READ
+        name = "read delegation"
+    # Create the file
+    res = c.create_file(t.word(), path, access=access, deny=deny,
+                        set_recall=True, attrs={FATTR4_MODE: 0o666},
+                        recall_funct=funct, recall_return=response)
+    check(res)
+    fh, stateid = c.confirm(t.word(), res)
+    # Check for delegation
+    deleg_info = res.resarray[-2].switch.switch.delegation
+    if deleg_info.delegation_type == deleg:
+        return deleg_info, fh, stateid
+
+    # Try opening the file again
+    res = c.open_file(t.word(), path, access=access, deny=deny,
+                      set_recall=True,
+                      recall_funct=funct, recall_return=response)
+    check(res)
+    fh, stateid = c.confirm(t.word(), res)
+    deleg_info = res.resarray[-2].switch.switch.delegation
+    if deleg_info.delegation_type != deleg:
+        t.pass_warn("Could not get %s" % name)
+    return deleg_info, fh, stateid
+
+def _read_deleg(t, env, funct=None, response=NFS4_OK):
+    """Get and recall a read delegation
+
+    The cb_server will first call funct, then respond with response
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    _get_deleg(t, c, c.homedir + [t.word()], funct, response)
+    _cause_recall(t, env)
+    _verify_cb_occurred(t, c, count)
+
+def _write_deleg(t, env, funct=None, response=NFS4_OK):
+    """Get and recall a read delegation
+
+    The cb_server will first call funct, then respond with response
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    _get_deleg(t, c, c.homedir + [t.word()], funct, response, write=True)
+    _cause_recall(t, env)
+    _verify_cb_occurred(t, c, count)
+
+####################################################
+
+@ported40
+def testReadDeleg2(t, env):
+    """DELEGATION test
+
+    Get read delegation, then have conflicting open recall it.
+    Have callback server return OK, but client never sends DELEGRETURN.
+
+    FLAGS: delegations ported40
+    CODE: DELEG2-40
+    """
+    _read_deleg(t, env)
+
+@ported40
+def testReadDeleg3b(t, env):
+    """DELEGATION test
+
+    Get read delegation, then have conflicting open recall it.
+    Have callback server return error.
+
+    FLAGS: delegations ported40
+    CODE: DELEG3b
+    """
+    _read_deleg(t, env, None, NFS4ERR_SERVERFAULT)
+
+@ported40
+def testReadDeleg3c(t, env):
+    """DELEGATION test
+
+    Get read delegation, then have conflicting open recall it.
+    Have callback server return error.
+
+    FLAGS: delegations ported40
+    CODE: DELEG3c
+    """
+    _read_deleg(t, env, None, NFS4ERR_BADXDR)
+
+@ported40
+def testReadDeleg3d(t, env):
+    """DELEGATION test
+
+    Get read delegation, then have conflicting open recall it.
+    Have callback server return error.
+
+    FLAGS: delegations ported40
+    CODE: DELEG3d
+    """
+    _read_deleg(t, env, None, NFS4ERR_BAD_STATEID)
+
+@ported40
+def testReadDeleg3e(t, env):
+    """DELEGATION test
+
+    Get read delegation, then have conflicting open recall it.
+    Have callback server return error.
+
+    FLAGS: delegations ported40
+    CODE: DELEG3e
+    """
+    _read_deleg(t, env, None, NFS4ERR_BADHANDLE)
+
+@ported40
+def testCloseDeleg(t, env, funct=_recall, response=NFS4_OK):
+    """Get a read delegation, close the file, then recall
+
+    Get read delegation, close the file, then have conflicting open recall it.
+    Respond properly and send DELEGRETURN.
+
+    (The cb_server will first call funct, then respond with response)
+
+    FLAGS: delegations ported40
+    CODE: DELEG4-40
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+
+    deleg_info, fh, stateid = _get_deleg(t, c, c.homedir + [t.word()],
+                                         funct, response)
+    res = c.close_file(t.word(), fh, stateid)
+    check(res, msg="Closing a file with a delegation held")
+    _cause_recall(t, env)
+    _verify_cb_occurred(t, c, count)
+
+@ported40
+def testManyReaddeleg(t, env, funct=_recall, response=NFS4_OK):
+    """Width test - recall many read delegations at once
+
+    Get many read delegation, then have conflicting open recall them.
+    Respond properly and send DELEGRETURN for each.
+
+    (The cb_server will first call funct, then respond with response)
+
+    FLAGS: delegations ported40
+    CODE: DELEG5-40
+    """
+    # XXX needs to use _get_deleg
+    count = 100 # Number of read delegations to grab
+    c = env.c1
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    cbids = []
+    fh, stateid = c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                                   deny=OPEN4_SHARE_DENY_NONE,
+                                   attrs={FATTR4_MODE: 0o666})
+    for i in range(count):
+        c.init_connection(b'pynfs%i_%s_%i' % (os.getpid(), t.word(), i), cb_ident=0)
+        fh, stateid = c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                                     deny=OPEN4_SHARE_DENY_NONE)
+
+        # Get a read delegation
+        res = c.open_file(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                          deny=OPEN4_SHARE_DENY_NONE,
+                          set_recall=True,
+                          recall_funct=funct, recall_return=response)
+        fh, stateid = c.confirm(t.word(), res)
+        deleg_info = res.resarray[-2].switch.switch.delegation
+        if deleg_info.delegation_type == OPEN_DELEGATE_READ:
+            cbids.append(c.cbid)
+    if not cbids:
+        t.pass_warn("Could not get any read delegations")
+    print("Got %i out of %i read delegations" % (len(cbids), count))
+    # Cause them to be recalled
+    fh2, stateid2 = _cause_recall(t, env)
+    miss_count = 0
+    for id in cbids:
+        res = c.cb_server.get_recall_res(id)
+        if res is None:
+            miss_count += 1
+        else:
+            check(res, msg="DELEGRETURN for cb_id=%i" % id)
+    if miss_count:
+        t.pass_warn("Recall never occurred for %i of %i read delegations" %
+                    (miss_count, len(cbids)))
+
+@ported40
+def testIgnoreDeleg(t, env, funct=_recall, response=NFS4_OK):
+    """Get a read delegation, and ignore it, then recall
+
+    Get read delegation, close the file, then do more open/closes/locks.
+    Finally have conflicting open recall it.
+    Respond properly and send DELEGRETURN.
+
+    (The cb_server will first call funct, then respond with response)
+
+    FLAGS: delegations ported40
+    CODE: DELEG7-40
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    path = c.homedir + [t.word()]
+    deleg_info, fh, stateid = _get_deleg(t, c, path, funct, response)
+
+    # Close the file
+    res = c.close_file(t.word(), fh, stateid)
+    check(res, msg="Closing a file with a delegation held")
+
+    # Play with file some more
+    fh, stateid = c.open_confirm(b"NaughtyOwner", path,
+                                 access=OPEN4_SHARE_ACCESS_READ,
+                                 deny=OPEN4_SHARE_DENY_NONE)
+    res = c.lock_file(b"NaughtyOwner", fh, stateid, type=READ_LT)
+    check(res)
+    fh2, stateid2 = c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res = c.unlock_file(1, fh, res.lockid)
+    check(res)
+
+    # Cause it to be recalled
+    _cause_recall(t, env)
+    _verify_cb_occurred(t, c, count)
+
+
+@ported40
+def testDelegShare(t, env, funct=_recall, response=NFS4_OK):
+    """Get a read delegation with share_deny_write, then try to recall
+
+    Get read delegation with share_deny_write, then see if a conflicting
+    write open recalls the delegation (it shouldn't).
+
+    FLAGS: delegations ported40
+    CODE: DELEG8-40
+    """
+    c = env.c1
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    _get_deleg(t, c, c.homedir + [t.word()], funct, response,
+               deny=OPEN4_SHARE_DENY_WRITE)
+
+    # Try conflicting write open
+    sleeptime = 5
+    while 1:
+        # need lock around this to prevent _recall from
+        # calling c.unpacker.reset while open is still unpacking
+        _lock.acquire()
+        res = c.open_file(b'newowner', c.homedir + [t.word()],
+                          access=OPEN4_SHARE_ACCESS_WRITE)
+        _lock.release()
+        if res.status in  [NFS4_OK, NFS4ERR_SHARE_DENIED]: break
+        check(res, [NFS4_OK, NFS4ERR_DELAY, NFS4ERR_SHARE_DENIED],
+                  "Open which causes recall")
+        env.sleep(sleeptime, 'Got NFS4ERR_DELAY on open')
+        sleeptime += 5
+        if sleeptime > 20:
+            sleeptime = 20
+    check(res, NFS4ERR_SHARE_DENIED)
+
+    # Verify cb did NOT occur
+    if funct is not None:
+        res = c.cb_server.get_recall_res(c.cbid)
+        if res is not None:
+            t.fail("Recall for callback_ident=%i occurred" % c.cbid)
+
+###################################
+
+@ported40
+def testWriteDeleg2(t, env):
+    """DELEGATION test
+
+    Get write delegation, then have conflicting open recall it.
+    Have callback server return OK, but client never sends DELEGRETURN.
+
+    FLAGS: writedelegations ported40
+    CODE: DELEG12
+    """
+    _write_deleg(t, env)
+
+@ported40
+def testWriteDeleg3b(t, env):
+    """DELEGATION test
+
+    Get write delegation, then have conflicting open recall it.
+    Have callback server return error.
+
+    FLAGS: writedelegations ported40
+    CODE: DELEG13b
+    """
+    _write_deleg(t, env, None, NFS4ERR_SERVERFAULT)
+
+@ported40
+def testWriteDeleg3c(t, env):
+    """DELEGATION test
+
+    Get write delegation, then have conflicting open recall it.
+    Have callback server return error.
+
+    FLAGS: writedelegations ported40
+    CODE: DELEG13c
+    """
+    _write_deleg(t, env, None, NFS4ERR_BADXDR)
+
+@ported40
+def testWriteDeleg3d(t, env):
+    """DELEGATION test
+
+    Get write delegation, then have conflicting open recall it.
+    Have callback server return error.
+
+    FLAGS: writedelegations ported40
+    CODE: DELEG13d
+    """
+    _write_deleg(t, env, None, NFS4ERR_BAD_STATEID)
+
+@ported40
+def testWriteDeleg3e(t, env):
+    """DELEGATION test
+
+    Get write delegation, then have conflicting open recall it.
+    Have callback server return error.
+
+    FLAGS: writedelegations ported40
+    CODE: DELEG13e
+    """
+    _write_deleg(t, env, None, NFS4ERR_BADHANDLE)
+
+@ported40
+def testClaimCur(t, env):
+    """DELEGATION test
+
+    Get read delegation, then have it recalled.  In the process
+    of returning, send some OPENs with CLAIM_DELEGATE_CUR
+
+    FLAGS: delegations ported40
+    CODE: DELEG14
+    """
+    c = env.c1
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+
+    deleg_info, fh, stateid = _get_deleg(t, c, c.homedir + [t.word()],
+                                         None, NFS4_OK)
+
+    # Cause it to be recalled, and wait for cb_recall to finish
+    # FRED - this is problematic if server doesn't reply until
+    # it gets the DELEGRETURN
+    c2 = env.c2
+    c2.init_connection()
+    res = c2.open_file(b'newowner', c.homedir + [t.word()],
+                      access=OPEN4_SHARE_ACCESS_WRITE,
+                      deny=OPEN4_SHARE_DENY_NONE)
+    check(res, [NFS4_OK, NFS4ERR_DELAY], "Open which causes recall")
+    env.sleep(2, "Waiting for recall")
+
+    # Now send some opens
+    path = c.homedir + [t.word()]
+    res = c.open_file(b'owner1', path, access=OPEN4_SHARE_ACCESS_READ,
+                            claim_type=CLAIM_DELEGATE_CUR,
+                            deleg_stateid=deleg_info.read.stateid)
+    check(res)
+    ops = c.use_obj(path) + [op.delegreturn(deleg_info.read.stateid)]
+    res = c.compound(ops)
+    check(res)
+
+def _retry_conflicting_op(env, c, op, opname):
+    while 1:
+        _lock.acquire()
+        res = c.compound(op)
+        _lock.release()
+        if res.status == NFS4_OK: break
+        check(res, [NFS4_OK, NFS4ERR_DELAY],
+                            "%s which causes recall" % opname)
+        env.sleep(1, 'Got NFS4ERR_DELAY on %s' % opname)
+
+@ported40
+def testRemove(t, env):
+    """DELEGATION test
+
+    Get read delegation, then ensure REMOVE recalls it.
+    Respond properly and send DELEGRETURN.
+
+    FLAGS: delegations ported40
+    CODE: DELEG15a
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    _get_deleg(t, c, c.homedir + [t.word()], _recall, NFS4_OK)
+    # NFSv4.1: the server knows from the session which client sends the
+    # REMOVE, and only the delegations of other clients conflict with
+    # it (RFC 8881 sections 10.2 and 18.26.4), so send the REMOVE with
+    # a new client ID.
+    cbid = c.cbid
+    c.init_connection()
+    ops = c.use_obj(c.homedir) + [op.remove(t.word())]
+    _retry_conflicting_op(env, c, ops, "remove")
+    _verify_cb_occurred(t, c, count, cbid)
+
+@ported40
+def testLink(t, env):
+    """DELEGATION test
+
+    Get read delegation, then ensure LINK recalls it.
+    Respond properly and send DELEGRETURN.
+
+    FLAGS: delegations ported40
+    CODE: DELEG15b
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    _get_deleg(t, c, c.homedir + [t.word()], _recall, NFS4_OK)
+    # NFSv4.1: only "other clients" have to have their delegations
+    # recalled by a LINK (RFC 8881 section 18.9.4), so send the LINK
+    # with a new client ID.
+    cbid = c.cbid
+    c.init_connection()
+    ops = c.use_obj(c.homedir + [t.word()]) + [op.savefh()];
+    ops += c.use_obj(c.homedir) + [op.link(t.word() + b'.link')];
+    _retry_conflicting_op(env, c, ops, "link")
+    _verify_cb_occurred(t, c, count, cbid)
+
+@ported40
+def testRename(t, env):
+    """DELEGATION test
+
+    Get read delegation, then ensure RENAME recalls it.
+    Respond properly and send DELEGRETURN.
+
+    FLAGS: delegations ported40
+    CODE: DELEG15c
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    _get_deleg(t, c, c.homedir + [t.word()], _recall, NFS4_OK)
+    # NFSv4.1: a RENAME recalls delegations "held by clients other than
+    # the one doing the RENAME" (RFC 8881 section 18.26.4), so send the
+    # RENAME with a new client ID.
+    cbid = c.cbid
+    c.init_connection()
+    ops = c.use_obj(c.homedir) + [op.savefh()];
+    ops += c.use_obj(c.homedir) + [op.rename(t.word(), t.word() + b'.rename')]
+    _retry_conflicting_op(env, c, ops, "rename")
+    _verify_cb_occurred(t, c, count, cbid)
+
+@ported40
+def testRenameOver(t, env):
+    """DELEGATION test
+
+    Get read delegation, then ensure RENAME of other file over it recalls it.
+    Respond properly and send DELEGRETURN.
+
+    FLAGS: delegations ported40
+    CODE: DELEG15d
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    res = c.create_file(t.word(), c.homedir + [t.word()])
+    check(res)
+    _get_deleg(t, c, c.homedir + [t.word() + b'.rename'], _recall, NFS4_OK)
+    # NFSv4.1: a RENAME recalls delegations "held by clients other than
+    # the one doing the RENAME" (RFC 8881 section 18.26.4), so send the
+    # RENAME with a new client ID.
+    cbid = c.cbid
+    c.init_connection()
+    ops = c.use_obj(c.homedir) + [op.savefh()];
+    ops += c.use_obj(c.homedir) + [op.rename(t.word(), t.word() + b'.rename')]
+    _retry_conflicting_op(env, c, ops, "rename")
+    _verify_cb_occurred(t, c, count, cbid)
+
+def _listToPath(components):
+    return b'/'+b'/'.join(components)
+
+@ported40
+def testServerRemove(t, env):
+    """DELEGATION test
+
+    Get read delegation, then ensure removing the file on the server
+    recalls it.  Respond properly and send DELEGRETURN.
+
+    FLAGS: delegations ported40
+    CODE: DELEG16
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    _get_deleg(t, c, c.homedir + [t.word()], _recall, NFS4_OK)
+    env.serverhelper(b"unlink " + _listToPath(c.homedir + [t.word()]))
+    _verify_cb_occurred(t, c, count)
+
+@ported40
+def testServerRenameSource(t, env):
+    """DELEGATION test
+
+    Get read delegation, then ensure renaming the file on the server
+    recalls it.  Respond properly and send DELEGRETURN.
+
+    FLAGS: delegations ported40
+    CODE: DELEG17
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    _get_deleg(t, c, c.homedir + [t.word()], _recall, NFS4_OK)
+    env.serverhelper(b"rename " + _listToPath(c.homedir + [t.word()]) + b" "
+                               + _listToPath(c.homedir + [t.word() + b"-2"]))
+    _verify_cb_occurred(t, c, count)
+
+
+@ported40
+def testServerRenameTarget(t, env):
+    """DELEGATION test
+
+    Get read delegation, then ensure renaming over the file on the server
+    recalls it.  Respond properly and send DELEGRETURN.
+
+    FLAGS: delegations ported40
+    CODE: DELEG18
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    c.create_confirm(t.word(), path=c.homedir + [t.word() + b'-2'])
+    _get_deleg(t, c, c.homedir + [t.word()], _recall, NFS4_OK)
+    env.serverhelper(b"rename " + _listToPath(c.homedir + [t.word() + b"-2"])
+                                + b" "
+                                + _listToPath(c.homedir + [t.word()]))
+    _verify_cb_occurred(t, c, count)
+
+@ported40
+def testServerLink(t, env):
+    """DELEGATION test
+
+    Get read delegation, then ensure adding a link to the file on the server
+    recalls it.  Respond properly and send DELEGRETURN.
+
+    FLAGS: delegations ported40
+    CODE: DELEG19
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    c.create_confirm(t.word(), path=c.homedir + [t.word() + b'-2'])
+    _get_deleg(t, c, c.homedir + [t.word()], _recall, NFS4_OK)
+    env.serverhelper(b"link " + _listToPath(c.homedir + [t.word()]) + b" "
+                               + _listToPath(c.homedir + [t.word() + b"-link"]))
+    _verify_cb_occurred(t, c, count)
+
+@ported40
+def testServerChmod(t, env):
+    """DELEGATION test
+
+    Get read delegation, then ensure changing mode bits on the server
+    recalls it.  Respond properly and send DELEGRETURN.
+
+    FLAGS: delegations ported40
+    CODE: DELEG20
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    c.create_confirm(t.word(), path=c.homedir + [t.word() + b'-2'])
+    _get_deleg(t, c, c.homedir + [t.word()], _recall, NFS4_OK)
+    env.serverhelper(b"chmod 0777 " + _listToPath(c.homedir + [t.word()]))
+    _verify_cb_occurred(t, c, count)
+
+@ported40
+def testServerSelfConflict(t, env):
+    """DELEGATION test
+
+    Get a read delegation, then do a write open from the same client.
+    It should not conflict with the read delegation.
+
+    FLAGS: delegations ported40
+    CODE: DELEG21
+    """
+    c = env.c1
+    count = c.cb_server.opcounts[OP_CB_RECALL]
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    deleg_info, fh, stateid = _get_deleg(t, c, c.homedir + [t.word()], None, NFS4_OK)
+
+    sleeptime = 1
+    while 1:
+        # need lock around this to prevent _recall from
+        # calling c.unpacker.reset while open is still unpacking
+        _lock.acquire()
+        res = c.open_file(b'newowner', c.homedir + [t.word()],
+                          access=OPEN4_SHARE_ACCESS_WRITE,
+                          deny=OPEN4_SHARE_DENY_NONE)
+        _lock.release()
+        if res.status == NFS4_OK: break
+        check(res, [NFS4_OK, NFS4ERR_DELAY], "Open which causes recall")
+        env.sleep(sleeptime, 'Got NFS4ERR_DELAY on open')
+    c.confirm(b'newowner', res)
+    res = c.compound([op.putfh(fh), op.delegreturn(deleg_info.read.stateid)])
+    check(res)
+    res = c.close_file(t.word(), fh, stateid)
+    check(res)
+    newcount = c.cb_server.opcounts[OP_CB_RECALL]
+    # Same as the 4.0 original.  pynfs takes the strictest reading here.
+    # RFC 8881 section 10.4 asks for a recall when another client sends a
+    # conflicting OPEN, and section 10.2 lets the server recall a
+    # delegation whenever it wants.  Neither says a recall for the
+    # holder's own OPEN is wrong.
+    if newcount > count:
+        t.fail("Unnecessary delegation recall")
+
+@ported40
+def testServerSelfConflict2(t,env):
+    """DELEGATION test
+
+    Test that we can still get a delegation even when we have the
+    file open for write from the same client.
+
+    FLAGS: delegations ported40
+    CODE: DELEG22
+    """
+    c = env.c1
+    c.init_connection(b'pynfs%i_%s' % (os.getpid(), t.word()), cb_ident=0)
+    time.sleep(0.5)
+    res = c.create_file(t.word(), c.homedir+[t.word()],
+                        access = OPEN4_SHARE_ACCESS_BOTH,
+                        deny = OPEN4_SHARE_DENY_NONE)
+    check(res)
+    fh, stateid = c.confirm(t.word(), res)
+    deleg_info = res.resarray[-2].switch.switch.delegation
+    if deleg_info.delegation_type != OPEN_DELEGATE_NONE:
+        return
+    res = c.open_file(t.word(), c.homedir+[t.word()],
+                        access=OPEN4_SHARE_ACCESS_BOTH,
+                        deny = OPEN4_SHARE_DENY_NONE)
+    check(res)
+    fh, stateid = c.confirm(t.word(), res)
+    deleg_info = res.resarray[-2].switch.switch.delegation
+    # Same as the 4.0 original, which also fails here.  pynfs takes the
+    # strictest reading.  RFC 8881 section 18.16.3 lets the server decide
+    # whether to grant a delegation, so a refusal is not an error.  The
+    # 4.0 helpers (_get_deleg and DELEG5) use pass_warn for this case.
+    if deleg_info.delegation_type == OPEN_DELEGATE_NONE:
+        t.fail("Could not get delegation")
-- 
2.54.0 (Apple Git-157)

