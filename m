Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199698;
	b=NiQotYjL1Au7a36e6G1ueiApJ9dScwq0IaGXtSFJb6vFP6swczAMK11Zh6rzTy5dkmb/
	 XTJZYNJe3J/0pmG3WU1LyP+TNoZLI07fwuc8rFQSTpZH87HSAjB6GhpqnxiVAbcphL6Ms
	 4JRP3R8yDh9pGDGUGU+qG46MCulR/RbMU7n8YJG8uVRYA7ZPkFggzcmj258+NmPtNSbtO
	 flfmNzeHdjHCeBcfVg2Csonc/FnQxvmUbA8X22tjEr30eafM/gZNtivStY8olr75WqSgr
	 IToHdJ0pVCGk5eBaBY0c6ejtPDMAh9UI+zLffK1oyaB9waPvxUe90zpKzxGQaoOxpyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LhBs9vx/V8XoAVMggNp+hYaCnJBgOPusLHZGfCEEPVg=;
	b=kQO5VCQBw1Y3vX2avRhsC5zAcO52HDJ1TQyp6jK+/4Xctn7+X1+KpNL1t65Afcbr6lpR
	 dtNnBEGCQtdE0YECR7iIJT6yD6bnifjmphGNoR6bJIzbpcNJEdXOgh0baU9/l0ADZXEgK
	 dtJ+1/Nf0i2MihSNy7xNWPNOJF54Y/m6OZCxWDutXdnjqkSriey9l59F8VQ+GQi11Wc4D
	 nx9cGs8YqF4JkvIaAXPw8rQ9ua5aLNof7ybf7bUrqRJZRm8vc4H99Cs4OinnSrBg/VbDc
	 IF7adMQSiNPS9HiORyH1kvj1B32My1oheq1TE6nV1OFeLskScTLjI/nG8CmY0v3QSHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFxr7OOs;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DB7606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFxr7OOs
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so1314419c88.0
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199696; x=1797804496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LhBs9vx/V8XoAVMggNp+hYaCnJBgOPusLHZGfCEEPVg=;
        b=eFxr7OOsmpvd8eJTsQw+/nU/5ocYv/13xYgvNTn68IezHcGsc8hZyv4cNFxJ/kr3Hu
         9mtb6r8/kB479Vxw2bqraXjO60JRaJ4xTXSp6My3fozQbROa159FGLMWIOX4llmKtCjX
         kqiRK+ltquC4Chk/YJIuZJxXvfkCvs+mL/2KeLtSs+sQYLYWFSkgzAb7exCaAm+kcKrJ
         LgWC1G5VSBiIan3LvEZwbk0qfk0G4GMJKz3HLXWj87LjNUBWHHTNfvGN5M8kaG2fMIxE
         lHO6jE5x6HtX1clKzC4Jw7OYMIZ6jTjo8ykv/s9SF0l2/roj2iX7yhaUEooP7StyrdtL
         2NwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199696; x=1797804496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LhBs9vx/V8XoAVMggNp+hYaCnJBgOPusLHZGfCEEPVg=;
        b=lTJfQJZitPEZcICFxGLmtw7gYe8Fpb1AxUjrDh7nEitAHD79Jge7YdP/O6YEl0zDkj
         +YNX1YXE6d/rlDK3nujRuXTtMbrVG3Z6JVMpPisKvHqVPUwMLAZI3opXaIoLnZqxSyjY
         L6yFIAyNs+WKN+K99S7fHGIquWFeVnwPf68qU62T83XBOaCI3hMz7ndZS+wGY344/jHn
         FW0UnSsUdj5DJ2YXuGOuv0BEvgWVWQkQ3U4PcVNEKa/Ly2S6KjcOkBCSSOtT9+tB1wXi
         E0dUnA904EceCHjcBGmubVBmOcmWj7ZAj/XAukIfbZV4MVsUWcATaV/dHL3OMO1Kjb9X
         MrAw==
X-Gm-Message-State: APuU4Z/2rSOjCc9Oe1TyOnSDCQpW4Ym4mcQLhGBrFcPRx5yE/mblTcbX
	dqnMS+M4h00FcjORw3putPLiy2YU1hlKkbIGDqC2CMgMOdqci2C3R4Cj
X-Gm-Gg: AZFdTZevi2ZpBkq/KGmwf4rINhxAS+2a9kM1+0JAsyQ98is3CXgG9sVD457uIvyo1r2
	SF/QNGhWegh45EXiduknOhTNSd4ZDozp/dEGSaGAytc6ORUlc/VWVDhwamrHcX1Oivp76TnOK0T
	7th3nOAP/nvMVCnJTwbwf3fptrWhSd9VfHNKVqMqUowI8itcyn1sy2Gx9m27NM/RnGc9/d2Kp5d
	X4hw4YDyiUOGR2v73WrVVE+DWcsdE/gtWCfYJxBNCyUmpBE1lg+pDytbBf5GD7jEsTJQwkW1MnX
	u9jeMJBfRC0rB4mClrGnPSYhUFLmq986DPDPccHXapKdTl4LdiV1J4PBFcjp+YU2lSrrOLtp9A+
	/KIEKwukqFKP26NslXvYutfH0f8nsAhoJezUXpXBryeeKn2mmlTDzx+sIwhKGOLeYbMGhs+Bjzi
	H/GoKFL8N5I5ADYmMnNUQdLzUjOTY0Z6bLVY8SJ32RRD4fkskYAPwl+o79vqFJNuGAtGz1B55ES
	+l05qqPYStRhrwi3uV/29Ogf7Qku3qiEEsc8C4+m8CEtHCmyNPHONKZ1CI/K11qXysr2kdk9HWW
	/Qh+Xwa5nB3OghkPXie8n9LwDKRt0Nxtp+Gne+LXecvL2NmBF8RRvQiVXg4vKtd6C1e7ylSVaWp
	pf1QaEWTxyg6kV4EZUvFsSAC9cxkYL36TnVpVYiMWZoHug7Q7gB0WyfqYEnWRDQPfniot8cePc3
	sGMqgHIYeYZXHdRw==
X-Received: by 2002:a05:701b:42cc:20b0:152:9e88:daaa with SMTP id a92af1059eb24-1b621b8225dmr4111004c88.36.1797199695538;
        Sun, 13 Dec 2026 14:08:15 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:15 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 05/12] server41tests: port the namespace tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:30 +0800
Message-ID: <20261213220737.5175-6-evan.champion31@gmail.com>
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

Ports st_create.py, st_remove.py, st_link.py, st_readlink.py, st_readdir.py
and st_fslocations.py, enables st_lookup.py and ports the missing LOOKUP
tests. The 4.0 stubs that never ran are dropped.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/__init__.py       |   8 +-
 nfs4.1/server41tests/st_create.py      | 320 +++++++++++++
 nfs4.1/server41tests/st_fslocations.py | 253 ++++++++++
 nfs4.1/server41tests/st_link.py        | 279 +++++++++++
 nfs4.1/server41tests/st_lookup.py      | 638 ++++++++++++-------------
 nfs4.1/server41tests/st_readdir.py     | 316 ++++++++++++
 nfs4.1/server41tests/st_readlink.py    | 116 +++++
 nfs4.1/server41tests/st_remove.py      | 302 ++++++++++++
 8 files changed, 1896 insertions(+), 336 deletions(-)
 create mode 100644 nfs4.1/server41tests/st_create.py
 create mode 100644 nfs4.1/server41tests/st_fslocations.py
 create mode 100644 nfs4.1/server41tests/st_link.py
 create mode 100644 nfs4.1/server41tests/st_readdir.py
 create mode 100644 nfs4.1/server41tests/st_readlink.py
 create mode 100644 nfs4.1/server41tests/st_remove.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index db094d5..2401ee7 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -15,6 +15,12 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_nverify.py",
            "st_stateid.py",
            "st_setattr.py",
+           "st_fslocations.py",
+           "st_readdir.py",
+           "st_readlink.py",
+           "st_remove.py",
+           "st_link.py",
+           "st_create.py",
            "st_acl.py",
            "st_access.py",
            "st_restorefh.py",
@@ -28,7 +34,7 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_rename.py",
            "st_putfh.py",
            "st_reboot.py",
-##            "st_lookup.py",
+           "st_lookup.py",
            ##################
            "st_block.py",
 ##           "st_debug.py",
