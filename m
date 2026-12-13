Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199701;
	b=wHMucz/c3CVLvzTvs2/beINRzkoczIGsV+r768q41SkaJ/z+DsMiWXtMtKGVEH6iCx7B
	 FfyTwQ8xdVrFTnG6gZZqJYbzcVJqfkogrojJco/PqZiXD80luwCxIwxG9LyM2bx1J7xB2
	 fCcXnB742gs2ypUQTX0AQ799oKn7JsvOVATrTArrGuSOXDLHp3PWNoH5YncQcObzpW6tt
	 RoKQA4TCrCjcEANujcsw5qJAQ78O1mYutekBFFpVePTYozwVq1hm/mzEZKrPp8jOg3CDj
	 wpDLP2PF7+01OcwVpsPZHhnDuLBHyMpE+s86LcSnm1CRfd+D7M9rzBYf/I5e1qXN+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XiXvnboj84IBvR7NhkBv4ZwvP/WeZ5dlJmZmOYsEyDg=;
	b=pGgFOgfnjxgzfgdU3UoTB7e4Eu9du9vJsWf9gmYHDOLJA37c4tdowsV0DZM3tR+9RWHi
	 51kL6yIfKJwK1jfPuzK1E0WOFPCs5lLKY5bHUZDIeO39pD4EimsujVLLM6VVp6cenpW8s
	 zbk3gZaQJFeyw/ju/AMas3enIRc08s8sntFqa2zPrDCV21xcq0Q+QFhz9tmF9bOhvwDYh
	 Bpgwzx2LAkA4TyJRpsN934MNi25+2JRHA/TE4y2I6g+AHIzNKfI39vjBHjMRRRgZQr8uM
	 L0U2Zyz1tFWUr4ZBpwX/aL7yOMjsCWu+bcQB306SrRh0LOtdoUxWx+jIaUfSCt9YBeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XTV/G300";
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A97606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTV/G300
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so1314440c88.0
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199699; x=1797804499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XiXvnboj84IBvR7NhkBv4ZwvP/WeZ5dlJmZmOYsEyDg=;
        b=XTV/G30007cOZn/dgyhCJPbZ4V0c7SNLw5hDdugxNyuPqd3x/aOimCyrFFH4uopNNj
         Jg4zak9tWN+mbtrqU4SdrjXBAJFOM+KKlJcFanNMt7W5GTayLYVSVQy1H3evvUTa+bDE
         cMbReXRW5pQtZ98cSLMgi9vZa7D1372JsJuY9EJCQAeeLRnycZBSAoezMjgqY4XEoAKz
         UVSBhcurt9jsHxtqWX/MEk3SkRjVNSz8Dv5s/kxo1p1DJYSPR7pMa7QnUz0ye7DxXYc8
         AlqXJVIrzcCLG18XeEixxiVcI3LZzez5ru5fkDE/fMXmGLdMrrVa1t7FRQZJ4IKrKf4x
         Z6lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199699; x=1797804499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XiXvnboj84IBvR7NhkBv4ZwvP/WeZ5dlJmZmOYsEyDg=;
        b=cceHI+xfM9vXLV4Jw7hLYKEWdWPCpsFwLpR0Yio0WPEAAy07+nk1qmwAV1t1VjITeA
         KXEaN8ub4FD7mYmI30blrEOIleNegzXOl/Ad+H52B6rFnAjuRVTT9qUCCGS+8peJnLf/
         50+RGm867YvP5953Fma0iluwrvAYDfcZSxuU/3ym+ifE3AftyMvAQixSytB0aZkg+dWH
         CFgLNoXMaxNutMCjf0XjO9cJe43+TDAZ8uW3qRsKh4wuhxvVaf+z0NWXF3ZSVGI6JuQe
         AJBMfoa7ORHjAgAkoi+NqPA8sRfJjQ/J2E0ydnISkz1bSK8/K/1lOrH6IT9npw86qThC
         jqhA==
X-Gm-Message-State: AB4q+uGdWF4+qqiZquDoV/orSbXsSp/6eu92wifcvkPOZVpPBL+ZRKDI
	qUFqDCEFPCdwFAWMBMGth5/ZcLTdfg1GlVsIyXPa9paJ/a0ff6q5b4tzKnUL63D1
X-Gm-Gg: AZFdTZdaUb95nrbmstQwpMNwIPNvIN/o/k2PLzPtzvSclfVutlDi67KxpiGtwgsuD2Z
	WxAy1sJznZmR2g4mPVTu/YbLdY+aQgfNXJ3atprlCFfkl5LF1Vl5f2w3OayajxscgB5qFae916h
	w1hnESyTFtFIm4pRwW9AMj94qYNeAfCL4xqHlY48D8N6o3HWwjv2TxsuQb9hS9MgrCl5vqkuq3m
	PfgxjwMva2nL2GxZEjXYdn9cT789XSzeeJuzEYMMm6Du4HBGVOxJr/gOGUM0iB5cnvtAYWH5VTk
	jHpFv4gfd1XnhxKook1udJru41OKdGTdamvOWHES/DR2tuN9Eke/SjJJMDK61w2UeIAAuXTIGJY
	nlCjx3/gdqHYH6FuBM/90CFtAejyRMwEf/h29C4Yhw56Kb51axvo8sXAk7xpgwgx+TjIQ7BgvaL
	exZYVZXifF1KpeXoDzWQCZyerH8ZG/VA4TowfF/h9VhHcWRWCBRC8UcMbBh+JDn+D+ZHHHrw04F
	iJOk8gDGFIFmWQCBEIR1lzdzNIDRMul/ZaVNR+t5fW1jYJLAaIaiiXIzEPPJ+Rzj1LSV3IfbCYM
	5UZ0gN/9thb8RxjUwa6fu1JBWnqoPu8VVTMRGVW1l1p3ss2eQbQPEt4wCyLtRXYAadfyU12W/wb
	q3L5c1+ckHf8oZtabPAjTqpTnszTqYmWhZsljBbb8qxtDLsbiByeAH7rYYE/Ie1CDqMf1InOhGd
	s4oTS/WQ2PYtCbdQg=
X-Received: by 2002:a05:7300:1899:b0:387:4916:5f2c with SMTP id 5a478bee46e88-389f63cb1bcmr6359703eec.31.1797199698903;
        Sun, 13 Dec 2026 14:08:18 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:18 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 06/12] server41tests: port the data tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:31 +0800
Message-ID: <20261213220737.5175-7-evan.champion31@gmail.com>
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

