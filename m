Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660455;
	b=rPoJ87WQfrAMLHu8JaPLRcTMu1Hd7xNkLr+R4IKSpiStjstUQdw8tMuGRp5DjYT/3wwS
	 6UnsrXXyPVgXwt5mR+1oygcRWwQSEKEJpAmyRtdZp0NCXW/wkrHRImc1qogC5lO017KzG
	 Oq9aJevSon4FPcHcFIX7sJcIxz1rNTiBF93ekXXANaRiNo/xDeJCKNNheAN95ZNh/byuc
	 2SOLVKZfr+3+1L3sFx4WMtu3nEBklDyYK1bAEw7wEwCoXD4ZkO5JrTTGZMAOU3vriANGD
	 /DnwyhpQ5QBhlMK89FR6UYBFPvsiX2MVORBnjEiRgJKOFVKnz7hLgcWpAtvDtH9x1og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQG3fRGL75QdfnPJ2vXdLmhUzYJQhF9b6rqwZCkqIgY=;
	b=ssnoa/KS/UJNOh4QPZFh/nS4IHc533eKt/kwc92rH6BHvIrspBmSYguYjPWd/aWuaSUO
	 dsGoJO5QUEvJtx1R77ecD2vqLds5S6Lo2eROiNhgJefpxh6DdSBZCR8jftQDM4Qj47P7s
	 S4XS8NinPhvQikhIkKG+U7u/S+c1xTI2G9L/j6CZ0kVK+yMVwQ6ngQHXHPuieWUyPOS71
	 ss0ut1gbmFD+jzpyicuh5tfxoUJAnmy71HeS3aVUgniqHuAfPPbr1UrTtFCZuaDYFbjoA
	 6ffV7Wfu8FyFMZhy+LTgzgrFVC7vjNnOXI/xNwPtC4/IYPRbCwy+KpK2aSbFq/vpR2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0jWcqSf;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA85B606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA85B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0jWcqSf
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb73499772so4866995a91.0
        for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 11:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660454; x=1799265254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQG3fRGL75QdfnPJ2vXdLmhUzYJQhF9b6rqwZCkqIgY=;
        b=G0jWcqSftTe3upsuOBa2O+0umuemBI10x1NmuaPp4xkqoIQ3O2Fbp3dzxd3V3odIlt
         ifJQeSvEyyf21D1UYYofarrwgee1G8W7pC1AWBQurDdnNI5rs4dzKRoBQjR7Q9MOllEP
         ttcy3DzE9808aHs5Zr9H6AHDZjW+6M5o/v5k8g6uQCO/7TuWTZKwL9LQBVP0RrrK+bLI
         dSsvdSvmQUKtpvH4UdVk24nOldvMVIY1tNNOQCulKAFFKgA+aM7G2m0G03hQyAQBc8nV
         GiGsU9hF+hZRpebawF7PujGSiyHjM+m53VBS1/0+Iwoz6uPL1lHVj/O6D1hPltmkNPWG
         TTyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660454; x=1799265254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQG3fRGL75QdfnPJ2vXdLmhUzYJQhF9b6rqwZCkqIgY=;
        b=ysKqMZp4XJe7x2LzvMWz4hNkY1kaI7n0O5gqJMlRFQ8bWFkuTsxKOEzLEOzeqhNfw4
         iCrOiBCgQEQP1sDYiQtDlv0mbB85lwslWx3ggZo9x8sRMWPi7XVKK9pvlzl9A1g0Yh6a
         MTO3jPkWF4UEASSWv4UseRTJ0zj/luli+EaDcoBddcPskKoM/UhcMDIFuYAnD7vj4FIO
         Ec4S/PFV6p9GDuf1fK6tjc1yr7XmMlXjAkHjiAl5AqSUb18yjsy9v3VUh2IJbDcsXPN2
         MYNqpxhwLJHEzkaH9ElUlelAEqLY4DljTg3Lybh6ZM4r+Z3TfW/RmR7nK2TXkPOdGbKs
         p7Lg==
