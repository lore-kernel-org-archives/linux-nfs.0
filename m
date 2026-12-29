Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561996;
	b=voprEYE/enBKkg5nFdrL0oMrAKdBY+j0dJq2p2Gm/DOdHJyNHrrMDh/J+v5PpgU4MyCd
	 r7Wm8fvCRofQNgqzid/HluyZi959nP1XsW3cf7sz7xiILeUyomlsqRFmuQL3spZ4M9RoX
	 YvjGYY3AbBLelFtKAUUUIrVlGgMess6yna1PPMha/xKZ5gJkNEqfJ9uoCl2rcagsET1RD
	 Cz2QfTorpgrLQc/v/TqTsGqWw4OnGkF7lH2YTVkBmsRP3IFUoiFG+XrSCYfCKeSlcFiAT
	 eRxNyNLX1jMiOapwwb2g6JkfhI4JUbhJaOebhEJTsPxjKQDfbv/VNlXA+Moi1etMU/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kEGtPRwk3W1DEu/XEA49gAcQkbx0tqGtemms/cDEajM=;
	b=qSGOw22ttrijnnIXCVXPb2j1KdpT9DvuRk5kEizsfNVvHrbiThW0WtFiRzvp1eb+5AeY
	 +jRm3UHXSOwg3nu4ACuCK4NfeFhA0r7sSZ4Jeirg6PZEKGEM6QvS4WxXXyCcU0T2krtDW
	 Kfnik620g49EDSGORTxEkYFrk0WPmdPWzvbAPSlVpJzndYOS7liczzlRgi4WnwrT9xNwi
	 jte1m6dK3LvmCdMjDcicNFNjisobegtZtK++YwwQCXkynighybVDxVGr2PdQCqPc5ARJZ
	 CRw7wh7h/9lawmv31VTrM90xJ9S2cBbfmZOy462ZQ0ZjfkCGCIXogiEKtr2DK66/36g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocPci0jn;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCFA606A68A
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCFA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocPci0jn
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so1272476a91.0
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561995; x=1799166795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEGtPRwk3W1DEu/XEA49gAcQkbx0tqGtemms/cDEajM=;
        b=ocPci0jnCKO46EixWYN3T4C3NV3OmFRr/kcV3y79oSOkwPyKS3RlprqoVWmLj6e5/k
         WlpFi5H8nMWFOfJqjgy6jJ5+PqzPjuVbHWL5zqv1ZLZbbMvy1WWfXyNqGdlE1IBX9VPd
         GcDoMDrx40AF4MmPmz/Ls7BqEkyxXN+UjJNrhz/8zJt39tkFAVZYiK36Ijmq1I5m37D3
         BhOScrOD52JEe6YM5b+lE58vd2t3tsjZv288rUUO1DhPD43i9oZhSdJl5+qW1TmxK10P
         P2PlglLgMZGbZbPDmxlQHCHvVPSOGIDpiJ22gWK+GDxZcT69nAOWpfBeOwDLD9piD8LF
         0mew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561995; x=1799166795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kEGtPRwk3W1DEu/XEA49gAcQkbx0tqGtemms/cDEajM=;
        b=1xVI1+jf7HwoKocIod3Ju76lhA5IApEk7cYspO2o1zEEDr4UyTHrzmgGhAnwRmmocR
         yRsM1SM/DNBuVeUKvAseWKLvJ/6wFDEbKZ5jAyBgvFHPUDRJKkWl42JN+zrWsT4kAGs3
         DlIwj/pXf23BUUaOhty1SCw4RBXsLSg0zOylJ4fU0nzjMb17d5cs7zY+Byyjpz2j0oE5
         DCG8+PuXUiJvoBQoXI4PbQejXqQ1pzOYbFVwDlLZG9uLBw1siGhhDi1Rdyy2AqDj+SOh
         QyalA9h7nUq3d0wtHpgBEiov0o98gvEfZrKP7EsuObgdGpNR3UZZEOpA60RTaLWy8xnv
         GAhQ==
X-Gm-Message-State: AB4q+uFp96HrffYybdsuGbDQHdbpCqwUtC4RbKVkdSkUBIPTkZkDZB6A
	7zRUfXly2iyDNgS4Z6e72S9amy0qfKhfl9FajlsSAZAUzCungMbe0mxDSKOzT65d