Ports st_read.py, st_write.py and st_commit.py.

Add makeBadIDganesha to environment.py for the READ, WRITE and LOCK bad
stateid tests. It is ported from the helper of the same name in
nfs4.0/servertests/environment.py. It forges a stateid that was never issued
by clearing the counter that follows the client ID in a Ganesha stateid, so
the tests that use it carry the ganesha flag.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/__init__.py    |   3 +
 nfs4.1/server41tests/environment.py |  16 +
 nfs4.1/server41tests/st_commit.py   | 203 +++++++++
 nfs4.1/server41tests/st_read.py     | 336 +++++++++++++++
 nfs4.1/server41tests/st_write.py    | 617 ++++++++++++++++++++++++++++
 5 files changed, 1175 insertions(+)
 create mode 100644 nfs4.1/server41tests/st_commit.py
 create mode 100644 nfs4.1/server41tests/st_read.py
 create mode 100644 nfs4.1/server41tests/st_write.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index 2401ee7..83305b1 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -15,6 +15,9 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_nverify.py",
            "st_stateid.py",
            "st_setattr.py",
+           "st_write.py",
+           "st_read.py",
+           "st_commit.py",
            "st_fslocations.py",
            "st_readdir.py",
            "st_readlink.py",
diff --git a/nfs4.1/server41tests/environment.py b/nfs4.1/server41tests/environment.py
index 3b5320a..b499505 100644
--- a/nfs4.1/server41tests/environment.py
+++ b/nfs4.1/server41tests/environment.py
@@ -438,6 +438,22 @@ def makeBadID(stateid):
     bad = stateid4(stateid.seqid , boottime+b"\07\07\07\07\07\07\07\07")
     return bad
 
