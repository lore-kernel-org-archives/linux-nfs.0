Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601084;
	b=Asrg/cC1ONiHjzQb1gIFran8ti8cAjFWzDDI3Z1elQcv+aPOe8Oyo3d9QjgqY7l5dZmZ
	 4Jsc/hshcVGoeSp9M4cWOm+wYj77mwGblLWlhJER3I8AK7ie/qiTxozqeK131dJnPEZVx
	 +48+uqsEuWt3HDcTRdGMb2R7A3QToBFfmDd62G2//S7vRWHppPlJ9cqiGMjUsxz1jA/cd
	 9S+ky2YNwXOXXWVfLuzwqcUgyHjf2/1P6pUvNx9wV38I4jDmBlCjEKasGY73F5Q7x74nf
	 wasL80tKFmVxlNhRXcLQEu1dWpJOadpw0CHNQqAJUeGbrN2jH1cRS8OPfs4FevV18ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e2GSYM6EctTsfd9pjZayNMt0Z73aHVKSgbkWlEKit2Q=;
	b=jPIWsSdEbGx9sH1rzHHL8MsCWPy5LNxmfKYQngISW3U/GVCPkyqCpyqFXXsTjtFwiilX
	 +H/6GZI0dPpoD0JFmF+FyxXxyWqjH/U+NhbANBc3uCNqlbUmtWYbP8dZDOrUZSpINCDmV
	 K2JmliFPY0uRfuAHrGZlQqOM4ObeuQjoeQ028w6XBfl+qtOOWeAhol9AgmvsAEezubj+D
	 bJiZPcNae2oyAg35kmot/b+MuRJpk1V8CkFr/C23RCDIMT7cb3V1O4VOvpugP8gN3i9wV
	 61nZHdLUb6FLks+weju00jjORtDR1oRuDthTMcZu6n/98Bns1uARyPdJ7MB8+fBjFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCNnONvy;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA0C606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 03:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCNnONvy
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f721f49a7eso37682115ad.1
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 19:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798601083; x=1799205883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e2GSYM6EctTsfd9pjZayNMt0Z73aHVKSgbkWlEKit2Q=;
        b=HCNnONvy8YkwsJuCB/AEUej+mIK9ywLb6spB72o8xZmGf2LMg2m5suXtkxs+aQFH3K
         T1o2G9o1xm81rh5jVXKijyOq/wlrG7/EfdgcAwi/Ensgr5vDjaIEZKThqNg+gZjbi/Or
         9wGw144ieuh9QtQGjYjNmRcqe3ib3jAQTfJ73cqqlpZwXCIddjyz6b92sfl4ECDe9iRO
         e+mBWEtSVExeBm7Pr5dgwaufDhg5hHfllex26V22C42Z6aOOeEmhlx9KsS4SwwRYloky
         Fv2u+mVU46J1FEXde8ENBEbP6zryZ1qUgUzx2toqykwbxksqQrnchE8GN/P3VpCoG6y8
         9YfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601083; x=1799205883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e2GSYM6EctTsfd9pjZayNMt0Z73aHVKSgbkWlEKit2Q=;
        b=FwfM9aXaxNCU5+k2KGMKOdiiCQyQlSPP5mzqi2zDRClpHc/wOs1VelHX3vypRxB19O
         JefvUDP0kCUnwrYmOwVpgIdRLtEml7VYIxIXYyNXKdvcXpURomODwBmv7o3nvPzwcxMf
         Ea4NpXweN8Zs8ge1Wk/YMZCFZndpLZOKqaSv8OjRTfa08nKyZ8cl9XYx2sbOWYOldlKj
         F7IgE6gE7u42qcbl3UnT5xM2Mdohg0Qcu6xw424vldNLCeik47Lze5h4pDDyhxX89y2z
         f8keqJyESycRXdkRN07ahhvNFW/6DJKetJ2Wqwejclz0tdY604huaclvtSimeRBu/nFV
         340A==
