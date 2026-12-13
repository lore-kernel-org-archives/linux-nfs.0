Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199687;
	b=0b5F3A3k04pOIgF2hC5A2hgVkAoBSklVGJTnSt/H8EmVnD6fY9rKfJYpXjO6IRz+Z6CT
	 I4B6phgMB0a20wvvpNMD5Bw2shxRf/sYGwdyx78+e3U6VBqxNK9ajzmEYelWCS60R/SUf
	 g+f6yIsRnAy/1Of30I/pXeNA1xCF4BFoag7SzCltIuNo32XlZl8C7PtRFZlv14eC18nDb
	 avjNi5Jcl+gj9WlsMR4uBCEAFWM9sIDCTdcR+J5H2HbzGPERJhQXCD+id853kvIqbf9b2
	 ByRbndmHmEHqO1poAWQ4iWJ0s2tFR/oiKjZVg5HvbNHMSmnfrDXV/0N3oY1gQ+WdK6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LSzFCh16VE6+JcJXSObYkm3qThbFShFH2wC8SmumtE0=;
	b=30bBMc6cauvf6EdZEF5hOGrgUlbdwJae3u3Kol0u5I1MrBcLr5OzQJ1GjVvLZFLGq3y9
	 oXvhVe4wEl0NEZ6m7TRJZTFHVrvnRT06o09QIqxudOnopbiWIK/WPATPhmYLCe3OfLkzE
	 lTwFoqiiqRCpI4H3kVDODnWB16hdb6PIxP0rivdM3fIPYUx128fUl9o/AYVTdPRmY2pXZ
	 fE5s1MCblWgcuLlzZXpc/idoPOuyuMtgO6TXzmV7upOoImr8P5W0+ixo+YRDITdZ7cbGt
	 /xtEuLnPVoGrB45PkVNm3V2UhMwpxpQIS8eAe3tJV4bsIKnHTQT2CO1sqi8q/G+oOsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZvuBVJ5;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A90D606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A90D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZvuBVJ5
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so1314371c88.0
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199686; x=1797804486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LSzFCh16VE6+JcJXSObYkm3qThbFShFH2wC8SmumtE0=;
        b=VZvuBVJ5dOKlfxC1BzLNRVjmz2Y6acHD1IPntpt8wEska0bWHUx/Zyhb1lDdlZYavr
         P5EEucfsncTE1ltmxXEsApcEORSNppL3gTxmH3ZhC1RPw4qw/YQvZ1i4DS73f3BCDvu3
         DGVrAJtnWjtlPtGy8oicBQLQg9FpU+JrguxFFWSSOSSnudW6wbkwmg5aK1PwQNTnUr1q
         QjsesFeVVfuEeNvL3TWH2ehPk1hD8ImKh/wGrO/A2MxQRXCeXYUzgVTRnPI5I4t/f/Iw
         w2RsiqRDJV9joxFH7EDjYwWq3VwOrmAjTl1hiP7nLi4CYkUsfJTf5qerDgKwyMP7MLty
         xDXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199686; x=1797804486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LSzFCh16VE6+JcJXSObYkm3qThbFShFH2wC8SmumtE0=;
        b=Pu2InGIu1i7aJeVS/jcAIriKeLTPEY1S3gWO74AcgordjORDLXQOmEoe4fYyEw4tZO
         OIJsEJL8J1gOGhgizeSQhEmfBA1S83A5TUHzHVm59sRoktbPIvoE37ef85KHb4MM7ZIf
         AYSN+RhGWQfd5bpnNuaadyDRrlheIdLTq0FsjTNK+XP/cDmsrbkWrPCrJI4Tuv57hYIz
         +Jfzq7DzZ3xRqdQ0XHyuG6OJ7XkOjsMLiT4WVlzRG6fjpQa/7Ib+EA+vwxijW3XNFDVx
         em+AP2cwly40DJCphyiebK/J0ru465xOPrsPr6MXa60aylxT5hn0uDQrygy5rm9TCZnb
         oB6g==
X-Gm-Message-State: APuU4Z/TCBMg4cIBtCBFB7VeTxR0Hc93JZ3sJ1hfsNTmrDaVRa1TW13b
	DCQWphFum4W/m63dWy8c/WKOi256yBtuUF1QBCjnK29HaNaE6SnJ+Ou3eBeZEUbz
X-Gm-Gg: AZFdTZcyjdJO1YIqH7moRBdtzuxzIy8QNNtxvNJt5JwMifk+s9suHKvYaHllaOXLIJn
	3K0ISZppiNujmvXhMa7FtqrGtY/sZaD5MfPcE5mCX4NwvQnn0Nidp3uUyrc6qA1E4zvnr33J4R0
	gBpbI+ay2rCL+heaZr5O+fXp7ninhYTW4S/QogR62xjg6Twe8v8tiQ9rLnBMXjNbipaSAl8ByTc
	UeID3p6fbwfT8DAPxrnCPcOuEHjny0+kIlnC85mdrc6FdmSL0LKIEp9KfZ3//teine1XNMsUg0z
	zsm/NVVLkW9uUT81ycTi4ob7F/AdNPI5V9uqfcyM32VVz0QicmqF/c0Tvelc8fcj8xNK/srL/SK
	BZIY0+7aBtOhbWwd+zX+s9Eq89wyXqBnbdVoBIqgqbm++A+7OuOjAKaZxFRW7PINuiuu7V3bEFd
	DUGZb2am7RicKdrJtdTndhKIIHU3gfSLB1OMtyjr6TbptlZqowhmqTZlFujvpCUASiSBsFWLz+1
	NqE2KLJhcJNvGrZHSi8MRSdB0v01F+iMQN57YtVG4RiZMvolHr2vRAlWu7ctsMtGFUUXkgR/nOo
	7eMNzHSnT+XCVmDYm5XpJ9DUoFbwlAeAeS1fNRFkWAJ6j+kM+7Xpbh9Mxz04y4DMgprOTZ+ib8R
	Zm99sFdBZR0mHAMUurnupxeVWdnAl/FvvALSKpW3SsF9t0O/Uc6YG1Hx9+OU2YnCpoqdhpmujP7
	YPr37AV0dWBiIEixU=
X-Received: by 2002:a05:7023:e60:10b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1b62c3aaf66mr2504940c88.12.1797199685329;
        Sun, 13 Dec 2026 14:08:05 -0800 (PST)
