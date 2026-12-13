Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199704;
	b=YNNd5eAPGtuR6mpPLmWapHvmZxdxkFEEE4il+fCirgaklmWEsVYsJiBIqa/DtuOLQjc9
	 phwcBC8U2D63ijOVVwbOaw9nvFHeqwwOtvtqlccGyknRoNePTWMoNrKrplXYHFDUU5Lr7
	 aVHH5/e+MX5pl4sqFig8/PPS68Qwvk6I7d4Tob0hBXPPyFWYpDdR0zZscNu9v/2LCw+oA
	 x2qJn7yF65sGouYNLxe7S0oOtCjkpauhBdqPZam2CjT8g16jwXkW1fRblLYN2y/qBgU8s
	 q4FkvYmwVgrfm1xS8BFcALBk7j8DnvtK4+RWqZTXPmInHU6zVCrmyAdlWeoDI69xnmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rIjKirXgv+cJxX3D3RapPyvnSjwqhiTnRsj6TISB3b8=;
	b=bC1ctAZGxx2GAqmk66CFE/ELSWPtXrqZvU9XoWGJyZGOUcCjlHhjIcV/g+DVY3bp5BkX
	 xCYqb6JeQq3hYgaY1wY2Ao3YbvP3aKZasn0JfxYTTpVrrug6KenDRtbTpwRA45stwtK/3
	 rb9pM2tmjVi6UagZvmzWF9reb8yQfGe7EpO9UzmrN9MYcU618JwTxiwQUAxF8g2boNS5T
	 H/pioy6U8bA4ZTj+P0ho6JwHb2Xb6V/X0Ap3LaiSUBTAY/XMc6Ln+VKFadRso35m9kYv7
	 gvN1yDB3XcwY5MSfplKP2SGP1rqPhg7DSOBjguLOs+kxFNwqdDtStjAutLU8NbgtVow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfmK1P7U;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825DE606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 825DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfmK1P7U
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso3801208eec.0
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199702; x=1797804502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rIjKirXgv+cJxX3D3RapPyvnSjwqhiTnRsj6TISB3b8=;
        b=jfmK1P7UwXnmfsPWrnP7nyHZWk1LNpTdsT7QCeVJqoYj7qG9xhg/4ltmE9AH7tJcot
         1p3B3T3ziGiMw1hyWNZGaggFgEcEy4b/e06gds5h/QEgjcrpN+HFNeT07ObV35mZszBP
         3y9c+/eIL+2TTRhz4JMnwnTJNCpJcNIyALBPN8LIkOqWPqpaIGoMYDArPluDwUuSwGMV
         iIIdFIdBrjRZ1PnUXts3GHsvnMnQnDrrtMJFnGuTRhJwJmdwe8eJzLkYRI2dnXI0kUSQ
         VQVgQs1kdd/a9Xp9kpAIEDQory+KgXY8yMmlCY57MV9N/naDpdeT2a8g3gAOReyQY14G
         BqKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199702; x=1797804502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rIjKirXgv+cJxX3D3RapPyvnSjwqhiTnRsj6TISB3b8=;
        b=2I2RRW4/j+Tt9WSb95Donik2ABg4j7Jb82U+oE6QJPgs83cPIsx+BQFrOgF1m+evss
         mGCR7XjT8z4C79OHek4Jan76XCDNXyWo09ZjQO2OfDDpuMdewZPsnm8QvqgGJ0z4pNbn
         OZcJL0XXzeQR7H3v/xDrVOiRdu9ytPdz/sjRPMTIliRWwqTkv/OhSvsnHrWbxORcVzSy
         b+4yJMN253vE7ghQpxRbJGpViYLM/XcqJqEDN1y1lOCiAncaA9hEt+XibKo+dSJjRtko
         q/TDTodUJrPPLrw+smoCTD0nf2M/oZylDUe8RP1sW5k3s4cTUYKKQGBoXKWOnhQ+0siq
         mnwQ==
X-Gm-Message-State: AB4q+uGq3XLKSS+aUCMkcSLDOWW7MEG0ko+roCwSVmLt5S4OiZJEcage
	yIjs5Fv5JSoxEHI0VtYmsKGKltZikdCuGs0qWTnaqJnItLOBOG+m/vPA
X-Gm-Gg: AZFdTZfyeMu8LnsW5t7gVBuj5iF4G30T8of7RlTdo68qJp8iC/mdcxzZpitFzlxlBPv
	xFYu06+3nhC4t6qkK9D8a+6r2I2GdN0vNzHepPZFvaVQ8v37DasRwJWC31meZpBoZ59fbPveXa/
	DdH+Z++Cij0u9DVWS6yd0z3Kw+7U5Y6sKIY0FkVEHMEvN0itcyUUlUNtJLYIPk/8h+2HelnmW6Y
	hajO0PApSVqYodk8FjH8qcC6P5qDCm158SnlOsGyJUpbpNI45pVyj3XYl4b6putW3dgTUvKEQay
	zbn7kfMfPWKK6+LXVdo7lfV6YRsKQ4NL/DEUueDgg0Tfe2+9StXJInWI6Uar52hAVNorOzGeYi6
	TiqP4anXEAwkNgucS4IPMJDukmt0oDnn3yoKVXJrTyvlntmRknCoVvT/ZuuRqiwFfcCOvnN0AyI
	cSenOZXhz3ipVW3lHPt02pXxSmBVOEGc43rcXBdT6+wIQntpfjV2TVFuQ0NnIU8xk+lsQAiFAsF
	KApfTFlcGLYQxIlJiHG1Nj6iILijtO1yAoERI3mIgXMckp0DYNDlqSY03Z0ZODvRfXu8InqkJRe
	q7iKIiVz/l/G0NnPEGI2C+862ydg8a3/d0uruYU4SNgtt/hQ/TiDVddu6IuH27Y/J1F2KV22w/s
	ZzJjInRhekLLBFUcE3LmIuL55i+SvBO4e85TFOeuTycFV/pGUkRRjCrNLU+1GNBQBgZWwPn1I6P
	Q1sEWDtM2fV3zb3Q==
X-Received: by 2002:a05:7300:7304:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-389fc983d47mr5719225eec.36.1797199702263;
        Sun, 13 Dec 2026 14:08:22 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:22 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 07/12] server41tests: port the open state tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:32 +0800