X-Gm-Gg: AZFdTZfepnO2onRCu3k0oQ1iOakQoODDYUZR01wVHyAG0an6ft75X6uJtyBperRcWUJ
	6GHIkcVSj9L9VlTcc60HzXu0N5IgFFXpodYEWysKyrg5gr1LDfOYxMUFf5wn0nZS29WXeeQiDOU
	1EZrKDLUX8XVyTUEIKzA9qaqZdGbcyGAwXeWo6PL2ZX/Y1ylfJHW0nk2E4AetudLG1A7oqjQOb2
	cGCDJEc/FO94IeIBCA8IPS//fl4DPTTLcVh50Z6bZ/DeaQgg2fshE1Ko84jFa0o2mBc8U/RohYw
	5q/8V9aAtIdaeM76eZA6xluU6a1nz3RqjUPdOvupZ7wyIu/HAldJE1m3OO4lcouciN662fYpgDq
	KcHiQpdKdmp1pFt1rH/Il2ICmSR5PzKkLcNP+3rJJwTIDf1vK+UGZLReqSmkQtCR64Xfu+zvjbn
	p/Iy3FwtE+swDHWS3G8ehLcJ9FKW2VGKbMu71rP2tG1AyMPT32pr5yT5d0aaggdtYhMLXMhoX0h
	Tapm7d6Ai3utuLOYU+e36l+OPkqjnz7VwsOChPtfmNNIjV6z9tjaKR+n07SEGjHBFF/Hmo0+z6K
	i91A/3FPZAuUFApMXUVEPwzMqjKZ13e7ndhK8BDDMw9aROl6o8cXIBJB4W3V201bgkEvOM0Iw6P
	62TT8tp+n6FA1p9RU23llYMO7xU+u93Ox2RyVGLVNcOvoKy8JegFMDyEKlhxZWmjQxFubA28SfL
	E=
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19249420a91.43.1798561994878;
        Tue, 29 Dec 2026 08:33:14 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:14 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 09/14] SUNRPC: Recognize the RPCSEC_GSSv3 auth_stat values in replies
Date: Wed, 30 Dec 2026 02:32:17 +1000
Message-ID: <20261229163222.2650404-10-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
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

RFC 7861 adds four auth_stat values with which a server refuses an
RPCSEC_GSS_CREATE. rpc_decode_header() takes them for an unparsable reply
and fails the call with -EIO. Fail it with -EACCES instead, and add a
tracepoint that shows which one the server sent.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 include/trace/events/sunrpc.h | 40 +++++++++++++++++++++++++++++++++++
 net/sunrpc/clnt.c             |  7 ++++++
 2 files changed, 47 insertions(+)

diff --git a/include/trace/events/sunrpc.h b/include/trace/events/sunrpc.h
index 5b5ad7778ca4..942acbeb8e4c 100644
--- a/include/trace/events/sunrpc.h
+++ b/include/trace/events/sunrpc.h
@@ -543,6 +543,46 @@ DEFINE_RPC_REPLY_EVENT(stale_creds);
 DEFINE_RPC_REPLY_EVENT(bad_creds);
 DEFINE_RPC_REPLY_EVENT(auth_tooweak);
 
+TRACE_DEFINE_ENUM(RPCSEC_GSS_INNER_CREDPROBLEM);
+TRACE_DEFINE_ENUM(RPCSEC_GSS_LABEL_PROBLEM);
+TRACE_DEFINE_ENUM(RPCSEC_GSS_PRIVILEGE_PROBLEM);
+TRACE_DEFINE_ENUM(RPCSEC_GSS_UNKNOWN_MESSAGE);
+
+TRACE_EVENT(rpc__gss3_refused,
+	TP_PROTO(
+		const struct rpc_task *task,
+		u32 auth_stat
+	),
+
+	TP_ARGS(task, auth_stat),
+
+	TP_STRUCT__entry(
+		__field(unsigned int, task_id)
+		__field(unsigned int, client_id)
+		__field(u32, xid)
+		__field(u32, auth_stat)
+		__string(servername, task->tk_xprt->servername)
+	),
+
+	TP_fast_assign(
+		__entry->task_id = task->tk_pid;
+		__entry->client_id = task->tk_client->cl_clid;
+		__entry->xid = be32_to_cpu(task->tk_rqstp->rq_xid);
+		__entry->auth_stat = auth_stat;
+		__assign_str(servername);
+	),
+
+	TP_printk(SUNRPC_TRACE_TASK_SPECIFIER
+		  " server=%s xid=0x%08x auth_stat=%s",
+		__entry->task_id, __entry->client_id, __get_str(servername),
+		__entry->xid,
+		__print_symbolic(__entry->auth_stat,
+			{ RPCSEC_GSS_INNER_CREDPROBLEM,	"INNER_CREDPROBLEM" },
+			{ RPCSEC_GSS_LABEL_PROBLEM,	"LABEL_PROBLEM" },
+			{ RPCSEC_GSS_PRIVILEGE_PROBLEM,	"PRIVILEGE_PROBLEM" },
+			{ RPCSEC_GSS_UNKNOWN_MESSAGE,	"UNKNOWN_MESSAGE" }))
+);
+
 #define DEFINE_RPCB_ERROR_EVENT(name)					\
 	DEFINE_EVENT(rpc_reply_event, rpcb_##name##_err,		\
 			TP_PROTO(					\
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index 2f076b4bfd54..ad0a0d03ca76 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -2911,6 +2911,13 @@ rpc_decode_header(struct rpc_task *task, struct xdr_stream *xdr)
 		pr_warn("RPC: server %s requires stronger authentication.\n",
 			task->tk_xprt->servername);
 		break;
+	case rpcsec_gsserr_inner_credproblem:
+	case rpcsec_gsserr_label_problem:
+	case rpcsec_gsserr_privilege_problem:
+	case rpcsec_gsserr_unknown_message:
+		/* RPCSEC_GSSv3 refused an RPCSEC_GSS_CREATE (RFC 7861) */
+		trace_rpc__gss3_refused(task, be32_to_cpup(p - 1));
+		break;
 	default:
 		goto out_unparsable;
 	}
-- 
2.56.0