diff --git a/nfs4.1/server41tests/st_create.py b/nfs4.1/server41tests/st_create.py
new file mode 100644
index 0000000..0fdaa2f
--- /dev/null
+++ b/nfs4.1/server41tests/st_create.py
@@ -0,0 +1,320 @@
+# Tests ported from nfs4.0/servertests/st_create.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from xdrdef.nfs4_type import createtype4, specdata4
+from .environment import check
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+def getDefaultAttr(c):
+    attr = {}
+    #attr[FATTR4_OWNER] = c.security.get_owner()
+    #attr[FATTR4_OWNER_GROUP] = c.security.get_group()
+    attr[FATTR4_MODE] = 0o755
+    return attr
+
+def _test_create(t, env, type, name, **keywords):
+    c = env.c1
+    ops = c.go_home()
+    objtype = createtype4(type, **keywords)
+    ops += [op.create(objtype, t.word(), getDefaultAttr(c))]
+    res = c.compound(ops)
+    if res.status == NFS4ERR_BADTYPE:
+        t.fail_support("CREATE of a %s returns _BADTYPE" % name)
+    elif res.status == NFS4ERR_PERM:
+        t.fail_support("CREATE of a %s returns _PERM"% name)
+    check(res, msg="CREATE in empty dir")
+
+    # Try again, should get NFS4ERR_EXIST
+    res = c.compound(ops)
+    check(res, NFS4ERR_EXIST)
+
+def _test_notdir(t, env, devpath):
+    c = env.c1
+    res = c.create_obj(devpath + [t.word()])
+    check(res, NFS4ERR_NOTDIR)
+
+@ported40
+def testDir(t, env):
+    """CREATE a directory
+
+    FLAGS: create dir all ported40
+    CODE: MKDIR
+    """
+    _test_create(t, env, NF4DIR, b'directory')
+
+#FRED - test with existant vs nonexistant file
+#       (sec 14.2.25 says shouldn't matter)
+@ported40
+def testLink(t, env):
+    """CREATE a symbolic link
+
+    FLAGS: create symlink all ported40
+    CODE: MKLINK
+    """
+    _test_create(t, env, NF4LNK, 'link', **{'linkdata':b'/etc/X11'})
+
+@ported40
+def testBlock(t, env):
+    """CREATE a block device
+
+    FLAGS: create block all ported40
+    CODE: MKBLK
+    """
+    devdata = specdata4(1, 2)
+    _test_create(t, env, NF4BLK, 'block device', **{'devdata':devdata})
+
+@ported40
+def testChar(t, env):
+    """CREATE a character device
+
+    FLAGS: create char all ported40
+    CODE: MKCHAR
+    """
+    devdata = specdata4(1, 2)
+    _test_create(t, env, NF4CHR, 'char device', **{'devdata':devdata})
+
+@ported40
+def testSocket(t, env):
+    """CREATE a socket
+
+    FLAGS: create socket all ported40
+    CODE: MKSOCK
+    """
+    _test_create(t, env, NF4SOCK, 'socket')
+
+@ported40
+def testFIFO(t, env):
+    """CREATE a FIFO
+
+    FLAGS: create fifo all ported40
+    CODE: MKFIFO
+    """
+    _test_create(t, env, NF4FIFO, 'fifo')
+
+@ported40
+def testDirOffLink(t, env):
+    """CREATE a dir off a symbolic link
+
+    FLAGS: create symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: CR2
+    """
+    c = env.c1
+    res = c.create_obj(env.opts.uselink + [t.word()])
+    # RFC 8881 section 18.4.3 gives NOTDIR for a non-directory current
+    # filehandle.  The 4.0 original also accepted SYMLINK, which is not in
+    # the CREATE error list of section 15.2.
+    check(res, NFS4ERR_NOTDIR)
+
+@ported40
+def testDirOffBlock(t, env):
+    """CREATE dir off a block device
+
+    FLAGS: create block all ported40
+    XDEPEND: LOOKBLK
+    CODE: CR3
+    """
+    _test_notdir(t, env, env.opts.useblock)
+
+@ported40
+def testDirOffChar(t, env):
+    """CREATE dir off a character device
+
+    FLAGS: create char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: CR4
+    """
+    _test_notdir(t, env, env.opts.usechar)
+
+@ported40
+def testDirOffSocket(t, env):
+    """CREATE dir off a socket
+
+    FLAGS: create socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: CR5
+    """
+    _test_notdir(t, env, env.opts.usesocket)
+
+@ported40
+def testDirOffFIFO(t, env):
+    """CREATE dir off a FIFO
+
+    FLAGS: create fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: CR6
+    """
+    _test_notdir(t, env, env.opts.usefifo)
+
+@ported40
+def testDirOffFile(t, env):
+    """Create dir off a file
+
+    FLAGS: create file all ported40
+    XDEPEND: LOOKFILE
+    CODE: CR7
+    """
+    _test_notdir(t, env, env.opts.usefile)
+
+@ported40
+def testNoFh(t, env):
+    """CREATE should fail with NFS4ERR_NOFILEHANDLE if no (cfh)
+
+    FLAGS: create emptyfh all ported40
+    XDEPEND:
+    CODE: CR8
+    """
+    c = env.c1
+    objtype = createtype4(NF4DIR)
+    ops = [op.create(objtype, t.word(), getDefaultAttr(c))]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOFILEHANDLE, "CREATE with no <cfh>")
+
+@ported40
+def testZeroLength(t, env):
+    """CREATE with zero length name should return NFS4ERR_INVAL
+
+    FLAGS: create all ported40
+    CODE: CR9
+    """
+    c = env.c1
+    res = c.create_obj(c.homedir + [b''])
+    check(res, NFS4ERR_INVAL, "CREATE with zero-length name")
+
+@ported40
+def testZeroLengthForLNK(t, env):
+    """CREATE with zero length name should return NFS4ERR_INVAL
+
+    FLAGS: create symlink all ported40
+    CODE: CR9a
+    """
+    c = env.c1
+    ops = c.go_home()
+    objtype = createtype4(NF4LNK, **{'linkdata':b''})
+    ops += [op.create(objtype, t.word(), getDefaultAttr(c))]
+    res = c.compound(ops)
+    # The 4.0 original also accepted NOENT, which is not in the CREATE
+    # error list of RFC 8881 section 15.2.
+    check(res, NFS4ERR_INVAL, "CREATE with zero-length name for SYMLINK")
+
+@ported40
+def testRegularFile(t, env):
+    """CREATE should fail with NFS4ERR_BADTYPE for regular files
+
+    (see p245 of RPC 3530)
+
+    FLAGS: create all ported40
+    CODE: CR10
+    """
+    c = env.c1
+    res = c.create_obj(c.homedir + [t.word()], NF4REG)
+    check(res, NFS4ERR_BADTYPE, "CREATE with a regular file")
+
+@ported40
+def testInvalidAttrmask(t, env):
+    """CREATE should fail with NFS4ERR_INVAL on invalid attrmask
+
+    Comments: We are using a read-only attribute on CREATE, which
+    should return NFS4ERR_INVAL.
+
+    FLAGS: create all ported40
+    CODE: CR11
+    """
+    c = env.c1
+    res = c.create_obj(c.homedir + [t.word()], attrs={FATTR4_LINK_SUPPORT: TRUE})
+    check(res, NFS4ERR_INVAL, "Using read-only attr in CREATE")
+
+@ported40
+def testUnsupportedAttributes(t, env):
+    """CREATE should fail with NFS4ERR_ATTRNOTSUPP on unsupported attrs
+
+    FLAGS: create all ported40
+    XDEPEND: LOOKDIR
+    CODE: CR12
+    """
+    c = env.c1
+    supported = c.supportedAttrs(env.opts.usedir)
+    count = 0
+    for attr in env.attr_info:
+        if attr.writable and not supported & attr.mask:
+            count += 1
+            attrs = {attr.bitnum : attr.sample}
+            res = c.create_obj(c.homedir + [t.word()], attrs=attrs)
+            if env.opts.minorversion < 2 and \
+               attr.bitnum > FATTR4_FS_CHARSET_CAP:
+                # An NFSv4.2 attribute sent with minor version 1.  RFC 8178
+                # section 8.2: "When an attribute is used that is not known
+                # in the specified minor version, NFS4ERR_INVAL (as opposed
+                # to NFS4ERR_ATTRNOTSUPP) should be returned."
+                check(res, NFS4ERR_INVAL, warnlist=[NFS4ERR_ATTRNOTSUPP],
+                      msg="CREATE with attr %s, which minor version 1 "
+                      "does not define" % attr.name)
+                continue
+            check(res, NFS4ERR_ATTRNOTSUPP,
+                      "Using unsupported attr %s in CREATE" % attr.name)
+    if count==0:
+        t.pass_warn("There were no unsupported writable attributes, "
+                    "nothing tested")
+
+@ported40
+def testDots(t, env):
+    """CREATE with . or .. should succeed or return NFS4ERR_BADNAME
+
+    FLAGS: create dots all ported40
+    CODE: CR13
+    """
+    c = env.c1
+    # RFC 8881 section 18.4.3 does not say what CREATE does with '.' or
+    # '..'.  pynfs takes the strictest reading and accepts only OK or
+    # BADNAME, so EXIST fails.
+    res = c.create_obj(c.homedir + [b'.'])
+    check(res, [NFS4_OK, NFS4ERR_BADNAME],
+                  "Trying to CREATE a dir named '.'")
+    res2 = c.create_obj(c.homedir + [b'..'])
+    check(res2, [NFS4_OK, NFS4ERR_BADNAME],
+                  "Trying to CREATE a dir named '..'")
+    if res.status == NFS4_OK or res2.status == NFS4_OK:
+        t.pass_warn("Allowed creation of dir named '.' or '..'")
+
+@ported40
+def testSlash(t, env):
+    """CREATE with "/" in filename should return OK or _BADNAME or _BADCHAR
+
+    Make sure / in file names are not treated as directory
+    separator. Servers supporting "/" in file names should return
+    NFS4_OK. Others should return NFS4ERR_BADNAME or NFS4ERR_BADCHAR.
+    NFS4ERR_EXIST should not be returned.
+
+    FLAGS: create all ported40
+    XDEPEND: MKDIR
+    CODE: CR14
+    """
+    # Setup
+    c = env.c1
+    res = c.create_obj(c.homedir + [t.word()])
+    check(res)
+    res = c.create_obj(c.homedir + [t.word(), b'foo'])
+    check(res)
+    # Test
+    # RFC 8881 section 14.2 only says a server SHOULD reject a component
+    # with an illegal character.  pynfs takes the strictest reading and
+    # fails on any status except OK, BADNAME or BADCHAR.
+    res = c.create_obj(c.homedir + [t.word() + b'/foo'])
+    if res.status == NFS4_OK:
+        t.pass_warn("Allowed creation of dir named '%s/foo'" % t.word())
+    check(res, [NFS4ERR_BADNAME, NFS4ERR_BADCHAR],
+                  "Creation of dir named '%s/foo'" % t.word())
+
+@ported40
+def testLongName(t, env):
+    """CREATE should fail with NFS4ERR_NAMETOOLONG with long filenames
+
+    FLAGS: create longname all ported40
+    CODE: CR15
+    """
+    c = env.c1
+    res = c.create_obj(c.homedir + [env.longname])
+    check(res, NFS4ERR_NAMETOOLONG, "CREATE with very long component")
diff --git a/nfs4.1/server41tests/st_fslocations.py b/nfs4.1/server41tests/st_fslocations.py
new file mode 100644
index 0000000..c8151bc
--- /dev/null
+++ b/nfs4.1/server41tests/st_fslocations.py
@@ -0,0 +1,253 @@
+# Tests ported from nfs4.0/servertests/st_fslocations.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from nfs4lib import list2bitmap
+from .environment import check
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+@ported40
+def testReference(t, env):
+    """FSLOCATION test of referral node
+
+    This assumes option --usespecial was set to point to correct path
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC1
+    """
+    c = env.c1
+    path = env.opts.usespecial
+    ops = [op.putrootfh(), op.getfh()]
+    for comp in path:
+        ops += [op.lookup(comp), op.getfh()]
+    res = c.compound(ops)
+    check(res, NFS4ERR_MOVED, "GETFH of path indicated by --usespecial")
+    locs = c.do_getattr(FATTR4_FS_LOCATIONS, path)
+    print("After NFS4ERR_MOVED, GETATTR(fs_locations) = %s" % locs)
+
+@ported40
+def testReference2(t, env):
+    """FSLOCATION test of referral node
+
+    This assumes option --usespecial was set to point to correct path
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC2
+    """
+    c = env.c1
+    path = env.opts.usespecial
+    locs = c.do_getattr(FATTR4_FS_LOCATIONS, path)
+    print("After NFS4ERR_MOVED, GETATTR(fs_locations) = %s" % locs)
+
+@ported40
+def testReference3(t, env):
+    """FSLOCATION test of referral node
+
+    This assumes option --usespecial was set to point to correct path
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC3
+    """
+    c = env.c1
+    path = env.opts.usespecial
+    locs = c.do_getattr(FATTR4_FS_LOCATIONS, c.homedir)
+    print("After NFS4ERR_MOVED, GETATTR(fs_locations) = %s" % locs)
+
+@ported40
+def testAttr1a(t, env):
+    """GETATTR with attributes should return _MOVED
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC4a
+    """
+    c = env.c1
+    path = env.opts.usespecial
+    attrlist = [FATTR4_SIZE, FATTR4_FILEHANDLE, FATTR4_FSID]
+    ops = c.use_obj(path)
+    ops += [c.getattr(attrlist)]
+    res = c.compound(ops)
+    check(res, NFS4ERR_MOVED, "GETATTR w/o FSLOC or RDATTR_ERROR")
+
+@ported40
+def testAttr1b(t, env):
+    """READDIR with attributes should return _MOVED
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC4b
+    """
+    c = env.c1
+    c.init_connection()
+    path = env.opts.usespecial[:-1]
+    attrlist = [FATTR4_SIZE, FATTR4_FILEHANDLE, FATTR4_FSID]
+    ops = c.use_obj(path)
+    ops += [op.readdir(0, b'', 4096, 4096, list2bitmap(attrlist))]
+    res = c.compound(ops)
+    check(res, NFS4ERR_MOVED, "READDIR w/o FSLOC or RDATTR_ERROR")
+
+@ported40
+def testAttr2a(t, env):
+    """GETATTR with no FSLOC but with RDATTR_ERROR should return _MOVED
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC5a
+    """
+    c = env.c1
+    path = env.opts.usespecial
+    attrlist = [FATTR4_SIZE, FATTR4_FILEHANDLE, FATTR4_RDATTR_ERROR, FATTR4_FSID]
+    ops = c.use_obj(path)
+    ops += [c.getattr(attrlist)]
+    res = c.compound(ops)
+    check(res, NFS4ERR_MOVED, "GETATTR w/o FSLOC but with RDATTR_ERROR")
+
+@ported40
+def testAttr2b(t, env):
+    """READDIR with no FSLOC but with RDATTR_ERROR should put _MOVED in
+    _RDATTR_ERROR and return what it can
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC5b
+    """
+    c = env.c1
+    c.init_connection()
+    path = env.opts.usespecial[:-1]
+    attrlist = [FATTR4_SIZE, FATTR4_FILEHANDLE, FATTR4_RDATTR_ERROR, FATTR4_FSID]
+    entries = c.do_readdir(path, attr_request=attrlist)
+    # pynfs takes the strictest reading of the attribute counts below.  RFC
+    # 8881 section 11.4 says other attributes SHOULD NOT be made available.
+    moved = [e for e in entries if e.attrdict.get(FATTR4_RDATTR_ERROR) == NFS4ERR_MOVED]
+    print("RDATTR==MOVED for:", [e.name for e in moved])
+    for e in moved:
+        if len(e.attrdict) != 2:
+            print(e.attrdict)
+            t.fail("Expected 2 attrs returned for file %s, got %i" % (e.name, len(e.attrdict)))
+
+@ported40
+def testAttr3a(t, env):
+    """GETATTR with restricted attrs but no FSLOC should return _MOVED
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC6a
+    """
+    c = env.c1
+    path = env.opts.usespecial
+    attrlist = [FATTR4_RDATTR_ERROR, FATTR4_FSID, FATTR4_MOUNTED_ON_FILEID]
+    ops = c.use_obj(path)
+    ops += [c.getattr(attrlist)]
+    res = c.compound(ops)
+    # The 4.0 original expects NFS4_OK here.  RFC 8881 section 11.4.1 says
+    # GETATTR returns NFS4ERR_MOVED on an absent file system unless
+    # fs_locations, fs_locations_info, or fs_status is requested.  RFC 7530
+    # section 8.3.1 says the same for fs_locations.
+    check(res, NFS4ERR_MOVED, "GETATTR w/o FSLOC but only restricted attrs")
+
+@ported40
+def testAttr3b(t, env):
+    """READDIR with restricted attrs but no FSLOC should work
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC6b
+    """
+    c = env.c1
+    c.init_connection()
+    path = env.opts.usespecial[:-1]
+    attrlist = [FATTR4_RDATTR_ERROR, FATTR4_FSID, FATTR4_MOUNTED_ON_FILEID]
+    entries = c.do_readdir(path, attr_request=attrlist)
+    moved = [e for e in entries if e.name == env.opts.usespecial[-1]]
+    if not moved:
+        t.fail("READDIR did not return %s" % env.opts.usespecial[-1])
+    moved = moved[0]
+    # pynfs takes the strictest reading of the attribute count.  RFC 8881
+    # section 11.4 says other attributes SHOULD NOT be made available.
+    if len(moved.attrdict) != 3:
+        print(moved.attrdict)
+        t.fail("Expected 3 attrs returned for file %s, got %i" % (moved.name, len(moved.attrdict)))
+
+@ported40
+def testAttr4a(t, env):
+    """GETATTR with FSLOC and RDATTR_ERROR should return what can
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC7a
+    """
+    c = env.c1
+    path = env.opts.usespecial
+    attrlist = [FATTR4_SIZE, FATTR4_FILEHANDLE, FATTR4_RDATTR_ERROR, FATTR4_FSID, FATTR4_FS_LOCATIONS]
+    d = c.do_getattrdict(path, attrlist)
+    print(d)
+    # pynfs takes the strictest reading of the attribute count.  RFC 8881
+    # section 11.4 says other attributes SHOULD NOT be made available.
+    if len(d) != 3:
+        t.fail("Expected 3 attrs returned, got %i" % len(d))
+
+@ported40
+def testAttr4b(t, env):
+    """READDIR with FSLOC and RDATTR_ERROR should not put _MOVED in
+    _RDATTR_ERROR and return what it can
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC7b
+    """
+    c = env.c1
+    c.init_connection()
+    path = env.opts.usespecial[:-1]
+    attrlist = [FATTR4_SIZE, FATTR4_FILEHANDLE, FATTR4_RDATTR_ERROR, FATTR4_FSID, FATTR4_FS_LOCATIONS]
+    entries = c.do_readdir(path, attr_request=attrlist)
+    # The 4.0 original looks for entries with rdattr_error set to
+    # NFS4ERR_MOVED, but RFC 8881 section 11.4.2 says that when fs_locations
+    # is requested no NFS4ERR_MOVED is returned, even if rdattr_error is
+    # requested.  So check that no entry has it, and check the absent entry.
+    moved = [e for e in entries if e.attrdict.get(FATTR4_RDATTR_ERROR) == NFS4ERR_MOVED]
+    if moved:
+        t.fail("RDATTR==MOVED for %s although FS_LOCATIONS was requested" %
+               [e.name for e in moved])
+    absent = [e for e in entries if e.name == env.opts.usespecial[-1]]
+    if not absent:
+        t.fail("READDIR did not return %s" % env.opts.usespecial[-1])
+    absent = absent[0]
+    # pynfs takes the strictest reading of the attribute count.  RFC 8881
+    # section 11.4 says other attributes SHOULD NOT be made available.
+    if len(absent.attrdict) != 3:
+        print(absent.attrdict)
+        t.fail("Expected 3 attrs returned for file %s, got %i" % (absent.name, len(absent.attrdict)))
+
+@ported40
+def testAttr5a(t, env):
+    """GETATTR with FSLOC but no RDATTR_ERROR should return what can
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC8a
+    """
+    c = env.c1
+    path = env.opts.usespecial
+    attrlist = [FATTR4_SIZE, FATTR4_FILEHANDLE, FATTR4_FSID, FATTR4_FS_LOCATIONS]
+    d = c.do_getattrdict(path, attrlist)
+    print(d)
+    # pynfs takes the strictest reading of the attribute count.  RFC 8881
+    # section 11.4 says other attributes SHOULD NOT be made available.
+    if len(d) != 2:
+        t.fail("Expected 2 attrs returned, got %i" % len(d))
+
+@ported40
+def testAttr5b(t, env):
+    """READDIR with FSLOC but no RDATTR_ERROR should put _MOVED in
+    _RDATTR_ERROR and return what it can
+
+    FLAGS: fslocations ported40
+    CODE: FSLOC8b
+    """
+    c = env.c1
+    c.init_connection()
+    path = env.opts.usespecial[:-1]
+    attrlist = [FATTR4_SIZE, FATTR4_FILEHANDLE, FATTR4_FSID, FATTR4_FS_LOCATIONS]
+    entries = c.do_readdir(path, attr_request=attrlist)
+    moved = [e for e in entries if e.name == env.opts.usespecial[-1]]
+    if not moved:
+        t.fail("READDIR did not return %s" % env.opts.usespecial[-1])
+    moved = moved[0]
+    # pynfs takes the strictest reading of the attribute count.  RFC 8881
+    # section 11.4 says other attributes SHOULD NOT be made available.
+    if len(moved.attrdict) != 2:
+        print(moved.attrdict)
+        t.fail("Expected 2 attrs returned for file %s, got %i" % (moved.name, len(moved.attrdict)))
diff --git a/nfs4.1/server41tests/st_link.py b/nfs4.1/server41tests/st_link.py
new file mode 100644
index 0000000..ba4928b
--- /dev/null
+++ b/nfs4.1/server41tests/st_link.py
@@ -0,0 +1,279 @@
+# Tests ported from nfs4.0/servertests/st_link.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check, get_invalid_utf8strings
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+def _basictest(t, c, path, error=NFS4_OK):
+    """Link to path, and make sure FATTR4_NUMLINKS increases by one"""
+    d = c.do_getattrdict(path, [FATTR4_NUMLINKS])
+    if d:
+        oldcount = d[FATTR4_NUMLINKS]
+    res = c.link(path, c.homedir + [t.word()])
+    check(res, error,
+          "Creating hard link %s to /%s" % (t.word(), b'/'.join(path)))
+    if d and res.status==NFS4_OK:
+        newcount = c.do_getattrdict(path, [FATTR4_NUMLINKS])[FATTR4_NUMLINKS]
+        if newcount - 1 != oldcount:
+            t.fail("Numlinks went from %i to %i" % (oldcount, newcount))
+
+# Any code that uses hard links must depend on this test
+@ported40
+def testSupported(t, env):
+    """LINK test for support
+
+    FLAGS: link all ported40
+    CODE: LINKS
+    """
+    c = env.c1
+    d = c.do_getattrdict(c.homedir, [FATTR4_LINK_SUPPORT])
+    if not d[FATTR4_LINK_SUPPORT]:
+        t.fail_support("Hard links not supported")
+
+
+@ported40
+def testFile(t, env):
+    """LINK a regular file
+
+    FLAGS: link file all ported40
+    XDEPEND: LINKS LOOKFILE
+    CODE: LINK1r
+    """
+    _basictest(t, env.c1, env.opts.usefile)
+
+@ported40
+def testDir(t, env):
+    """LINK a dir
+
+    FLAGS: link dir all ported40
+    XDEPEND: LINKS LOOKDIR
+    CODE: LINK1d
+    """
+    _basictest(t, env.c1, env.opts.usedir, NFS4ERR_ISDIR)
+
+@ported40
+def testFifo(t, env):
+    """LINK a fifo
+
+    FLAGS: link fifo all ported40
+    XDEPEND: LINKS LOOKFIFO
+    CODE: LINK1f
+    """
+    _basictest(t, env.c1, env.opts.usefifo)
+
+@ported40
+def testLink(t, env):
+    """LINK a symlink
+
+    FLAGS: link symlink all ported40
+    XDEPEND: LINKS LOOKLINK
+    CODE: LINK1a
+    """
+    # RFC 8881 section 18.9.3 does not say whether a symlink can be a
+    # LINK source.  pynfs takes the strictest reading and requires OK.
+    _basictest(t, env.c1, env.opts.uselink)
+
+@ported40
+def testBlock(t, env):
+    """LINK a block device
+
+    FLAGS: link block all ported40
+    XDEPEND: LINKS LOOKBLK
+    CODE: LINK1b
+    """
+    _basictest(t, env.c1, env.opts.useblock)
+
+@ported40
+def testChar(t, env):
+    """LINK a character device
+
+    FLAGS: link char all ported40
+    XDEPEND: LINKS LOOKCHAR
+    CODE: LINK1c
+    """
+    _basictest(t, env.c1, env.opts.usechar)
+
+@ported40
+def testSocket(t, env):
+    """LINK a socket
+
+    FLAGS: link socket all ported40
+    XDEPEND: LINKS LOOKSOCK
+    CODE: LINK1s
+    """
+    _basictest(t, env.c1, env.opts.usesocket)
+
+@ported40
+def testNoSfh(t, env):
+    """LINK should fail with NFS4ERR_NOFILEHANDLE if no (sfh)
+
+    FLAGS: link emptyfh all ported40
+    XDEPEND: LINKS
+    CODE: LINK2
+    """
+    c = env.c1
+    ops = c.go_home()
+    ops += [op.link(t.word())]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOFILEHANDLE, "LINK with no <sfh>")
+
+@ported40
+def testNoCfh(t, env):
+    """LINK should fail with NFS4ERR_NOFILEHANDLE if no (cfh)
+
+    FLAGS: link emptyfh all ported40
+    XDEPEND: LINKS
+    CODE: LINK3
+    """
+    c = env.c1
+    ops = [op.link(t.word())]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOFILEHANDLE, "LINK with no <cfh>")
+
+@ported40
+def testCfhFile(t, env):
+    """LINK should fail with NFS4ERR_NOTDIR if cfh is not dir
+
+    FLAGS: link file all ported40
+    XDEPEND: LINKS LOOKFILE
+    CODE: LINK4r
+    """
+    res = env.c1.link(env.opts.usefile, env.opts.usefile + [t.word()])
+    check(res, NFS4ERR_NOTDIR, "LINK with <cfh> not a directory")
+
+@ported40
+def testCfhFifo(t, env):
+    """LINK should fail with NFS4ERR_NOTDIR if cfh is not dir
+
+    FLAGS: link fifo all ported40
+    XDEPEND: LINKS LOOKFILE LOOKFIFO
+    CODE: LINK4f
+    """
+    res = env.c1.link(env.opts.usefile, env.opts.usefifo + [t.word()])
+    check(res, NFS4ERR_NOTDIR, "LINK with <cfh> not a directory")
+
+@ported40
+def testCfhLink(t, env):
+    """LINK should fail with NFS4ERR_NOTDIR if cfh is not dir
+
+    FLAGS: link symlink all ported40
+    XDEPEND: LINKS LOOKFILE LOOKLINK
+    CODE: LINK4a
+    """
+    res = env.c1.link(env.opts.usefile, env.opts.uselink + [t.word()])
+    check(res, [NFS4ERR_NOTDIR, NFS4ERR_SYMLINK],
+                "LINK with <cfh> not a directory")
+
+@ported40
+def testCfhBlock(t, env):
+    """LINK should fail with NFS4ERR_NOTDIR if cfh is not dir
+
+    FLAGS: link block all ported40
+    XDEPEND: LINKS LOOKFILE LOOKBLK
+    CODE: LINK4b
+    """
+    res = env.c1.link(env.opts.usefile, env.opts.useblock + [t.word()])
+    check(res, NFS4ERR_NOTDIR, "LINK with <cfh> not a directory")
+
+@ported40
+def testCfhChar(t, env):
+    """LINK should fail with NFS4ERR_NOTDIR if cfh is not dir
+
+    FLAGS: link char all ported40
+    XDEPEND: LINKS LOOKFILE LOOKCHAR
+    CODE: LINK4c
+    """
+    res = env.c1.link(env.opts.usefile, env.opts.usechar + [t.word()])
+    check(res, NFS4ERR_NOTDIR, "LINK with <cfh> not a directory")
+
+@ported40
+def testCfhSocket(t, env):
+    """LINK should fail with NFS4ERR_NOTDIR if cfh is not dir
+
+    FLAGS: link socket all ported40
+    XDEPEND: LINKS LOOKFILE LOOKSOCK
+    CODE: LINK4s
+    """
+    res = env.c1.link(env.opts.usefile, env.opts.usesocket + [t.word()])
+    check(res, NFS4ERR_NOTDIR, "LINK with <cfh> not a directory")
+
+@ported40
+def testExists(t, env):
+    """LINK should fail with NFS4ERR_EXIST if file exists
+
+    FLAGS: link all ported40
+    XDEPEND: LINKS LOOKFILE
+    CODE: LINK5
+    """
+    c = env.c1
+    res = c.link(env.opts.usefile, c.homedir + [t.word()])
+    check(res, msg="Creating hardlink %s" % t.word())
+    res = c.link(env.opts.usefile, c.homedir + [t.word()])
+    check(res, NFS4ERR_EXIST, "LINK target already exists")
+
+@ported40
+def testZeroLenName(t, env):
+    """LINK with zero length name should return NFS4ERR_INVAL
+
+    FLAGS: link all ported40
+    XDEPEND: LINKS LOOKFILE
+    CODE: LINK6
+    """
+    c = env.c1
+    res = c.link(env.opts.usefile, c.homedir + [b''])
+    check(res, NFS4ERR_INVAL, "LINK with zero length name")
+
+@ported40
+def testLongName(t, env):
+    """LINK should fail with NFS4ERR_NAMETOOLONG with long filename
+
+    FLAGS: link longname all ported40
+    XDEPEND: LINKS LOOKFILE
+    CODE: LINK7
+    """
+    c = env.c1
+    res = c.link(env.opts.usefile, c.homedir + [env.longname])
+    check(res, NFS4ERR_NAMETOOLONG, "LINK with very long name")
+
+@ported40
+def testInvalidUtf8(t, env):
+    """LINK with bad UTF-8 name strings should return NFS4ERR_INVAL
+
+    FLAGS: link utf8 ganesha ported40
+    XDEPEND: LINKS LOOKFILE MKDIR
+    CODE: LINK8
+    """
+    c = env.c1
+    res = c.create_obj(c.homedir + [t.word()])
+    check(res)
+    for name in get_invalid_utf8strings():
+        res = c.link(env.opts.usefile, c.homedir + [t.word(), name])
+        check(res, NFS4ERR_INVAL,
+              "LINK with invalid utf8 name %s/%s" % (t.word(), repr(name)[1:-1]))
+
+@ported40
+def testDots(t, env):
+    """LINK with . or .. should succeed or return NFSERR_BADNAME
+
+    FLAGS: link dots all ported40
+    XDEPEND: LINKS LOOKFILE MKDIR
+    CODE: LINK9
+    """
+    c = env.c1
+    dir = c.homedir + [t.word()]
+    res = c.create_obj(dir)
+    check(res)
+    # RFC 8881 section 18.9.3 does not say what LINK does with '.' or
+    # '..'.  pynfs takes the strictest reading and accepts only OK or
+    # BADNAME, so EXIST fails.
+    res1 = c.link(env.opts.usefile, dir + [b'.'])
+    check(res1, [NFS4_OK, NFS4ERR_BADNAME],
+                  "Trying to make a hardlink named '.'")
+    res2 = c.link(env.opts.usefile, dir + [b'..'])
+    check(res2, [NFS4_OK, NFS4ERR_BADNAME],
+                  "Trying to make a hardlink named '..'")
+    if res1.status == NFS4_OK or res2.status == NFS4_OK:
+        t.pass_warn("Allowed creation of hardlink named '.' or '..'")
diff --git a/nfs4.1/server41tests/st_lookup.py b/nfs4.1/server41tests/st_lookup.py
index c46e7d2..df6fd9f 100644
--- a/nfs4.1/server41tests/st_lookup.py
+++ b/nfs4.1/server41tests/st_lookup.py
@@ -1,6 +1,9 @@
 from xdrdef.nfs4_const import *
