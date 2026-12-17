Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517613;
	b=vskGJ3M8hOIlSURJbOhoxculwxbFHcK71++8Yjd080fbsHlq54nZgJZQF2yoeE0S27a/
	 2TPpZDutNo7OUoWw2mPBwhD9sF1OlUg53cTyVxYFuPStsi1x16yrn1BbzY4cJDwl4Y6Ng
	 VcKptreHUqv30drWWOXo/FktU9lnrAG0cRurDzVtd0WkHtlJpC70jSYV0NSdN8jHnJnuf
	 w1S7hEdOQyE6BPhuP2k0iZpZiDaTm55YZ1klDDWuraOwBfeG4DcaIwwAZ1X9eeOZ5hPCR
	 gUnOh2LpOo3BlZfm7aTTsXefV1YOvE4Fq9Qf+149EaP9a1s7OOu2UyIui7tHQvR3xZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OuetpvJEYSgM01iwPjWNTzB6IDoRiEpm/yXJjNx28/E=;
	b=hLKAkz1R3YDCHfm44GzxnkBk4iV6ynZVItiFKSS8XX78iNNMSAFz97Hg2RojUZkjdmiZ
	 uRtFMxgLNJu/FSSfaMb6/GN/E2aXxw0rVagdbZh7I7V2Lfo+UgDF9oBDeLK6JJcb3PYCB
	 ZzWbjt3cOh9zzyrZK59kYGmEnPZ8K82r4LyBtyvEP7uuGxdcN85IN7QYgUXGIWzlpunNO
	 rfMiAQrUS2OCcDqhbXgFiwkewW2QnrqzZLHPDZjxeyIOUOdYQMiwjxqIrU9veZsy9kkH6
	 v6hVix4cJdDn4T7dSGK/KphC9thu7l9Y5O/mIPrBHjTjhooscSIE8C40psOUGvmJZvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L98C4g5p;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D577C606A329
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 14:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D577C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L98C4g5p
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1007408a12.3
        for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 06:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517611; x=1798122411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OuetpvJEYSgM01iwPjWNTzB6IDoRiEpm/yXJjNx28/E=;
        b=L98C4g5pjWSRqjx88C9D2wMYvtcjHQZ1FEUYB/kjAaI+tYlePJDhGlVXM9ZHtj8BYV
         Lo6uQLazHfWLG9jeGoviOoIPWJyAR+3FJyTZfnWsmghyz6JtWy8L3I/wamzuUNUDkF0k
         rOpaYmPESrwzSjvYKFfCp05jmREIxTCdpHWEeUSFP+cTiYOftn2oiNyLq1mjJ8hwOiw0
         BA8/5DSdaCNr0VvgPecg2Rh2U7CxkWxQ0dYGuktZ2/DPXq0smpKBlPSgYocpGVG6Ry03
         EkvF6+K58peqwE5TJJCT/vRKNWf1jrm5Bx84NGY5Zhv0zeuDnWZrTbx6raEmo3ROXhwG
         0IMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517611; x=1798122411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OuetpvJEYSgM01iwPjWNTzB6IDoRiEpm/yXJjNx28/E=;
        b=p6YYtcxogjQwshHBbvRek66Yr5voW3G4RJQn72b49Mk3k25mhdjEbCCKES4uNB9mcu
         amFn5nJRn4aLreVXO29XcEaU1nF99CgPaTDqHIERr9vxvrN65xi5v9F9n0DBAzUqxqRf
         fMVg7Ae4+IALCPQGNv5I/jFl0M12u/fsEqTryVU0D9fbHvq3fdBF35AjdfOYn/gcDq9m
         sZHqchhY+ZoU2G984wlwGSLu8WsES87EkES5njIiL40MG9lay2vAYYoRk74gUbPf/iyq
         ykIlTOTLcCLsHBZ8qCn3erLbcKg0GX4r4u4pe2OpiJs4dMLDBLtTpZML5Iit04ZeZcIJ
         Qe7w==
