Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517705;
	b=Ftz9mnwVSAgGEl5PeZ/239VLsF68gxyft1v6hngWeaUyFCj1B16eZCRX1ajDO7k92Dtm
	 FvKv/P+z+BuUUvXAZN06TbvZYskZECkyONTeP1iYEyhllmkGs0F9k0y7kn4RSRhXOEUtk
	 FlsH2SYH3q+kOLXqWN/t72I3Gq8P1RDD2xyqsZZNbHvJszOnmpobcf94Vs0iEXkNUsWRB
	 uXhVvUfKURot/WEvm93BQWd6CikdC+uW0Flt81M5dXEZ2oqY3M6gI/wPX+Tpi3ENET3rw
	 ghSxJKl6zkAA5mqizquqTeWYZy6gKaRZ/JeYXTSmWRSFGFYKCCM74x4N2iG6n3x9KJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Iv3zN+Tcn1yHKsJ/ern0GC/2iK4IcNsYrGVeSanVzuY=;
	b=edaSI7kxiKim49nCOM2nJCYrWQHliDJReFAwZxifDfCBsGlai5D7WSIOd8N28OKTBJOQ
	 T6mt+6lzjtd4BqcOgjWb9un8zv63R0cP6d0FjgBK29qXEPM3UdCSY4aVQIkLVvcj+8hNT
	 vDYKLP4NzPHxhxN2cUqIGndcXIcuIcghsHTGW00RBaqDfNMoe9RWHMGvgQXUbYGlq77ao
	 yOxw25iEj50l/fTUCuqNivn43VyUIq1AvnhoyCMgLTdE2tbiCwucwiXeN1wgS+ikrg4ds
	 P5OGcboA2av1DKRKc99B1c2K8KAc/Yt3W2atQFl4kiICTDPo+V3IWfO7sETfDLBztgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjJeDiUX;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E093D606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 14:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E093D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjJeDiUX
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso1233068a12.1
        for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 06:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517703; x=1798122503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iv3zN+Tcn1yHKsJ/ern0GC/2iK4IcNsYrGVeSanVzuY=;
        b=ZjJeDiUXorJfGNV0DUoUx/37BTajouV195MSPpCNg0hQ0HJ7V5AnixO3gNnAuRtMFM
         uFUdY2sFqS8rxl69igrmWbHwZP+G9GLeIXAkETy3mBz4EgmLrfumoPZA2hoZGsM+0yAk
         UONr/JAUG3eXB/3da3+N+6B2X0YBp6GGiSjQP08m6CPPahdVu1UZb3pWMQcdelE+b2CR
         IgVA1P00eSNJrtGq/aFKXa2XRPgpLagtGOFQ1Ufg1ETrVevDzZ5qZL7/ZDORKmngvHWx
         v+znK5QYWnqw6W4n8QTgW2Ai+VYJuEWgbvS4F2gvgci5zuTvKcIfu7yz5lzrMJSWwAW5
         E7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517703; x=1798122503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iv3zN+Tcn1yHKsJ/ern0GC/2iK4IcNsYrGVeSanVzuY=;
        b=0i8L0Lr37csT0hNb0RBKDBVVAKhFFfDx6OPnJInQ26v7Cxdyt++hYBK/4fEWUl/Tpw
         XmEDK+urustiQR6fqQHXRbudaUDDkEBtk2M401N3KPJCp+1ioRts0a+P4TUjDzgLiBwl
         QDapoT6XoL9Eo9++CKVzvgQlkC2Cmp0fQXKIn/U9YJ1CMSD0dsEeteM7rdiEQySHGpzH
         hyFYiaS61esxdIbeoaELik+IGuhF7wNWyFypPmQi2Q6sNaKDT2z5ObTWD+Wa9l9dI5Dh
         izwlwOxHe7RRD7X/NogaUMiuW2Ko1TisOThzLCQcNZI6z3CBQ5qIABFtLJaiqFlMmRcl
         Pa+w==
