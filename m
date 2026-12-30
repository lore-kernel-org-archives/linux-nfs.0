Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660458;
	b=gBMnF8aeNBl4/VEqXeAloBnXTerN7G0ReYCPlBLAbOd3V+luZOpHvrx065cNavyXqZzl
	 l8L/9FQ0O0HqM0s+68uyte3kcu6KMFKVOYp/fxohNlRZ4XS2yt1cYUWl5a/BN5WxPDof0
	 lvMzWNCJrghu/fZbIqeUhs1SMSfVoPuhUjwji01qWJP+eJZPomjyl7OnqfstdNMEL2z/6
	 w2EHsq3A/pIpuqKWg4/lig+YAhUKLzQ2XdlFlXX3CijZOfXpHzXMbXQIaDrvyFKtaLmIM
	 URwSuL3/0Kb7plNi+ccIj3oRa9MkcIy2nW07csak0tf+y73hK8bulJvFHmGb/9NEAew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5w/gtNAw8781Zrpa1S7f0K9+SPfVSEEZCs9Cfiq22dQ=;
	b=tdXMYXeZuAfkEl8OfiSoxy4e/46/ZYLtzyNwAWQFvEbeg1lYGkFYVr34NAeLfMFZoi6v
	 MZS1dx71e0ZqM8l0OTrzLlRoCwvBO2oe91ejou53H+cYST1/QfJZ7ZpDAX4F/2dRkzrUF
	 agUZxPBfyJoSCxDjvPGTAkD6Ka+CMaCtAuMmokJnr7qE0rNgXIJ26mtl1jf8QUCcpDqMW
	 WrYJMczrWzJJ+btqyM/4KfzehBBybCRyWlhFhED6oMYUQrzVicRnIv3h3C7azdYiFgfLl
	 J4Uplm6YNspYC2ycp68QWhklIQdCrLuA0Nrnym9N08/RJdpcJt2NjE7yk/mUH2ms7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYkplIVW;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E03606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYkplIVW
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so3723030a91.1
        for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 11:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660458; x=1799265258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5w/gtNAw8781Zrpa1S7f0K9+SPfVSEEZCs9Cfiq22dQ=;
        b=TYkplIVWivET1nimCwAhtNBHle7lvv8nFTADtMeUQeLOqjV18rViRyCyqXhkJyvnkB
         nuGFOEGbYP67t6uXw6zBM29Fw1n8yNyLrSaCRqGmnDwaC07tJSqRl22sgBjXDT8PE5QB
         NF4PYFj9RwAHcQhcbisu5MzUw62KJFyQ1SFwcbe0HkWxuIwXCSyPHXFjbyV1BbV2o3og
         ndNsa0f949uOO7d8g3pRCN20pIqNi+WJmI0bI4FqzsIeMgkYbbiwwCq/fFu9c7OfKo4r
         5DBeQAoN2vSlnAmz+5cf4xdGNYdMFUG1i5XKVGhk51Pu4/daCWtjMYoZMi8zwbmbqqAp
         wfSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660458; x=1799265258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5w/gtNAw8781Zrpa1S7f0K9+SPfVSEEZCs9Cfiq22dQ=;
        b=Kc583Hhw6zAeKTgWz8gDBj5Qi0wH9jg9n2r52VGbfXHt3jI9FrmczQuq2fV1vRvp5K
         Wl9wiaIl4/K1ug6KTgpvxrJDfoW28Y6xe2yGl6cOkyoGQIanbNDCg2xr0p1ylDPR1hGx
         yzTfE96zEkZlq2hKZty36x6zEt5MJIh6r2ePqyIIvye6xMI8GKZwxiu+RAhQKaP9tzbO
         IP0MF6WSiHREcpxdGHPJpxldfrgTZ+EeGFxWp4HPWf5GE420obtTrpK+GLRYAIvqnEWy
         Ya/LuLkt+7nurkXg56jaTzIP2BQiZOhybONRnR23OXc5UbkiBXrIHCeNGHzS++ftl7im
         8gvw==