X-Gm-Message-State: AB4q+uFA6B1/pHtsLs+bjg82F5C38Wf7HQHJEi+9eRKKRE1tYRVth/oy
	JMVhfDw9vxG3kauVjSyG4FZbxMVEAi/D0MbXoX8+mAi4jQUpVtPpA7DbG/j+fDkj
X-Gm-Gg: AZFdTZfPQl1/xx/WU64+RKb+kjIC9jBBpecZeLu2pMIhMHqZGIu8uS8+vMc87YMpstQ
	G7vDc/wBO+2Lzck32LQhB0QjKUeudBbc6qLoJDEaydRJJDf3PNtyxAQX4Safpc3+EBf0mXW1cCU
	PCPzCxT62I9ilhnqjqj+ckbi12eWSDwKW/7P+w52mYDvwUdTdsxworVPX96fGybDceuvzPON/2p
	n8Cp4Hao98lGXoEWmSjaHTNxz1sSvqxkUhpfHhepi6JVwOlMz4S75BbhLhDOBoRh/71XJ7QSbyB
	qjHT3IfmMOId0tkI7C2cHI0lhpfTUbO5IGBHiqTPpYBMGlCWy7m1PSJ4iAWJbVcD2cFybTTomD0
	QckiJ/Qb+Dv3RGXVGJIpYGoSRhMhQCOzctc5qWioa+wZyL+oirgVAKGHFezLRxiB/cxp3IkXTmg
	QoT3qowOzLoWRK4GK+QEsjFh4/1JRbMQCncKa0cbwEK/lE9iHswudBbvpyCiYNE9bTCZ9VmAIyY
	raf/bT5slLG2a2/3+D9CatH/UMReHyovntF9VxZwHl5WQDOI1KjJ7OqijChq4DOqLPsMwses1DK
	IEKcgv63ez/r4myr0icO4/QrGMH9ZGE5/c2UmFR+kJZh56aexjMButKsjKKL7IpDvMpDi6iOz6+
	QuFR87qyLa4q1n9nheNAA49BebfqNJm83ujO4yrHZxPThgxlQrHcS8h3QTLc0OOUfQqj30QKDhL
	U=
X-Received: by 2002:a17:902:f651:b0:2f7:1d68:7995 with SMTP id d9443c01a7336-2f772110aa4mr196323805ad.10.1798601082837;
        Tue, 29 Dec 2026 19:24:42 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm186461645ad.74.2026.12.29.19.24.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:24:42 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: steved@redhat.com
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH nfs-utils 1/1] gssd: set up RPCSEC_GSS version 3 contexts when the kernel asks
Date: Wed, 30 Dec 2026 13:24:23 +1000
Message-ID: <20261230032423.3129303-2-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261230032423.3129303-1-ronniesahlberg@gmail.com>
References: <20261230032423.3129303-1-ronniesahlberg@gmail.com>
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

The kernel needs a version 3 context to assert security labels with
RPCSEC_GSSv3 (RFC 7861) and asks for one with "rpcsec_gss_version=3"
in the upcall.

Use rpc_gss_seccreate_version() to set it up and append the version
used to the downcall after the acceptor. If libtirpc does not have that
function then set up a version 1 context instead. The downcall is
unchanged if the kernel did not ask for a version.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 aclocal/libtirpc.m4    |  6 ++++
 utils/gssd/gssd.h      |  1 +
 utils/gssd/gssd_proc.c | 82 +++++++++++++++++++++++++++++++++---------
 3 files changed, 73 insertions(+), 16 deletions(-)

diff --git a/aclocal/libtirpc.m4 b/aclocal/libtirpc.m4
index 06629db9..996e85de 100644
--- a/aclocal/libtirpc.m4
+++ b/aclocal/libtirpc.m4
@@ -32,6 +32,12 @@ AC_DEFUN([AC_LIBTIRPC], [
                                     [Define to 1 if your tirpc library provides rpc_gss_seccreate])],,
                          [${LIBS}])])
 