Message-ID: <20261213220737.5175-8-evan.champion31@gmail.com>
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

Ports st_close.py and st_opendowngrade.py and the missing OPEN tests.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/__init__.py         |   2 +
 nfs4.1/server41tests/st_close.py         | 180 ++++++
 nfs4.1/server41tests/st_open.py          | 672 +++++++++++++++++++++++
 nfs4.1/server41tests/st_opendowngrade.py | 213 +++++++
 4 files changed, 1067 insertions(+)
 create mode 100644 nfs4.1/server41tests/st_close.py
 create mode 100644 nfs4.1/server41tests/st_opendowngrade.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index 83305b1..8fa052b 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -18,6 +18,8 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_write.py",
            "st_read.py",
            "st_commit.py",
+           "st_opendowngrade.py",
+           "st_close.py",
            "st_fslocations.py",
            "st_readdir.py",
            "st_readlink.py",
diff --git a/nfs4.1/server41tests/st_close.py b/nfs4.1/server41tests/st_close.py
new file mode 100644
index 0000000..f3d946e
--- /dev/null
+++ b/nfs4.1/server41tests/st_close.py
@@ -0,0 +1,180 @@
+# Tests ported from nfs4.0/servertests/st_close.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check, makeStaleId
+from .compat40 import ported40
+
+
+@ported40
+def testCloseCreate(t, env):
+    """CLOSE a normal created file
+
+    FLAGS: close all ported40
+    XDEPEND: MKFILE
+    CODE: CLOSE1
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.close_file(t.word(), fh, stateid)
+    check(res, msg="CLOSE a created file")
+
+@ported40
+def testCloseOpen(t, env):
+    """CLOSE a normal file which was opened without creation
+
+    FLAGS: close all ported40
+    XDEPEND: INIT LOOKFILE
+    CODE: CLOSE2
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.open_confirm(t.word(), env.opts.usefile)
+    res = c.close_file(t.word(), fh, stateid)
+    check(res, msg="CLOSE a non-create open")
+
+@ported40
+def testBadStateid(t, env):
+    """CLOSE should return NFS4ERR_BAD_STATEID if use a bad id
+
+    FLAGS: close badid all ported40
+    XDEPEND: MKFILE
+    CODE: CLOSE4
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.close_file(t.word(), fh, env.stateid0)
+    check(res, NFS4ERR_BAD_STATEID, "CLOSE with a bad stateid")
+
+@ported40
+def testOldStateid(t, env):
+    """CLOSE with old stateid should return NFS4ERR_OLD_STATEID
+
+    FLAGS: close oldid all ported40
+    XDEPEND: MKFILE
+    CODE: CLOSE5
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_file(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                        deny=OPEN4_SHARE_DENY_NONE)
+    check(res)
+    fh = res.resarray[-1].switch.switch.object
+    stateid = res.resarray[-2].switch.switch.stateid
+    c.confirm(t.word(), res)
+    # NFSv4.1 has no OPEN_CONFIRM to advance the seqid.  An OPEN upgrade
+    # does: "the server is required to increment the "seqid" field by one
+    # whenever it returns a stateid for the same state-owner/file/type
+    # combination and there is some change in the set of locks" (RFC 8881
+    # section 8.2.2).
+    c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                   deny=OPEN4_SHARE_DENY_NONE)
+    res = c.close_file(t.word(), fh, stateid)
+    # pynfs takes the strictest reading.  RFC 8881 section 8.2.4 only
+    # describes a validation procedure that "could be used", and it
+    # returns NFS4ERR_OLD_STATEID for a lower seqid.
+    check(res, NFS4ERR_OLD_STATEID, "CLOSE with an old stateid")
+
+@ported40
+def testStaleStateid(t, env):
+    """CLOSE with stale stateid should return NFS4ERR_BAD_STATEID
+
+    FLAGS: close staleid all ported40
+    XDEPEND: MKFILE
+    CODE: CLOSE6
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    # makeStaleId assumes the server puts a boot epoch in the first four
+    # bytes of the stateid other field.  The staleid flag pins this.
+    res = c.close_file(t.word(), fh, makeStaleId(stateid))
+    # RFC 8881 section 15.1.16.5: NFS4ERR_STALE_STATEID "is moot in
+    # NFSv4.1", and section 15.2 does not list it for CLOSE.  A stateid
+    # that designates no state gets NFS4ERR_BAD_STATEID (section 8.2.4).
+    check(res, NFS4ERR_BAD_STATEID, "CLOSE with a stale stateid")
+
+@ported40
+def testNoCfh(t, env):
+    """CLOSE with no (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: close emptyfh all ported40
+    XDEPEND: MKFILE
+    CODE: CLOSE7
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.close_file(t.word(), None, stateid)
+    check(res, NFS4ERR_NOFILEHANDLE, "CLOSE with no <cfh>")
+
+@ported40
+def testTimedoutClose1(t, env):
+    """CLOSE: Try to close file after timed out
+
+    A revoked stateid gets NFS4ERR_EXPIRED or NFS4ERR_ADMIN_REVOKED
+    (RFC 8881 sections 8.4.3 and 8.2.4).
+
+    FLAGS: close timed all ported40
+    XDEPEND: MKFILE
+    CODE: CLOSE8
+    """
+    c = env.c1
+    c.init_connection()
+    sleeptime = c.getLeaseTime() * 2
+    fh, stateid = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_WRITE,
+                                   attrs={FATTR4_MODE: 0o666})
+    env.sleep(sleeptime)
+    # Conflicting open should force server to drop state
+    c2 = env.c2
+    c2.init_connection()
+    c2.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_WRITE)
+    res = c.close_file(t.word(), fh, stateid)
+    # RFC 8881 section 8.4.3: a server that frees the state of an
+    # expired client "may choose to invalidate the session and the
+    # associated client ID", and the client "will receive an
+    # NFS4ERR_BADSESSION error"; otherwise the stateid gets
+    # NFS4ERR_EXPIRED.  The 4.0 test accepted only NFS4ERR_EXPIRED.
+    # Section 8.2.4 also allows NFS4ERR_ADMIN_REVOKED for revoked state.
+    check(res, [NFS4ERR_EXPIRED, NFS4ERR_ADMIN_REVOKED, NFS4ERR_BADSESSION],
+          "CLOSE after lease timeout")
+
+@ported40
+def testTimedoutClose2(t, env):
+    """CLOSE: Try to close file after timed out with locks held
+
+    A revoked stateid gets NFS4ERR_EXPIRED or NFS4ERR_ADMIN_REVOKED
+    (RFC 8881 sections 8.4.3 and 8.2.4).
+
+    FLAGS: close timed all ported40
+    XDEPEND: MKFILE
+    CODE: CLOSE9
+    """
+    c = env.c1
+    c.init_connection()
+    sleeptime = c.getLeaseTime() * 2
+    fh, stateid = c.create_confirm(t.word(), deny=OPEN4_SHARE_DENY_WRITE,
+                                   attrs={FATTR4_MODE: 0o666})
+    res = c.lock_file(t.word(), fh, stateid)
+    check(res)
+    env.sleep(sleeptime)
+    # Conflicting open should force server to drop state
+    c2 = env.c2
+    c2.init_connection()
+    c2.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_WRITE)
+    res = c.close_file(t.word(), fh, stateid)
+    # RFC 8881 section 8.4.3: a server that frees the state of an
+    # expired client "may choose to invalidate the session and the
+    # associated client ID", and the client "will receive an
+    # NFS4ERR_BADSESSION error"; otherwise the stateid gets
+    # NFS4ERR_EXPIRED.  The 4.0 test accepted only NFS4ERR_EXPIRED.
+    # Section 8.2.4 also allows NFS4ERR_ADMIN_REVOKED for revoked state.
+    check(res, [NFS4ERR_EXPIRED, NFS4ERR_ADMIN_REVOKED, NFS4ERR_BADSESSION],
+          "CLOSE after lease timeout with lock held")
+
+# Not ported: CLOSE3 (bad seqid), CLOSE10, CLOSE11 and CLOSE12 (seqid
+# replay).  In NFSv4.1 "the server MUST ignore seqid" (RFC 8881 section
+# 18.2.3), because "state-owner-based seqids have been replaced by the
+# sequence ID in the SEQUENCE operation" (section 8.8).
diff --git a/nfs4.1/server41tests/st_open.py b/nfs4.1/server41tests/st_open.py
index c7ac94f..2e246fd 100644
--- a/nfs4.1/server41tests/st_open.py
+++ b/nfs4.1/server41tests/st_open.py
@@ -3,6 +3,8 @@ from xdrdef.nfs4_const import *
 
 from .environment import check, fail, unsupported, create_file, open_file, close_file, write_file, read_file
 from .environment import open_create_file_op, do_getattrdict