X-Gm-Message-State: AB4q+uF0FE+o2xmPz/eDtKyoiVNAG6uhDD0rtdblCb3KUlw7dvBdKb6E
	b8nnBE8hnq7/ezboTQ1/d586ULHrFWay8ZWoI9SqrhE8OY/6i7McF/g901iOmQ==
X-Gm-Gg: AZFdTZc/R5o4JjEOOrwbXPUTYpla/s+oldYYIP5q2shMZgHfB6YFoFE1dcMbTpkX2oA
	jXLZhyGGPcEcj8SfmCkJ4/OotR7V1NdAkmS6+BfDaLeQ9REydsJ5R7g5K3ZkhP1Sp0lK+0flBMz
	Lrmhg+BYSlDZRWXUmlofrDmviaVevDnScqajB46L/0KtBIHV8L1C3AUIoVMbi4v2Ga6AvAOMvWN
	1vFHGRMCJ/AgxHfLvsJ0XdKUIZz0/tdKdld5vZVPK+2UTwPHzXWIWDzEOaHw5QO7feX7NpjPNJR
	IWEnjyQtcWkXo2II4dPYNsQ5wbeqSFdeaw178ujnWIRCMLWfZjNEQR4FHAXIH53EfibbM7E2zDg
	AmFESJ8iHvCApuebS9Njz6Du6fpGnulU8+Y5ZydY+01BfzizWP6tpAUKA5U5HLbDxuBcy/Jh+5z
	tQ+c9i/gd+CvP/HpTkTTWtDh4ae3vFL+Dr1bpW2UtAfg1PhEdJCsb5FxRUjZM34ZrQSk9TDxF8a
	EQOF85lMj9J/R1I5wpieKXsL5hhO1R0A6vF0MHoBQXr/iuNdnxoz9hoy50HjO78G12RVIPCazlR
	Fb9jXB4hNiIquU+Y1vLHb0dwdPCIKKqxuINmWlXhoCNNlGNpdVNssZfn68VJ3N41hJZRPNAjRjH
	vyz4UQJUiIyywIuJenU03SezB8Qohw3j41Q3EGa13GUwFIZ48182HZSCkmG9T60KFBu2Ke31+Mz
	c=
X-Received: by 2002:a17:90b:56cc:b0:3bc:1b14:2abc with SMTP id 98e67ed59e1d1-3bc1b142d0bmr15753082a91.25.1798660453987;
        Wed, 30 Dec 2026 11:54:13 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm3825300a91.16.2026.12.30.11.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:54:13 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: calum.mackay@oracle.com
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH pynfs 2/3] rpc: add client support for RPCSEC_GSS version 3
Date: Thu, 31 Dec 2026 05:53:54 +1000
Message-ID: <20261230195355.3264497-3-ronniesahlberg@gmail.com>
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

Allow contexts to be set up and used with version 3 (RFC 7861), and add
the CREATE and LIST control messages, including multi-principal
authentication. The verifier of a version 3 reply is a MIC over the
header of the call, not over the sequence number.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 rpc/gss.x       | 78 ++++++++++++++++++++++++++++++++++++++++++++-
 rpc/rpc.x       |  6 +++-
 rpc/security.py | 84 +++++++++++++++++++++++++++++++++++++++++++++----
 3 files changed, 160 insertions(+), 8 deletions(-)

diff --git a/rpc/gss.x b/rpc/gss.x
index b657529..c202e71 100644
--- a/rpc/gss.x
+++ b/rpc/gss.x
@@ -5,7 +5,9 @@ enum rpc_gss_proc_t {
         RPCSEC_GSS_DATA = 0,
         RPCSEC_GSS_INIT = 1,
         RPCSEC_GSS_CONTINUE_INIT = 2,
-        RPCSEC_GSS_DESTROY = 3
+        RPCSEC_GSS_DESTROY = 3,
+        RPCSEC_GSS_CREATE = 5,
+        RPCSEC_GSS_LIST = 6
 };
 
 /* RPCSEC_GSS services */