X-Gm-Message-State: AB4q+uGmJSu/+O7QBN7ediFt1qgEYvz9qJP0z/tMPvwLSaZqSMZmlUII
	VIJw1OY5OkmJ30A8kH9YXIqQmSiEEVCDcgPbIVsBoMbSV1pFvpaXVWjc
X-Gm-Gg: AZFdTZehNWeo/Uz4dx6N3f916AdexdJudraMWotowrVXS0jqB9TQKgfTzDt7xKCUBl+
	AWJeAoanaIpgX9vsshEcgyv2JejQK/Jm/0Ca3HlLveQJissXrlQw6KeM6bEohzeChi0wfNHWLft
	98OM++SUpdmZijJ0BO+3SrqMKL9tuwh001i57sWT/cHY4eRSUYW9WukI/R+cJ7MVuF2QwldgG0t
	s0B7dMhRCkO1XS+EcVbURdlNRoujJeleIDNPQ2RDCjmGPnaDxrbtf/ncw6g/dGyQ37J2LAFDmeh
	QTAh8ALcZscszZ52rYH5yWqAnG1upTc5D8cqkkOj+poXFzBJaOE1d2r+SKKRqj/VbDmwN2OyEFJ
	90piGbpq5fCnYWzpCb6pTi0CYGI9SJ9l8cPCAAn5xbMDallyzvMaV9DgbHvIE8TDt95L7aasUJz
	6H21Vwl/gEBKuSy5ZnvzyhnBajYPL2j84n9UNpya58yFZDsck6MKi7l9iwswu1x0QxZyDKYN94c
	Cfhb4BwkuM9qM1SaNefPp27nAUdvZ+QO29iRCDpoE4DrZtk7kmAROxCJEbGK9OPgdk+X/vxRB92
	cxg3XNDK07wTi9uMGp8HzBs37KLWBuM0leUKmRw/F1PzmXKwa3WrDiXhhFyYqHSKtNfH5dW9W66
	0yxlUbbBFU/YmtCNnMsq79VMc+Zd7
X-Received: by 2002:a17:907:3da1:b0:c56:b19:435b with SMTP id a640c23a62f3a-c56a37a8af2mr153712066b.46.1797517702901;
        Thu, 17 Dec 2026 06:28:22 -0800 (PST)
Received: from docker-desktop (host-145-14-240-255.wtvk.pl. [145.14.240.255])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm49294566b.58.2026.12.17.06.28.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:28:22 -0800 (PST)
From: Marcin Krystianc <marcin.krystianc@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org,
	Marcin Krystianc <marcin.krystianc@gmail.com>
Subject: [PATCH RESEND] SUNRPC: resend a request whose reply asked for a retry
Date: Thu, 17 Dec 2026 14:27:27 +0000
Message-ID: <20261217142727.951384-1-marcin.krystianc@gmail.com>
X-Mailer: git-send-email 2.51.0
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

[BUG]
xfstests generic/761 fails over NFSv4 with sec=krb5i. write() on an
O_DIRECT file returns EACCES.

The test changes the write buffer from a second thread while the write
is in flight. With krb5i the client computes the RPCSEC_GSS integrity
checksum over the live pages, so some WRITEs reach the server with a
checksum that does not match the data.

The client is expected to send the request again. It does not.

[CAUSE]
When rpc_decode_header() gets a reply it treats as possibly garbled,
it decrements tk_garb_retry and returns -EAGAIN. call_decode() then
calls xprt_conditional_disconnect() when the client has cl_discrtry
set, and moves the task to call_encode().

call_encode() encodes only when rpc_task_need_encode() says so. For a
task that was already sent with RPC_TASK_NO_RETRANS_TIMEOUT set, as
every NFSv4 task is, that requires xprt_request_need_retransmit(),
i.e. a connection that has already dropped.