-from .environment import check, fail
+from .environment import check, fail, get_invalid_utf8strings
+import rpc.rpc as rpc
 import nfs_ops
+from nfs4lib import FancyNFS4Packer
+from .compat40 import ported40
 op = nfs_ops.NFS4ops()
 
 def testHome(t, env):
@@ -46,7 +49,7 @@ def testZeroLength(t, env):
     """
     c1 = env.c1.new_client(env.testname(t))
     sess1 = c1.create_session()
-    res = sess1.compound([op.putrootfh(), op.lookup('')])
+    res = sess1.compound([op.putrootfh(), op.lookup(b'')])
     check(res, NFS4ERR_INVAL, "LOOKUP with no zero-length component")
 
 def testLongName(t, env):
@@ -57,343 +60,308 @@ def testLongName(t, env):
     """
     c1 = env.c1.new_client(env.testname(t))
     sess1 = c1.create_session()
-    res = sess1.compound([op.putrootfh(), op.lookup('abc' * 512)])
+    res = sess1.compound([op.putrootfh(), op.lookup(b'abc' * 512)])
     check(res, NFS4ERR_NAMETOOLONG, "LOOKUP with very long component")
     # STUB - if get NOENT, check fattr4_maxname
     # NOTE there is NO limit on component4 length
 
 ##############################################################