Received: from localhost.localdomain (2400-ec40-1112-5b00-744b-c6c7-7c9b-d0d0.ip6.pentanet.network. [2400:ec40:1112:5b00:744b:c6c7:7c9b:d0d0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7755ce247sm1080397c88.12.2026.12.13.14.08.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 14:08:05 -0800 (PST)
From: Evan Champion <evan.champion31@gmail.com>
To: calum.mackay@cdmnet.org,
	jlayton@kernel.org,
	cel@kernel.org
Cc: linux-nfs@vger.kernel.org,
	Evan Champion <evan.champion31@gmail.com>
Subject: [PATCH 02/12] server41tests: port the VERIFY and NVERIFY tests from the 4.0 suite
Date: Mon, 14 Dec 2026 06:07:27 +0800
Message-ID: <20261213220737.5175-3-evan.champion31@gmail.com>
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

Rewrite st_verify.py and add st_nverify.py from the 4.0 tests. VERIFY and
NVERIFY share their helpers, so each case runs for both operations with
the opposite results expected (RFC 8881 sections 18.31.3 and 18.15.3). The
ported tests keep their 4.0 codes (VF1 to VF7, NVF1 to NVF7) and carry the
ported40 flag.

Add tests that have no 4.0 original. VF8r, VF8d, NVF8r and NVF8d send each
supported attribute back with the value GETATTR returned. VF9, VF10, NVF9
and NVF10 compare an ACL against the file's ACL, one that differs from it
and the file's own ACL and mode.

Signed-off-by: Evan Champion <evan.champion31@gmail.com>
---
 nfs4.1/server41tests/__init__.py   |   1 +
 nfs4.1/server41tests/st_nverify.py | 339 ++++++++++++
 nfs4.1/server41tests/st_verify.py  | 850 ++++++++++++++++-------------
 3 files changed, 805 insertions(+), 385 deletions(-)
 create mode 100644 nfs4.1/server41tests/st_nverify.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index f9756b5..98e35b5 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -12,6 +12,7 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_open.py",
            "st_delegation.py",
            "st_verify.py",
+           "st_nverify.py",
            "st_stateid.py",
            "st_getdevicelist.py",
            "st_lookupp.py",
diff --git a/nfs4.1/server41tests/st_nverify.py b/nfs4.1/server41tests/st_nverify.py
new file mode 100644
index 0000000..29a56c3
--- /dev/null
+++ b/nfs4.1/server41tests/st_nverify.py
@@ -0,0 +1,339 @@
+from xdrdef.nfs4_const import *
+from .st_verify import _try_mand, _try_type, _try_changed_size, \
+    _try_write_only, _try_unsupported, _try_each_attr, _try_acl_differs, \
+    _try_acl_same, _op
+from .environment import check
+
+# The 4.0 suite has these tests in nfs4.0/servertests/st_nverify.py.  The
+# helpers live in st_verify.py; True selects NVERIFY.
+
+def testMandFile(t, env):
+    """NVERIFY mandatory attributes against getattr
+
+    FLAGS: nverify file all ported40
+    CODE: NVF1r
+    """
+    _try_mand(t, env, env.opts.usefile, True)
+
+def testMandDir(t, env):
+    """NVERIFY mandatory attributes against getattr
+
+    FLAGS: nverify dir all ported40
+    CODE: NVF1d
+    """
+    _try_mand(t, env, env.opts.usedir, True)
+
+def testMandLink(t, env):
+    """NVERIFY mandatory attributes against getattr
+
+    FLAGS: nverify symlink all ported40
+    CODE: NVF1a
+    """
+    _try_mand(t, env, env.opts.uselink, True)
+
+def testMandBlock(t, env):
+    """NVERIFY mandatory attributes against getattr
+
+    FLAGS: nverify block all ported40
+    CODE: NVF1b
+    """
+    _try_mand(t, env, env.opts.useblock, True)
+
+def testMandChar(t, env):
+    """NVERIFY mandatory attributes against getattr
+
+    FLAGS: nverify char all ported40
+    CODE: NVF1c
+    """
+    _try_mand(t, env, env.opts.usechar, True)
+
+def testMandFifo(t, env):
+    """NVERIFY mandatory attributes against getattr
+
+    FLAGS: nverify fifo all ported40
+    CODE: NVF1f
+    """
+    _try_mand(t, env, env.opts.usefifo, True)
+
+def testMandSocket(t, env):
+    """NVERIFY mandatory attributes against getattr
+
+    FLAGS: nverify socket all ported40
+    CODE: NVF1s
+    """
+    _try_mand(t, env, env.opts.usesocket, True)
+
+def testTypeFile(t, env):
+    """NVERIFY type of testtree files
+
+    FLAGS: nverify file all ported40
+    CODE: NVF2r
+    """
+    _try_type(t, env, env.opts.usefile, NF4REG, True)
+
+def testTypeDir(t, env):
+    """NVERIFY type of testtree files
+
+    FLAGS: nverify dir all ported40
+    CODE: NVF2d
+    """
+    _try_type(t, env, env.opts.usedir, NF4DIR, True)
+
+def testTypeLink(t, env):
+    """NVERIFY type of testtree files
+
+    FLAGS: nverify symlink all ported40
+    CODE: NVF2a
+    """
+    _try_type(t, env, env.opts.uselink, NF4LNK, True)
+
+def testTypeBlock(t, env):
+    """NVERIFY type of testtree files
+
+    FLAGS: nverify block all ported40
+    CODE: NVF2b
+    """
+    _try_type(t, env, env.opts.useblock, NF4BLK, True)
+
+def testTypeChar(t, env):
+    """NVERIFY type of testtree files
+
+    FLAGS: nverify char all ported40
+    CODE: NVF2c
+    """
+    _try_type(t, env, env.opts.usechar, NF4CHR, True)
+
+def testTypeFifo(t, env):
+    """NVERIFY type of testtree files
+
+    FLAGS: nverify fifo all ported40
+    CODE: NVF2f
+    """
+    _try_type(t, env, env.opts.usefifo, NF4FIFO, True)
+
+def testTypeSocket(t, env):
+    """NVERIFY type of testtree files
+
+    FLAGS: nverify socket all ported40
+    CODE: NVF2s
+    """
+    _try_type(t, env, env.opts.usesocket, NF4SOCK, True)
+
+def testBadSizeFile(t, env):
+    """NVERIFY with bad size of testtree files
+
+    FLAGS: nverify file all ported40
+    CODE: NVF3r
+    """
+    _try_changed_size(t, env, env.opts.usefile, True)
+
+def testBadSizeDir(t, env):
+    """NVERIFY with bad size of testtree files
+
+    FLAGS: nverify dir all ported40
+    CODE: NVF3d
+    """
+    _try_changed_size(t, env, env.opts.usedir, True)
+
+def testBadSizeLink(t, env):
+    """NVERIFY with bad size of testtree files
+
+    FLAGS: nverify symlink all ported40
+    CODE: NVF3a
+    """
+    _try_changed_size(t, env, env.opts.uselink, True)
+
+def testBadSizeBlock(t, env):
+    """NVERIFY with bad size of testtree files
+
+    FLAGS: nverify block all ported40
+    CODE: NVF3b
+    """
+    _try_changed_size(t, env, env.opts.useblock, True)
+
+def testBadSizeChar(t, env):
+    """NVERIFY with bad size of testtree files
+
+    FLAGS: nverify char all ported40
+    CODE: NVF3c
+    """
+    _try_changed_size(t, env, env.opts.usechar, True)
+
+def testBadSizeFifo(t, env):
+    """NVERIFY with bad size of testtree files
+
+    FLAGS: nverify fifo all ported40
+    CODE: NVF3f
+    """
+    _try_changed_size(t, env, env.opts.usefifo, True)
+
+def testBadSizeSocket(t, env):
+    """NVERIFY with bad size of testtree files
+
+    FLAGS: nverify socket all ported40
+    CODE: NVF3s
+    """
+    _try_changed_size(t, env, env.opts.usesocket, True)
+
+def testNoFh(t, env):
+    """NVERIFY without (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: nverify emptyfh all ported40
+    CODE: NVF4
+    """
+    sess = env.c1.new_client_session(env.testname(t))
+    res = sess.compound([_op(True)({FATTR4_SIZE: 17})])
+    check(res, NFS4ERR_NOFILEHANDLE, "NVERIFY with no <cfh>")
+
+def testWriteOnlyFile(t, env):
+    """NVERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: nverify file all ported40
+    CODE: NVF5r
+    """
+    _try_write_only(t, env, env.opts.usefile, True)
+
+def testWriteOnlyDir(t, env):
+    """NVERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: nverify dir all ported40
+    CODE: NVF5d
+    """
+    _try_write_only(t, env, env.opts.usedir, True)
+
+def testWriteOnlyLink(t, env):
+    """NVERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: nverify symlink all ported40
+    CODE: NVF5a
+    """
+    _try_write_only(t, env, env.opts.uselink, True)
+
+def testWriteOnlyBlock(t, env):
+    """NVERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: nverify block all ported40
+    CODE: NVF5b
+    """
+    _try_write_only(t, env, env.opts.useblock, True)
+
+def testWriteOnlyChar(t, env):
+    """NVERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: nverify char all ported40
+    CODE: NVF5c
+    """
+    _try_write_only(t, env, env.opts.usechar, True)
+
+def testWriteOnlyFifo(t, env):
+    """NVERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: nverify fifo all ported40
+    CODE: NVF5f
+    """
+    _try_write_only(t, env, env.opts.usefifo, True)
+
+def testWriteOnlySocket(t, env):
+    """NVERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: nverify socket all ported40
+    CODE: NVF5s
+    """
+    _try_write_only(t, env, env.opts.usesocket, True)
+
+def testUnsupportedFile(t, env):
+    """NVERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: nverify file all ported40
+    CODE: NVF7r
+    """
+    _try_unsupported(t, env, env.opts.usefile, True)
+
+def testUnsupportedDir(t, env):
+    """NVERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: nverify dir all ported40
+    CODE: NVF7d
+    """
+    _try_unsupported(t, env, env.opts.usedir, True)
+
+def testUnsupportedLink(t, env):
+    """NVERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: nverify symlink all ported40
+    CODE: NVF7a
+    """
+    _try_unsupported(t, env, env.opts.uselink, True)
+
+def testUnsupportedBlock(t, env):
+    """NVERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: nverify block all ported40
+    CODE: NVF7b
+    """
+    _try_unsupported(t, env, env.opts.useblock, True)
+
+def testUnsupportedChar(t, env):
+    """NVERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: nverify char all ported40
+    CODE: NVF7c
+    """
+    _try_unsupported(t, env, env.opts.usechar, True)
+
+def testUnsupportedFifo(t, env):
+    """NVERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: nverify fifo all ported40
+    CODE: NVF7f
+    """
+    _try_unsupported(t, env, env.opts.usefifo, True)
+
+def testUnsupportedSocket(t, env):
+    """NVERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: nverify socket all ported40
+    CODE: NVF7s
+    """
+    _try_unsupported(t, env, env.opts.usesocket, True)
+
+def testEachAttrFile(t, env):
+    """NVERIFY each supported attribute with the value GETATTR returned
+
+    Covers attributes outside the REQUIRED set, such as
+    suppattr_exclcreat and fs_layout_types, which a server can leave out
+    of its comparison.  Attributes that change on their own (free space,
+    time_access) are skipped.
+
+    FLAGS: nverify file all
+    CODE: NVF8r
+    """
+    _try_each_attr(t, env, env.opts.usefile, True)
+
+def testEachAttrDir(t, env):
+    """NVERIFY each supported attribute with the value GETATTR returned
+
+    FLAGS: nverify dir all
+    CODE: NVF8d
+    """
+    _try_each_attr(t, env, env.opts.usedir, True)
+
+def testAclDiffers(t, env):
+    """NVERIFY with an ACL that differs from the file's ACL
+
+    An ACL with one more ACE than the file's ACL does not match.  The
+    file's ACL together with a wrong mode does not match either, which
+    checks that the attributes after acl are compared too.
+
+    FLAGS: nverify file acl all
+    CODE: NVF9
+    """
+    _try_acl_differs(t, env, env.opts.usefile, True)
+
+def testAclSame(t, env):
+    """NVERIFY with the file's own ACL and mode
+
+    FLAGS: nverify file acl all
+    CODE: NVF10
+    """
+    _try_acl_same(t, env, env.opts.usefile, True)
diff --git a/nfs4.1/server41tests/st_verify.py b/nfs4.1/server41tests/st_verify.py
index 64d6156..1fa4582 100644
--- a/nfs4.1/server41tests/st_verify.py
+++ b/nfs4.1/server41tests/st_verify.py
@@ -1,406 +1,486 @@
+# VERIFY tests ported from nfs4.0/servertests/st_verify.py.  The ported
+# tests keep their 4.0 codes and carry the ported40 flag.
 from xdrdef.nfs4_const import *
+from xdrdef.nfs4_type import nfsace4
 import nfs_ops
 op = nfs_ops.NFS4ops()
-from .environment import check, get_invalid_clientid, makeStaleId, \
-    do_getattrdict, use_obj
+import nfs4lib
+from .environment import check, fail, unsupported, do_getattrdict, use_obj
 
-def _try_mand(t, env, path):
-    c1 = env.c1.new_client(env.testname(t))
-    sess1 = c1.create_session()
+# The VERIFY tests here and the NVERIFY tests in st_nverify.py share these
+# helpers.  nverify=False sends VERIFY, nverify=True sends NVERIFY.  When
+# the attributes match, VERIFY returns NFS4_OK and NVERIFY returns
+# NFS4ERR_SAME; when they differ, VERIFY returns NFS4ERR_NOT_SAME and
+# NVERIFY returns NFS4_OK (RFC 8881 sections 18.31.3 and 18.15.3).
+
+def _op(nverify):
+    return op.nverify if nverify else op.verify
+
+def _name(nverify):
+    return "NVERIFY" if nverify else "VERIFY"
+
+def _same(nverify):
+    return NFS4ERR_SAME if nverify else NFS4_OK
+
+def _not_same(nverify):
+    return NFS4_OK if nverify else NFS4ERR_NOT_SAME
+
+def _supported_attrs(sess, path):
+    return do_getattrdict(sess, path, [FATTR4_SUPPORTED_ATTRS])[FATTR4_SUPPORTED_ATTRS]
+
+def _try_mand(t, env, path, nverify=False):
+    sess = env.c1.new_client_session(env.testname(t))
     mand_bits = [attr.bitnum for attr in env.attr_info
                  if attr.mandatory and attr.name != 'rdattr_error']
-    dict = do_getattrdict(sess1, path, mand_bits)
-    ops = use_obj(path) + [op.verify(dict)] + use_obj(path)
-    res = sess1.compound(ops)
-    check(res, msg="Verifying mandatory attributes against getattr")
-
-def _try_type(env, path, type):
-    c = env.c1
-    ops = c.use_obj(path) + [c.verify_op({FATTR4_TYPE:type})] + c.use_obj(path)
-    res = c.compound(ops)
-    check(res, msg="Verifying type of /%s" % '/'.join(path))
-
-def _try_changed_size(env, path):
-    c = env.c1
-    dict = c.do_getattrdict(path, [FATTR4_SIZE])
+    dict = do_getattrdict(sess, path, mand_bits)
+    ops = use_obj(path) + [_op(nverify)(dict)] + use_obj(path)
+    res = sess.compound(ops)
+    check(res, _same(nverify),
+          "%s mandatory attributes against getattr" % _name(nverify))
+
+def _try_type(t, env, path, type, nverify=False):
+    sess = env.c1.new_client_session(env.testname(t))
+    ops = use_obj(path) + [_op(nverify)({FATTR4_TYPE: type})] + use_obj(path)
+    res = sess.compound(ops)
+    check(res, _same(nverify),
+          "%s type of /%s" % (_name(nverify), b'/'.join(path)))
+
+def _try_changed_size(t, env, path, nverify=False):
+    sess = env.c1.new_client_session(env.testname(t))
+    dict = do_getattrdict(sess, path, [FATTR4_SIZE])
     dict[FATTR4_SIZE] += 1
-    ops = c.use_obj(path) + [c.verify_op(dict)] + c.use_obj(path)
-    res = c.compound(ops)
-    check(res, NFS4ERR_NOT_SAME, "Verifying incorrect size")
-
-def _try_write_only(env, path):
-    c = env.c1
-    baseops = c.use_obj(path)
-    wo = [attr for attr in env.attr_info \
-          if attr.writeonly or attr.name=='rdattr_error']
+    ops = use_obj(path) + [_op(nverify)(dict)] + use_obj(path)
+    res = sess.compound(ops)
+    check(res, _not_same(nverify), "%s incorrect size" % _name(nverify))
+
+def _try_write_only(t, env, path, nverify=False):
+    sess = env.c1.new_client_session(env.testname(t))
+    baseops = use_obj(path)
+    wo = [attr for attr in env.attr_info
+          if attr.writeonly or attr.name == 'rdattr_error']
     for attr in wo:
-        ops = baseops + [c.verify_op({attr.bitnum: attr.sample})]
-        res = c.compound(ops)
-        check(res, NFS4ERR_INVAL, "VERIFY with attr %s" % attr.name)
-
-def _try_unsupported(env, path):
-    c = env.c1
-    baseops = c.use_obj(path)
-    supp_mask = c.supportedAttrs(path)
+        ops = baseops + [_op(nverify)({attr.bitnum: attr.sample})]
+        res = sess.compound(ops)
+        check(res, NFS4ERR_INVAL,
+              "%s with attr %s" % (_name(nverify), attr.name))
+
+def _try_unsupported(t, env, path, nverify=False):
+    sess = env.c1.new_client_session(env.testname(t))
+    baseops = use_obj(path)
+    supp_mask = _supported_attrs(sess, path)
     unsupp = [attr for attr in env.attr_info if not (attr.mask & supp_mask)]
     for attr in unsupp:
-        ops = baseops + [c.verify_op({attr.bitnum: attr.sample})]
-        res = c.compound(ops)
-        if attr.writeonly:
+        ops = baseops + [_op(nverify)({attr.bitnum: attr.sample})]
+        res = sess.compound(ops)
+        if env.opts.minorversion < 2 and attr.bitnum > FATTR4_FS_CHARSET_CAP:
+            # An NFSv4.2 attribute sent with minor version 1.  RFC 8178
+            # section 8.2: "When an attribute is used that is not known
+            # in the specified minor version, NFS4ERR_INVAL (as opposed
+            # to NFS4ERR_ATTRNOTSUPP) should be returned."  That is a
+            # recommendation, so NFS4ERR_ATTRNOTSUPP only warns.
+            check(res, NFS4ERR_INVAL, warnlist=[NFS4ERR_ATTRNOTSUPP],
+                  msg="%s with attr %s, which minor version 1 does not define"
+                  % (_name(nverify), attr.name))
+        elif attr.writeonly or attr.bitnum in _not_gettable:
+            # 4.0 has no delegated time attributes.  RFC 9754 section 5
+            # says they are invalid with VERIFY and NVERIFY, so INVAL is
+            # as good as ATTRNOTSUPP.
             check(res, [NFS4ERR_ATTRNOTSUPP, NFS4ERR_INVAL],
-                      "VERIFY with unsupported attr %s" % attr.name)
+                  "%s with unsupported attr %s" % (_name(nverify), attr.name))
         else:
             check(res, NFS4ERR_ATTRNOTSUPP,
-                  "VERIFY with unsupported attr %s" % attr.name)
+                  "%s with unsupported attr %s" % (_name(nverify), attr.name))
+
+# Attributes whose value can change between a GETATTR and the VERIFY
+# that follows it, even when nothing touches the file.
+_volatile = [FATTR4_TIME_ACCESS, FATTR4_SPACE_AVAIL, FATTR4_SPACE_FREE,
+             FATTR4_SPACE_USED, FATTR4_FILES_AVAIL, FATTR4_FILES_FREE,
+             FATTR4_QUOTA_AVAIL_HARD, FATTR4_QUOTA_AVAIL_SOFT,
+             FATTR4_QUOTA_USED, FATTR4_RDATTR_ERROR]
+
+# RFC 9754 section 5: the delegated time attributes "are invalid to be
+# used with GETATTR, VERIFY, and NVERIFY".
+_not_gettable = [FATTR4_TIME_DELEG_ACCESS, FATTR4_TIME_DELEG_MODIFY]
+
+def _try_each_attr(t, env, path, nverify=False):
+    """VERIFY or NVERIFY each readable supported attribute on its own,
+    with the value GETATTR returned for it"""
+    sess = env.c1.new_client_session(env.testname(t))
+    supp_mask = _supported_attrs(sess, path)
+    # env.attr_info lacks mode_set_masked, which is write-only (RFC 8881
+    # section 6.2.5), so take the write-only attributes from nfs4lib.
+    writeonly = [b for b, a in nfs4lib.attr_info.items() if not a.readable]
+    bits = [b for b in nfs4lib.bitmap2list(supp_mask)
+            if b not in _volatile + _not_gettable + writeonly]
+    attrs = do_getattrdict(sess, path, bits)
+    wrong = []
+    for bit, value in attrs.items():
+        res = sess.compound(use_obj(path) + [_op(nverify)({bit: value})])
+        if res.status != _same(nverify):
+            wrong.append("%s (%s)" % (nfs4lib.bitnum2attr.get(bit, str(bit)),
+                                      nfsstat4[res.status]))
+    if wrong:
+        fail("%s of the value GETATTR returned did not match for: %s"
+             % (_name(nverify), ", ".join(wrong)))
+
+def _get_acl(t, env, sess, path):
+    if not _supported_attrs(sess, path) & (1 << FATTR4_ACL):
+        t.fail_support("acl attribute not supported")
+    return do_getattrdict(sess, path, [FATTR4_ACL, FATTR4_MODE])
+
+def _try_acl_differs(t, env, path, nverify=False):
+    """An ACL with one more ACE than the file's ACL does not match, and
+    neither does the file's ACL together with a wrong mode"""
+    sess = env.c1.new_client_session(env.testname(t))
+    attrs = _get_acl(t, env, sess, path)
+    acl = attrs[FATTR4_ACL]
+    extra = nfsace4(ACE4_ACCESS_DENIED_ACE_TYPE, 0,
+                    ACE4_WRITE_NAMED_ATTRS, b"EVERYONE@")
+    res = sess.compound(use_obj(path) + [_op(nverify)({FATTR4_ACL: acl + [extra]})])
+    check(res, _not_same(nverify),
+          "%s of an ACL with an extra ACE" % _name(nverify))
+    res = sess.compound(use_obj(path) +
+                        [_op(nverify)({FATTR4_ACL: acl,
+                                       FATTR4_MODE: attrs[FATTR4_MODE] ^ 0o1})])
+    check(res, _not_same(nverify),
+          "%s of the file's ACL and a wrong mode" % _name(nverify))
+
+def _try_acl_same(t, env, path, nverify=False):
+    """The file's own ACL and mode match"""
+    sess = env.c1.new_client_session(env.testname(t))
+    attrs = _get_acl(t, env, sess, path)
+    res = sess.compound(use_obj(path) + [_op(nverify)(attrs)])
+    check(res, _same(nverify), "%s of the file's ACL and mode" % _name(nverify))
 
 ####################################################
 
 def testMandFile(t, env):
     """VERIFY mandatory attributes against getattr
 
-    FLAGS: verify file all
-    XDEPEND: LOOKFILE
+    FLAGS: verify file all ported40
     CODE: VF1r
     """