X-Gm-Message-State: AB4q+uGZHw+hwItOYPoxpFrjCrlkeS/1pLSEy3u5IvhrejYgSyMZvloO
	7IrugH4FCyx+HEddjtLRUIGSYJngtT9mGU4nzhzm3xpo+1tfYlYy2L5XI0QXnw==
X-Gm-Gg: AZFdTZdKHiI8trF/IKvrU80QeA32nHS7MMVgxHPuoraQrzjTGdAarsJxjBNPAH9kYKy
	6r2NJ6Zk1HMlTwyQ9Zlf0fNtW0xPTSMHQo9Nw925wRjlKiJBqsuglLu52FraEaxml+c4EZWp6Zd
	jSZN+scr0qi+zpG0Vs2cpelKPF0T8D2XZ4Iz+5qPtULVKnVZSP9+m42ZMe9NnxMq6zwrJrj8Bj4
	isKMmOpbmP1js7Y4nOYIBVFI9QQjZGYC1ybqF3dou/2Smt06WkgXe+Yuu/jywqixsbw7zIuwmCJ
	f2DlZnAnz538Is7FNiLppD0hAEkIZ8XymaW1hunXhNmAanLjeL6yEb8FZREBODvQd3stUT4FJq0
	6i3plBVrgSDzSi6P2AGgkqYDe3K4L5zBC8b8loTVWrOrTwO9K5zHDTJm14Cryix8hsgYxbqiKOt
	H3w/9x3y/Uf1NNtE0b2d5y8BJ7zSvSWpqj9HJlJ3zxkcpEzrG/rwqVWHz651ULru6SMerOOUkiX
	HgnV6Tj2Z864gAyJDWMYfnaHGMYd90o4W+JXx/rU3KEmBkStbmku0cBtga2K7y0+Qhm9BlBK3T6
	JuePVzn8rNCfBMC5gHsMN0g41uIM7I4LDv4JauHpPq0SnKDL5zR/e0gRs3G5LXfobGLhlPFxZWd
	rhBzWaZWarBTIWaCfjHVcBQoyBxRJBoJcthwJ56qJNyT83CHZ/WBINNGTOx7ROXSosYkIfTcOx7
	0=
X-Received: by 2002:a17:90b:4d8c:b0:3bc:d548:6ba7 with SMTP id 98e67ed59e1d1-3bcd5488633mr2622638a91.27.1798660457489;
        Wed, 30 Dec 2026 11:54:17 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm3825300a91.16.2026.12.30.11.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:54:17 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: calum.mackay@oracle.com
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH pynfs 3/3] nfs4.1: add tests for RPCSEC_GSS version 3
Date: Thu, 31 Dec 2026 05:53:55 +1000
Message-ID: <20261230195355.3264497-4-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261230195355.3264497-1-ronniesahlberg@gmail.com>
References: <20261230195355.3264497-1-ronniesahlberg@gmail.com>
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

Test version 3 contexts, child handles, LIST, label assertions and
multi-principal authentication against knfsd. They have their own flag,
"gss3", and are not part of "all", since they need a Kerberos ticket and
a server with RPCSEC_GSSv3.

The multi-principal tests also need a host principal that the server
trusts, given with --gss3host, and a label it may assert, given with
--gss3label.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 nfs4.1/server41tests/__init__.py |   1 +
 nfs4.1/server41tests/st_gss3.py  | 533 +++++++++++++++++++++++++++++++
 nfs4.1/testserver.py             |   5 +
 3 files changed, 539 insertions(+)
 create mode 100644 nfs4.1/server41tests/st_gss3.py

diff --git a/nfs4.1/server41tests/__init__.py b/nfs4.1/server41tests/__init__.py
index 156c5e3..ecb3f81 100644
--- a/nfs4.1/server41tests/__init__.py
+++ b/nfs4.1/server41tests/__init__.py
@@ -28,4 +28,5 @@ __all__ = ["st_exchange_id.py", # draft 21
            "st_xattr.py",
            "st_courtesy.py",
            "st_callback.py",
+           "st_gss3.py",
            ]