-if 0:
-    from .environment import check, get_invalid_utf8strings
-
-    def testDir(t, env):
-        """LOOKUP testtree dir
-
-        FLAGS: lookup testtree dir all
-        CODE: LOOKDIR
-        """
-        c = env.c1
-        path = env.opts.usedir
-        res = c.compound(c.use_obj(path))
-        check(res, msg="LOOKUP of /%s"%'/'.join(path))
-
-    def testFile(t, env):
-        """LOOKUP testtree file
-
-        FLAGS: lookup testtree file all
-        CODE: LOOKFILE
-        """
-        c = env.c1
-        path = env.opts.usefile
-        res = c.compound(c.use_obj(path))
-        check(res, msg="LOOKUP of /%s"%'/'.join(path))
-
-    def testLink(t, env):
-        """LOOKUP testtree symlink
-
-        FLAGS: lookup testtree symlink all
-        CODE: LOOKLINK
-        """
-        c = env.c1
-        path = env.opts.uselink
-        res = c.compound(c.use_obj(path))
-        check(res, msg="LOOKUP of /%s"%'/'.join(path))
-
-    def testBlock(t, env):
-        """LOOKUP testtree block device
-
-        FLAGS: lookup testtree block all
-        CODE: LOOKBLK
-        """
-        c = env.c1
-        path = env.opts.useblock
-        res = c.compound(c.use_obj(path))
-        check(res, msg="LOOKUP of /%s"%'/'.join(path))
-
-    def testChar(t, env):
-        """LOOKUP testtree character device
-
-        FLAGS: lookup testtree char all
-        CODE: LOOKCHAR
-        """
-        c = env.c1
-        path = env.opts.usechar
-        res = c.compound(c.use_obj(path))
-        check(res, msg="LOOKUP of /%s"%'/'.join(path))
-
-    def testSocket(t, env):
-        """LOOKUP testtree socket
-
-        FLAGS: lookup testtree socket all
-        CODE: LOOKSOCK
-        """
-        c = env.c1
-        path = env.opts.usesocket
-        res = c.compound(c.use_obj(path))
-        check(res, msg="LOOKUP of /%s"%'/'.join(path))
-
-    def testFifo(t, env):
-        """LOOKUP testtree fifo
-
-        FLAGS: lookup testtree fifo all
-        CODE: LOOKFIFO
-        """
-        c = env.c1
-        path = env.opts.usefifo
-        res = c.compound(c.use_obj(path))
-        check(res, msg="LOOKUP of /%s"%'/'.join(path))
-
-    def testNoFh(t, env):
-        """LOOKUP should fail with NFS4ERR_NOFILEHANDLE if no (cfh)
-
-        FLAGS: lookup emptyfh all
-        CODE: LOOK1
-        """
-        c = env.c1
-        ops = [c.lookup_op('foo')]
-        res = c.compound(ops)
-        check(res, NFS4ERR_NOFILEHANDLE, "LOOKUP with no <cfh>")
-
-    def testNonExistent(t, env):
-        """LOOKUP with non-existent components should return NFS4ERR_NOENT
-
-        FLAGS: lookup all
-        CODE: LOOK2
-        """
-        c = env.c1
-        ops = c.go_home()
-        ops += [c.lookup_op(t.code)]
-        res = c.compound(ops)
-        check(res, NFS4ERR_NOENT,
-              "LOOKUP with non-existant component '%s'" % t.code)
-
-    def testZeroLength(t, env):
-        """LOOKUP with zero length name should return NFS4ERR_INVAL
-
-        FLAGS: lookup all
-        CODE: LOOK3
-        """
-        c = env.c1
-        ops = [c.putrootfh_op(), c.lookup_op('')]
-        res = c.compound(ops)
-        check(res, NFS4ERR_INVAL, "LOOKUP with no zero-length component")
-
-    def testLongName(t, env):
-        """LOOKUP should fail with NFS4ERR_NAMETOOLONG with long filenames
-
-        FLAGS: lookup longname all
-        CODE: LOOK4
-        """
-        c = env.c1
-        ops = [c.putrootfh_op(), c.lookup_op(env.longname)]
-        res = c.compound(ops)
-        check(res, NFS4ERR_NAMETOOLONG, "LOOKUP with very long component")
-
-    def testFileNotDir(t, env):
-        """LOOKUP with file for cfh should give NFS4ERR_NOTDIR
-
-        FLAGS: lookup file all
-        DEPEND: LOOKFILE
-        CODE: LOOK5r
-        """
-        c = env.c1
-        path = env.opts.usefile + ['foo']
-        res = c.compound(c.use_obj(path))
-        check(res, NFS4ERR_NOTDIR, "LOOKUP using file for cfh")
-
-    def testBlockNotDir(t, env):
-        """LOOKUP with block device for cfh should give NFS4ERR_NOTDIR
-
-        FLAGS: lookup block all
-        DEPEND: LOOKBLK
-        CODE: LOOK5b
-        """
-        c = env.c1
-        path = env.opts.useblock + ['foo']
-        res = c.compound(c.use_obj(path))
-        check(res, NFS4ERR_NOTDIR, "LOOKUP using block device for cfh")
-
-    def testCharNotDir(t, env):
-        """LOOKUP with character device for cfh should give NFS4ERR_NOTDIR
-
-        FLAGS: lookup char all
-        DEPEND: LOOKCHAR
-        CODE: LOOK5c
-        """
-        c = env.c1
-        path = env.opts.usechar + ['foo']
-        res = c.compound(c.use_obj(path))        # STUB - if get NOENT, check fattr4_maxname
-        # NOTE there is NO limit on component4 length
-
-        check(res, NFS4ERR_NOTDIR, "LOOKUP using character device for cfh")
-
-    def testSocketNotDir(t, env):
-        """LOOKUP with socket for cfh should give NFS4ERR_NOTDIR
-
-        FLAGS: lookup socket all
-        DEPEND: LOOKSOCK
-        CODE: LOOK5s
-        """
-        c = env.c1
-        path = env.opts.usesocket + ['foo']
-        res = c.compound(c.use_obj(path))
-        check(res, NFS4ERR_NOTDIR, "LOOKUP using socket for cfh")
-
-    def testSymlinkNotDir(t, env):
-        """LOOKUP with symlink for cfh should give NFS4ERR_SYMLINK
-
-        FLAGS: lookup symlink all
-        DEPEND: LOOKLINK
-        CODE: LOOK5a
-        """
-        c = env.c1
-        path = env.opts.uselink + ['foo']
-        res = c.compound(c.use_obj(path))
-        check(res, NFS4ERR_SYMLINK, "LOOKUP using symlink for cfh")
-
-    def testFifoNotDir(t, env):
-        """LOOKUP with fifo for cfh should give NFS4ERR_NOTDIR
-
-        FLAGS: lookup fifo all
-        DEPEND: LOOKFIFO
-        CODE: LOOK5f
-        """
-        c = env.c1
-        path = env.opts.usefifo + ['foo']
-        res = c.compound(c.use_obj(path))
-        check(res, NFS4ERR_NOTDIR, "LOOKUP using fifo for cfh")
-
-    def testNonAccessable(t, env):
-        """LOOKUP with non-accessable components should return NFS4ERR_ACCESS
-
-        FLAGS: lookup all
-        DEPEND: MKDIR
-        CODE: LOOK6
-        """
-        # Create dir/foo, and set mode of dir to 0o000
-        c = env.c1
-        dir = c.homedir + [t.code]
-        res = c.create_obj(dir)
-        check(res)
-        res = c.create_obj(dir + ['foo'])
-        check(res)
-        res = c.compound(c.use_obj(dir) + [c.setattr({FATTR4_MODE:0})])
-        check(res)
-        # Now try to lookup foo
-        res = c.compound(c.use_obj(dir))
-        check(res)
-        res = c.compound(c.use_obj(dir + ['foo']))
+# Tests ported from nfs4.0/servertests/st_lookup.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.  The 4.0 tests LOOK1 to LOOK4 are not ported, because
+# the 4.1 tests above with the same codes test the same things.
+
+@ported40
+def testDir(t, env):
+    """LOOKUP testtree dir
+
+    FLAGS: lookup testtree dir all ported40
+    CODE: LOOKDIR
+    """
+    c = env.c1
+    path = env.opts.usedir
+    res = c.compound(c.use_obj(path))
+    check(res, msg="LOOKUP of /%s"%b'/'.join(path))
+
+@ported40
+def testFile(t, env):
+    """LOOKUP testtree file
+
+    FLAGS: lookup testtree file all ported40
+    CODE: LOOKFILE
+    """
+    c = env.c1
+    path = env.opts.usefile
+    res = c.compound(c.use_obj(path))
+    check(res, msg="LOOKUP of /%s"%b'/'.join(path))
+
+@ported40
+def testLink(t, env):
+    """LOOKUP testtree symlink
+
+    FLAGS: lookup testtree symlink all ported40
+    CODE: LOOKLINK
+    """
+    c = env.c1
+    path = env.opts.uselink
+    res = c.compound(c.use_obj(path))
+    check(res, msg="LOOKUP of /%s"%b'/'.join(path))
+
+@ported40
+def testBlock(t, env):
+    """LOOKUP testtree block device
+
+    FLAGS: lookup testtree block all ported40
+    CODE: LOOKBLK
+    """
+    c = env.c1
+    path = env.opts.useblock
+    res = c.compound(c.use_obj(path))
+    check(res, msg="LOOKUP of /%s"%b'/'.join(path))
+
+@ported40
+def testChar(t, env):
+    """LOOKUP testtree character device
+
+    FLAGS: lookup testtree char all ported40
+    CODE: LOOKCHAR
+    """
+    c = env.c1
+    path = env.opts.usechar
+    res = c.compound(c.use_obj(path))
+    check(res, msg="LOOKUP of /%s"%b'/'.join(path))
+
+@ported40
+def testSocket(t, env):
+    """LOOKUP testtree socket
+
+    FLAGS: lookup testtree socket all ported40
+    CODE: LOOKSOCK
+    """
+    c = env.c1
+    path = env.opts.usesocket
+    res = c.compound(c.use_obj(path))
+    check(res, msg="LOOKUP of /%s"%b'/'.join(path))
+
+@ported40
+def testFifo(t, env):
+    """LOOKUP testtree fifo
+
+    FLAGS: lookup testtree fifo all ported40
+    CODE: LOOKFIFO
+    """
+    c = env.c1
+    path = env.opts.usefifo
+    res = c.compound(c.use_obj(path))
+    check(res, msg="LOOKUP of /%s"%b'/'.join(path))
+
+@ported40
+def testFileNotDir(t, env):
+    """LOOKUP with file for cfh should give NFS4ERR_NOTDIR
+
+    FLAGS: lookup file all ported40
+    XDEPEND: LOOKFILE
+    CODE: LOOK5r
+    """
+    c = env.c1
+    path = env.opts.usefile + [b'foo']
+    res = c.compound(c.use_obj(path))
+    check(res, NFS4ERR_NOTDIR, "LOOKUP using file for cfh")
+
+@ported40
+def testBlockNotDir(t, env):
+    """LOOKUP with block device for cfh should give NFS4ERR_NOTDIR
+
+    FLAGS: lookup block all ported40
+    XDEPEND: LOOKBLK
+    CODE: LOOK5b
+    """
+    c = env.c1
+    path = env.opts.useblock + [b'foo']
+    res = c.compound(c.use_obj(path))
+    check(res, NFS4ERR_NOTDIR, "LOOKUP using block device for cfh")
+
+@ported40
+def testCharNotDir(t, env):
+    """LOOKUP with character device for cfh should give NFS4ERR_NOTDIR
+
+    FLAGS: lookup char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: LOOK5c
+    """
+    c = env.c1
+    path = env.opts.usechar + [b'foo']
+    res = c.compound(c.use_obj(path))
+    check(res, NFS4ERR_NOTDIR, "LOOKUP using character device for cfh")
+
+@ported40
+def testSocketNotDir(t, env):
+    """LOOKUP with socket for cfh should give NFS4ERR_NOTDIR
+
+    FLAGS: lookup socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: LOOK5s
+    """
+    c = env.c1
+    path = env.opts.usesocket + [b'foo']
+    res = c.compound(c.use_obj(path))
+    check(res, NFS4ERR_NOTDIR, "LOOKUP using socket for cfh")
+
+@ported40
+def testSymlinkNotDir(t, env):
+    """LOOKUP with symlink for cfh should give NFS4ERR_SYMLINK
+
+    FLAGS: lookup symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: LOOK5a
+    """
+    c = env.c1
+    path = env.opts.uselink + [b'foo']
+    res = c.compound(c.use_obj(path))
+    check(res, NFS4ERR_SYMLINK, "LOOKUP using symlink for cfh")
+
+@ported40
+def testFifoNotDir(t, env):
+    """LOOKUP with fifo for cfh should give NFS4ERR_NOTDIR
+
+    FLAGS: lookup fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: LOOK5f
+    """
+    c = env.c1
+    path = env.opts.usefifo + [b'foo']
+    res = c.compound(c.use_obj(path))
+    check(res, NFS4ERR_NOTDIR, "LOOKUP using fifo for cfh")
+
+@ported40
+def testNonAccessable(t, env):
+    """LOOKUP with non-accessable components should return NFS4ERR_ACCESS
+
+    FLAGS: lookup all mode000 ported40
+    XDEPEND: MKDIR
+    CODE: LOOK6
+    """
+    # Create dir/foo, and set mode of dir to 0o000
+    c = env.c1
+    dir = c.homedir + [t.word()]
+    res = c.create_obj(dir)
+    check(res)
+    res = c.create_obj(dir + [b'foo'])
+    check(res)
+    res = c.compound(c.use_obj(dir) + [c.setattr({FATTR4_MODE:0})])
+    check(res)
+    # Now try to lookup foo
+    res = c.compound(c.use_obj(dir))
+    check(res)
+    res = c.compound(c.use_obj(dir + [b'foo']))
+    if env.opts.uid == 0:
+        check(res, [NFS4_OK, NFS4ERR_ACCESS], "LOOKUP object in a dir with mode=0o000")
+    else:
         check(res, NFS4ERR_ACCESS, "LOOKUP object in a dir with mode=0o000")
 