X-Gm-Message-State: AB4q+uFtEQY0TtVSs9OVXZr/6ZpcRb7I+UixDLWVzd8MFNL3qLJ5jabr
	G/oqfk/eqFGz2FjBvqIKmm91NPgisFSgSmjIB1Pe4LrqP1ltvw5zjPMy
X-Gm-Gg: AZFdTZd2T0EBmZFUtRcmILK9CK/W/+WW/EXTYHR+hiq3fUDnwwkxe9RmFX0JZCpYgeq
	/PPU/qNeIi2XAYHYSQR4sZre1HqJ+ZjBWfm9mgt2ZbTEcfjZXKK+45QlQah4Hs+ADQY8H3tsyVp
	AEVdF41FmYfaO1W1tSfY8ZVK0ZvzP/Lq6inDffM6KAxxNjqr0B5ZLd5Xkhn44hE1ZJAMQ9u8MNn
	/H6GJL1D7rJCPZovnsG4f5xVWJvaWbJrZP58Abjsu+/S+g6K9+hjjFL/YtkhdLd6iQVSAVK04kE
	yl/mermxvZMHN9DbflCAuYIZl13wInC7Cpy50trXxh3npn/TVrlfznRlcB0+ekQpRcHx/TAI5Q0
	NiCImMBKdR7N6727tZFoQZtJ3vinJ3177dPbsr5mNaVKGUHgj3T9MO9vZw8UOvspi82XGZjNc/C
	rPLPZ77jjZ81XTeMN9tDtDQ8Nj0zUik8ap42ZFSzZFhI34BTx0LIzu3osejYWVEOx2YaUd5V2i+
	k8WFNv1fXLqT8LLUvRnKKO+TWm0zdSH4o9gsquZf/YwVZfXJq0pUst3uaYmsNfwPKaCPxT1DYes
	BSSgiB1/yhRD0ihSk/3UjSAcU7QT8eArPYplPiVOtcAhbsKIprXF7jjNRoBwaeExRoCbXfvK3Y/
	cifeNeIERWuwlxEw/YoBrPEJqf79W7A==
X-Received: by 2002:a05:6402:450b:b0:6c4:4384:49f0 with SMTP id 4fb4d7f45d1cf-6cb349b2505mr1248266a12.13.1797517611107;
        Thu, 17 Dec 2026 06:26:51 -0800 (PST)
Received: from docker-desktop (host-145-14-240-255.wtvk.pl. [145.14.240.255])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28459sm2985768a12.15.2026.12.17.06.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:26:50 -0800 (PST)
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
Subject: [PATCH RESEND] SUNRPC: remove redundant tk_action updates in rpc_decode_header()
Date: Thu, 17 Dec 2026 14:26:15 +0000
Message-ID: <20261217142615.951281-1-marcin.krystianc@gmail.com>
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

rpc_decode_header() sets tk_action to call_encode before it returns
-EAGAIN, on the out_garbage path and for AUTH_BADCRED or AUTH_BADVERF.
Its only caller, call_decode(), sets tk_action to call_encode again in
its -EAGAIN case, and nothing reads tk_action in between.

The assignment in call_decode() was added by commit cea57789e408
("SUNRPC: Clean up"). The one path that returned -EAGAIN with a
different tk_action was given its own return value, -EKEYREJECTED, by
commit 7987b694ade8 ("SUNRPC: Fix a use after free when a server
rejects the RPCSEC_GSS credential"). Since then the two assignments in
rpc_decode_header() have had no effect.

No functional change.

Signed-off-by: Marcin Krystianc <marcin.krystianc@gmail.com>
---
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -2838,7 +2838,6 @@ out_garbage:
 	clnt->cl_stats->rpcgarbage++;
 	if (task->tk_garb_retry) {
 		task->tk_garb_retry--;
-		task->tk_action = call_encode;
 		return -EAGAIN;
 	}
 out_err:
@@ -2904,7 +2903,6 @@ out_msg_denied:
 			break;
 		task->tk_garb_retry--;
 		trace_rpc__bad_creds(task);
-		task->tk_action = call_encode;
 		return -EAGAIN;
 	case rpc_autherr_tooweak:
 		trace_rpc__auth_tooweak(task);