+def makeBadIDganesha(stateid):
+    """Given a good stateid, makes it bad
+
+    NOTE this looks into server opaque data, thus is very specific
+    to the Ganesha server.  All tests which use this function have
+    the flag 'ganesha'
+    """
+
+    # Ganesha encodes the clientid into the first 64 bits of the 96 bit
+    # other field, and then a 32 bit counter. We set that counter to 0
+    # to simulate a bad stateid.
+
+    clientid = stateid.other[0:8]
+    bad = stateid4(stateid.seqid , clientid+b"\0\0\0\0")
+    return bad
+
 def compareTimes(time1, time2):
     """Compares nfstime4 values
 
diff --git a/nfs4.1/server41tests/st_commit.py b/nfs4.1/server41tests/st_commit.py
new file mode 100644
index 0000000..ce98c3d
--- /dev/null
+++ b/nfs4.1/server41tests/st_commit.py
@@ -0,0 +1,203 @@
+# Tests ported from nfs4.0/servertests/st_commit.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+from .compat40 import ported40
+
+_text = b"Random data to write"
+
+def _commit(t, c, offset=0, count=0, statlist=[NFS4_OK]):
+    """COMMIT
+
+    FLAGS: commit all ported40
+    XDEPEND: MKFILE
+    """
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.write_file(fh, _text, 0, stateid, how=UNSTABLE4)
+    check(res, msg="WRITE with how=UNSTABLE4")
+    res = c.commit_file(fh, offset, count)
+    check(res, statlist, msg="COMMIT with offset=%x, count=%x" % (offset, count))
+
+@ported40
+def testCommitOffset0(t, env):
+    """COMMIT
+
+    FLAGS: commit all ported40
+    XDEPEND: MKFILE
+    CODE: CMT1aa
+    """
+    _commit(t, env.c1, 0)
+
+@ported40
+def testCommitOffset1(t, env):
+    """COMMIT
+
+    FLAGS: commit all ported40
+    XDEPEND: MKFILE
+    CODE: CMT1b
+    """
+    _commit(t, env.c1, 1)
+
+@ported40
+def testCommitOffsetMax1(t, env):
+    """COMMIT
+
+    FLAGS: commit all ported40
+    XDEPEND: MKFILE
+    CODE: CMT1c
+    """
+    # RFC 8881 section 15.2 does not list NFS4ERR_INVAL for COMMIT.
+    # pynfs takes the strictest reading here.  RFC 8881 section 18.3.3
+    # defines no behavior for an offset or count that runs past 2^64-1.
+    _commit(t, env.c1, 0xffffffffffffffff, statlist=[NFS4_OK])
+
+@ported40
+def testCommitOffsetMax2(t, env):
+    """COMMIT
+
+    FLAGS: commit all ported40
+    XDEPEND: MKFILE
+    CODE: CMT1d
+    """
+    # RFC 8881 section 15.2 does not list NFS4ERR_INVAL for COMMIT.
+    # pynfs takes the strictest reading here.  RFC 8881 section 18.3.3
+    # defines no behavior for an offset or count that runs past 2^64-1.
+    _commit(t, env.c1, 0xfffffffffffffffe, statlist=[NFS4_OK])
+
+@ported40
+def testCommitCount1(t, env):
+    """COMMIT
+
+    FLAGS: commit all ported40
+    XDEPEND: MKFILE
+    CODE: CMT1e
+    """
+    _commit(t, env.c1, 1, 1)
+
+@ported40
+def testCommitCountMax(t, env):
+    """COMMIT
+
+    FLAGS: commit all ported40
+    XDEPEND: MKFILE
+    CODE: CMT1f
+    """
+    _commit(t, env.c1, 0, 0xffffffff)
+
+@ported40
+def testLink(t, env):
+    """COMMIT
+
+    FLAGS: commit symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: CMT2a
+    """
+    c = env.c1
+    res = c.commit_file(env.opts.uselink)
+    # RFC 8881 section 15.1.2.8: NFS4ERR_SYMLINK is the error for a
+    # symbolic link, and section 15.2 does not list NFS4ERR_INVAL for COMMIT.
+    check(res, NFS4ERR_SYMLINK, "COMMIT with non-file object")
+
+@ported40
+def testBlock(t, env):
+    """COMMIT
+
+    FLAGS: commit block all ported40
+    XDEPEND: LOOKBLK
+    CODE: CMT2b
+    """
+    c = env.c1
+    res = c.commit_file(env.opts.useblock)
+    # RFC 8881 section 15.1.2.9: NFS4ERR_WRONG_TYPE replaces the "less-
+    # specific error NFS4ERR_INVAL" of NFSv4.0, and section 15.2 does not
+    # list NFS4ERR_INVAL for COMMIT.
+    check(res, NFS4ERR_WRONG_TYPE, "COMMIT with non-file object")
+
+@ported40
+def testChar(t, env):
+    """COMMIT
+
+    FLAGS: commit char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: CMT2c
+    """
+    c = env.c1
+    res = c.commit_file(env.opts.usechar)
+    # RFC 8881 section 15.1.2.9: NFS4ERR_WRONG_TYPE replaces the "less-
+    # specific error NFS4ERR_INVAL" of NFSv4.0, and section 15.2 does not
+    # list NFS4ERR_INVAL for COMMIT.
+    check(res, NFS4ERR_WRONG_TYPE, "COMMIT with non-file object")
+
+@ported40
+def testDir(t, env):
+    """COMMIT
+
+    FLAGS: commit dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: CMT2d
+    """
+    c = env.c1
+    res = c.commit_file(env.opts.usedir)
+    check(res, NFS4ERR_ISDIR, "COMMIT with non-file object")
+
+@ported40
+def testFifo(t, env):
+    """COMMIT
+
+    FLAGS: commit fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: CMT2f
+    """
+    c = env.c1
+    res = c.commit_file(env.opts.usefifo)
+    # RFC 8881 section 15.1.2.9: NFS4ERR_WRONG_TYPE replaces the "less-
+    # specific error NFS4ERR_INVAL" of NFSv4.0, and section 15.2 does not
+    # list NFS4ERR_INVAL for COMMIT.
+    check(res, NFS4ERR_WRONG_TYPE, "COMMIT with non-file object")
+
+@ported40
+def testSocket(t, env):
+    """COMMIT
+
+    FLAGS: commit socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: CMT2s
+    """
+    c = env.c1
+    res = c.commit_file(env.opts.usesocket)
+    # RFC 8881 section 15.1.2.9: NFS4ERR_WRONG_TYPE replaces the "less-
+    # specific error NFS4ERR_INVAL" of NFSv4.0, and section 15.2 does not
+    # list NFS4ERR_INVAL for COMMIT.
+    check(res, NFS4ERR_WRONG_TYPE, "COMMIT with non-file object")
+
+@ported40
+def testNoFh(t, env):
+    """COMMIT should fail with NFS4ERR_NOFILEHANDLE if no (cfh)
+
+    FLAGS: commit emptyfh all ported40
+    CODE: CMT3
+    """
+    c = env.c1
+    res = c.commit_file(None)
+    check(res, NFS4ERR_NOFILEHANDLE, "COMMIT with no <cfh>")
+
+@ported40
+def testCommitOverflow(t, env):
+    """COMMIT on file with offset+count >= 2**64 should return NFS4ERR_INVAL
+
+    FLAGS: commit all ported40
+    XDEPEND: MKFILE
+    CODE: CMT4
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.write_file(fh, _text, 0, stateid, how=UNSTABLE4)
+    check(res, msg="WRITE with how=UNSTABLE4")
+    res = c.commit_file(fh, 0xfffffffffffffff0, 64)
+    # RFC 8881 section 15.2 does not list NFS4ERR_INVAL for COMMIT.
+    # pynfs takes the strictest reading here.  RFC 8881 section 18.3.3
+    # defines no behavior for an offset or count that runs past 2^64-1.
+    check(res, NFS4_OK, "COMMIT with offset + count overflow")
diff --git a/nfs4.1/server41tests/st_read.py b/nfs4.1/server41tests/st_read.py
new file mode 100644
index 0000000..1200b41
--- /dev/null
+++ b/nfs4.1/server41tests/st_read.py
@@ -0,0 +1,336 @@
+# Tests ported from nfs4.0/servertests/st_read.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check, makeBadID, makeBadIDganesha, makeStaleId
+from rpc.security import AuthSys
+import nfs_ops
+op = nfs_ops.NFS4ops()
+from .compat40 import ported40
+
+def _compare(t, res, expect, eof=True):
+    def shorten(str):
+        if len(str)<64:
+            return repr(str)
+        else:
+            return "%s..." % repr(str[0:64])
+    count = len(res.data)
+    if res.data != expect[:count]:
+        t.fail("READ returned '%s', expected '%s'" % (res.data, expect))
+    if count < len(expect):
+        if res.eof:
+             t.fail("READ returned EOF after getting %s, expected %s" %
+                   (shorten(res.data), shorten(expect)))
+        else:
+             t.pass_warn("READ returned %i characters, expected %i" %
+                        (count, len(expect)))
+    if res.eof != eof:
+        if eof:
+            t.fail("READ to file end returned without EOF set")
+        else:
+            t.fail("READ unexpectedly returned EOF")
+
+##########################################
+
+@ported40
+def testSimpleRead(t, env):
+    """READ from regular file with stateid=zeros
+
+    FLAGS: read all ported40
+    XDEPEND: LOOKFILE
+    CODE: RD1
+    """
+    c = env.c1
+    res = c.read_file(env.opts.usefile)
+    check(res, msg="Reading file /%s" % b'/'.join(env.opts.usefile))
+    _compare(t, res, env.filedata, True)
+
+@ported40
+def testStateidOnes(t, env):
+    """READ with offset=2, count=2, stateid=ones
+
+    FLAGS: read all ported40
+    XDEPEND: LOOKFILE
+    CODE: RD2
+    """
+    c = env.c1
+    res = c.read_file(env.opts.usefile, 2, 2, env.stateid1)
+    check(res, msg="Reading file /%s" % b'/'.join(env.opts.usefile))
+    _compare(t, res, env.filedata[2:4], False)
+
+@ported40
+def testWithOpen(t, env):
+    """READ with offset=5, count=1000, stateid from OPEN
+
+    FLAGS: read all ported40
+    XDEPEND: LOOKFILE
+    CODE: RD3
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.open_confirm(t.word(), env.opts.usefile)
+    res = c.read_file(fh, 5, 1000, stateid)
+    check(res, msg="Reading file /%s" % b'/'.join(env.opts.usefile))
+    _compare(t, res, env.filedata[5:1005], True)
+
+@ported40
+def testLargeCount(t, env):
+    """READ a large dataset
+
+    FLAGS: ganesha ported40
+    XDEPEND: MKFILE
+    CODE: RD4
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), attrs={FATTR4_SIZE: 10000000,
+                                                  FATTR4_MODE: 0o644})
+    res = c.read_file(fh, 0, 9000000, stateid)
+    check(res, msg="Reading file %s" % t.word())
+    _compare(t, res, b'\x00'*9000000, False)
+
+@ported40
+def testLargeOffset(t, env):
+    """READ with offset outside file
+
+    FLAGS: read all ported40
+    XDEPEND: LOOKFILE
+    CODE: RD5
+    """
+    c = env.c1
+    res = c.read_file(env.opts.usefile, 1000, 10)
+    check(res, msg="Reading file /%s" % b'/'.join(env.opts.usefile))
+    _compare(t, res, b'', True)
+
+@ported40
+def testVeryLargeOffset(t, env):
+    """READ with offset far outside file
+
+    FLAGS: read all ported40
+    XDEPEND: LOOKFILE
+    CODE: RD5a
+    """
+    c = env.c1
+    res = c.read_file(env.opts.usefile, 0x7ffffffffffffffc, 10)
+    check(res, msg="Reading file /%s" % b'/'.join(env.opts.usefile))
+    _compare(t, res, b'', True)
+
+@ported40
+def testZeroCount(t, env):
+    """READ with count=0
+
+    FLAGS: read all ported40
+    XDEPEND: LOOKFILE
+    CODE: RD6
+    """
+    c = env.c1
+    res = c.read_file(env.opts.usefile, 5, 0)
+    check(res, msg="Reading file /%s" % b'/'.join(env.opts.usefile))
+    _compare(t, res, b'', False)
+
+@ported40
+def testDir(t, env):
+    """READ with non-file objects
+
+    FLAGS: read dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: RD7d
+    """
+    c = env.c1
+    res = c.read_file(env.opts.usedir)
+    check(res, NFS4ERR_ISDIR, "Read of a directory")
+
+@ported40
+def testLink(t, env):
+    """READ with non-file objects
+
+    FLAGS: read symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: RD7a
+    """
+    c = env.c1
+    res = c.read_file(env.opts.uselink)
+    # RFC 8881 section 18.22.3: "If the current filehandle designates a
+    # symbolic link, NFS4ERR_SYMLINK is returned."
+    check(res, NFS4ERR_SYMLINK, "Read of a non-file object")
+
+@ported40
+def testBlock(t, env):
+    """READ with non-file objects
+
+    FLAGS: read block all ported40
+    XDEPEND: LOOKBLK
+    CODE: RD7b
+    """
+    c = env.c1
+    res = c.read_file(env.opts.useblock)
+    # RFC 8881 section 18.22.3: "In all other cases, NFS4ERR_WRONG_TYPE is
+    # returned."
+    check(res, NFS4ERR_WRONG_TYPE, "Read of a non-file object")
+
+@ported40
+def testChar(t, env):
+    """READ with non-file objects
+
+    FLAGS: read char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: RD7c
+    """
+    c = env.c1
+    res = c.read_file(env.opts.usechar)
+    # RFC 8881 section 18.22.3: "In all other cases, NFS4ERR_WRONG_TYPE is
+    # returned."
+    check(res, NFS4ERR_WRONG_TYPE, "Read of a non-file object")
+
+@ported40
+def testFifo(t, env):
+    """READ with non-file objects
+
+    FLAGS: read fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: RD7f
+    """
+    c = env.c1
+    res = c.read_file(env.opts.usefifo)
+    # RFC 8881 section 18.22.3: "In all other cases, NFS4ERR_WRONG_TYPE is
+    # returned."
+    check(res, NFS4ERR_WRONG_TYPE, "Read of a non-file object")
+
+@ported40
+def testSocket(t, env):
+    """READ with non-file objects
+
+    FLAGS: read socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: RD7s
+    """
+    c = env.c1
+    res = c.read_file(env.opts.usesocket)
+    # RFC 8881 section 18.22.3: "In all other cases, NFS4ERR_WRONG_TYPE is
+    # returned."
+    check(res, NFS4ERR_WRONG_TYPE, "Read of a non-file object")
+
+@ported40
+def testNoFh(t, env):
+    """READ without (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: read emptyfh all ported40
+    CODE: RD8
+    """
+    c = env.c1
+    res = c.read_file(None)
+    check(res, NFS4ERR_NOFILEHANDLE, "READ with no <cfh>")
+
+# RD9 requires a server specific manipulation of the stateid
+#     each server will have it's own implementation, there is
+#     no general version.
+@ported40
+def testBadStateidGanesha(t, env):
+    """READ with bad stateid should return NFS4ERR_BAD_STATEID
+
+    FLAGS: ganesha ported40
+    XDEPEND: MKFILE
+    CODE: RD9g
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.read_file(fh, stateid=makeBadIDganesha(stateid))
+    check(res, NFS4ERR_BAD_STATEID, "READ with bad stateid")
+
+@ported40
+def testStaleStateid(t, env):
+    """READ with stale stateid should return NFS4ERR_BAD_STATEID
+
+    FLAGS: read staleid all ported40
+    XDEPEND: MKFILE
+    CODE: RD10
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.read_file(fh, stateid=makeStaleId(stateid))
+    # makeStaleId edits the server's opaque stateid, which RFC 8881 does not
+    # define (section 8.2.4 says only that stateids are opaque to clients).
+    # RFC 8881 section 15.1.16.5: NFS4ERR_STALE_STATEID "is moot in
+    # NFSv4.1", and section 15.2 does not list it for READ.  A stateid
+    # that designates no state gets NFS4ERR_BAD_STATEID (section 8.2.4).
+    check(res, NFS4ERR_BAD_STATEID, "READ with stale stateid")
+
+@ported40
+def testOldStateid(t, env):
+    """READ with old stateid should return NFS4ERR_OLD_STATEID
+
+    FLAGS: read oldid all ported40
+    XDEPEND: MKFILE
+    CODE: RD11
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_file(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                        deny=OPEN4_SHARE_DENY_NONE)
+    check(res, msg="Creating file %s" % t.word())
+    oldstateid = res.resarray[-2].switch.switch.stateid
+    fh, stateid = c.confirm(t.word(), res)
+    # NFSv4.1 has no OPEN_CONFIRM to advance the seqid.  An OPEN upgrade
+    # does: "the server is required to increment the "seqid" field by one
+    # whenever it returns a stateid for the same state-owner/file/type
+    # combination and there is some change in the set of locks" (RFC 8881
+    # section 8.2.2).
+    fh, stateid = c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                                 deny=OPEN4_SHARE_DENY_NONE)
+    res = c.read_file(fh, stateid=oldstateid)
+    check(res, NFS4ERR_OLD_STATEID, "READ with old stateid")
+
+# It is a bit hackish and assumes auth_sys:
+@ported40
+def testStolenStateid(t, env):
+    """READ with incorrect permissions and somebody else's stateid
+
+    FLAGS: read ported40
+    XDEPEND: MKFILE
+    CODE: RD12
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_file(t.word(), attrs={FATTR4_MODE: 0o600})
+    fh, stateid = c.confirm(t.word(), res)
+    # compat40 clients have no security attribute to swap.  Send the
+    # READ with the other credential instead.
+    cred = AuthSys().init_cred(uid=3912, gid=2422, name=b"whatever",
+                               stamp=0, gids=[])
+    ops = c.use_obj(fh) + [op.read(stateid, 0, 2048)]
+    res = c.compound(ops, credinfo=cred)
+    # The 4.0 original also accepts NFS4ERR_PERM.  RFC 8881 section 15.2
+    # does not list it for READ, so only NFS4ERR_ACCESS is accepted here.
+    check(res, NFS4ERR_ACCESS, "READ with stolen stateid")
+
+@ported40
+def testLargeMultipleRead(t, env):
+    """READ a large dataset with multiple reads
+
+    FLAGS: read ported40
+    XDEPEND: MKFILE
+    CODE: RD13
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), attrs={FATTR4_SIZE: 10000000,
+                                                  FATTR4_MODE: 0o644})
+
+    op_count = 2
+    read_size = 384 * 1024
+
+    ops = c.use_obj(fh)
+    for _ in range(op_count):
+        ops.append(c.read(0, read_size, stateid))
+
+    res = c.compound(ops)
+    if res.status != NFS4_OK:
+        t.fail("READ failed with %s" % res.status)
+
+    for x in range(op_count):
+        res.eof = res.resarray[-1 - x].switch.switch.eof
+        res.data = res.resarray[-1 - x].switch.switch.data
+        check(res, msg="Reading file %s" % t.word())
+        _compare(t, res, b'\x00'*read_size, False)
diff --git a/nfs4.1/server41tests/st_write.py b/nfs4.1/server41tests/st_write.py
new file mode 100644
index 0000000..4621b63
--- /dev/null
+++ b/nfs4.1/server41tests/st_write.py
@@ -0,0 +1,617 @@
+# Tests ported from nfs4.0/servertests/st_write.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from xdrdef.nfs4_type import *
+from .environment import check, compareTimes, makeBadID, makeBadIDganesha, makeStaleId
+import struct
+from rpc.security import AuthSys
+from rpc.rpc import RPCError
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+_text = b'write data' # len=10
+
+def _compare(t, res, expect, eof=True):
+    check(res, msg="READ after WRITE")
+    count = len(res.data)
+    if res.data != expect[:count]:
+        t.fail("READ returned %s, expected %s" %
+               (repr(res.data), repr(expect)))
+    if count < len(expect):
+        if res.eof:
+             t.fail("READ returned EOF after getting %s, expected %s" %
+                   (repr(res.data), repr(expect)))
+        else:
+             t.pass_warn("READ returned %i characters, expected %i" %
+                        (count, len(expect)))
+    if res.eof != eof:
+        if eof:
+            t.fail("READ to file end returned without EOF set")
+        else:
+            t.fail("READ unexpectedly returned EOF")
+
+#############################################
+
+@ported40
+def testSimpleWrite(t, env):
+    """WRITE with stateid=zeros and UNSTABLE4
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT1
+    """
+    c = env.c1
+    c.init_connection()
+    attrs = {FATTR4_SIZE: 32, FATTR4_MODE: 0o644}
+    fh, stateid = c.create_confirm(t.word(), attrs=attrs,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res = c.write_file(fh, _text, how=UNSTABLE4)
+    check(res, msg="WRITE with stateid=zeros and UNSTABLE4")
+    res = c.read_file(fh, 0, 20)
+    _compare(t, res, _text + b'\0'*(20-len(_text)), False)
+
+@ported40
+def testSimpleWrite2(t, env):
+    """WRITE with stateid=zeros changing size
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT1b
+    """
+    c = env.c1
+    c.init_connection()
+    attrs = {FATTR4_SIZE: 32, FATTR4_MODE: 0o644}
+    fh, stateid = c.create_confirm(t.word(), attrs=attrs,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res = c.write_file(fh, _text, 30)
+    check(res, msg="WRITE with stateid=zeros changing size")
+    res = c.read_file(fh, 25, 20)
+    _compare(t, res, b'\0'*5 + _text, True)
+
+@ported40
+def testStateidOne(t, env):
+    """WRITE with stateid=ones and DATA_SYNC4
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT2
+    """
+    c = env.c1
+    c.init_connection()
+    attrs = {FATTR4_SIZE: 32, FATTR4_MODE: 0o644}
+    fh, stateid = c.create_confirm(t.word(), attrs=attrs,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res = c.write_file(fh, _text, 5, env.stateid1, DATA_SYNC4)
+    check(res, msg="WRITE with stateid=ones and DATA_SYNC4")
+    if res.committed == UNSTABLE4:
+        t.fail("WRITE asked for DATA_SYNC4, got UNSTABLE4")
+    res = c.read_file(fh, 0, 20)
+    _compare(t, res, b'\0'*5 + _text + b'\0'*(20-5-len(_text)), False)
+
+@ported40
+def testWithOpen(t, env):
+    """WRITE with openstateid and FILE_SYNC4
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT3
+    """
+    c = env.c1
+    c.init_connection()
+    attrs = {FATTR4_SIZE: 32, FATTR4_MODE: 0o644}
+    fh, stateid = c.create_confirm(t.word(), attrs=attrs)
+    res = c.write_file(fh, _text, 50, stateid, FILE_SYNC4)
+    check(res, msg="WRITE with openstateid and FILE_SYNC4")
+    if res.committed != FILE_SYNC4:
+        t.fail("WRITE asked for FILE_SYNC4, did not get it")
+    res = c.read_file(fh, 0, 100)
+    _compare(t, res, b'\0'*50 + _text, True)
+
+@ported40
+def testNoData(t, env):
+    """WRITE with no data
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT4
+    """
+    c = env.c1
+    c.init_connection()
+    attrs = {FATTR4_SIZE: 32, FATTR4_MODE: 0o644}
+    fh, stateid = c.create_confirm(t.word(), attrs=attrs)
+    time_prior = c.do_getattr(FATTR4_TIME_MODIFY, fh)
+    env.sleep(1)
+    res = c.write_file(fh, b'', 5, stateid)
+    check(res, msg="WRITE with no data")
+    if res.count:
+        t.fail("WRITE with no data returned count=%i" % res.count)
+    # Now ensure time_modify was unchanged.  pynfs takes the strictest
+    # reading here.  RFC 8881 section 18.32.3 says a zero-count WRITE
+    # succeeds, but does not say whether time_modify changes.
+    time_after = c.do_getattr(FATTR4_TIME_MODIFY, fh)
+    if compareTimes(time_prior,time_after) != 0:
+        t.fail("WRITE with no data affected time_modify")
+
+#WRT5 permanently retired
+
+@ported40
+def testMaximumData(t, env):
+    """WRITE with the maximum size, READ it back and compare
+
+    FLAGS: write read all ported40
+    XDEPEND: MKFILE
+    CODE: WRT5a
+    """
+    c = env.c1
+    c.init_connection()
+    maxread, maxwrite = _get_iosize(t, c, c.homedir)
+    maxio = min(maxread, maxwrite)
+    fh, stateid = c.create_confirm(t.word())
+    pattern=b"abcdefghijklmnop"
+    data = pattern * (maxio // len(pattern)) + b"q" * (maxio % len(pattern))
+    # Write the data
+    pos = 0
+    while pos < len(data):
+        res = c.write_file(fh, data[pos:], pos, stateid)
+        check(res, msg="WRITE with a large amount of data")
+        pos += res.count
+        if res.count == 0:
+            t.fail("WRITE with a large amount of data returned count=0")
+    # Read the data back in
+    eof = False
+    newdata = b''
+    while not eof:
+        res = c.read_file(fh, len(newdata), len(data) - len(newdata), stateid)
+        check(res, msg="READ with large amount of data")
+        newdata += res.data
+        eof = res.eof
+    if data != newdata:
+        t.fail("READ did not correspond to WRITE with large dataset")
+
+@ported40
+def testTooLargeData(t, env):
+    """WRITE with 10^6 more than the maximum size
+
+    FLAGS: write read all ported40
+    XDEPEND: MKFILE
+    CODE: WRT5b
+    """
+    c = env.c1
+    c.init_connection()
+    maxread, maxwrite = _get_iosize(t, c, c.homedir)
+    fh, stateid = c.create_confirm(t.word())
+    data = b"a" * (maxwrite + 1000000)
+    try:
+        # We don't care much what the server does, this is just a check
+        # to make sure it doesn't crash.
+        res = c.write_file(fh, data, 0, stateid)
+    except (RPCError, OSError):
+        # The 4.0 original used a bare except, which also hid the str/bytes
+        # TypeError.  Only RPC and socket errors are accepted now.
+        # Linux knfsd closes the socket when the write is too large.
+        # Ganesha returns GARBAGE_ARGS.  Either is fine.
+        pass
+
+@ported40
+def testDir(t, env):
+    """WRITE to a dir should return NFS4ERR_ISDIR
+
+    FLAGS: write dir all ported40
+    XDEPEND: MKDIR
+    CODE: WRT6d
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path)
+    check(res)
+    res = c.write_file(path, _text)
+    check(res, NFS4ERR_ISDIR, "WRITE to a dir")
+
+@ported40
+def testLink(t, env):
+    """WRITE to a non-file should return NFS4ERR_INVAL
+
+    FLAGS: write symlink all ported40
+    XDEPEND: MKLINK
+    CODE: WRT6a
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4LNK)
+    check(res)
+    res = c.write_file(path, _text)
+    # RFC 8881 section 15.1.2.8: NFS4ERR_SYMLINK is the error for a
+    # symbolic link.  WRITE's description does not name the error, and
+    # section 15.2 lists NFS4ERR_INVAL for WRITE, so INVAL warns.
+    check(res, NFS4ERR_SYMLINK, "WRITE to a symlink",
+          warnlist=[NFS4ERR_INVAL])
+
+@ported40
+def testBlock(t, env):
+    """WRITE to a non-file should return NFS4ERR_INVAL
+
+    FLAGS: write block all ported40
+    XDEPEND: MKBLK
+    CODE: WRT6b
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4BLK)
+    check(res)
+    res = c.write_file(path, _text)
+    # RFC 8881 section 15.1.2.9: NFS4ERR_WRONG_TYPE replaces the "less-
+    # specific error NFS4ERR_INVAL" of NFSv4.0.  WRITE's description does
+    # not name the error, and section 15.2 lists NFS4ERR_INVAL for WRITE,
+    # so INVAL warns.
+    check(res, NFS4ERR_WRONG_TYPE, warnlist=[NFS4ERR_INVAL], msg="WRITE to a block device")
+
+@ported40
+def testChar(t, env):
+    """WRITE to a non-file should return NFS4ERR_INVAL
+
+    FLAGS: write char all ported40
+    XDEPEND: MKCHAR
+    CODE: WRT6c
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4CHR)
+    check(res)
+    res = c.write_file(path, _text)
+    # RFC 8881 section 15.1.2.9: NFS4ERR_WRONG_TYPE replaces the "less-
+    # specific error NFS4ERR_INVAL" of NFSv4.0.  WRITE's description does
+    # not name the error, and section 15.2 lists NFS4ERR_INVAL for WRITE,
+    # so INVAL warns.
+    check(res, NFS4ERR_WRONG_TYPE, warnlist=[NFS4ERR_INVAL], msg="WRITE to a character device")
+
+@ported40
+def testFifo(t, env):
+    """WRITE to a non-file should return NFS4ERR_INVAL
+
+    FLAGS: write fifo all ported40
+    XDEPEND: MKFIFO
+    CODE: WRT6f
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4FIFO)
+    check(res)
+    res = c.write_file(path, _text)
+    # RFC 8881 section 15.1.2.9: NFS4ERR_WRONG_TYPE replaces the "less-
+    # specific error NFS4ERR_INVAL" of NFSv4.0.  WRITE's description does
+    # not name the error, and section 15.2 lists NFS4ERR_INVAL for WRITE,
+    # so INVAL warns.
+    check(res, NFS4ERR_WRONG_TYPE, warnlist=[NFS4ERR_INVAL], msg="WRITE to a fifo")
+
+@ported40
+def testSocket(t, env):
+    """WRITE to a non-file should return NFS4ERR_INVAL
+
+    FLAGS: write socket all ported40
+    XDEPEND: MKSOCK
+    CODE: WRT6s
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    res = c.create_obj(path, NF4SOCK)
+    check(res)
+    res = c.write_file(path, _text)
+    # RFC 8881 section 15.1.2.9: NFS4ERR_WRONG_TYPE replaces the "less-
+    # specific error NFS4ERR_INVAL" of NFSv4.0.  WRITE's description does
+    # not name the error, and section 15.2 lists NFS4ERR_INVAL for WRITE,
+    # so INVAL warns.
+    check(res, NFS4ERR_WRONG_TYPE, warnlist=[NFS4ERR_INVAL], msg="WRITE to a socket")
+
+@ported40
+def testNoFh(t, env):
+    """WRITE with no (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: write emptyfh all ported40
+    CODE: WRT7
+    """
+    c = env.c1
+    res = c.write_file(None, _text)
+    check(res, NFS4ERR_NOFILEHANDLE, "WRITE with no <cfh>")
+
+@ported40
+def testOpenMode(t, env):
+    """WRITE with file opened in READ mode should return NFS4ERR_OPENMODE
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT8
+    """
+    c = env.c1
+    c.init_connection()
+    attrs = {FATTR4_SIZE: 32, FATTR4_MODE: 0o644}
+    fh, stateid = c.create_confirm(t.word(), attrs=attrs,
+                                   access=OPEN4_SHARE_ACCESS_READ)
+    res = c.write_file(fh, _text, 0, stateid)
+    check(res, NFS4ERR_OPENMODE, "WRITE with file opened in READ mode")
+
+@ported40
+def testShareDeny(t, env):
+    """WRITE to file with DENY set should return NFS4ERR_LOCKED
+
+    See RFC 8881 section 8.2.3, the anonymous stateid
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT9
+    """
+    c = env.c1
+    c.init_connection()
+    attrs = {FATTR4_SIZE: 32, FATTR4_MODE: 0o644}
+    fh, stateid = c.create_confirm(t.word(), attrs=attrs,
+                                   deny=OPEN4_SHARE_DENY_WRITE)
+    res = c.write_file(fh, _text)
+    # pynfs takes the strictest reading here.  RFC 8881 section 8.2.3 only
+    # says access is denied, and does not name NFS4ERR_LOCKED.
+    check(res, NFS4ERR_LOCKED, "WRITE to file with DENY set")
+
+# WRT10 requires a server specific manipulation of the stateid
+#       each server will have it's own implementation, there is
+#       no general version.
+@ported40
+def testBadStateidGanesha(t, env):
+    """WRITE with bad stateid should return NFS4ERR_BAD_STATEID
+
+    FLAGS: ganesha ported40
+    XDEPEND: MKFILE
+    CODE: WRT10g
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.write_file(fh, _text, 0, makeBadIDganesha(stateid))
+    check(res, NFS4ERR_BAD_STATEID, "WRITE with bad stateid")
+
+@ported40
+def testStaleStateid(t, env):
+    """WRITE with stale stateid should return NFS4ERR_BAD_STATEID
+
+    FLAGS: write staleid all ported40
+    XDEPEND: MKFILE
+    CODE: WRT11
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.write_file(fh, _text, 0, makeStaleId(stateid))
+    # makeStaleId edits the server's opaque stateid, which RFC 8881 does not
+    # define (section 8.2.4 says only that stateids are opaque to clients).
+    # RFC 8881 section 15.1.16.5: NFS4ERR_STALE_STATEID "is moot in
+    # NFSv4.1", and section 15.2 does not list it for WRITE.  A stateid
+    # that designates no state gets NFS4ERR_BAD_STATEID (section 8.2.4).
+    check(res, NFS4ERR_BAD_STATEID, "WRITE with stale stateid")
+
+@ported40
+def testOldStateid(t, env):
+    """WRITE with old stateid should return NFS4ERR_OLD_STATEID
+
+    FLAGS: write oldid all ported40
+    XDEPEND: MKFILE
+    CODE: WRT12
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_file(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                        deny=OPEN4_SHARE_DENY_NONE)
+    check(res, msg="Creating file %s" % t.word())
+    oldstateid = res.resarray[-2].switch.switch.stateid
+    fh, stateid = c.confirm(t.word(), res)
+    # NFSv4.1 has no OPEN_CONFIRM to advance the seqid.  An OPEN upgrade
+    # does: "the server is required to increment the "seqid" field by one
+    # whenever it returns a stateid for the same state-owner/file/type
+    # combination and there is some change in the set of locks" (RFC 8881
+    # section 8.2.2).
+    fh, stateid = c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                                 deny=OPEN4_SHARE_DENY_NONE)
+    res = c.write_file(fh, _text, 0, oldstateid)
+    check(res, NFS4ERR_OLD_STATEID, "WRITE with old stateid")
+
+@ported40
+def testDoubleWrite(t, env):
+    """Two WRITEs in a compound
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT13
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    ops = c.use_obj(fh)
+    ops += [op.write(stateid4(0, b''), 0, UNSTABLE4, b'one')]
+    ops += [op.write(stateid4(0, b''), 3, UNSTABLE4, b'two')]
+    res = c.compound(ops)
+    # The 4.0 original does not check the result of the compound.
+    check(res, msg="compound with two WRITE operations")
+    res = c.read_file(fh, 0, 6)
+    _compare(t, res, b'onetwo', True)
+
+def _get_iosize(t, c, path):
+    d = c.do_getattrdict(path, [FATTR4_MAXREAD, FATTR4_MAXWRITE])
+    # I can't find any official minimums, so these are arbitrary:
+    if FATTR4_MAXREAD not in d:
+        d[FATTR4_MAXREAD] = 128
+    if FATTR4_MAXWRITE not in d:
+        d[FATTR4_MAXWRITE] = 128
+    return d[FATTR4_MAXREAD], d[FATTR4_MAXWRITE]
+
+@ported40
+def testLargeWrite(t, env):
+    """large WRITE
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT14
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    maxread, maxwrite = _get_iosize(t, c, c.homedir)
+    res = c.write_file(fh, b'A'*maxwrite, how=UNSTABLE4)
+    check(res, msg="WRITE with stateid=zeros and UNSTABLE4")
+
+@ported40
+def testSizes(t, env):
+    """bunch of various-sized writes
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT15
+    """
+
+    min = 0;
+    max = 8192;
+    buf = b""
+    # I've found it helpful when tracking down decoding errors to know
+    # where in the packet a given word or data came from; this helps:
+    for i in range(0, (max+3)//4):
+        buf += struct.pack('>L', i);
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_NONE)
+    for i in range(0, max):
+        ops = c.use_obj(fh)
+        ops += [op.write(stateid4(0, b''), 0, UNSTABLE4, buf[0:i])]
+        ops += [c.getattr([FATTR4_SIZE]), c.getattr([FATTR4_SIZE])]
+        res = c.compound(ops)
+        check(res, msg="length %d WRITE" % i)
+
+@ported40
+def testLargeReadWrite(t, env):
+    """Compound with large READ and large WRITE
+
+    FLAGS: write ganesha ported40
+    XDEPEND: MKFILE
+    CODE: WRT16
+    """
+    c = env.c1
+    c.init_connection()
+    maxread, maxwrite = _get_iosize(t, c, c.homedir)
+    # linux server really should be able to handle (maxread, maxwrite)
+    # but can't:
+    # Integer division, since / gives a float in Python 3 (the 4.0 original
+    # used /).
+    size = min(maxread//4, maxwrite//4)
+    writedata = b'A'*size
+    attrs = {FATTR4_SIZE: size}
+    fh, stateid = c.create_confirm(t.word(), attrs=attrs,
+                                    deny=OPEN4_SHARE_DENY_NONE)
+    ops = c.use_obj(fh)
+    ops += [op.read(stateid, 0, size)]
+    ops += [op.write(stateid, 0, UNSTABLE4, writedata)]
+    res = c.compound(ops)
+    check(res)
+    data = res.resarray[-2].switch.switch.data
+    if len(data) != len(writedata):
+        t.fail("READ returned %d bytes, expected %d" %
+                           (len(data), len(writedata)))
+    if (data != b'\0'*size):
+        t.fail("READ returned unexpected data")
+    res = c.read_file(fh, 0, size)
+    _compare(t, res, writedata, True)
+
+@ported40
+def testMultipleReadWrites(t,env):
+    """Compound with multiple writes, then compound with multiple reads
+
+    FLAGS: write ganesha ported40
+    XDEPEND: MKFILE
+    CODE: WRT17
+    """
+    # note: some overlapping ranges might be a good idea too.
+
+    # random offsets, one on a 4096-byte page boundary:
+    offsets = [0, 516, 3025, 7026, 8192, 15284]
+    # Bytes and integer division, since this is Python 3 (the 4.0 original
+    # used a str and /).
+    data = b""
+    for i in range(0, (offsets[-1] + 3)//4):
+        data += struct.pack('>L', i)
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    ops = c.use_obj(fh)
+    for i in range(0, len(offsets) - 1):
+        ops += [op.write(stateid, offsets[i], UNSTABLE4,
+                         data[offsets[i]:offsets[i+1]])]
+    res = c.compound(ops)
+    check(res, msg="compound with multiple WRITE operations")
+    ops = c.use_obj(fh)
+    # read using different offsets, just for fun:
+    read_offsets = [0, 9010, 9011, 12288, 15284]
+    for i in range(0, len(read_offsets) - 1):
+        offset = read_offsets[i]
+        bytes = read_offsets[i+1] - offset;
+        ops += [op.read(stateid, offset, bytes)]
+    res = c.compound(ops)
+    check(res, msg="compound with multiple READ operations")
+    for i in range(0, len(read_offsets) - 2):
+        resdata = res.resarray[i + 1 - len(read_offsets)].switch.switch.data
+        expect = data[read_offsets[i]:read_offsets[i+1]]
+        if len(resdata) != len(expect):
+            t.fail("READ %d got %d bytes, expected %d" %
+                    (i+1, len(resdata), len(expect)))
+        if resdata != expect:
+            t.fail("READ %d returned %s, expected %s" %
+                    (i+1, repr(resdata), repr(expect)))
+
+@ported40
+def testChangeGranularityWrite(t, env):
+    """Rapidly repeated WRITE(UNSTABLE4) should change changeattr
+
+    FLAGS: write all ported40
+    XDEPEND: MODE MKFILE
+    CODE: WRT18
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    attrlist = [FATTR4_CHANGE, FATTR4_TIME_METADATA]
+    ops = c.use_obj(fh) + [c.getattr(attrlist)] \
+        + [op.write(stateid, 0,  UNSTABLE4, _text)] + [c.getattr(attrlist)] \
+        + [op.write(stateid, 10, UNSTABLE4, _text)] + [c.getattr(attrlist)] \
+        + [op.write(stateid, 20, UNSTABLE4, _text)] + [c.getattr(attrlist)] \
+        + [op.write(stateid, 30, UNSTABLE4, _text)] + [c.getattr(attrlist)]
+    res = c.compound(ops)
+    check(res)
+    chattr1 = res.resarray[1].obj_attributes[FATTR4_CHANGE]
+    chattr2 = res.resarray[3].obj_attributes[FATTR4_CHANGE]
+    chattr3 = res.resarray[5].obj_attributes[FATTR4_CHANGE]
+    chattr4 = res.resarray[7].obj_attributes[FATTR4_CHANGE]
+    if chattr1 == chattr2 or chattr2 == chattr3 or chattr3 == chattr4:
+        t.fail("consecutive WRITE's don't change change attribute")
+
+    ctime1 = res.resarray[1].obj_attributes[FATTR4_TIME_METADATA]
+    ctime2 = res.resarray[3].obj_attributes[FATTR4_TIME_METADATA]
+    ctime3 = res.resarray[5].obj_attributes[FATTR4_TIME_METADATA]
+    ctime4 = res.resarray[7].obj_attributes[FATTR4_TIME_METADATA]
+    if compareTimes(ctime1, ctime2) == 0 or compareTimes(ctime2, ctime3) == 0 or compareTimes(ctime3, ctime4) == 0:
+        t.pass_warn("consecutive WRITE's don't all change time_metadata")
+
+@ported40
+def testStolenStateid(t, env):
+    """WRITE with incorrect permissions and somebody else's stateid
+
+    FLAGS: write all ported40
+    XDEPEND: MKFILE
+    CODE: WRT19
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_file(t.word(), attrs={FATTR4_MODE: 0o600})
+    fh, stateid = c.confirm(t.word(), res)
+    # compat40 clients have no security attribute to swap.  Send the
+    # WRITE with the other credential instead.
+    cred = AuthSys().init_cred(uid=3912, gid=2422, name=b"whatever",
+                               stamp=0, gids=[])
+    ops = c.use_obj(fh) + [op.write(stateid, 0, FILE_SYNC4, _text)]
+    res = c.compound(ops, credinfo=cred)
+    # The 4.0 original also accepts NFS4ERR_PERM.  RFC 8881 section 15.2
+    # does not list it for WRITE, so only NFS4ERR_ACCESS is accepted here.
+    check(res, NFS4ERR_ACCESS, "WRITE with stolen stateid")
-- 
2.54.0 (Apple Git-157)