-    def testInvalidUtf8(t, env):
-        """LOOKUP with bad UTF-8 name strings should return NFS4ERR_INVAL
-
-        FLAGS: lookup all
-        DEPEND:
-        CODE: LOOK7
-        """
-        c = env.c1
-        for name in get_invalid_utf8strings():
-            res = c.compound(c.use_obj(c.homedir + [name]))
-            check(res, NFS4ERR_INVAL,
-                  "LOOKUP object with invalid utf-8 name %s" % repr(name)[1:-1])
-
-    def testDots(t, env):
-        """LOOKUP on  . and ..
-
-        OK or _NOENT - WARN
-        _BADNAME - PASS
-
-        FLAGS: lookup dots all
-        DEPEND: MKDIR
-        CODE: LOOK8
-        """
-        # Create dir/foo
-        c = env.c1
-        dir = c.homedir + [t.code]
-        res = c.create_obj(dir)
-        check(res)
-        res = c.create_obj(dir + ['foo'])
-        check(res)
-        # Run tests
-        res1 = c.compound(c.use_obj(dir + ['.']))
-        check(res1, [NFS4ERR_NOENT, NFS4ERR_BADNAME],
-                  "LOOKUP a nonexistant '.'")
-        res2 = c.compound(c.use_obj(dir + ['..']))
-        check(res2, [NFS4ERR_NOENT, NFS4ERR_BADNAME],
-                  "LOOKUP a nonexistant '..'")
-        res1 = c.compound(c.use_obj(dir + ['.', 'foo']))
-        check(res1, [NFS4ERR_NOENT, NFS4ERR_BADNAME],
-                  "LOOKUP a nonexistant '.'")
-        res2 = c.compound(c.use_obj(dir + ['..', t.code]))
-        check(res2, [NFS4ERR_NOENT, NFS4ERR_BADNAME],
-                  "LOOKUP a nonexistant '..'")
-
-    def testUnaccessibleDir(t, env):
-        """READDIR with (cfh) in unaccessible directory 
-
-        FLAGS: lookup all
-        DEPEND: MKDIR MODE
-        CODE: LOOK9
-        """
-        c = env.c1
-        path = c.homedir + [t.code]
-        c.maketree([t.code, ['hidden']])
-        ops = c.use_obj(path) + [c.setattr({FATTR4_MODE:0})]
-        res = c.compound(ops)
-        check(res, msg="Setting mode=0 on directory %s" % t.code)
-        res = c.compound(c.use_obj(path + ['hidden']))
-        check(res, NFS4ERR_ACCESS, "LOOKUP off of dir with mode=0")
-
-    ####################################################
-
-
-        def testValidNames(self):
-            """LOOKUP should succeed on all legal names
-
-            Extra test
-
-            Comments: This test tries LOOKUP on all names returned from try_file_names()
-            """
-            self.init_connection()
-
-            # Saved files for LOOKUP
-            try:
-                (accepted_names, rejected_names) = self.try_file_names(0)
-            except SkipException as e:
-                self.skip(e)
-
-            # Ok, lets try LOOKUP on all accepted names
-            lookup_dir_ops = self.ncl.lookup_path(self.tmp_dir)
-            for filename in accepted_names:
-                ops = [self.ncl.putrootfh_op()] + lookup_dir_ops
-                ops.append(self.ncl.lookup_op(filename))
-                res = self.ncl.do_ops(ops)
-                self.assert_OK(res)
-
-        def testInvalidNames(self):
-            """LOOKUP should fail with NFS4ERR_NOENT on all unexisting, invalid file names
-
-            Extra test
-
-            (FRED) - Below is Peter's comment, but I disagree, and have changed
-            test accordingly.
-
-            Comments: Tries LOOKUP on rejected file names from
-            try_file_names().  NFS4ERR_INVAL should NOT be returned in this case,
-            although the server rejects creation of objects with these names
-            """
-            self.init_connection()
-
-            try:
-                (accepted_names, rejected_names) = self.try_file_names()
-            except SkipException as e:
-                self.skip(e)
-
-            # Ok, lets try LOOKUP on all rejected names
-            lookup_dir_ops = self.ncl.lookup_path(self.tmp_dir)
-            for filename in rejected_names:
-                ops = [self.ncl.putrootfh_op()] + lookup_dir_ops
-                ops.append(self.ncl.lookup_op(filename))
-                res = self.ncl.do_ops(ops)
-                self.assert_status(res, [NFS4ERR_INVAL,NFS4ERR_NOENT])
+@ported40
+def testInvalidUtf8(t, env):
+    """LOOKUP with bad UTF-8 name strings should return NFS4ERR_INVAL
+
+    FLAGS: lookup utf8 ganesha ported40
+    XDEPEND:
+    CODE: LOOK7
+    """
+    c = env.c1
+    for name in get_invalid_utf8strings():
+        res = c.compound(c.use_obj(c.homedir + [name]))
+        check(res, NFS4ERR_INVAL,
+              "LOOKUP object with invalid utf-8 name %s" % repr(name)[1:-1])
+
+@ported40
+def testDots(t, env):
+    """LOOKUP on  . and ..
+
+    _NOENT or _BADNAME - PASS
+
+    The 4.0 original has the same docstring and the same code.  OK was
+    never accepted, so the docstring now matches the code.
+
+    FLAGS: lookup dots all ported40
+    XDEPEND: MKDIR
+    CODE: LOOK8
+    """
+    # Create dir/foo
+    c = env.c1
+    dir = c.homedir + [t.word()]
+    res = c.create_obj(dir)
+    check(res)
+    res = c.create_obj(dir + [b'foo'])
+    check(res)
+    # Run tests
+    res1 = c.compound(c.use_obj(dir + [b'.']))
+    check(res1, [NFS4ERR_NOENT, NFS4ERR_BADNAME],
+              "LOOKUP a nonexistant '.'")
+    res2 = c.compound(c.use_obj(dir + [b'..']))
+    check(res2, [NFS4ERR_NOENT, NFS4ERR_BADNAME],
+              "LOOKUP a nonexistant '..'")
+    res1 = c.compound(c.use_obj(dir + [b'.', b'foo']))
+    check(res1, [NFS4ERR_NOENT, NFS4ERR_BADNAME],
+              "LOOKUP a nonexistant '.'")
+    res2 = c.compound(c.use_obj(dir + [b'..', t.word()]))
+    check(res2, [NFS4ERR_NOENT, NFS4ERR_BADNAME],
+              "LOOKUP a nonexistant '..'")
+
+@ported40
+def testUnaccessibleDir(t, env):
+    """LOOKUP with (cfh) in unaccessible directory
+
+    FLAGS: lookup all mode000 ported40
+    XDEPEND: MKDIR MODE
+    CODE: LOOK9
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    c.maketree([t.word(), [b'hidden']])
+    ops = c.use_obj(path) + [c.setattr({FATTR4_MODE:0})]
+    res = c.compound(ops)
+    check(res, msg="Setting mode=0 on directory %s" % t.word())
+    res = c.compound(c.use_obj(path + [b'hidden']))
+    if env.opts.uid == 0:
+        check(res, [NFS4_OK, NFS4ERR_ACCESS], "LOOKUP off of dir with mode=0o000")
+    else:
+        check(res, NFS4ERR_ACCESS, "LOOKUP off of dir with mode=0o000")
+
+@ported40
+def testBadOpaque(t, env):
+    """LOOKUP with a path component that has an incorrect array length
+
+    FLAGS: lookup all ported40
+    CODE: LOOK10
+    """
+    def bad_opaque(data):
+        if data.startswith(b"setlength="):
+            countstr = data[10:]
+            base = 10
+            if countstr.startswith(b"0x"):
+                base = 16
+            count = int(countstr, base)
+            p.pack_uint(count)
+            p.pack_fstring(30, b"This is a BUGGY path component")
+        else:
+            p.pack_string(data)
+    c = env.c1
+    # The 4.1 client packs each COMPOUND with a new packer, so the test
+    # passes a packer class whose pack_opaque is bad_opaque, in place of
+    # patching the 4.0 client's c.nfs4packer.
+    class BadOpaquePacker(FancyNFS4Packer):
+        def pack_opaque(self, data):
+            nonlocal p
+            p = self
+            bad_opaque(data)
+    p = None
+    try:
+        res = c.compound([op.putrootfh(), op.lookup(b"setlength=0xcccccccc")],
+                         packer=BadOpaquePacker)
+        check(res, NFS4ERR_BADXDR)
+    except rpc.RPCAcceptError as e:
+        if e.stat == rpc.GARBAGE_ARGS:
+            # This is correct response
+            return
+        t.fail("Using bad opque should return GARBAGE_ARGS, "
+               "or NFS4ERR_BADXDR instead got %s" % e)
diff --git a/nfs4.1/server41tests/st_readdir.py b/nfs4.1/server41tests/st_readdir.py
new file mode 100644
index 0000000..a4d5182
--- /dev/null
+++ b/nfs4.1/server41tests/st_readdir.py
@@ -0,0 +1,316 @@
+# Tests ported from nfs4.0/servertests/st_readdir.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+# The 4.1 nfs4lib calls get_attr_name attr_name.
+from nfs4lib import attr_name as get_attr_name
+from .environment import check
+from .compat40 import ported40
+
+def _compare(t, entries, expect, attrlist=[]):
+    names = [e.name for e in entries]
+    names.sort()
+    expect.sort()
+    if names != expect:
+        t.fail("Expected READDIR to return %s, instead got %s" %
+               (expect, names))
+    for e in entries:
+        for attr in attrlist:
+            if attr not in e.attrdict:
+                t.fail("Requested attribute %s not returned for %s" %
+                       (get_attr_name(attr), repr(e.name)))
+        for attr in e.attrdict:
+            if attr not in attrlist:
+                t.fail("Unrequested attribute %s returned for %s" %
+                       (get_attr_name(attr), repr(e.name)))
+
+def _try_notdir(c, path):
+    ops = c.use_obj(path)
+    ops += [c.readdir()]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOTDIR, "READDIR with non-dir <cfh>")
+
+###################################################
+
+@ported40
+def testEmptyDir(t, env):
+    """
+    FLAGS: readdir dots all ported40
+    XDEPEND: MKDIR
+    CODE: RDDR1
+    """
+    c = env.c1
+    c.maketree([t.word()])
+    entries = c.do_readdir(c.homedir + [t.word()])
+    _compare(t, entries, [])
+
+@ported40
+def testFirst(t, env):
+    """READDIR with cookie=0, maxcount=4096
+
+    FLAGS: readdir all ported40
+    XDEPEND: MKDIR MKFILE
+    CODE: RDDR2
+    """
+    c = env.c1
+    c.init_connection()
+    c.maketree([t.word(), b'file', [b'dir']])
+    entries = c.do_readdir(c.homedir + [t.word()], maxcount=4096)
+    _compare(t, entries, [b'file', b'dir'])
+
+@ported40
+def testAttr(t, env):
+    """READDIR with attributes
+
+    FLAGS: readdir all ported40
+    XDEPEND: MKDIR MKFILE
+    CODE: RDDR3
+    """
+    c = env.c1
+    c.init_connection()
+    c.maketree([t.word(), b'file', [b'dir']])
+    attrlist = [FATTR4_SIZE, FATTR4_FILEHANDLE]
+    entries = c.do_readdir(c.homedir + [t.word()],
+                           attr_request=attrlist)
+    _compare(t, entries, [b'file', b'dir'], attrlist)
+
+@ported40
+def testSubsequent(t, env):
+    """READDIR with cookie from previous call
+
+    FLAGS: readdir all ported40
+    XDEPEND: MKDIR
+    CODE: RDDR4
+    """
+    c = env.c1
+    c.init_connection()
+    expected = [b"dir%02i"%i for i in range(100)]
+    c.maketree([t.word()] + [[name] for name in expected])
+    split = False
+    count = 400
+    while not split:
+        entries = c.do_readdir(c.homedir + [t.word()], maxcount=count)
+        count -= 50
+        _compare(t, entries, expected)
+        # Note: _compare returning guarantees that len(entries)==100
+        if entries[0].count != entries[-1].count:
+            split = True
+
+@ported40
+def testFhFile(t, env):
+    """READDIR with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: readdir file all ported40
+    XDEPEND: LOOKFILE
+    CODE: RDDR5r
+    """
+    _try_notdir(env.c1, env.opts.usefile)
+
+@ported40
+def testFhLink(t, env):
+    """READDIR with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: readdir symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: RDDR5a
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.uselink)
+    ops += [c.readdir()]
+    res = c.compound(ops)
+    # The 4.0 original also accepts NFS4ERR_SYMLINK.  RFC 8881 section 15.2
+    # does not list it for READDIR, so only NFS4ERR_NOTDIR is accepted here.
+    check(res, NFS4ERR_NOTDIR, "READDIR with non-dir <cfh>")
+
+@ported40
+def testFhBlock(t, env):
+    """READDIR with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: readdir block all ported40
+    XDEPEND: LOOKBLK
+    CODE: RDDR5b
+    """
+    _try_notdir(env.c1, env.opts.useblock)
+
+@ported40
+def testFhChar(t, env):
+    """READDIR with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: readdir char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: RDDR5c
+    """
+    _try_notdir(env.c1, env.opts.usechar)
+
+@ported40
+def testFhFifo(t, env):
+    """READDIR with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: readdir fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: RDDR5f
+    """
+    _try_notdir(env.c1, env.opts.usefifo)
+
+@ported40
+def testFhSocket(t, env):
+    """READDIR with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: readdir socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: RDDR5s
+    """
+    _try_notdir(env.c1, env.opts.usesocket)
+
+@ported40
+def testNoFh(t, env):
+    """READDIR with no (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: readdir emptyfh all ported40
+    CODE: RDDR6
+    """
+    c = env.c1
+    res = c.compound([c.readdir()])
+    check(res, NFS4ERR_NOFILEHANDLE, "READDIR with no <cfh>")
+
+# FRED - need bad cookieverf test
+
+@ported40
+def testMaxcountZero(t, env):
+    """READDIR with maxcount=0 should return NFS4ERR_TOOSMALL
+
+    FLAGS: readdir all ported40
+    CODE: RDDR7
+    """
+    c = env.c1
+    ops = c.use_obj(c.homedir) + [c.readdir(maxcount=0)]
+    res = c.compound(ops)
+    # pynfs takes the strictest reading here.  RFC 8881 section 18.23.3
+    # requires NFS4ERR_TOOSMALL only when not even one entry fits.
+    check(res, NFS4ERR_TOOSMALL, "READDIR with maxcount=0")
+
+@ported40
+def testMaxcountSmall(t, env):
+    """READDIR with maxcount=15 should return NFS4ERR_TOOSMALL
+
+    Note the XDR overhead for returning an empty directory is 16 bytes
+
+    FLAGS: readdir all ported40
+    XDEPEND: MKDIR
+    CODE: RDDR8
+    """
+    c = env.c1
+    c.maketree([t.word()])
+    path = c.homedir + [t.word()]
+    ops = c.use_obj(path) + [c.readdir(maxcount=15)]
+    res = c.compound(ops)
+    # pynfs takes the strictest reading here.  RFC 8881 section 18.23.3
+    # requires NFS4ERR_TOOSMALL only when not even one entry fits, and an
+    # empty directory has no entry.
+    check(res, NFS4ERR_TOOSMALL, "READDIR of empty dir with maxcount=15")
+    ops = c.use_obj(path) + [c.readdir(maxcount=16)]
+    res = c.compound(ops)
+    check(res, msg="READDIR of empty dir with maxcount=16")
+
+@ported40
+def testDircountVarious(t, env):
+    """READDIR with try particular dircount
+
+    FLAGS: readdir all ported40
+    XDEPEND: MKDIR
+    CODE: RDDR8b
+    """
+    c = env.c1
+    # remember, dircount doesn't include attr data, so we need pretty long
+    # names if we're going to hit dircount limit first.
+    expected = [b"prettylongdirnamelongenoughhowaboutnowohormaybealittlelonger%02i"%i for i in range(100)]
+    c.maketree([t.word()] + [[name] for name in expected])
+    path = c.homedir + [t.word()]
+    attrlist = [attr.bitnum for attr in env.attr_info if attr.mandatory]
+    # The 4.0 original loops over these values but always sends 8172.
+    # Send the loop value as the dircount, which is what the range is for.
+    for i in range(8000,8300):
+        ops = c.use_obj(path) + [c.readdir(dircount=i,maxcount=32768,
+                                        attr_request=attrlist)]
+        res = c.compound(ops)
+        check(res)
+
+@ported40
+def testWriteOnlyAttributes(t, env):
+    """READDIR with write-only attrs should return NFS4ERR_INVAL
+
+    FLAGS: readdir all ported40
+    XDEPEND: MKDIR
+    CODE: RDDR9
+    """
+    c = env.c1
+    c.maketree([t.word(), [b'dir']])
+    baseops = c.use_obj(c.homedir + [t.word()])
+    for attr in [attr for attr in env.attr_info if attr.writeonly]:
+        ops = baseops + [c.readdir(attr_request=[attr.bitnum])]
+        res = c.compound(ops)
+        # pynfs takes the strictest reading here.  RFC 8881 section 18.23.3
+        # does not say what a write-only attribute in attr_request gets.
+        check(res, NFS4ERR_INVAL, "READDIR with write-only attrs")
+
+@ported40
+def testReservedCookies(t, env):
+    """READDIR with a reserved cookie should return NFS4ERR_BAD_COOKIE
+
+    FLAGS: readdir all ported40
+    CODE: RDDR10
+    """
+    c = env.c1
+    baseops = c.use_obj(c.homedir)
+    for cookie in [1,2]:
+        ops = baseops + [c.readdir(cookie=cookie)]
+        res = c.compound(ops)
+        # The cookieverf sent is empty and the cookie is not zero, so the
+        # server may return NFS4ERR_NOT_SAME (RFC 8881 section 18.23.3).
+        # pynfs takes the strictest reading for BAD_COOKIE.  Section 18.23.3
+        # only says cookies one and two SHOULD NOT be used.
+        check(res, [NFS4ERR_BAD_COOKIE, NFS4ERR_NOT_SAME],
+              "READDIR with reserved cookie=%i" % cookie)
+
+@ported40
+def testUnaccessibleDir(t, env):
+    """READDIR with (cfh) in unaccessible directory
+
+    FLAGS: readdir all mode000 ported40
+    XDEPEND: MKDIR MODE
+    CODE: RDDR11
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    c.maketree([t.word(), [b'hidden']])
+    ops = c.use_obj(path) + [c.setattr({FATTR4_MODE:0})]
+    res = c.compound(ops)
+    check(res, msg="Setting mode=0 on directory %s" % t.word())
+    ops = c.use_obj(path) + [c.readdir()]
+    res = c.compound(ops)
+    if env.opts.uid == 0:
+        check(res, [NFS4_OK, NFS4ERR_ACCESS], "READDIR of directory with mode=0o000")
+    else:
+        check(res, NFS4ERR_ACCESS, "READDIR of directory with mode=0o000")
+
+@ported40
+def testUnaccessibleDirAttrs(t, env):
+    """READDIR with (cfh) in unaccessible directory requesting attrs
+
+    FLAGS: readdir all mode000 ported40
+    XDEPEND: MKDIR MODE
+    CODE: RDDR12
+    """
+    c = env.c1
+    path = c.homedir + [t.word()]
+    c.maketree([t.word(), [b'hidden']])
+    ops = c.use_obj(path) + [c.setattr({FATTR4_MODE:0})]
+    res = c.compound(ops)
+    check(res, msg="Setting mode=0 on directory %s" % t.word())
+    ops = c.use_obj(path) + \
+          [c.readdir(attr_request=[FATTR4_RDATTR_ERROR, FATTR4_TYPE])]
+    res = c.compound(ops)
+    if env.opts.uid == 0:
+        check(res, [NFS4_OK, NFS4ERR_ACCESS], "READDIR of directory with mode=0o000")
+    else:
+        check(res, NFS4ERR_ACCESS, "READDIR of directory with mode=0o000")
diff --git a/nfs4.1/server41tests/st_readlink.py b/nfs4.1/server41tests/st_readlink.py
new file mode 100644
index 0000000..b9e3822
--- /dev/null
+++ b/nfs4.1/server41tests/st_readlink.py
@@ -0,0 +1,116 @@
+# Tests ported from nfs4.0/servertests/st_readlink.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+def _check_wrong_type(res):
+    # RFC 8881 section 18.24.4: "The server should return the error
+    # NFS4ERR_WRONG_TYPE if the object is not of type NF4LNK."  Section
+    # 15.1.2.9 notes that NFSv4.0 returned the less specific
+    # NFS4ERR_INVAL, which is still in READLINK's list of valid errors
+    # (section 15.2), so NFS4ERR_INVAL warns.
+    check(res, NFS4ERR_WRONG_TYPE, "READLINK on non-symlink objects",
+          warnlist=[NFS4ERR_INVAL])
+
+@ported40
+def testReadlink(t, env):
+    """READLINK on link
+
+    FLAGS: readlink symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: RDLK1
+    """
+    c = env.c1
+    res = c.compound(c.use_obj(env.opts.uselink) + [op.readlink()])
+    check(res)
+    data = res.resarray[-1].switch.switch.link
+    if data != env.linkdata:
+        t.fail("link data was '%s', expected '%s'" % (data, env.linkdata))
+
+@ported40
+def testFile(t, env):
+    """READLINK on non-symlink objects should return NFS4ERR_WRONG_TYPE
+
+    FLAGS: readlink file all ported40
+    XDEPEND: LOOKFILE
+    CODE: RDLK2r
+    """
+    c = env.c1
+    res = c.compound(c.use_obj(env.opts.usefile) + [op.readlink()])
+    _check_wrong_type(res)
+
+@ported40
+def testBlock(t, env):
+    """READLINK on non-symlink objects should return NFS4ERR_WRONG_TYPE
+
+    FLAGS: readlink block all ported40
+    XDEPEND: LOOKBLK
+    CODE: RDLK2b
+    """
+    c = env.c1
+    res = c.compound(c.use_obj(env.opts.useblock) + [op.readlink()])
+    _check_wrong_type(res)
+
+@ported40
+def testChar(t, env):
+    """READLINK on non-symlink objects should return NFS4ERR_WRONG_TYPE
+
+    FLAGS: readlink char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: RDLK2c
+    """
+    c = env.c1
+    res = c.compound(c.use_obj(env.opts.usechar) + [op.readlink()])
+    _check_wrong_type(res)
+
+@ported40
+def testDir(t, env):
+    """READLINK on non-symlink objects should return NFS4ERR_WRONG_TYPE
+
+    FLAGS: readlink dir all ported40
+    XDEPEND: LOOKDIR
+    CODE: RDLK2d
+    """
+    c = env.c1
+    res = c.compound(c.use_obj(env.opts.usedir) + [op.readlink()])
+    _check_wrong_type(res)
+
+@ported40
+def testFifo(t, env):
+    """READLINK on non-symlink objects should return NFS4ERR_WRONG_TYPE
+
+    FLAGS: readlink fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: RDLK2f
+    """
+    c = env.c1
+    res = c.compound(c.use_obj(env.opts.usefifo) + [op.readlink()])
+    _check_wrong_type(res)
+
+@ported40
+def testSocket(t, env):
+    """READLINK on non-symlink objects should return NFS4ERR_WRONG_TYPE
+
+    FLAGS: readlink socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: RDLK2s
+    """
+    c = env.c1
+    res = c.compound(c.use_obj(env.opts.usesocket) + [op.readlink()])
+    _check_wrong_type(res)
+
+@ported40
+def testNoFh(t, env):
+    """READLINK without (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: readlink emptyfh all ported40
+    CODE: RDLK3
+    """
+    c = env.c1
+    res = c.compound([op.readlink()])
+    check(res, NFS4ERR_NOFILEHANDLE, "READLINK with no <cfh>")
+#####################################
diff --git a/nfs4.1/server41tests/st_remove.py b/nfs4.1/server41tests/st_remove.py
new file mode 100644
index 0000000..38a4faf
--- /dev/null
+++ b/nfs4.1/server41tests/st_remove.py
@@ -0,0 +1,302 @@
+# Tests ported from nfs4.0/servertests/st_remove.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check, get_invalid_utf8strings
+from nfs4lib import list2bitmap
+import nfs_ops
+from .compat40 import ported40
+op = nfs_ops.NFS4ops()
+
+@ported40
+def testDir(t, env):
+    """REMOVE on existing, removable object
+
+    FLAGS: remove dir all ported40
+    XDEPEND: MKDIR
+    CODE: RM1d
+    """
+    c = env.c1
+    res = c.create_obj(t.word())
+    check(res)
+    ops = c.use_obj(c.homedir) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, msg="Removing dir %s" % t.word())
+
+@ported40
+def testLink(t, env):
+    """REMOVE on existing, removable object
+
+    FLAGS: remove symlink all ported40
+    XDEPEND: MKLINK
+    CODE: RM1a
+    """
+    c = env.c1
+    res = c.create_obj(t.word(), NF4LNK)
+    check(res)
+    ops = c.use_obj(c.homedir) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, msg="Removing symlink %s" % t.word())
+
+@ported40
+def testBlock(t, env):
+    """REMOVE on existing, removable object
+
+    FLAGS: remove block all ported40
+    XDEPEND: MKBLK
+    CODE: RM1b
+    """
+    c = env.c1
+    res = c.create_obj(t.word(), NF4BLK)
+    check(res)
+    ops = c.use_obj(c.homedir) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, msg="Removing block device %s" % t.word())
+
+@ported40
+def testChar(t, env):
+    """REMOVE on existing, removable object
+
+    FLAGS: remove char all ported40
+    XDEPEND: MKCHAR
+    CODE: RM1c
+    """
+    c = env.c1
+    res = c.create_obj(t.word(), NF4CHR)
+    check(res)
+    ops = c.use_obj(c.homedir) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, msg="Removing character device %s" % t.word())
+
+@ported40
+def testFifo(t, env):
+    """REMOVE on existing, removable object
+
+    FLAGS: remove fifo all ported40
+    XDEPEND: MKFIFO
+    CODE: RM1f
+    """
+    c = env.c1
+    res = c.create_obj(t.word(), NF4FIFO)
+    check(res)
+    ops = c.use_obj(c.homedir) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, msg="Removing fifo %s" % t.word())
+
+@ported40
+def testSocket(t, env):
+    """REMOVE on existing, removable object
+
+    FLAGS: remove socket all ported40
+    XDEPEND: MKSOCK
+    CODE: RM1s
+    """
+    c = env.c1
+    res = c.create_obj(t.word(), NF4SOCK)
+    check(res)
+    ops = c.use_obj(c.homedir) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, msg="Removing socket %s" % t.word())
+
+@ported40
+def testFile(t, env):
+    """REMOVE on existing, removable object
+
+    FLAGS: remove file all ported40
+    XDEPEND: MKFILE
+    CODE: RM1r
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    # The 4.0 original left the file open.  RFC 8881 section 18.25.4 lets a
+    # server return FILE_OPEN for an open file, so close it first.
+    res = c.close_file(t.word(), fh, stateid)
+    check(res, msg="CLOSE file %s" % t.word())
+    ops = c.use_obj(c.homedir) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, msg="Removing file %s" % t.word())
+
+@ported40
+def testCfhFile(t, env):
+    """REMOVE with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: remove file all ported40
+    XDEPEND: LOOKFILE
+    CODE: RM2r
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefile) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOTDIR, "REMOVE with non-dir cfh")
+
+@ported40
+def testCfhLink(t, env):
+    """REMOVE with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: remove symlink all ported40
+    XDEPEND: LOOKLINK
+    CODE: RM2a
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.uselink) + [op.remove(t.word())]
+    res = c.compound(ops)
+    # The 4.0 original also accepted SYMLINK, which is not in the REMOVE
+    # error list of RFC 8881 section 15.2.  Section 18.25.3 gives NOTDIR.
+    check(res, NFS4ERR_NOTDIR, "REMOVE with non-dir cfh")
+
+@ported40
+def testCfhBlock(t, env):
+    """REMOVE with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: remove block all ported40
+    XDEPEND: LOOKBLK
+    CODE: RM2b
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.useblock) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOTDIR, "REMOVE with non-dir cfh")
+
+@ported40
+def testCfhChar(t, env):
+    """REMOVE with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: remove char all ported40
+    XDEPEND: LOOKCHAR
+    CODE: RM2c
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usechar) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOTDIR, "REMOVE with non-dir cfh")
+
+@ported40
+def testCfhFifo(t, env):
+    """REMOVE with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: remove fifo all ported40
+    XDEPEND: LOOKFIFO
+    CODE: RM2f
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usefifo) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOTDIR, "REMOVE with non-dir cfh")
+
+@ported40
+def testCfhSocket(t, env):
+    """REMOVE with non-dir (cfh) should give NFS4ERR_NOTDIR
+
+    FLAGS: remove socket all ported40
+    XDEPEND: LOOKSOCK
+    CODE: RM2s
+    """
+    c = env.c1
+    ops = c.use_obj(env.opts.usesocket) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOTDIR, "REMOVE with non-dir cfh")
+
+@ported40
+def testNoFh(t, env):
+    """REMOVE without (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: remove emptyfh all ported40
+    CODE: RM3
+    """
+    c = env.c1
+    res = c.compound([op.remove(t.word())])
+    check(res, NFS4ERR_NOFILEHANDLE, "REMOVE with no <cfh>")
+
+@ported40
+def testZeroLengthTarget(t, env):
+    """REMOVE with zero length target should return NFS4ERR_INVAL
+
+    FLAGS: remove all ported40
+    CODE: RM4
+    """
+    c = env.c1
+    ops = c.use_obj(c.homedir) + [op.remove(b'')]
+    res = c.compound(ops)
+    check(res, NFS4ERR_INVAL, "REMOVE with zero length target")
+
+@ported40
+def testNonUTF8(t, env):
+    """REMOVE with non-UTF8 components should return NFS4ERR_INVAL
+
+    FLAGS: remove utf8 ganesha ported40
+    XDEPEND: MKDIR
+    CODE: RM5
+    """
+    c = env.c1
+    basedir = c.homedir + [t.word()]
+    res = c.create_obj(basedir)
+    check(res)
+    # RFC 8881 section 18.25.3 requires NFS4ERR_INVAL for a target that
+    # "does not obey the UTF-8 definition (and the server is enforcing
+    # UTF-8 encoding; see Section 14.4)".  Section 14.4: the server
+    # enforces UTF-8 when fs_charset_cap has FSCHARSET_CAP4_ALLOWS_ONLY_UTF8.
+    # A server that does not enforce it looks up the name and finds nothing.
+    expect = [NFS4ERR_INVAL, NFS4ERR_NOENT]
+    if c.supportedAttrs(basedir) & list2bitmap([FATTR4_FS_CHARSET_CAP]):
+        cap = c.do_getattr(FATTR4_FS_CHARSET_CAP, basedir)
+        if cap & FSCHARSET_CAP4_ALLOWS_ONLY_UTF8:
+            expect = NFS4ERR_INVAL
+    for name in get_invalid_utf8strings():
+        ops = c.use_obj(basedir) + [op.remove(name)]
+        res = c.compound(ops)
+        check(res, expect, "Trying to remove file with invalid utf8 "
+                                  "name %s/%s" % (t.word(), repr(name)[1:-1]))
+
+@ported40
+def testNonExistent(t, env):
+    """REMOVE on non-existing object should return NFS4ERR_NOENT
+
+    FLAGS: remove all ported40
+    CODE: RM6
+    """
+    c = env.c1
+    ops = c.use_obj(c.homedir) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOENT, "REMOVE non-existing object %s" % t.word())
+
+@ported40
+def testDots(t, env):
+    """REMOVE on . or .. should return NFS4ERR_NOENT or NFS4ERR_BADNAME
+
+    FLAGS: remove dots all ported40
+    XDEPEND: MKDIR
+    CODE: RM7
+    """
+    c = env.c1
+    basedir = c.homedir + [t.word()]
+    res = c.create_obj(basedir)
+    check(res)
+    # RFC 8881 section 18.25.3 does not say what REMOVE returns for '.' or
+    # '..'.  pynfs takes the strictest reading and requires BADNAME.
+    ops =  c.use_obj(basedir) + [op.remove(b'.')]
+    res = c.compound(ops)
+    check(res, NFS4ERR_BADNAME, "REMOVE nonexistant '.'", [NFS4ERR_NOENT])
+    ops =  c.use_obj(basedir) + [op.remove(b'..')]
+    res = c.compound(ops)
+    check(res, NFS4ERR_BADNAME, "REMOVE nonexistant '..'", [NFS4ERR_NOENT])
+
+@ported40
+def testNotEmpty(t, env):
+    """REMOVE called on nonempty directory should return NFS4ERR_NOTEMPTY
+
+    FLAGS: remove all ported40
+    XDEPEND: MKDIR
+    CODE: RM8
+    """
+    c = env.c1
+    # Create non-empty dir
+    basedir = c.homedir + [t.word()]
+    res = c.create_obj(basedir)
+    check(res)
+    res = c.create_obj(basedir + [t.word()])
+    check(res)
+    # Now try to remove it
+    ops =  c.use_obj(c.homedir) + [op.remove(t.word())]
+    res = c.compound(ops)
+    check(res, NFS4ERR_NOTEMPTY, "REMOVE called on nonempty directory")
-- 
2.54.0 (Apple Git-157)