+from .environment import checkdict, get_invalid_utf8strings
+from .compat40 import ported40
 from xdrdef.nfs4_type import open_owner4, openflag4, createhow4, open_claim4
 from xdrdef.nfs4_type import creatverfattr, fattr4, stateid4, locker4, lock_owner4
 from xdrdef.nfs4_type import open_to_lock_owner4, nfsace4
@@ -652,3 +654,673 @@ def testOpenCreateModeACLConflict(t, env):
 
     res = close_file(sess, fh3, stateid=stateid3)
     check(res)
+
+#
+# Tests ported from nfs4.0/servertests/st_open.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.  A 4.0 code that this file already uses gets the
+# suffix -40.  OPEN30 and OPEN31 are not ported: they test the OPEN
+# seqid, which "is not used in NFSv4.1" and which "the server MUST
+# ignore" (RFC 8881 section 18.16.3).
+#
+
+def get_bitnumattr_dict():
+    """The 4.0 nfs4lib.get_bitnumattr_dict(): attribute names by number"""
+    return nfs4lib.bitnum2attr
+
+
+# Any test that uses create_confirm should depend on this test
+@ported40
+def testOpen(t, env):
+    """OPEN normal file with CREATE and GUARDED flags
+
+    FLAGS: open openconfirm all ported40
+    XDEPEND: INIT
+    CODE: MKFILE
+    """
+    c = env.c1
+    c.init_connection()
+    c.create_confirm(t.word())
+
+@ported40
+def testCreateUncheckedFile(t, env):
+    """OPEN normal file with create and unchecked flags
+
+    FLAGS: open all ported40
+    XDEPEND: INIT
+    CODE: OPEN2-40
+    """
+    c = env.c1
+    c.init_connection()
+
+    # Create the file
+    orig_attrs = { FATTR4_MODE: 0o644, FATTR4_SIZE: 32 }
+    res = c.create_file(t.word(), attrs=orig_attrs,  deny=OPEN4_SHARE_DENY_NONE)
+    check(res, msg="Trying to create file %s" % t.word())
+    fh, stateid = c.confirm(t.word(), res)
+    rcvd_attrs = c.do_getattrdict(fh, orig_attrs.keys())
+    checkdict(orig_attrs, rcvd_attrs, get_bitnumattr_dict(),
+              "Checking attrs on creation")
+    # Create the file again...it should ignore attrs
+    attrs = { FATTR4_MODE: 0o600, FATTR4_SIZE: 16 }
+    res = c.create_file(t.word(), attrs=attrs,  deny=OPEN4_SHARE_DENY_NONE)
+    check(res, msg="Trying to recreate file %s" % t.word())
+    fh, stateid = c.confirm(t.word(), res)
+    rcvd_attrs = c.do_getattrdict(fh, orig_attrs.keys())
+    checkdict(orig_attrs, rcvd_attrs, get_bitnumattr_dict(),
+              "Attrs on recreate should be ignored")
+    # Create the file again, should truncate size to 0 and ignore other attrs
+    attrs = { FATTR4_MODE: 0o600, FATTR4_SIZE: 0 }
+    res = c.create_file(t.word(), attrs=attrs,  deny=OPEN4_SHARE_DENY_NONE)
+    check(res, msg="Trying to truncate file %s" % t.word())
+    fh, stateid = c.confirm(t.word(), res)
+    rcvd_attrs = c.do_getattrdict(fh, orig_attrs.keys())
+    expect = { FATTR4_MODE: 0o644, FATTR4_SIZE: 0 }
+    checkdict(expect, rcvd_attrs, get_bitnumattr_dict(),
+              "Attrs on recreate should be ignored, except for size")
+
+@ported40
+def testCreatGuardedFile(t, env):
+    """OPEN normal file with create and guarded flags
+
+    FLAGS: open all ported40
+    XDEPEND: INIT
+    CODE: OPEN3
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_file(t.word(), mode=GUARDED4)
+    check(res, msg="Trying to do guarded create of file %s" % t.word())
+    c.confirm(t.word(), res)
+    # Create the file again, should return an error
+    res = c.create_file(t.word(), mode=GUARDED4)
+    check(res, NFS4ERR_EXIST,
+          "Trying to do guarded recreate of file %s" % t.word())
+
+# FRED - CITI does not return an attr - warn about this?
+@ported40
+def testCreatExclusiveFile(t, env):
+    """OPEN normal file with create and exclusive flags
+
+    FLAGS: open all ported40
+    XDEPEND: INIT
+    CODE: OPEN4
+    """
+    c = env.c1
+    c.init_connection()
+    # Create the file
+    res = c.create_file(t.word(), mode=EXCLUSIVE4, verifier=b'12345678', deny=OPEN4_SHARE_DENY_NONE)
+    # The 4.0 original also accepts NFS4ERR_NOTSUPP.  OPEN cannot return
+    # it in NFSv4.1 (RFC 8881 section 15.2), so the 4.1 port drops it.
+    check(res, [NFS4_OK, NFS4ERR_INVAL],
+              "Trying to do exclusive create of file %s" % t.word())
+    # NFSv4.1: a server with a persistent reply cache or pNFS "MUST
+    # return NFS4ERR_INVAL" for EXCLUSIVE4 (RFC 8881 section 18.16.3).
+    if res.status == NFS4ERR_INVAL:
+        t.fail_support("EXCLUSIVE4 not supported on this session")
+    fh, stateid = c.confirm(t.word(), res)
+    # Create the file again, should return an error
+    res = c.create_file(t.word(), mode=EXCLUSIVE4, verifier=b'87654321', deny=OPEN4_SHARE_DENY_NONE)
+    check(res, NFS4ERR_EXIST,
+          "Trying to do exclusive recreate of file %s" % t.word())
+    # Create with same verifier should return same object
+    res = c.create_file(t.word(), mode=EXCLUSIVE4, verifier=b'12345678', deny=OPEN4_SHARE_DENY_NONE)
+    check(res, msg="Trying to do exclusive recreate of file %s" % t.word())
+    newfh, stateid = c.confirm(t.word(), res)
+    if fh != newfh:
+        t.fail("Filehandle changed on duplicate exclusive create")
+
+@ported40
+def testOpenFile(t, env):
+    """OPEN normal file with nocreate flag
+
+    FLAGS: open openconfirm file all ported40
+    XDEPEND: INIT LOOKFILE
+    CODE: OPEN5
+    """
+    c = env.c1
+    c.init_connection()
+    c.open_confirm(t.word(), env.opts.usefile)
+
+@ported40
+def testOpenVaporFile(t, env):
+    """OPEN non-existant file with nocreate flag should return NFS4ERR_NOENT
+
+    FLAGS: open all ported40
+    XDEPEND: INIT MKDIR
+    CODE: OPEN6-40
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_obj(c.homedir + [t.word()])
+    check(res)
+    res = c.open_file(t.word(), c.homedir + [t.word(), b'vapor'])
+    check(res, NFS4ERR_NOENT,
+          "Trying to open nonexistant file %s/vapor" % t.word())
+
+
+@ported40
+def testDir(t, env):
+    """OPEN with a directory should return NFS4ERR_ISDIR
+
+    FLAGS: open dir all ported40
+    XDEPEND: INIT LOOKDIR
+    CODE: OPEN7d
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.open_file(t.word(), env.opts.usedir)
+    check(res, NFS4ERR_ISDIR, "Trying to OPEN dir")
+
+@ported40
+def testLink(t, env):
+    """OPEN with a symlink should return NFS4ERR_SYMLINK
+
+    FLAGS: open symlink all ported40
+    XDEPEND: INIT LOOKLINK
+    CODE: OPEN7a
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.open_file(t.word(), env.opts.uselink)
+    check(res, NFS4ERR_SYMLINK, "Trying to OPEN symbolic link")
+
+@ported40
+def testBlock(t, env):
+    """OPEN with a block device should return NFS4ERR_WRONG_TYPE
+
+    FLAGS: open block all ported40
+    XDEPEND: INIT LOOKBLK
+    CODE: OPEN7b
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.open_file(t.word(), env.opts.useblock)
+    # NFSv4.1: "If the component is neither of those but not an ordinary
+    # file, the error NFS4ERR_WRONG_TYPE is returned" (RFC 8881 section
+    # 18.16.4).  NFSv4.0 returned NFS4ERR_SYMLINK.
+    check(res, NFS4ERR_WRONG_TYPE, "Trying to OPEN block device")
+
+@ported40
+def testChar(t, env):
+    """OPEN with a character device should return NFS4ERR_WRONG_TYPE
+
+    FLAGS: open char all ported40
+    XDEPEND: INIT LOOKCHAR
+    CODE: OPEN7c
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.open_file(t.word(), env.opts.usechar)
+    # NFSv4.1: "If the component is neither of those but not an ordinary
+    # file, the error NFS4ERR_WRONG_TYPE is returned" (RFC 8881 section
+    # 18.16.4).  NFSv4.0 returned NFS4ERR_SYMLINK.
+    check(res, NFS4ERR_WRONG_TYPE, "Trying to OPEN character device")
+
+@ported40
+def testSocket(t, env):
+    """OPEN with a socket should return NFS4ERR_WRONG_TYPE
+
+    FLAGS: open socket all ported40
+    XDEPEND: INIT LOOKSOCK
+    CODE: OPEN7s
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.open_file(t.word(), env.opts.usesocket)
+    # NFSv4.1: "If the component is neither of those but not an ordinary
+    # file, the error NFS4ERR_WRONG_TYPE is returned" (RFC 8881 section
+    # 18.16.4).  NFSv4.0 returned NFS4ERR_SYMLINK.
+    check(res, NFS4ERR_WRONG_TYPE, "Trying to OPEN socket")
+
+@ported40
+def testFifo(t, env):
+    """OPEN with a fifo should return NFS4ERR_WRONG_TYPE
+
+    FLAGS: open fifo all ported40
+    XDEPEND: INIT LOOKFIFO
+    CODE: OPEN7f
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.open_file(t.word(), env.opts.usefifo)
+    # NFSv4.1: "If the component is neither of those but not an ordinary
+    # file, the error NFS4ERR_WRONG_TYPE is returned" (RFC 8881 section
+    # 18.16.4).  NFSv4.0 returned NFS4ERR_SYMLINK.
+    check(res, NFS4ERR_WRONG_TYPE, "Trying to OPEN fifo")
+
+@ported40
+def testNoFh(t, env):
+    """OPEN should fail with NFS4ERR_NOFILEHANDLE if no (cfh)
+
+    FLAGS: open emptyfh all ported40
+    XDEPEND: INIT
+    CODE: OPEN8-40
+    """
+    c = env.c1
+    c.init_connection()
+    ops = [c.open(t.word(), t.word())]
+    res = c.compound(ops)
+    c.advance_seqid(t.word(), res)
+    check(res, NFS4ERR_NOFILEHANDLE, "OPEN with no <cfh>")
+
+@ported40
+def testZeroLenName(t, env):
+    """OPEN with zero length name should return NFS4ERR_INVAL
+
+    FLAGS: open all ported40
+    XDEPEND: INIT
+    CODE: OPEN10
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_file(t.word(), c.homedir + [b''])
+    check(res, NFS4ERR_INVAL, "OPEN with zero-length name")
+
+@ported40
+def testLongName(t, env):
+    """OPEN should fail with NFS4ERR_NAMETOOLONG with long filenames
+
+    FLAGS: open longname all ported40
+    XDEPEND: INIT
+    CODE: OPEN11-40
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_file(t.word(),  c.homedir + [env.longname])
+    check(res, NFS4ERR_NAMETOOLONG, "OPEN with very long name")
+
+@ported40
+def testNotDir(t, env):
+    """OPEN with cfh not a directory should return NFS4ERR_NOTDIR
+
+    FLAGS: open file all ported40
+    XDEPEND: INIT LOOKFILE
+    CODE: OPEN12-40
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.open_file(t.word(), env.opts.usefile + [b'foo'])
+    check(res, NFS4ERR_NOTDIR, "Trying to OPEN with cfh a file")
+
+@ported40
+def testInvalidUtf8(t, env):
+    """OPEN with bad UTF-8 name strings should return NFS4ERR_INVAL
+
+    FLAGS: open utf8 ganesha ported40
+    XDEPEND: MKDIR
+    CODE: OPEN13-40
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_obj(c.homedir + [t.word()])
+    check(res)
+    for name in get_invalid_utf8strings():
+        res = c.create_file(t.word(), c.homedir + [t.word(), name])
+        check(res, NFS4ERR_INVAL, "Trying to open file with invalid utf8 "
+                                  "name %s/%s" % (t.word(), repr(name)[1:-1]))
+
+@ported40
+def testInvalidAttrmask(t, env):
+    """OPEN should fail with NFS4ERR_INVAL on invalid attrmask
+
+    Comments: We are using a read-only attribute on OPEN, which
+    should return NFS4ERR_INVAL.
+
+    FLAGS: open all ported40
+    XDEPEND: INIT
+    CODE: OPEN14-40
+    """
+    c = env.c1
+    c.init_connection()
+    res = c.create_file(t.word(), attrs={FATTR4_LINK_SUPPORT: TRUE})
+    check(res, NFS4ERR_INVAL, "Trying to OPEN with read-only attribute")
+
+@ported40
+def testUnsupportedAttributes(t, env):
+    """OPEN should fail with NFS4ERR_ATTRNOTSUPP on unsupported attrs
+
+    FLAGS: open all ported40
+    XDEPEND: INIT LOOKFILE
+    CODE: OPEN15
+    """
+    c = env.c1
+    c.init_connection()
+    supported = c.supportedAttrs(env.opts.usefile)
+    count = 0
+    for attr in env.attr_info:
+        if attr.writable and not supported & attr.mask:
+            count += 1
+            res = c.create_file(t.word(), attrs={attr.bitnum : attr.sample})
+            if env.opts.minorversion < 2 and attr.bitnum > FATTR4_FS_CHARSET_CAP:
+                # An NFSv4.2 attribute sent with minor version 1.  RFC 8178
+                # section 8.2: "When an attribute is used that is not known
+                # in the specified minor version, NFS4ERR_INVAL (as opposed
+                # to NFS4ERR_ATTRNOTSUPP) should be returned."
+                check(res, NFS4ERR_INVAL, warnlist=[NFS4ERR_ATTRNOTSUPP],
+                      msg="OPEN with attr %s, which minor version 1 does "
+                      "not define" % attr.name)
+                continue
+            check(res, NFS4ERR_ATTRNOTSUPP,
+                  "Trying to OPEN with unsupported attribute")
+    if count==0:
+        t.pass_warn("There were no unsupported writable attributes, "
+                    "nothing tested")
+
+@ported40
+def testClaimPrev(t, env):
+    """OPEN with CLAIM_PREVIOUS should return NFS4ERR_RECLAIM_BAD
+
+    Note this assumes test is run after grace period has expired.
+    (To actually ensure return of _NO_GRACE, see REBT3 test)
+
+    FLAGS: open all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN16
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.open_file(t.word(), fh, claim_type=CLAIM_PREVIOUS, deleg_type=OPEN_DELEGATE_NONE)
+    check(res, [NFS4ERR_RECLAIM_BAD, NFS4ERR_NO_GRACE],
+            "Trying to OPEN with CLAIM_PREVIOUS")
+
+@ported40
+def testModeChange(t, env):
+    """OPEN conflicting with mode bits
+
+    FLAGS: open all mode000 ported40
+    XDEPEND: MODE MKFILE
+    CODE: OPEN17
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.close_file(t.word(), fh, stateid)
+    check(res)
+    ops = c.use_obj(fh) + [c.setattr({FATTR4_MODE:0})]
+    res = c.compound(ops)
+    check(res, msg="Setting mode of file %s to 0o000" % t.word())
+    res = c.open_file(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                      deny=OPEN4_SHARE_DENY_NONE)
+    if env.opts.uid == 0:
+        check(res, [NFS4_OK, NFS4ERR_ACCESS], "Opening file %s with mode=0o000" % t.word())
+    else:
+        check(res, NFS4ERR_ACCESS, "Opening file %s with mode=0o000" % t.word())
+
+@ported40
+def testShareConflict1(t, env):
+    """OPEN conflicting with previous share
+    FLAGS: open all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN18
+    """
+    c = env.c1
+    c.init_connection()
+    file = c.homedir + [t.word()]
+    c.create_confirm(t.word(), file, access=OPEN4_SHARE_ACCESS_BOTH)
+    res = c.open_file(t.word(2), file, deny=OPEN4_SHARE_DENY_WRITE)
+    check(res, NFS4ERR_SHARE_DENIED,
+          "Trying to open a file with deny=WRITE "
+          "that was already opened with access=WRITE")
+
+@ported40
+def testFailedOpen(t, env):
+    """MULTIPLE: failed open should not mess up other clients' filehandles
+
+    FLAGS: open all ported40
+    XDEPEND: MKFILE MODE MKDIR
+    CODE: OPEN20
+    """
+    c1 = env.c1
+    c1.init_connection()
+    # Client 1: create a file and deny others access
+    fh, stateid = c1.create_confirm(t.word())
+    ops = c1.use_obj(fh) + [c1.setattr({FATTR4_MODE: 0o700})]
+    check(c1.compound(ops))
+    # Client 2: try to open the file
+    c2 = env.c2
+    c2.init_connection()
+    res = c2.open_file(t.word())
+    # The 4.0 original expects only NFS4ERR_ACCESS.  The open also asks for
+    # deny WRITE against client 1's open (access BOTH), so NFS4ERR_SHARE_DENIED
+    # applies too, and RFC 8881 section 9.7 does not order the two errors.
+    check(res, [NFS4ERR_ACCESS, NFS4ERR_SHARE_DENIED],
+          "Opening file with mode 0o700 as 'other'")
+    # Client 1: try to use fh, stateid
+    res1 = c1.lock_file(t.word(), fh, stateid)
+    check(res1, msg="Locking file after another client had a failed open")
+    res = c1.write_file(fh, b'data', 0, stateid)
+    check(res, msg="Writing with write lock")
+    res = c1.unlock_file(1, fh, res1.lockid)
+    check(res, msg="Unlocking file after write")
+    res = c1.close_file(t.word(), fh, stateid)
+    check(res, msg="Closing file after lock/write/unlock sequence")
+
+@ported40
+def testDenyRead1(t, env):
+    """OPEN with access=read on a read-denied file
+
+    FLAGS: open all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN21
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_READ)
+    # Same owner, should fail despite already having read access
+    # This is stated in both 14.2.16 and 8.9
+    res = c.open_file(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                      deny=OPEN4_SHARE_DENY_NONE)
+    check(res, NFS4ERR_SHARE_DENIED,
+          "OPEN with access==read on a read-denied file")
+
+@ported40
+def testDenyRead2(t, env):
+    """OPEN with access=read on a read-denied file
+
+    NFS4ERR_SHARE_DENIED return is specified in 14.2.16
+    NFS4ERR_DENIED return is specified in  8.9
+
+    FLAGS: open all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN22
+    """
+    c = env.c1
+    c.init_connection()
+    file = c.homedir + [t.word()]
+    fh, stateid = c.create_confirm(t.word(1), file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_READ)
+    res = c.open_file(t.word(2), file, access=OPEN4_SHARE_ACCESS_READ,
+                      deny=OPEN4_SHARE_DENY_NONE)
+    check(res, NFS4ERR_SHARE_DENIED,
+          "OPEN with access==read on a read-denied file")
+
+@ported40
+def testDenyRead3(t, env):
+    """READ on a read-denied file
+
+    NFS4ERR_LOCKED return is specified in 8.1.4:
+        seems to apply to conflicts due to an OPEN(deny=x)
+    NFS4ERR_ACCESS return is specified in 14.2.16:
+        seems to apply to principle not having access to file
+    NFS4ERR_OPENMODE return is specified in 8.1.4:
+        (does not apply to special stateids) Why is this again?
+        seems to apply to doing WRITE on OPEN(allow=read)
+
+    FLAGS: open read all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN23
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(),
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_READ)
+    res = c.write_file(fh, b'data', 0, stateid)
+    check(res)
+    # Try to read file w/o opening
+    res = c.read_file(fh)
+    check(res, NFS4ERR_LOCKED, "Trying to READ a read-denied file")
+
+@ported40
+def testDenyRead3a(t, env):
+    """READ on a access_write file
+
+    NFS4_OK is allowed per sect 8.1.4 of RFC, and many clients expect it
+
+    FLAGS: open read all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN23b
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(),
+                                   access=OPEN4_SHARE_ACCESS_WRITE,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    res = c.write_file(fh, b'data', 0, stateid)
+    check(res)
+    # Try to read file
+    res2 = c.read_file(fh, stateid=stateid)
+    check(res2, NFS4_OK, "Read an access_write file", [NFS4ERR_OPENMODE])
+
+@ported40
+def testDenyRead4(t, env):
+    """WRITE on a read-denied file
+
+    FLAGS: open write all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN24
+    """
+    c = env.c1
+    c.init_connection()
+    file = c.homedir + [t.word()]
+    fh1, stateid1 = c.create_confirm(t.word(1), file,
+                                     access=OPEN4_SHARE_ACCESS_BOTH,
+                                     deny=OPEN4_SHARE_DENY_READ)
+    res = c.write_file(fh1, b'data', 0, stateid1)
+    check(res)
+    # Try to write file
+    fh2, stateid2 = c.open_confirm(t.word(2), file,
+                                     access=OPEN4_SHARE_ACCESS_WRITE,
+                                     deny=OPEN4_SHARE_DENY_NONE)
+    res2 = c.write_file(fh2, b'data', 0, stateid2)
+    check(res2, msg="WRITE a read-denied file")
+
+@ported40
+def testDenyWrite1(t, env):
+    """OPEN with access=write on a write-denied file
+
+    FLAGS: open all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN25
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_WRITE)
+    # Same owner, should fail despite already having read access
+    # This is stated in both 14.2.16 and 8.9
+    res = c.open_file(t.word(), access=OPEN4_SHARE_ACCESS_WRITE,
+                      deny=OPEN4_SHARE_DENY_NONE)
+    check(res, NFS4ERR_SHARE_DENIED,
+          "OPEN with access==write on a write-denied file")
+
+@ported40
+def testDenyWrite2(t, env):
+    """OPEN with access=write on a write-denied file
+
+    NFS4ERR_SHARE_DENIED return is specified in 14.2.16
+    NFS4ERR_DENIED return is specified in  8.9
+
+    FLAGS: open all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN26
+    """
+    c = env.c1
+    c.init_connection()
+    file = c.homedir + [t.word()]
+    fh, stateid = c.create_confirm(t.word(1), file,
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_WRITE)
+    res = c.open_file(t.word(2), file, access=OPEN4_SHARE_ACCESS_WRITE,
+                      deny=OPEN4_SHARE_DENY_NONE)
+    check(res, NFS4ERR_SHARE_DENIED,
+          "OPEN with access==write on a write-denied file")
+
+@ported40
+def testDenyWrite3(t, env):
+    """WRITE a write-denied file
+
+    see OPEN23 comments
+
+    FLAGS: open write all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN27
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(),
+                                   access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_WRITE)
+    res = c.write_file(fh, b'data', 0, stateid)
+    check(res)
+    # Try to write using stateid=0
+    res = c.write_file(fh, b'moredata')
+    check(res, NFS4ERR_LOCKED, "Trying to WRITE a write-denied file")
+
+@ported40
+def testDenyWrite4(t, env):
+    """READ on a write-denied file
+
+    FLAGS: open read all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN28
+    """
+    c = env.c1
+    c.init_connection()
+    file = c.homedir + [t.word()]
+    fh1, stateid1 = c.create_confirm(t.word(1), file,
+                                     access=OPEN4_SHARE_ACCESS_BOTH,
+                                     deny=OPEN4_SHARE_DENY_WRITE)
+    res = c.write_file(fh1, b'data', 0, stateid1)
+    check(res)
+    # Try to read file
+    fh2, stateid2 = c.open_confirm(t.word(2), file,
+                                     access=OPEN4_SHARE_ACCESS_READ,
+                                     deny=OPEN4_SHARE_DENY_NONE)
+    res2 = c.read_file(fh2, stateid=stateid2)
+    check(res2, msg="READ a write-denied file")
+    if res2.eof != TRUE or res2.data != b'data':
+        t.fail("READ returned %s, expected 'data'" % repr(res2.data))
+
+
+@ported40
+def testUpgrades(t, env):
+    """OPEN read, write, and read-write, then close
+
+    Inspired by a linux nfsd regression: the final close closes all the
+    opens, and nfsd did that right, but some misaccounting somewhere
+    leaked a file reference with the result that the filesystem would be
+    unmountable after running this test.
+
+    FLAGS: open all ported40
+    XDEPEND: MKFILE
+    CODE: OPEN29
+    """
+    c = env.c1
+    c.init_connection()
+    file = c.homedir + [t.word()]
+    owner = t.word()
+    c.create_confirm(owner, file, access=OPEN4_SHARE_ACCESS_READ,
+                                     deny=OPEN4_SHARE_DENY_NONE)
+    c.open_file(owner, file, access=OPEN4_SHARE_ACCESS_WRITE,
+                                     deny=OPEN4_SHARE_DENY_NONE)
+    res = c.open_file(owner, file, access=OPEN4_SHARE_ACCESS_BOTH,
+                                     deny=OPEN4_SHARE_DENY_NONE)
+    check(res)
+    fh = res.resarray[-1].switch.switch.object
+    stateid = res.resarray[-2].switch.switch.stateid
+    c.close_file(owner, fh, stateid)
diff --git a/nfs4.1/server41tests/st_opendowngrade.py b/nfs4.1/server41tests/st_opendowngrade.py
new file mode 100644
index 0000000..9248119
--- /dev/null
+++ b/nfs4.1/server41tests/st_opendowngrade.py
@@ -0,0 +1,213 @@
+# Tests ported from nfs4.0/servertests/st_opendowngrade.py.  The tests keep their
+# 4.0 codes, carry the ported40 flag, and run over NFSv4.1 sessions
+# through compat40.
+from xdrdef.nfs4_const import *
+from .environment import check, makeStaleId
+from .compat40 import ported40
+
+@ported40
+def testRegularOpen(t, env):
+    """OPENDOWNGRADE on regular file
+
+    FLAGS: opendowngrade all ported40
+    XDEPEND: MKFILE
+    CODE: OPDG1
+    """
+    c = env.c1
+    c.init_connection()
+    c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_READ,
+                     deny=OPEN4_SHARE_DENY_NONE)
+    fh, stateid = c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                                 deny=OPEN4_SHARE_DENY_NONE)
+    res = c.downgrade_file(t.word(), fh, stateid, OPEN4_SHARE_ACCESS_READ,
+                           deny=OPEN4_SHARE_DENY_NONE)
+    check(res, msg="OPENDOWNGRADE on regular file")
+
+@ported40
+def testNewState1(t, env):
+    """OPENDOWNGRADE to never opened mode should return NFS4ERR_INVAL
+
+    FLAGS: opendowngrade all ported40
+    XDEPEND: MKFILE
+    CODE: OPDG2
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                                   deny=OPEN4_SHARE_DENY_NONE)
+    # pynfs takes the strictest reading.  RFC 8881 section 18.18.3 says
+    # the server SHOULD return NFS4ERR_INVAL here, not MUST.
+    res = c.downgrade_file(t.word(), fh, stateid, OPEN4_SHARE_ACCESS_READ,
+                           deny=OPEN4_SHARE_DENY_NONE)
+    check(res, NFS4ERR_INVAL, "OPENDOWNGRADE to never opened mode")
+
+@ported40
+def testNewState2(t, env):
+    """OPENDOWNGRADE to never opened mode should return NFS4ERR_INVAL
+
+    FLAGS: opendowngrade all ported40
+    XDEPEND: MKFILE
+    CODE: OPDG3
+    """
+    c = env.c1
+    c.init_connection()
+    c.create_confirm(t.word(), access=OPEN4_SHARE_ACCESS_WRITE,
+                     deny=OPEN4_SHARE_DENY_NONE)
+    fh, stateid = c.open_confirm(t.word(), access=OPEN4_SHARE_ACCESS_BOTH,
+                                 deny=OPEN4_SHARE_DENY_NONE)
+    # pynfs takes the strictest reading.  RFC 8881 section 18.18.3 says
+    # the server SHOULD return NFS4ERR_INVAL here, not MUST.
+    res = c.downgrade_file(t.word(), fh, stateid, OPEN4_SHARE_ACCESS_READ,
+                           deny=OPEN4_SHARE_DENY_NONE)
+    check(res, NFS4ERR_INVAL, "OPENDOWNGRADE to never opened mode")
+
+@ported40
+def testBadStateid(t, env):
+    """OPENDOWNGRADE with bad stateid should return NFS4ERR_BAD_STATEID
+
+    FLAGS: opendowngrade badid all ported40
+    XDEPEND: MKFILE
+    CODE: OPDG5
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.downgrade_file(t.word(), fh, env.stateid0)
+    check(res, NFS4ERR_BAD_STATEID, "OPENDOWNGRADE with bad stateid")
+
+@ported40
+def testStaleStateid(t, env):
+    """OPENDOWNGRADE with stale stateid should return NFS4ERR_BAD_STATEID
+
+    FLAGS: opendowngrade staleid all ported40
+    XDEPEND: MKFILE
+    CODE: OPDG6
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    # makeStaleId assumes the server puts a boot epoch in the first four
+    # bytes of the stateid other field.  The staleid flag pins this.
+    res = c.downgrade_file(t.word(), fh, makeStaleId(stateid))
+    # RFC 8881 section 15.1.16.5: NFS4ERR_STALE_STATEID "is moot in
+    # NFSv4.1", and section 15.2 does not list it for OPEN_DOWNGRADE.  A
+    # stateid that designates no state gets NFS4ERR_BAD_STATEID (section
+    # 8.2.4).
+    check(res, NFS4ERR_BAD_STATEID, "OPENDOWNGRADE with stale stateid")
+
+@ported40
+def testOldStateid(t, env):
+    """OPENDOWNGRADE with old stateid should return NFS4ERR_OLD_STATEID
+
+    FLAGS: opendowngrade oldid all ported40
+    XDEPEND: MKFILE
+    CODE: OPDG7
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
+    res = c.downgrade_file(t.word(), fh, oldstateid,
+                           deny=OPEN4_SHARE_DENY_NONE)
+    # pynfs takes the strictest reading.  RFC 8881 section 8.2.4 only
+    # describes a validation procedure that "could be used", and it
+    # returns NFS4ERR_OLD_STATEID for a lower seqid.
+    check(res, NFS4ERR_OLD_STATEID, "OPENDOWNGRADE with old stateid")
+
+@ported40
+def testNoFh(t, env):
+    """OPENDOWNGRADE with no (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: opendowngrade emptyfh all ported40
+    XDEPEND: MKFILE
+    CODE: OPDG8
+    """
+    c = env.c1
+    c.init_connection()
+    fh, stateid = c.create_confirm(t.word())
+    res = c.downgrade_file(t.word(), None, stateid)
+    check(res, NFS4ERR_NOFILEHANDLE, "OPENDOWNGRADE with no <cfh>")
+
+# Not ported: OPDG4 (bad seqid).  In NFSv4.1 the OPEN_DOWNGRADE "seqid
+# argument is not used in NFSv4.1, MAY be any value, and MUST be ignored
+# by the server" (RFC 8881 section 18.18.3).
+
+# NOTE: retired test codes, please do not reuse:
+# OPDG9a
+# OPDG9b
+# OPDG9c
+# OPDG9d
+# OPDG9f
+# OPDG9s
+
+class open_sequence:
+    def __init__(self, client, owner):
+        self.client = client
+        self.owner = owner
+    def open(self, access):
+        self.fh, self.stateid = self.client.create_confirm(self.owner,
+                                                           access=access,
+                                                           deny=OPEN4_SHARE_DENY_NONE,
+                                                           mode=UNCHECKED4)
+    def downgrade(self, access):
+        res = self.client.downgrade_file(self.owner, self.fh, self.stateid,
+                                         access=access,
+                                         deny=OPEN4_SHARE_DENY_NONE)
+        check(res)
+        self.stateid = res.stateid
+    def close(self):
+        # The result is not checked.  A server may return
+        # NFS4ERR_LOCKS_HELD for a CLOSE with locks still held
+        # (RFC 8881 section 18.2.3), as the 4.0 original allows.
+        self.client.close_file(self.owner, self.fh, self.stateid)
+    def lock(self, type):
+        res = self.client.lock_file(self.owner, self.fh, self.stateid,
+                    type=type)
+        check(res)
+
+@ported40
+def testOpenDowngradeSequence(t, env):
+    """test complex upgrade/downgrade sequence
+
+    FLAGS: opendowngrade all ported40
+    XDEPEND: MKFILE
+    CODE:OPDG10
+    """
+    c = env.c1
+    c.init_connection()
+    os = open_sequence(c, t.word())
+    os.open(     OPEN4_SHARE_ACCESS_READ)
+    os.open(     OPEN4_SHARE_ACCESS_WRITE)
+    os.downgrade(OPEN4_SHARE_ACCESS_READ)
+    os.open(     OPEN4_SHARE_ACCESS_WRITE)
+    os.downgrade(OPEN4_SHARE_ACCESS_READ)
+    os.open(     OPEN4_SHARE_ACCESS_WRITE)
+    os.downgrade(OPEN4_SHARE_ACCESS_WRITE)
+    os.open(     OPEN4_SHARE_ACCESS_READ)
+    os.close()
+
+@ported40
+def testOpenDowngradeLock(t, env):
+    """Try open, lock, open, downgrade, close
+
+    FLAGS: opendowngrade all lock ported40
+    CODE: OPDG11
+    """
+    c= env.c1
+    c.init_connection()
+    os = open_sequence(c, t.word())
+    os.open(OPEN4_SHARE_ACCESS_BOTH)
+    os.lock(READ_LT)
+    os.open(OPEN4_SHARE_ACCESS_READ)
+    os.downgrade(OPEN4_SHARE_ACCESS_READ)
+    os.close()
-- 
2.54.0 (Apple Git-157)