The disconnect is only queued on xprtiod, so call_encode() can run
before it. The task then skips the encode and the transmit, goes on
to call_decode() with rq_reply_bytes_recvd still set, and decodes the
same rejected reply again. Two more passes use up tk_garb_retry and
the RPC fails without the request being sent a second time.

Until commit cc204d01262a ("SUNRPC: Dequeue the request from the
receive queue while we're re-encoding"), the -EAGAIN case of
call_decode() cleared rq_reply_bytes_recvd itself. That commit moved
the clearing into rpc_xdr_encode(), which this path does not reach
because rpc_task_need_encode() returns false. Since then the rejected
reply is neither cleared nor replaced.

[FIX]
I have considered the following ideas to solve the problem:

- Copy the payload before computing the krb5i checksum
  The checksum then always matches what is sent, so the server does
  not reject the WRITE. generic/761 passed 5 of 5 runs with such a
  copy. But it costs a copy of every krb5i payload.

- Clear rq_reply_bytes_recvd in call_decode() again and wait for the
  disconnect
  The request would also have to be put back on the receive queue so
  that the task sleeps. And without cl_discrtry there is no disconnect
  to wake it.
  Not tested.

- Treat a received reply as a reason to retransmit
  This is the solution utilized by this patch.

  rpc_task_need_encode() now also returns true when
  xprt_request_data_received() says a reply has been received.
  call_encode() runs with a received reply when rpc_decode_header()
  rejected that reply. rpc_xdr_encode() clears rq_reply_bytes_recvd,
  so this only changes the paths that come back to call_encode() after
  a reply was received. xprt_request_data_received() loses its static
  qualifier so that clnt.c can call it.

  The request is encoded again at once, which for krb5i computes a new
  checksum. It is still sent only after the reconnect: the pending
  close holds the transport send lock, and xprt_request_transmit()
  refuses to send while XPRT_CLOSE_WAIT is set.

Fixes: cc204d01262a ("SUNRPC: Dequeue the request from the receive queue while we're re-encoding")
Signed-off-by: Marcin Krystianc <marcin.krystianc@gmail.com>
---
diff --git a/include/linux/sunrpc/xprt.h b/include/linux/sunrpc/xprt.h
--- a/include/linux/sunrpc/xprt.h
+++ b/include/linux/sunrpc/xprt.h
@@ -397,6 +397,7 @@ int			xprt_request_enqueue_receive(struc
 void			xprt_request_wait_receive(struct rpc_task *task);
 void			xprt_request_dequeue_xprt(struct rpc_task *task);
 bool			xprt_request_need_retransmit(struct rpc_task *task);
+bool			xprt_request_data_received(struct rpc_task *task);
 void			xprt_transmit(struct rpc_task *task);
 void			xprt_end_transmit(struct rpc_task *task);
 int			xprt_adjust_timeout(struct rpc_rqst *req);
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -2020,6 +2020,8 @@ rpc_task_need_encode(struct rpc_task *ta
 	return test_bit(RPC_TASK_NEED_XMIT, &task->tk_runstate) == 0 &&
 		(!(task->tk_flags & RPC_TASK_SENT) ||
 		 !(task->tk_flags & RPC_TASK_NO_RETRANS_TIMEOUT) ||
+		 /* the reply was rejected, resend */
+		 xprt_request_data_received(task) ||
 		 xprt_request_need_retransmit(task));
 }
 
diff --git a/net/sunrpc/xprt.c b/net/sunrpc/xprt.c
--- a/net/sunrpc/xprt.c
+++ b/net/sunrpc/xprt.c
@@ -1129,7 +1129,7 @@ static void xprt_wait_on_pinned_rqst(str
 	wait_var_event(&req->rq_pin, !xprt_is_pinned_rqst(req));
 }
 
-static bool
+bool
 xprt_request_data_received(struct rpc_task *task)
 {
 	return !test_bit(RPC_TASK_NEED_RECV, &task->tk_runstate) &&