-    _try_mand(t, env, env.opts.usefile)
-
-# def testMandDir(t, env):
-#     """VERIFY mandatory attributes against getattr
-
-#     FLAGS: verify dir all
-#     DEPEND: LOOKDIR
-#     CODE: VF1d
-#     """
-#     _try_mand(env, env.opts.usedir)
-
-# def testMandLink(t, env):
-#     """VERIFY mandatory attributes against getattr
-
-#     FLAGS: verify symlink all
-#     DEPEND: LOOKLINK
-#     CODE: VF1a
-#     """
-#     _try_mand(env, env.opts.uselink)
-
-# def testMandBlock(t, env):
-#     """VERIFY mandatory attributes against getattr
-
-#     FLAGS: verify block all
-#     DEPEND: LOOKBLK
-#     CODE: VF1b
-#     """
-#     _try_mand(env, env.opts.useblock)
-
-# def testMandChar(t, env):
-#     """VERIFY mandatory attributes against getattr
-
-#     FLAGS: verify char all
-#     DEPEND: LOOKCHAR
-#     CODE: VF1c
-#     """
-#     _try_mand(env, env.opts.usechar)
-
-# def testMandFifo(t, env):
-#     """VERIFY mandatory attributes against getattr
-
-#     FLAGS: verify fifo all
-#     DEPEND: LOOKFIFO
-#     CODE: VF1f
-#     """
-#     _try_mand(env, env.opts.usefifo)
-
-# def testMandSocket(t, env):
-#     """VERIFY mandatory attributes against getattr
-
-#     FLAGS: verify socket all
-#     DEPEND: LOOKSOCK
-#     CODE: VF1s
-#     """
-#     _try_mand(env, env.opts.usesocket)
-
-# def testTypeFile(t, env):
-#     """VERIFY type of testtree files
-
-#     FLAGS: verify file all
-#     DEPEND: LOOKFILE
-#     CODE: VF2r
-#     """
-#     _try_type(env, env.opts.usefile, NF4REG)
-
-# def testTypeDir(t, env):
-#     """VERIFY type of testtree files
-
-#     FLAGS: verify dir all
-#     DEPEND: LOOKDIR
-#     CODE: VF2d
-#     """
-#     _try_type(env, env.opts.usedir, NF4DIR)
-
-# def testTypeLink(t, env):
-#     """VERIFY type of testtree files
-
-#     FLAGS: verify symlink all
-#     DEPEND: LOOKLINK
-#     CODE: VF2a
-#     """
-#     _try_type(env, env.opts.uselink, NF4LNK)
-
-# def testTypeBlock(t, env):
-#     """VERIFY type of testtree files
-
-#     FLAGS: verify block all
-#     DEPEND: LOOKBLK
-#     CODE: VF2b
-#     """
-#     _try_type(env, env.opts.useblock, NF4BLK)
-
-# def testTypeChar(t, env):
-#     """VERIFY type of testtree files
-
-#     FLAGS: verify char all
-#     DEPEND: LOOKCHAR
-#     CODE: VF2c
-#     """
-#     _try_type(env, env.opts.usechar, NF4CHR)
-
-# def testTypeFifo(t, env):
-#     """VERIFY type of testtree files
-
-#     FLAGS: verify fifo all
-#     DEPEND: LOOKFIFO
-#     CODE: VF2f
-#     """
-#     _try_type(env, env.opts.usefifo, NF4FIFO)
-
-# def testTypeSocket(t, env):
-#     """VERIFY type of testtree files
-
-#     FLAGS: verify socket all
-#     DEPEND: LOOKSOCK
-#     CODE: VF2s
-#     """
-#     _try_type(env, env.opts.usesocket, NF4SOCK)
-
-# def testBadSizeFile(t, env):
-#     """VERIFY with bad size should return NFS4ERR_NOT_SAME
-
-#     FLAGS: verify file all
-#     DEPEND: LOOKFILE
-#     CODE: VF3r
-#     """
-#     _try_changed_size(env, env.opts.usefile)
-
-# def testBadSizeDir(t, env):
-#     """VERIFY with bad size should return NFS4ERR_NOT_SAME
-
-#     FLAGS: verify dir all
-#     DEPEND: LOOKDIR
-#     CODE: VF3d
-#     """
-#     _try_changed_size(env, env.opts.usedir)
-
-# def testBadSizeLink(t, env):
-#     """VERIFY with bad size should return NFS4ERR_NOT_SAME
-
-#     FLAGS: verify symlink all
-#     DEPEND: LOOKLINK
-#     CODE: VF3a
-#     """
-#     _try_changed_size(env, env.opts.uselink)
-
-# def testBadSizeBlock(t, env):
-#     """VERIFY with bad size should return NFS4ERR_NOT_SAME
-
-#     FLAGS: verify block all
-#     DEPEND: LOOKBLK
-#     CODE: VF3b
-#     """
-#     _try_changed_size(env, env.opts.useblock)
-
-# def testBadSizeChar(t, env):
-#     """VERIFY with bad size should return NFS4ERR_NOT_SAME
-
-#     FLAGS: verify char all
-#     DEPEND: LOOKCHAR
-#     CODE: VF3c
-#     """
-#     _try_changed_size(env, env.opts.usechar)
-
-# def testBadSizeFifo(t, env):
-#     """VERIFY with bad size should return NFS4ERR_NOT_SAME
-
-#     FLAGS: verify fifo all
-#     DEPEND: LOOKFIFO
-#     CODE: VF3f
-#     """
-#     _try_changed_size(env, env.opts.usefifo)
-
-# def testBadSizeSocket(t, env):
-#     """VERIFY with bad size should return NFS4ERR_NOT_SAME
-
-#     FLAGS: verify socket all
-#     DEPEND: LOOKSOCK
-#     CODE: VF3s
-#     """
-#     _try_changed_size(env, env.opts.usesocket)
-
-# def testNoFh(t, env):
-#     """VERIFY without (cfh) should return NFS4ERR_NOFILEHANDLE
-
-#     FLAGS: verify emptyfh all
-#     CODE: VF4
-#     """
-#     c = env.c1
-#     res = c.compound([c.verify_op({FATTR4_SIZE:17})])
-#     check(res, NFS4ERR_NOFILEHANDLE, "VERIFY with no <cfh>")
-                     
-# def testWriteOnlyFile(t, env):
-#     """VERIFY with write-only attribute should return NFS4ERR_INVAL
-
-#     FLAGS: verify file all
-#     DEPEND: LOOKFILE
-#     CODE: VF5r
-#     """
-#     _try_write_only(env, env.opts.usefile)
-
-# def testWriteOnlyDir(t, env):
-#     """VERIFY with write-only attribute should return NFS4ERR_INVAL
-
-#     FLAGS: verify dir all
-#     DEPEND: LOOKDIR
-#     CODE: VF5d
-#     """
-#     _try_write_only(env, env.opts.usedir)
-
-# def testWriteOnlyLink(t, env):
-#     """VERIFY with write-only attribute should return NFS4ERR_INVAL
-
-#     FLAGS: verify symlink all
-#     DEPEND: LOOKLINK
-#     CODE: VF5a
-#     """
-#     _try_write_only(env, env.opts.uselink)
-
-# def testWriteOnlyBlock(t, env):
-#     """VERIFY with write-only attribute should return NFS4ERR_INVAL
-
-#     FLAGS: verify block all
-#     DEPEND: LOOKBLK
-#     CODE: VF5b
-#     """
-#     _try_write_only(env, env.opts.useblock)
-
-# def testWriteOnlyChar(t, env):
-#     """VERIFY with write-only attribute should return NFS4ERR_INVAL
-
-#     FLAGS: verify char all
-#     DEPEND: LOOKCHAR
-#     CODE: VF5c
-#     """
-#     _try_write_only(env, env.opts.usechar)
-
-# def testWriteOnlyFifo(t, env):
-#     """VERIFY with write-only attribute should return NFS4ERR_INVAL
-
-#     FLAGS: verify fifo all
-#     DEPEND: LOOKFIFO
-#     CODE: VF5f
-#     """
-#     _try_write_only(env, env.opts.usefifo)
-
-# def testWriteOnlySocket(t, env):
-#     """VERIFY with write-only attribute should return NFS4ERR_INVAL
-
-#     FLAGS: verify socket all
-#     DEPEND: LOOKSOCK
-#     CODE: VF5s
-#     """
-#     _try_write_only(env, env.opts.usesocket)
-
-# def testUnsupportedFile(t, env):
-#     """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
-
-#     FLAGS: verify file all
-#     DEPEND: LOOKFILE
-#     CODE: VF7r
-#     """
-#     _try_unsupported(env, env.opts.usefile)
-
-# def testUnsupportedDir(t, env):
-#     """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
-
-#     FLAGS: verify dir all
-#     DEPEND: LOOKDIR
-#     CODE: VF7d
-#     """
-#     _try_unsupported(env, env.opts.usedir)
-
-# def testUnsupportedLink(t, env):
-#     """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
-
-#     FLAGS: verify symlink all
-#     DEPEND: LOOKLINK
-#     CODE: VF7a
-#     """
-#     _try_unsupported(env, env.opts.uselink)
-
-# def testUnsupportedBlock(t, env):
-#     """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
-
-#     FLAGS: verify block all
-#     DEPEND: LOOKBLK
-#     CODE: VF7b
-#     """
-#     _try_unsupported(env, env.opts.useblock)
-
-# def testUnsupportedChar(t, env):
-#     """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
-
-#     FLAGS: verify char all
-#     DEPEND: LOOKCHAR
-#     CODE: VF7c
-#     """
-#     _try_unsupported(env, env.opts.usechar)
-
-# def testUnsupportedFifo(t, env):
-#     """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
-
-#     FLAGS: verify fifo all
-#     DEPEND: LOOKFIFO
-#     CODE: VF7f
-#     """
-#     _try_unsupported(env, env.opts.usefifo)
-
-# def testUnsupportedSocket(t, env):
-#     """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
-
-#     FLAGS: verify socket all
-#     DEPEND: LOOKSOCK
-#     CODE: VF7s
-#     """
-#     _try_unsupported(env, env.opts.usesocket)
-
-# ###################################################
-
-#     def _verify(self,lookupops,attrdict={FATTR4_SIZE:17},
-#                 error=[NFS4_OK]):
-#         """call verify and then getattr
-#         """
-#         ops = [self.ncl.putrootfh_op()] + lookupops
-#         ops.append(self.ncl.verify_op(attrs))
-#         ops.append(self.ncl.getattr(attrdict.keys()))
-#         res = self.ncl.do_ops(ops)
-#         self.assert_status(res,error)
-#         return res
-
-
-#     def testNonUTF8(self):
-#         """VERIFY with non-UTF8 FATTR4_OWNER should return NFS4ERR_INVAL
-
-#         Covered invalid equivalence classes: 13
-#         """
-#         # FRED - NFS4ERR_NOT_SAME seems reasonable
-#         lookupops = self.ncl.lookup_path(self.regfile)
-#         for name in self.get_invalid_utf8strings():
-#             self._verify(lookupops,{FATTR4_OWNER:name},
-#                          error=[NFS4ERR_INVAL, NFS4ERR_NOT_SAME])
+    _try_mand(t, env, env.opts.usefile, False)
+
+def testMandDir(t, env):
+    """VERIFY mandatory attributes against getattr
+
+    FLAGS: verify dir all ported40
+    CODE: VF1d
+    """
+    _try_mand(t, env, env.opts.usedir, False)
+
+def testMandLink(t, env):
+    """VERIFY mandatory attributes against getattr
+
+    FLAGS: verify symlink all ported40
+    CODE: VF1a
+    """
+    _try_mand(t, env, env.opts.uselink, False)
+
+def testMandBlock(t, env):
+    """VERIFY mandatory attributes against getattr
+
+    FLAGS: verify block all ported40
+    CODE: VF1b
+    """
+    _try_mand(t, env, env.opts.useblock, False)
+
+def testMandChar(t, env):
+    """VERIFY mandatory attributes against getattr
+
+    FLAGS: verify char all ported40
+    CODE: VF1c
+    """
+    _try_mand(t, env, env.opts.usechar, False)
+
+def testMandFifo(t, env):
+    """VERIFY mandatory attributes against getattr
+
+    FLAGS: verify fifo all ported40
+    CODE: VF1f
+    """
+    _try_mand(t, env, env.opts.usefifo, False)
+
+def testMandSocket(t, env):
+    """VERIFY mandatory attributes against getattr
+
+    FLAGS: verify socket all ported40
+    CODE: VF1s
+    """
+    _try_mand(t, env, env.opts.usesocket, False)
+
+def testTypeFile(t, env):
+    """VERIFY type of testtree files
+
+    FLAGS: verify file all ported40
+    CODE: VF2r
+    """
+    _try_type(t, env, env.opts.usefile, NF4REG, False)
+
+def testTypeDir(t, env):
+    """VERIFY type of testtree files
+
+    FLAGS: verify dir all ported40
+    CODE: VF2d
+    """
+    _try_type(t, env, env.opts.usedir, NF4DIR, False)
+
+def testTypeLink(t, env):
+    """VERIFY type of testtree files
+
+    FLAGS: verify symlink all ported40
+    CODE: VF2a
+    """
+    _try_type(t, env, env.opts.uselink, NF4LNK, False)
+
+def testTypeBlock(t, env):
+    """VERIFY type of testtree files
+
+    FLAGS: verify block all ported40
+    CODE: VF2b
+    """
+    _try_type(t, env, env.opts.useblock, NF4BLK, False)
+
+def testTypeChar(t, env):
+    """VERIFY type of testtree files
+
+    FLAGS: verify char all ported40
+    CODE: VF2c
+    """
+    _try_type(t, env, env.opts.usechar, NF4CHR, False)
+
+def testTypeFifo(t, env):
+    """VERIFY type of testtree files
+
+    FLAGS: verify fifo all ported40
+    CODE: VF2f
+    """
+    _try_type(t, env, env.opts.usefifo, NF4FIFO, False)
+
+def testTypeSocket(t, env):
+    """VERIFY type of testtree files
+
+    FLAGS: verify socket all ported40
+    CODE: VF2s
+    """
+    _try_type(t, env, env.opts.usesocket, NF4SOCK, False)
+
+def testBadSizeFile(t, env):
+    """VERIFY with bad size of testtree files
+
+    FLAGS: verify file all ported40
+    CODE: VF3r
+    """
+    _try_changed_size(t, env, env.opts.usefile, False)
+
+def testBadSizeDir(t, env):
+    """VERIFY with bad size of testtree files
+
+    FLAGS: verify dir all ported40
+    CODE: VF3d
+    """
+    _try_changed_size(t, env, env.opts.usedir, False)
+
+def testBadSizeLink(t, env):
+    """VERIFY with bad size of testtree files
+
+    FLAGS: verify symlink all ported40
+    CODE: VF3a
+    """
+    _try_changed_size(t, env, env.opts.uselink, False)
+
+def testBadSizeBlock(t, env):
+    """VERIFY with bad size of testtree files
+
+    FLAGS: verify block all ported40
+    CODE: VF3b
+    """
+    _try_changed_size(t, env, env.opts.useblock, False)
+
+def testBadSizeChar(t, env):
+    """VERIFY with bad size of testtree files
+
+    FLAGS: verify char all ported40
+    CODE: VF3c
+    """
+    _try_changed_size(t, env, env.opts.usechar, False)
+
+def testBadSizeFifo(t, env):
+    """VERIFY with bad size of testtree files
+
+    FLAGS: verify fifo all ported40
+    CODE: VF3f
+    """
+    _try_changed_size(t, env, env.opts.usefifo, False)
+
+def testBadSizeSocket(t, env):
+    """VERIFY with bad size of testtree files
+
+    FLAGS: verify socket all ported40
+    CODE: VF3s
+    """
+    _try_changed_size(t, env, env.opts.usesocket, False)
+
+def testNoFh(t, env):
+    """VERIFY without (cfh) should return NFS4ERR_NOFILEHANDLE
+
+    FLAGS: verify emptyfh all ported40
+    CODE: VF4
+    """
+    sess = env.c1.new_client_session(env.testname(t))
+    res = sess.compound([_op(False)({FATTR4_SIZE: 17})])
+    check(res, NFS4ERR_NOFILEHANDLE, "VERIFY with no <cfh>")
+
+def testWriteOnlyFile(t, env):
+    """VERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: verify file all ported40
+    CODE: VF5r
+    """
+    _try_write_only(t, env, env.opts.usefile, False)
+
+def testWriteOnlyDir(t, env):
+    """VERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: verify dir all ported40
+    CODE: VF5d
+    """
+    _try_write_only(t, env, env.opts.usedir, False)
+
+def testWriteOnlyLink(t, env):
+    """VERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: verify symlink all ported40
+    CODE: VF5a
+    """
+    _try_write_only(t, env, env.opts.uselink, False)
+
+def testWriteOnlyBlock(t, env):
+    """VERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: verify block all ported40
+    CODE: VF5b
+    """
+    _try_write_only(t, env, env.opts.useblock, False)
+
+def testWriteOnlyChar(t, env):
+    """VERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: verify char all ported40
+    CODE: VF5c
+    """
+    _try_write_only(t, env, env.opts.usechar, False)
+
+def testWriteOnlyFifo(t, env):
+    """VERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: verify fifo all ported40
+    CODE: VF5f
+    """
+    _try_write_only(t, env, env.opts.usefifo, False)
+
+def testWriteOnlySocket(t, env):
+    """VERIFY with write-only attribute should return NFS4ERR_INVAL
+
+    FLAGS: verify socket all ported40
+    CODE: VF5s
+    """
+    _try_write_only(t, env, env.opts.usesocket, False)
+
+def testUnsupportedFile(t, env):
+    """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: verify file all ported40
+    CODE: VF7r
+    """
+    _try_unsupported(t, env, env.opts.usefile, False)
+
+def testUnsupportedDir(t, env):
+    """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: verify dir all ported40
+    CODE: VF7d
+    """
+    _try_unsupported(t, env, env.opts.usedir, False)
+
+def testUnsupportedLink(t, env):
+    """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: verify symlink all ported40
+    CODE: VF7a
+    """
+    _try_unsupported(t, env, env.opts.uselink, False)
+
+def testUnsupportedBlock(t, env):
+    """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: verify block all ported40
+    CODE: VF7b
+    """
+    _try_unsupported(t, env, env.opts.useblock, False)
+
+def testUnsupportedChar(t, env):
+    """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: verify char all ported40
+    CODE: VF7c
+    """
+    _try_unsupported(t, env, env.opts.usechar, False)
+
+def testUnsupportedFifo(t, env):
+    """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: verify fifo all ported40
+    CODE: VF7f
+    """
+    _try_unsupported(t, env, env.opts.usefifo, False)
+
+def testUnsupportedSocket(t, env):
+    """VERIFY with an unsupported attribute should return NFS4ERR_ATTRNOTSUPP
+
+    FLAGS: verify socket all ported40
+    CODE: VF7s
+    """
+    _try_unsupported(t, env, env.opts.usesocket, False)
+
+def testEachAttrFile(t, env):
+    """VERIFY each supported attribute with the value GETATTR returned
+
+    Covers attributes outside the REQUIRED set, such as
+    suppattr_exclcreat and fs_layout_types, which a server can leave out
+    of its comparison.  Attributes that change on their own (free space,
+    time_access) are skipped.
+
+    FLAGS: verify file all
+    CODE: VF8r
+    """
+    _try_each_attr(t, env, env.opts.usefile, False)
+
+def testEachAttrDir(t, env):
+    """VERIFY each supported attribute with the value GETATTR returned
+
+    FLAGS: verify dir all
+    CODE: VF8d
+    """
+    _try_each_attr(t, env, env.opts.usedir, False)
+
+def testAclDiffers(t, env):
+    """VERIFY with an ACL that differs from the file's ACL
+
+    An ACL with one more ACE than the file's ACL does not match.  The
+    file's ACL together with a wrong mode does not match either, which
+    checks that the attributes after acl are compared too.
+
+    FLAGS: verify file acl all
+    CODE: VF9
+    """
+    _try_acl_differs(t, env, env.opts.usefile, False)
+
+def testAclSame(t, env):
+    """VERIFY with the file's own ACL and mode
+
+    FLAGS: verify file acl all
+    CODE: VF10
+    """
+    _try_acl_same(t, env, env.opts.usefile, False)
-- 
2.54.0 (Apple Git-157)