@@ -25,6 +27,7 @@ enum rpc_gss_service_t {
  *
  */
 const RPCSEC_GSS_VERS_1 = 1;
+const RPCSEC_GSS_VERS_3 = 3;
 
 /* (Fred) Unamed union inside struct did not meet XDR spec, so I removed
  * outer struct and typedef the struct in the case.  Also changed
@@ -40,6 +43,7 @@ struct rpc_gss_cred_vers_1_t {
 
 union rpc_gss_cred_t switch (unsigned int vers) { /* version of RPCSEC_GSS */
     case RPCSEC_GSS_VERS_1:
+    case RPCSEC_GSS_VERS_3:
         rpc_gss_cred_vers_1_t rpc_gss_cred_vers_1_t;
 };
 
@@ -74,6 +78,78 @@ struct rpc_gss_priv_data {
     opaque databody_priv<>;
 };
 
+/*
+ * RPCSEC_GSS version 3, from RFC 7861.
+ *
+ * The RFC calls the assertion types LABEL and PRIVS. The unions switch
+ * on an unsigned int, so that tests can send types that do not exist.
+ */
+enum rgss3_assertion_type {
+    RGSS3_LABEL = 0,
+    RGSS3_PRIVS = 1
+};
+
+struct rgss3_gss_mp_auth {
+    opaque rgmp_handle<>;        /* inner handle */
+    opaque rgmp_rpcheader_mic<>;
+};
+
+typedef opaque rgss3_chan_binding<>;
+
+struct rgss3_lfs {
+    unsigned int rlf_lfs_id;
+    unsigned int rlf_pi_id;
+};
+
+struct rgss3_label {
+    rgss3_lfs rl_lfs;
+    opaque rl_label<>;
+};
+
+typedef opaque utf8str_cs<>;
+
+struct rgss3_privs {
+    utf8str_cs rp_name<>;
+    opaque rp_privilege<>;
+};
+
+union rgss3_assertion_u switch (unsigned int atype) {
+    case RGSS3_LABEL:
+        rgss3_label rau_label;
+    case RGSS3_PRIVS:
+        rgss3_privs rau_privs;
+    default:
+        opaque rau_ext<>;
+};
+
+struct rgss3_create_args {
+    rgss3_gss_mp_auth *rca_mp_auth;
+    rgss3_chan_binding *rca_chan_bind_mic;
+    rgss3_assertion_u rca_assertions<>;
+};
+
+struct rgss3_create_res {
+    opaque rcr_handle<>;
+    rgss3_gss_mp_auth *rcr_mp_auth;
+    rgss3_chan_binding *rcr_chan_bind_mic;
+    rgss3_assertion_u rcr_assertions<>;
+};
+
+struct rgss3_list_args {
+    unsigned int rla_list_what<>;
+};
+
+union rgss3_list_item_u switch (unsigned int itype) {
+    case RGSS3_LABEL:
+        rgss3_label rli_labels<>;
+    case RGSS3_PRIVS:
+        rgss3_privs rli_privs<>;
+    default:
+        opaque rli_ext<>;
+};
+
+typedef rgss3_list_item_u rgss3_list_res<>;
+
 /* (Fred) I added this */
 enum gss_major_codes {
       GSS_S_COMPLETE                = 0x00000000,
diff --git a/rpc/rpc.x b/rpc/rpc.x
index db1ff4e..36b73c5 100644
--- a/rpc/rpc.x
+++ b/rpc/rpc.x
@@ -63,7 +63,11 @@ enum auth_stat {
         /* RPCSEC_GSS_FAILED = 14 */  /* GSS failure, creds deleted */
 
 	RPCSEC_GSS_CREDPROBLEM = 13,
-	RPCSEC_GSS_CTXPROBLEM  = 14
+	RPCSEC_GSS_CTXPROBLEM  = 14,
+	RPCSEC_GSS_INNER_CREDPROBLEM = 15,
+	RPCSEC_GSS_LABEL_PROBLEM     = 16,
+	RPCSEC_GSS_PRIVILEGE_PROBLEM = 17,
+	RPCSEC_GSS_UNKNOWN_MESSAGE   = 18
 
 };
 
diff --git a/rpc/security.py b/rpc/security.py
index 872b828..bbcbd12 100644
--- a/rpc/security.py
+++ b/rpc/security.py
@@ -1,5 +1,5 @@
 from .rpc_const import AUTH_NONE, AUTH_SYS, RPCSEC_GSS, SUCCESS, CALL, \
-    MSG_ACCEPTED
+    REPLY, MSG_ACCEPTED
 from .rpc_type import opaque_auth, authsys_parms
 from .rpc_pack import RPCPacker, RPCUnpacker
 from .gss_pack import GSSPacker, GSSUnpacker
@@ -13,6 +13,7 @@ try:
 except ImportError:
     print("Could not find gssapi module, proceeding without")
     gssapi = None
+import struct
 import threading
 import logging
 
@@ -48,7 +49,8 @@ class CredInfo(object):
     flavor = property(lambda s: s.sec.flavor)
     principal = property(_get__principle)
     def __init__(self, sec=None, context=None,
-                 service=rpc_gss_svc_none, gss_proc=RPCSEC_GSS_DATA, qop=0):
+                 service=rpc_gss_svc_none, gss_proc=RPCSEC_GSS_DATA, qop=0,
+                 version=RPCSEC_GSS_VERS_1):
         if sec is None:
             sec = AuthNone()
         self.sec = sec # Instance of Auth*