diff --git a/nfs4.1/server41tests/st_gss3.py b/nfs4.1/server41tests/st_gss3.py
new file mode 100644
index 0000000..a00697a
--- /dev/null
+++ b/nfs4.1/server41tests/st_gss3.py
@@ -0,0 +1,533 @@
+"""Tests of RPCSEC_GSS version 3 (RFC 7861) against the Linux NFS server.
+
+These need a Kerberos ticket, but not --security=krb5*. Where the RFC does
+not say which error to return, they expect what the Linux server returns. It
+denies calls that it can't decode with AUTH_BADCRED, not GARBAGE_ARGS.
+
+The tests of multi-principal authentication also need --gss3host, with a key
+for that principal in the client keytab (KRB5_CLIENT_KTNAME). The server must
+trust it, and with --gss3label also let it assert that label, e.g.
+    gss3_label_policy=2 gss3_trusted_hosts='HOST$@REALM=LABEL'
+in the parameters of the auth_rpcgss module.
+"""
+from contextlib import contextmanager
+from xdrdef.nfs4_const import *
+from xdrdef.nfs4_type import createtype4
+from .environment import check, fail, use_obj
+import nfs_ops
+import rpc.rpc as rpc
+from rpc import security
+from rpc.gss_const import *
+from rpc.gss_type import rgss3_assertion_u, rgss3_label, rgss3_lfs, \
+    rgss3_privs, rgss3_gss_mp_auth, rgss3_create_args
+from rpc.gss_pack import GSSPacker
+from rpc.rpc_const import *
+op = nfs_ops.NFS4ops()
+
+INTEGRITY = rpc_gss_svc_integrity
+PRIVACY = rpc_gss_svc_privacy
+
+# Limits of the Linux server
+MAX_ASSERTIONS = 16
+MAX_LIST_ITEMS = 16
+MAX_LABEL_LEN = 2048
+MAX_CHILDREN = 1024
+
+def _call(env, proc=0):
+    """A function that makes RPC calls, by default of the NULL procedure"""
+    c = env.c1
+    call = c.make_call_function(c.c1, proc, c.default_prog, c.default_vers)
+    # A reply with a bad verifier is dropped, so don't wait for long
+    return lambda data, credinfo: call(data, credinfo, timeout=10)
+
+def _init(t, env, version=RPCSEC_GSS_VERS_3, service=INTEGRITY, source=None):
+    """Set up a context, and return its credinfo"""
+    if rpc.RPCSEC_GSS not in security.supported:
+        t.fail_support("Needs the gssapi python module")
+    # All contexts of a test must share an AuthGss
+    if not hasattr(t, "gss3_sec"):
+        t.gss3_sec = security.instance(rpc.RPCSEC_GSS)
+    cred = t.gss3_sec.init_cred(_call(env), target="nfs@%s" % env.opts.server,
+                                source=source, version=version)
+    cred.service = service
+    return cred
+
+def _with(cred, **kwargs):
+    """A copy of cred with some fields changed"""
+    args = {"service": cred.service, "gss_proc": cred.gss_proc,
+            "version": cred.version}
+    args.update(kwargs)
+    return security.CredInfo(cred.sec, cred.context, **args)
+
+def _null(env, cred):
+    _call(env)(b"", cred)
+
+def _create(env, cred, assertions=(), inner=None):
+    return cred.sec.gss3_create(_call(env), cred, assertions, inner)
+
+def _destroy(env, cred):
+    _call(env)(b"", _with(cred, service=rpc_gss_svc_none,
+                          gss_proc=RPCSEC_GSS_DESTROY))
+
+def _denied(astat, what, func, *args, **kwargs):
+    """Check that a call is denied with the given auth_stat"""
+    try:
+        func(*args, **kwargs)
+    except rpc.RPCDeniedError as e:
+        if e.stat == AUTH_ERROR and e.astat == astat:
+            return
+        got = str(e)
+    except rpc.RPCAcceptError as e:
+        got = str(e)
+    else:
+        got = "success"
+    fail("%s should be denied with %s, instead got %s" %
+         (what, auth_stat[astat], got))
+
+def _label(label, lfs=0, pi=0):
+    return rgss3_assertion_u(RGSS3_LABEL,
+                             rau_label=rgss3_label(rgss3_lfs(lfs, pi), label))
+
+def _raw(env, cred, proc, data):
+    """A control message with any data"""
+    return _call(env)(data, _with(cred, gss_proc=proc))
+
+def _create_raw(env, cred, handle, mic):
+    """A multi-principal CREATE with any inner handle and MIC"""
+    p = GSSPacker()
+    p.pack_rgss3_create_args(
+        rgss3_create_args([rgss3_gss_mp_auth(handle, mic)], [], []))
+    return _raw(env, cred, RPCSEC_GSS_CREATE, p.get_buffer())
+
+def _init_mp(t, env):
+    """Contexts of the host (--gss3host) and of the user"""
+    if env.opts.gss3host is None:
+        t.fail_support("Needs --gss3host")
+    host = _init(t, env, service=PRIVACY, source=env.opts.gss3host)
+    user = _init(t, env, service=PRIVACY)
+    return host, user
+
+@contextmanager
+def _session(t, env, cred):
+    """A session made with cred, destroyed while its handle still exists"""
+    c = env.c1.new_client(env.testname(t), cred=cred)
+    sess = c.create_session()
+    yield sess
+    check(env.c1.compound([op.destroy_session(sess.sessionid)],
+                          credinfo=cred))
+    del env.c1.sessions[sess.sessionid]
+    check(env.c1.compound([op.destroy_clientid(c.clientid)], credinfo=cred))
+    del env.c1.clients[c.clientid]
+
+def _check_use(t, env, session_cred, cred):
+    """Use cred in a session made with session_cred"""
+    with _session(t, env, session_cred) as sess:
+        check(sess.compound([op.putrootfh(), op.getattr(1 << FATTR4_TYPE)],
+                            credinfo=cred))
+
+def _mkdir_owner(env, sess, cred, name):
+    """Make a directory with cred, and remove it again.
+
+    Returns the status, and the owner that the server gave it.
+    """
+    home = use_obj(env.opts.home)
+    res = sess.compound(home + [op.create(createtype4(NF4DIR), name,
+                                          {FATTR4_MODE: 0o755}),
+                                op.getattr(1 << FATTR4_OWNER)], credinfo=cred)
+    if res.status != NFS4_OK:
+        return res.status, None
+    check(sess.compound(home + [op.remove(name)], credinfo=cred))
+    return res.status, res.resarray[-1].obj_attributes[FATTR4_OWNER]
+
+########################################################
+# Contexts
+
+def testInit(t, env):
+    """A version 3 context works with every service
+
+    The replies are checked to have a version 3 verifier.
+
+    FLAGS: gss3
+    CODE: GSS3INIT1
+    """
+    cred = _init(t, env)
+    for service in (rpc_gss_svc_none, INTEGRITY, PRIVACY):
+        _null(env, _with(cred, service=service))
+
+def testInitCompound(t, env):
+    """NFS requests on a version 3 context
+
+    FLAGS: gss3
+    CODE: GSS3INIT2
+    """
+    for service in (INTEGRITY, PRIVACY):
+        cred = _init(t, env, service=service)
+        _check_use(t, env, cred, cred)
+
+def testV3HandleV1(t, env):
+    """A version 3 handle can't be used with version 1 (RFC 7861 2.2)
+
+    FLAGS: gss3
+    CODE: GSS3VERS1
+    """
+    cred = _init(t, env)
+    v1 = _with(cred, version=RPCSEC_GSS_VERS_1)
+    _denied(RPCSEC_GSS_CREDPROBLEM, "Version 1 DATA on a version 3 handle",
+            _null, env, v1)
+    _denied(RPCSEC_GSS_CREDPROBLEM, "Version 1 DESTROY on a version 3 handle",
+            _destroy, env, v1)
+    _null(env, cred)
+
+def testV1HandleV3(t, env):
+    """A version 1 handle can't be used with version 3 (RFC 7861 2.2)
+
+    FLAGS: gss3
+    CODE: GSS3VERS2
+    """
+    cred = _init(t, env, version=RPCSEC_GSS_VERS_1)
+    v3 = _with(cred, version=RPCSEC_GSS_VERS_3)
+    _denied(RPCSEC_GSS_CREDPROBLEM, "Version 3 DATA on a version 1 handle",
+            _null, env, v3)
+    _denied(RPCSEC_GSS_CREDPROBLEM, "CREATE on a version 1 handle",
+            _create, env, v3)
+    _denied(RPCSEC_GSS_CREDPROBLEM, "LIST on a version 1 handle",
+            cred.sec.gss3_list, _call(env), v3, [RGSS3_LABEL])
+    _null(env, cred)
+
+def testV1Control(t, env):
+    """CREATE and LIST do not exist in version 1
+
+    FLAGS: gss3
+    CODE: GSS3VERS3
+    """
+    cred = _init(t, env, version=RPCSEC_GSS_VERS_1)
+    _denied(AUTH_REJECTEDCRED, "Version 1 CREATE", _create, env, cred)
+    _denied(AUTH_REJECTEDCRED, "Version 1 LIST",
+            cred.sec.gss3_list, _call(env), cred, [RGSS3_LABEL])
+
+########################################################
+# LIST
+
+def testList(t, env):
+    """LIST returns an item for each one asked for
+
+    FLAGS: gss3
+    CODE: GSS3LIST1
+    """
+    for service in (INTEGRITY, PRIVACY):
+        cred = _init(t, env, service=service)
+        for what in ([], [RGSS3_LABEL], [RGSS3_PRIVS],
+                     [RGSS3_PRIVS, RGSS3_LABEL], [77],
+                     [RGSS3_LABEL] * MAX_LIST_ITEMS):
+            res = cred.sec.gss3_list(_call(env), cred, what)
+            got = [item.itype for item in res]
+            if got != what:
+                fail("LIST of %s returned items %s" % (what, got))
+
+def testListService(t, env):
+    """LIST needs integrity or privacy
+
+    FLAGS: gss3
+    CODE: GSS3LIST2
+    """
+    cred = _init(t, env)
+    _denied(AUTH_TOOWEAK, "LIST with rpc_gss_svc_none", cred.sec.gss3_list,
+            _call(env), _with(cred, service=rpc_gss_svc_none), [RGSS3_LABEL])
+
+def testListBad(t, env):
+    """LIST with bad arguments
+
+    FLAGS: gss3
+    CODE: GSS3LIST3
+    """
+    cred = _init(t, env)
+    _denied(AUTH_BADCRED, "LIST without arguments",
+            _raw, env, cred, RPCSEC_GSS_LIST, b"")
+    _denied(AUTH_BADCRED, "LIST with a missing item",
+            _raw, env, cred, RPCSEC_GSS_LIST, b"\0\0\0\2" + b"\0" * 4)
+    _denied(AUTH_BADCRED, "LIST of too many items", cred.sec.gss3_list,
+            _call(env), cred, [RGSS3_LABEL] * (MAX_LIST_ITEMS + 1))
+    _null(env, cred)
+
+########################################################
+# CREATE
+
+def testCreate(t, env):
+    """CREATE a child without assertions, and use it
+
+    FLAGS: gss3
+    CODE: GSS3CRE1
+    """
+    for service in (INTEGRITY, PRIVACY):
+        cred = _init(t, env, service=service)
+        child, res = _create(env, cred)
+        if not res.rcr_handle or res.rcr_handle == cred.context:
+            fail("CREATE returned a bad handle %r" % res.rcr_handle)
+        if res.rcr_mp_auth or res.rcr_chan_bind_mic or res.rcr_assertions:
+            fail("CREATE returned more than was asked for: %s" % res)
+        _null(env, child)
+        _null(env, cred)
+        # The Linux client makes the session with the parent
+        _check_use(t, env, cred, child)
+        _check_use(t, env, child, child)
+
+def testCreateService(t, env):
+    """CREATE needs integrity or privacy
+
+    FLAGS: gss3
+    CODE: GSS3CRE2
+    """
+    cred = _init(t, env)
+    _denied(AUTH_TOOWEAK, "CREATE with rpc_gss_svc_none",
+            _create, env, _with(cred, service=rpc_gss_svc_none))
+
+def testCreateOnChild(t, env):
+    """A child handle can't be a parent (RFC 7861 2)
+
+    FLAGS: gss3
+    CODE: GSS3CRE3
+    """
+    child, res = _create(env, _init(t, env))
+    _denied(RPCSEC_GSS_CREDPROBLEM, "CREATE on a child", _create, env, child)
+    _null(env, child)
+
+def testCreateProc(t, env):
+    """Control messages must be for the NULL procedure
+
+    FLAGS: gss3
+    CODE: GSS3CRE4
+    """
+    cred = _init(t, env)
+    _denied(AUTH_BADCRED, "CREATE for the COMPOUND procedure",
+            cred.sec.gss3_create, _call(env, proc=1), cred)
+    _denied(AUTH_BADCRED, "LIST for the COMPOUND procedure",
+            cred.sec.gss3_list, _call(env, proc=1), cred, [RGSS3_LABEL])
+
+def testCreateBad(t, env):
+    """CREATE with bad arguments
+
+    FLAGS: gss3
+    CODE: GSS3CRE5
+    """
+    cred = _init(t, env)
+    for what, data in (("no arguments", b""),
+                       ("a bad boolean", b"\0\0\0\2" + b"\0" * 8),
+                       ("a missing assertion", b"\0" * 8 + b"\0\0\0\1"),
+                       ("a cut off label",
+                        b"\0" * 8 + b"\0\0\0\1" + b"\0" * 12 + b"\0\0\0\x20")):
+        _denied(AUTH_BADCRED, "CREATE with %s" % what,
+                _raw, env, cred, RPCSEC_GSS_CREATE, data)
+    _denied(AUTH_BADCRED, "CREATE with too many assertions",
+            _create, env, cred, [_label(b"x")] * (MAX_ASSERTIONS + 1))
+    _denied(AUTH_BADCRED, "CREATE with a label that is too long",
+            _create, env, cred, [_label(b"x" * (MAX_LABEL_LEN + 1))])
+    _null(env, cred)
+
+def testCreateUnknown(t, env):
+    """CREATE with assertions the server does not support
+
+    FLAGS: gss3
+    CODE: GSS3CRE6
+    """
+    cred = _init(t, env)
+    _denied(RPCSEC_GSS_UNKNOWN_MESSAGE, "An assertion of an unknown type",
+            _create, env, cred, [rgss3_assertion_u(77, rau_ext=b"data")])
+    privs = rgss3_privs([b"pynfs_no_such_privilege"], b"")
+    _denied(RPCSEC_GSS_UNKNOWN_MESSAGE, "A structured privilege",
+            _create, env, cred,
+            [rgss3_assertion_u(RGSS3_PRIVS, rau_privs=privs)])
+    _null(env, cred)
+
+def testCreateBadLabel(t, env):
+    """CREATE with labels that are never accepted
+
+    FLAGS: gss3
+    CODE: GSS3CRE7
+    """
+    cred = _init(t, env)
+    good = env.opts.gss3label
+    good = good.encode() if good else b"system_u:object_r:unlabeled_t:s0"
+    for what, labels in (("an invalid label", [_label(b"pynfs no such label")]),
+                         ("an empty label", [_label(b"")]),
+                         ("a NUL in the label", [_label(good + b"\0x")]),
+                         ("an unknown label format", [_label(good, lfs=77)]),
+                         ("two labels", [_label(good)] * 2)):
+        _denied(RPCSEC_GSS_LABEL_PROBLEM, "CREATE with %s" % what,
+                _create, env, cred, labels)
+    _null(env, cred)
+
+def testCreateLimit(t, env):
+    """A parent can't have more than 1024 children
+
+    FLAGS: gss3
+    CODE: GSS3CRE8
+    """
+    cred = _init(t, env)
+    for i in range(MAX_CHILDREN):
+        child, res = _create(env, cred)
+    _null(env, child)
+    _denied(AUTH_FAILED, "CREATE of too many children", _create, env, cred)
+    _null(env, cred)
+    _destroy(env, cred)
+    _create(env, _init(t, env))
+
+########################################################
+# DESTROY
+
+def testDestroyParent(t, env):
+    """DESTROY of a parent also destroys its children (RFC 7861 2.7.1)
+
+    FLAGS: gss3
+    CODE: GSS3DES1
+    """
+    cred = _init(t, env)
+    children = [_create(env, cred)[0] for i in range(3)]
+    other, res = _create(env, _init(t, env))
+    _destroy(env, cred)
+    _denied(RPCSEC_GSS_CREDPROBLEM, "Use of a destroyed handle",
+            _null, env, cred)
+    for child in children:
+        _denied(RPCSEC_GSS_CREDPROBLEM, "Use of a child of a destroyed handle",
+                _null, env, child)
+    _null(env, other)
+
+def testDestroyChild(t, env):
+    """DESTROY of a child leaves the parent and other children alone
+
+    FLAGS: gss3
+    CODE: GSS3DES2
+    """
+    cred = _init(t, env)
+    child, res = _create(env, cred)
+    other, res = _create(env, cred)
+    _destroy(env, child)
+    _denied(RPCSEC_GSS_CREDPROBLEM, "Use of a destroyed child",
+            _null, env, child)
+    _null(env, cred)
+    _null(env, other)
+
+########################################################
+# Multi-principal authentication
+
+def testMP(t, env):
+    """Multi-principal CREATE
+
+    FLAGS: gss3
+    CODE: GSS3MP1
+    """
+    host, user = _init_mp(t, env)
+    child, res = _create(env, host, inner=user)
+    if not res.rcr_mp_auth:
+        fail("CREATE did not return rcr_mp_auth")
+    if res.rcr_mp_auth[0].rgmp_handle != user.context:
+        fail("CREATE returned another inner handle")
+    _null(env, child)
+    _check_use(t, env, host, child)
+
+def testMPLabel(t, env):
+    """Multi-principal CREATE with a label
+
+    FLAGS: gss3
+    CODE: GSS3MP2
+    """
+    if env.opts.gss3label is None:
+        t.fail_support("Needs --gss3label")
+    label = env.opts.gss3label.encode()
+    host, user = _init_mp(t, env)
+    child, res = _create(env, host, [_label(label)], inner=user)
+    if len(res.rcr_assertions) != 1 or \
+       res.rcr_assertions[0].atype != RGSS3_LABEL or \
+       res.rcr_assertions[0].rau_label.rl_label != label:
+        fail("CREATE did not return the label: %s" % res)
+    _null(env, child)
+    _check_use(t, env, host, child)
+
+def testMPService(t, env):
+    """Multi-principal CREATE needs privacy (RFC 7861 2.7.1.1)
+
+    FLAGS: gss3
+    CODE: GSS3MP3
+    """
+    host, user = _init_mp(t, env)
+    _denied(AUTH_TOOWEAK, "Multi-principal CREATE with integrity",
+            _create, env, _with(host, service=INTEGRITY), inner=user)
+
+def testMPInner(t, env):
+    """Multi-principal CREATE with bad inner contexts
+
+    FLAGS: gss3
+    CODE: GSS3MP4
+    """
+    host, user = _init_mp(t, env)
+    v1 = _init(t, env, version=RPCSEC_GSS_VERS_1)
+    child, res = _create(env, user)
+    for what, inner in (("a version 1 context", v1), ("a child", child),
+                        ("the parent itself", host)):
+        _denied(RPCSEC_GSS_INNER_CREDPROBLEM, "CREATE with %s inside" % what,
+                _create, env, host, inner=inner)
+    for what, handle in (("an empty", b""), ("an unknown", b"no such handle")):
+        _denied(RPCSEC_GSS_INNER_CREDPROBLEM,
+                "CREATE with %s inner handle" % what,
+                _create_raw, env, host, handle, b"mic")
+    _create(env, host, inner=user)
+
+def testMPMic(t, env):
+    """Multi-principal CREATE without proof of the inner context
+
+    FLAGS: gss3
+    CODE: GSS3MP5
+    """
+    host, user = _init_mp(t, env)
+    context = user.sec._get_context(user.context)
+    for what, mic in (("an empty", b""), ("a bad", b"\0" * 28),
+                      ("another header's", context.get_signature(b"header"))):
+        _denied(RPCSEC_GSS_INNER_CREDPROBLEM, "CREATE with %s MIC" % what,
+                _create_raw, env, host, user.context, mic)
+    _create(env, host, inner=user)
+
+def testMPUntrusted(t, env):
+    """Only trusted hosts may vouch for a user or a label
+
+    Fails with gss3_label_policy=1, which accepts labels from anyone.
+
+    FLAGS: gss3
+    CODE: GSS3MP6
+    """
+    host, user = _init_mp(t, env)
+    _denied(RPCSEC_GSS_CREDPROBLEM, "Multi-principal CREATE by a user",
+            _create, env, user, inner=host)
+    if env.opts.gss3label is not None:
+        label = [_label(env.opts.gss3label.encode())]
+        _denied(RPCSEC_GSS_LABEL_PROBLEM, "A label asserted by a user",
+                _create, env, user, label)
+        _denied(RPCSEC_GSS_LABEL_PROBLEM, "A label without a user",
+                _create, env, host, label)
+
+def testMPIdentity(t, env):
+    """A multi-principal child acts as the user (RFC 7861 2.7.1.1)
+
+    The user must be able to write to the home directory, so this usually
+    needs --security=krb5*.
+
+    FLAGS: gss3
+    CODE: GSS3MP7
+    """
+    host, user = _init_mp(t, env)
+    child, res = _create(env, host, inner=user)
+    name = env.testname(t)
+    with _session(t, env, host) as sess:
+        status, user_owner = _mkdir_owner(env, sess, user, name)
+        if status != NFS4_OK:
+            t.fail_support("The user can't write to the home directory: %s" %
+                           nfsstat4[status])
+        status, owner = _mkdir_owner(env, sess, host, name)
+        if status == NFS4_OK and owner == user_owner:
+            t.fail_support("The server maps the host and the user to the "
+                           "same owner, %r" % owner)
+        status, owner = _mkdir_owner(env, sess, child, name)
+        if status != NFS4_OK:
+            fail("The user can make a directory, but the child got %s" %
+                 nfsstat4[status])
+        if owner != user_owner:
+            fail("The child made a directory owned by %r, not the user's %r" %
+                 (owner, user_owner))
diff --git a/nfs4.1/testserver.py b/nfs4.1/testserver.py
index 0970c64..8189e0e 100755
--- a/nfs4.1/testserver.py
+++ b/nfs4.1/testserver.py
@@ -87,6 +87,11 @@ def scan_options(p):
                  help="gid for auth_sys [%i]" % GID)
     g.add_option("--machinename", default=HOST, metavar="HOST",
                  help="Machine name to use for auth_sys [%s]" % HOST)
+    g.add_option("--gss3host", default=None, metavar="PRINCIPAL",
+                 help="Host principal that the server trusts, for the gss3 "
+                 "tests of multi-principal authentication")
+    g.add_option("--gss3label", default=None, metavar="LABEL",
+                 help="Label that the server lets --gss3host assert")
     p.add_option_group(g)
 
     g = OptionGroup(p, "Test selection options",
-- 
2.56.0