+     AS_IF([test -n "${LIBTIRPC}"],
+           [AC_CHECK_LIB([tirpc], [rpc_gss_seccreate_version],
+                         [AC_DEFINE([HAVE_TIRPC_GSS_SECCREATE_VERSION], [1],
+                                    [Define to 1 if your tirpc library provides rpc_gss_seccreate_version])],,
+                         [${LIBS}])])
+
      AS_IF([test -n "${LIBTIRPC}"],
            [AC_CHECK_LIB([tirpc], [rpc_gss_getcred],
                          [AC_DEFINE([HAVE_TIRPC_GSS_GETCRED], [1],
diff --git a/utils/gssd/gssd.h b/utils/gssd/gssd.h
index 4e070ed6..df20c499 100644
--- a/utils/gssd/gssd.h
+++ b/utils/gssd/gssd.h
@@ -101,6 +101,7 @@ struct clnt_upcall_info {
 	char			*srchost;
 	char			*target;
 	char			*service;
+	uint32_t		rpcsec_version;	/* requested, then used, or 0 */
 };
 
 struct upcall_thread_info {
diff --git a/utils/gssd/gssd_proc.c b/utils/gssd/gssd_proc.c
index 6bf5f2b5..0abde1a2 100644
--- a/utils/gssd/gssd_proc.c
+++ b/utils/gssd/gssd_proc.c
@@ -174,10 +174,15 @@ out:
 	return 0;
 }
 
+/*
+ * If the kernel asked for an RPCSEC_GSS version (rpcsec_gss_version= in
+ * the upcall), rpcsec_version is the version the context was set up
+ * with, which follows the acceptor; otherwise it is 0 and left out.
+ */
 static void
 do_downcall(int k5_fd, uid_t uid, struct authgss_private_data *pd,
 	    gss_buffer_desc *context_token, OM_uint32 lifetime_rec,
-	    gss_buffer_desc *acceptor)
+	    gss_buffer_desc *acceptor, uint32_t rpcsec_version)
 {
 	char    *buf = NULL, *p = NULL, *end = NULL;
 	unsigned int timeout = context_timeout;
@@ -190,7 +195,8 @@ do_downcall(int k5_fd, uid_t uid, struct authgss_private_data *pd,
 	buf_size = sizeof(uid) + sizeof(timeout) + sizeof(pd->pd_seq_win) +
 		sizeof(pd->pd_ctx_hndl.length) + pd->pd_ctx_hndl.length +
 		sizeof(context_token->length) + context_token->length +
-		sizeof(acceptor->length) + acceptor->length;
+		sizeof(acceptor->length) + acceptor->length +
+		sizeof(rpcsec_version);
 	p = buf = malloc(buf_size);
 	if (!buf)
 		goto out_err;
@@ -206,6 +212,8 @@ do_downcall(int k5_fd, uid_t uid, struct authgss_private_data *pd,
 	if (write_buffer(&p, end, &pd->pd_ctx_hndl)) goto out_err;
 	if (write_buffer(&p, end, context_token)) goto out_err;
 	if (write_buffer(&p, end, acceptor)) goto out_err;
+	if (rpcsec_version && WRITE_BYTES(&p, end, rpcsec_version))
+		goto out_err;
 
 	if (write(k5_fd, buf, p - buf) < p - buf) goto out_err;
 	free(buf);
@@ -325,9 +333,32 @@ set_port:
 	return 1;
 }
 
+#ifdef HAVE_TIRPC_GSS_SECCREATE
+/* Set up a context with RPCSEC_GSS version 3 if asked to and supported */
+static AUTH *
+gssd_seccreate(CLIENT *clnt, char *tgtname, char *mechanism,
+	       rpc_gss_options_req_t *req, rpc_gss_options_ret_t *ret,
+	       uint32_t rpcsec_version)
+{
+#ifdef HAVE_TIRPC_GSS_SECCREATE_VERSION
+	if (rpcsec_version == RPCSEC_GSS_VERSION_3)
+		return rpc_gss_seccreate_version(clnt, tgtname, mechanism,
+						 rpcsec_gss_svc_none, NULL,
+						 req, ret, rpcsec_version);
+#else
+	(void)rpcsec_version;
+#endif
+	return rpc_gss_seccreate(clnt, tgtname, mechanism,
+				 rpcsec_gss_svc_none, NULL, req, ret);
+}
+#endif
+
 /*
  * Create an RPC connection and establish an authenticated
  * gss context with a server.
+ *
+ * *rpcsec_version is the RPCSEC_GSS version the kernel asked for, or 0.
+ * If it is not 0, it is set to the version the context was set up with.
  */
 static int
 create_auth_rpc_client(struct clnt_info *clp,
@@ -336,7 +367,8 @@ create_auth_rpc_client(struct clnt_info *clp,
 		       AUTH **auth_return,
 		       uid_t uid,
 		       int authtype,
-		       gss_cred_id_t cred)
+		       gss_cred_id_t cred,
+		       uint32_t *rpcsec_version)
 {
 	CLIENT			*rpc_clnt = NULL;
 	struct rpc_gss_sec	sec;
@@ -436,8 +468,8 @@ create_auth_rpc_client(struct clnt_info *clp,
 #ifdef HAVE_TIRPC_GSS_SECCREATE
 	memset(&req, 0, sizeof(req));
 	req.my_cred = sec.cred;
-	auth = rpc_gss_seccreate(rpc_clnt, tgtname, mechanism,
-			rpcsec_gss_svc_none, NULL, &req, &ret);
+	auth = gssd_seccreate(rpc_clnt, tgtname, mechanism, &req, &ret,
+			      *rpcsec_version);
 #else
 	auth = authgss_create_default(rpc_clnt, tgtname, &sec);
 #endif
@@ -453,9 +485,9 @@ create_auth_rpc_client(struct clnt_info *clp,
 			else
 				retval = gssd_k5_remove_bad_service_cred(clp->servername);
 			if (!retval) {
-				auth = rpc_gss_seccreate(rpc_clnt, tgtname,
-						mechanism, rpcsec_gss_svc_none,
-						NULL, &req, &ret);
+				auth = gssd_seccreate(rpc_clnt, tgtname,
+						mechanism, &req, &ret,
+						*rpcsec_version);
 				if (auth)
 					goto success;
 			}
@@ -469,6 +501,11 @@ create_auth_rpc_client(struct clnt_info *clp,
 	}
 #ifdef HAVE_TIRPC_GSS_SECCREATE
 success:
+	if (*rpcsec_version)
+		*rpcsec_version = ret.rpcsec_version;
+#else
+	if (*rpcsec_version)
+		*rpcsec_version = RPCSEC_GSS_VERSION;
 #endif
 	/* Success !!! */
 	rpc_clnt->cl_auth = auth;
@@ -574,7 +611,8 @@ change_identity(uid_t uid)
 
 static AUTH *
 krb5_not_machine_creds(struct clnt_info *clp, uid_t uid, char *tgtname,
-			int *downcall_err, int *chg_err, CLIENT **rpc_clnt)
+			int *downcall_err, int *chg_err, CLIENT **rpc_clnt,
+			uint32_t *rpcsec_version)
 {
 	AUTH		*auth = NULL;
 	gss_cred_id_t	gss_cred;
@@ -599,7 +637,8 @@ krb5_not_machine_creds(struct clnt_info *clp, uid_t uid, char *tgtname,
 	if (err == 0)
 		resp = create_auth_rpc_client(clp, tgtname, rpc_clnt,
 						&auth, uid,
-						AUTHTYPE_KRB5, gss_cred);
+						AUTHTYPE_KRB5, gss_cred,
+						rpcsec_version);
 
 	/** if create_auth_rplc_client fails try the traditional
 	 * method of trolling for credentials
@@ -612,7 +651,8 @@ krb5_not_machine_creds(struct clnt_info *clp, uid_t uid, char *tgtname,
 		else if (err == 0)
 			resp = create_auth_rpc_client(clp, tgtname, rpc_clnt,
 						&auth, uid,AUTHTYPE_KRB5,
-						GSS_C_NO_CREDENTIAL);
+						GSS_C_NO_CREDENTIAL,
+						rpcsec_version);
 	}
 
 out:
@@ -622,7 +662,7 @@ out:
 static AUTH *
 krb5_use_machine_creds(struct clnt_info *clp, uid_t uid,
 		       char *srchost, char *tgtname, char *service,
-		       CLIENT **rpc_clnt)
+		       CLIENT **rpc_clnt, uint32_t *rpcsec_version)
 {
 	AUTH	*auth = NULL;
 	char	**credlist = NULL;
@@ -660,7 +700,8 @@ krb5_use_machine_creds(struct clnt_info *clp, uid_t uid,
 			if ((create_auth_rpc_client(clp, tgtname, rpc_clnt,
 						&auth, uid,
 						AUTHTYPE_KRB5,
-						GSS_C_NO_CREDENTIAL)) == 0) {
+						GSS_C_NO_CREDENTIAL,
+						rpcsec_version)) == 0) {
 				/* Success! */
 				success++;
 				break;
@@ -779,7 +820,8 @@ process_krb5_upcall(struct clnt_upcall_info *info)
 				service == NULL)) {
 
 		auth = krb5_not_machine_creds(clp, uid, tgtname, &downcall_err,
-						&err, &rpc_clnt);
+						&err, &rpc_clnt,
+						&info->rpcsec_version);
 		if (err)
 			goto out_return_error;
 	}
@@ -787,7 +829,8 @@ process_krb5_upcall(struct clnt_upcall_info *info)
 		if (uid == 0 && (root_uses_machine_creds == 1 ||
 				service != NULL)) {
 			auth =	krb5_use_machine_creds(clp, uid, srchost, tgtname,
-							service, &rpc_clnt);
+							service, &rpc_clnt,
+							&info->rpcsec_version);
 			if (auth == NULL)
 				goto out_return_error;
 		} else {
@@ -839,7 +882,8 @@ process_krb5_upcall(struct clnt_upcall_info *info)
 	pthread_setcancelstate(PTHREAD_CANCEL_ENABLE, NULL);
 	pthread_testcancel();
 
-	do_downcall(fd, uid, &pd, &token, lifetime_rec, &acceptor);
+	do_downcall(fd, uid, &pd, &token, lifetime_rec, &acceptor,
+		    info->rpcsec_version);
 
 out:
 	pthread_cleanup_pop(1);
@@ -1029,6 +1073,7 @@ handle_gssd_upcall(struct clnt_info *clp)
 	char			*service = NULL;
 	char			*srchost = NULL;
 	char			*enctypes = NULL;
+	char			*rpcsec_version = NULL;
 	pthread_t tid = pthread_self();
 	struct clnt_upcall_info	*info;
 	int			err;
@@ -1057,6 +1102,9 @@ handle_gssd_upcall(struct clnt_info *clp)
 			service = p + strlen("service=");
 		else if (!strncmp(p, "srchost=", strlen("srchost=")))
 			srchost = p + strlen("srchost=");
+		else if (!strncmp(p, "rpcsec_gss_version=",
+				  strlen("rpcsec_gss_version=")))
+			rpcsec_version = p + strlen("rpcsec_gss_version=");
 	}
 
 	if (!mech || strlen(mech) < 1) {
@@ -1114,6 +1162,8 @@ handle_gssd_upcall(struct clnt_info *clp)
 			do_error_downcall(clp->gssd_fd, uid, -EACCES);
 			return;
 		}
+		if (rpcsec_version)
+			info->rpcsec_version = atoi(rpcsec_version) == 3 ? 3 : 1;
 		err = start_upcall_thread(gssd_work_thread_fn, info);
 		if (err != 0) {
 			do_error_downcall(clp->gssd_fd, uid, -EACCES);
-- 
2.56.0