@@ -57,6 +59,7 @@ class CredInfo(object):
         self.service = service
         self.qop = qop
         self.gss_proc = gss_proc
+        self.version = version # of RPCSEC_GSS
         # self.triple = triple # (OID, QOP, service), only valid with GSS
 
 class AuthNone(object):
@@ -245,7 +248,8 @@ class AuthGss(AuthNone):
         self._add_context(context, handle)
         return CredInfo(self, context=handle, service=service)
 
-    def init_cred(self, call, target="nfs@jupiter", source=None, oid=None):
+    def init_cred(self, call, target="nfs@jupiter", source=None, oid=None,
+                  version=RPCSEC_GSS_VERS_1):
         # STUB - need intelligent way to set defaults
         good_major = [GSS_S_COMPLETE, GSS_S_CONTINUE_NEEDED]
         p = Packer()
@@ -287,7 +291,7 @@ class AuthGss(AuthNone):
                 break
             # Send token to target using protocol of RFC 2203 sect 5.2.2
             credinfo = CredInfo(self, context=handle,
-                                gss_proc=proc)
+                                gss_proc=proc, version=version)
             proc = RPCSEC_GSS_CONTINUE_INIT
             p.reset()
             p.pack_opaque(output_token)
@@ -300,7 +304,63 @@ class AuthGss(AuthNone):
                 raise GSSError(res.gss_major, res.gss_minor)
             handle = res.handle # Should not change between calls
             input_token = res.gss_token # This needs to be sent to SecurityContext.step()
-        return CredInfo(self, context=handle)
+        return CredInfo(self, context=handle, version=version)
+
+    def gss3_create(self, call, credinfo, assertions=(), inner=None):
+        """Make an RPCSEC_GSS_CREATE call (RFC 7861 section 2.7.1).
+
+        The child handle is made from credinfo.  With inner, the credinfo of
+        a user's context, use multi-principal authentication.
+        Returns the credinfo of the child, and the rgss3_create_res.
+        """
+        parent = self._get_context(credinfo.context)
+        headers = []
+        def args(header):
+            headers.append(header)
+            mp_auth = []
+            if inner is not None:
+                mic = self._get_context(inner.context).get_signature(header)
+                mp_auth = [gss_type.rgss3_gss_mp_auth(inner.context, mic)]
+            p = GSSPacker()
+            p.pack_rgss3_create_args(
+                gss_type.rgss3_create_args(mp_auth, [], list(assertions)))
+            return p.get_buffer()
+
+        create = CredInfo(self, credinfo.context, credinfo.service,
+                          RPCSEC_GSS_CREATE, version=credinfo.version)
+        header, data = call(args, create)
+        p = GSSUnpacker(data)
+        res = p.unpack_rgss3_create_res()
+        p.done()
+        if inner is not None and res.rcr_mp_auth:
+            # Raises GSSError if the MIC is bad
+            self._get_context(inner.context).verify_signature(
+                self._reply_header(headers[0]),
+                res.rcr_mp_auth[0].rgmp_rpcheader_mic)
+        # The child shares the GSS context, but has its own sequence numbers
+        self._add_context(parent.ptr, res.rcr_handle)
+        child = CredInfo(self, res.rcr_handle, credinfo.service,
+                         version=credinfo.version)
+        return child, res
+
+    def gss3_list(self, call, credinfo, what):
+        """Make an RPCSEC_GSS_LIST call (RFC 7861 section 2.7.2)."""
+        p = GSSPacker()
+        p.pack_rgss3_list_args(gss_type.rgss3_list_args(list(what)))
+        header, data = call(p.get_buffer(),
+                            CredInfo(self, credinfo.context, credinfo.service,
+                                     RPCSEC_GSS_LIST, version=credinfo.version))
+        p = GSSUnpacker(data)
+        res = p.unpack_rgss3_list_res()
+        p.done()
+        return res
+
+    @staticmethod
+    def _reply_header(header):
+        """The header that a version 3 reply verifier signs: that of the call,
+        with the message type changed to REPLY (RFC 7861 section 2.3).
+        """
+        return header[:4] + struct.pack(">I", REPLY) + header[8:]
 
     @staticmethod
     def pack_cred(py_cred):
@@ -328,7 +388,7 @@ class AuthGss(AuthNone):
         data = gss_type.rpc_gss_cred_vers_1_t(credinfo.gss_proc, seqid,
                                               credinfo.service,
                                               credinfo.context) # str
-        cred = gss_type.rpc_gss_cred_t(RPCSEC_GSS_VERS_1, data)
+        cred = gss_type.rpc_gss_cred_t(credinfo.version, data)
         out = opaque_auth(RPCSEC_GSS, cred)
         out.opaque = False # HACK to tell system we haven't packed cred
         out.context = context # This needs to be Context()
@@ -399,6 +459,9 @@ class AuthGss(AuthNone):
 
     def secure_data(self, cred, data):
         log_gss.debug("secure_data(%r)" % cred)
+        if callable(data):
+            # The data depends on the header, see gss3_create
+            data = data(cred.header)
         cred = cred.body
         if cred.service ==  rpc_gss_svc_none or \
            cred.gss_proc in (RPCSEC_GSS_INIT, RPCSEC_GSS_CONTINUE_INIT):
@@ -449,6 +512,7 @@ class AuthGss(AuthNone):
             return rpclib.NULL_CRED
         else:
             data = self.partially_packed_header(xid, body)
+            body.cred.header = data # The reply to a version 3 call needs it
             # XXX how handle GSSError?
             token = self._get_context(body.cred.body.handle).get_signature(data)
             return opaque_auth(RPCSEC_GSS, token)
@@ -587,6 +651,14 @@ class AuthGss(AuthNone):
         if msg.stat != MSG_ACCEPTED:
             return
         verf = msg.rbody.areply.verf
+        if call_cred.body.vers == RPCSEC_GSS_VERS_3 and \
+           call_cred.body.gss_proc not in (RPCSEC_GSS_INIT,
+                                           RPCSEC_GSS_CONTINUE_INIT):
+            qop = call_cred.context.verify_signature(
+                self._reply_header(call_cred.header), verf.body)
+            if qop != call_cred.body.qop:
+                raise SecError("Mismatched qop")
+            return
         if msg.rbody.areply.reply_data.stat != SUCCESS:
             if not self.is_NULL(verf):
                 raise SecError("Bad reply verifier - expected NULL verifier")
-- 
2.56.0

