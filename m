Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974659;
	b=MzqAnHq2ehUOd3a4ik+SCMKgtuXDJoLLK3ge+Y7syGUt+yhqIdAc0Kw1JMegxMCCOvL0
	 s8w6+UbKz8f22lka35iMcGHJW3e26CR/SS8Mvingx14GPYOG3Tbmu9/EsrZyQbhLysQrU
	 10DGFr9gv35FVnyM3j/v4WlTumazU49BqLEXlxZhXlNZzyuJRDjAilzmB/+aHdzNH+ymr
	 0xA+EAkCOW2WE5PRssuCpqYPiMNXynnEsEUy9yB01GVfO661LQbsoSXhbkU4U8zsvCKki
	 BdJ5iLF7Q2aR3azLiaTJf3La47uK8Dl5NAU/DMKJ8EiRzLUVcvm3ULTuVMrO9IXYqUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sdO/M5ZweElRduDxT/4pMKoL1u+hre+kmKwwE4UA6Lc=;
	b=gNMSgqT6ghL4kKQtORin/nfYoRqZtVAyn1C243PMDlw4SNHcPJRQ9NVbGrxZpvDhkgNh
	 mwsnSU1NNsOkge4gQHyYcFvOygQq3kl54c8A3WGkX0ME33u4fE8vlNSPaQPzhp/wS1ZJh
	 ky73RmFTiaRx0eamv4gvfPDpusTAR5k5GCD9sRprb8/uyu7niQ817taGLzZJZRsLAHSp0
	 6TysQzDPMLo87fOrjkDXRBeE0dkbWO9A87Pqvp2Z2D26iD/T4Zjxr91ljz4OtkFeS8m/7
	 hDkOY6yORZLxC8bFEM3VKtmExrujq6yVrwBIFBrM+JsdiyZdqPL4e1fljs0nw1Ax/OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=MIJLLu1+;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8882606A325
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 17:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8882606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=MIJLLu1+
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-15ea896ddc8so15906201c88.0
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 09:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974658; x=1796579458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdO/M5ZweElRduDxT/4pMKoL1u+hre+kmKwwE4UA6Lc=;
        b=MIJLLu1++MUVzQ7x9H9fCKYsa/C5hIbylQDM/YcMHRTnx4h407JVS4FtYpVijPAw4L
         MrwZxjZk2RD13S0JAhngmRXXeAsynY5qcaIewLfN7A8dKOLrkH6qxXOxnctKQhiSKNAZ
         g08WT6gexH3wqUJsfTwOMXFFCc2iAyNjknuPw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974658; x=1796579458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdO/M5ZweElRduDxT/4pMKoL1u+hre+kmKwwE4UA6Lc=;
        b=rPzagJBLUM/ejxxeEVO6eK+d3rpBxG+KsThUoEn43d3GIASvfT40kA+2uLBs0+BbcC
         aojUeUkcsnBhcsQXfHb831TRZuNDy7XuiVFPIz6zlCd22wWnKJXb5LSkwy0UJphxakpF
         JSAOn9bahbiIQRtn+fKNh9iNOa3FOwKtkSEPq3l0LNf3oc9PlSS2f2QY4E714cPb++tn
         NztrD69Z+HB/Qm9lHNP38o+zVx80uKXfGzP1OKhfxDNIalRF7fjOnRRt8ndRqBAqCPXv
         SWnXySQKTbfDYcBEprBQ19IyLgwLhvcyFZBb9Jq6yQ0LAQKjQkpxb1Sf8k9yzEhswUra
         hpxA==
X-Forwarded-Encrypted: i=1; AL+hErEfYm12/rTOSHYf/3+PP7McQAkJjaftQ0iuGv+MaWHktTQHrb+0OBT3SCmxX7uZTEhj4E9MkLH0QXI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AKVKLqn3gU4VuvKaxC+jTNfvF7EtPZKw4Tdbp98SIS2AxrNuF
	zHBLFecbu5vXQVufjrJF7O1wDcarUEeuSINcSiSqP0j9cXFHMgJusfZ9to73RnQgUYu2MyQUOpq
	kYJJCLOocqw==
X-Gm-Gg: AZFdTZdZVuBFJm2IXadP96sxJ8vb7oeL/d8GLsQdknp63GH0awel+mn2LUg194zKQU9
	DgSfK5MFnUznmLbCpxZdgWIUesfLW0wUmpc5B+6mry95wsWdjKYBSLKBQ7D+BqzAhtL0IvVe8yD
	eeF/4YvK8S2qWtRa2k9Wocm64tmowG8+jSBpQ5nOwTYlcg6SKXdPWx46BqsGM+I0GXdrQjkn/oa
	zZI8ygiC5Y5ujPA55ykbvEoNvN/jG6Wt6S60fRyoc/PTo6Effsl3cB2MWTe+e2kSq2jMLFbNq6z
	Mqh8+SF8AkLnZhyXCMOMaUII8ei14JbSfcF0sS1ZsrfPSzlS7CqopaQfRM8MZdid2FPk9tn8bCH
	noR/7Q7bFKjNRtUnPaTuNq8P288vUpw8cwI2xgHhUCT/srFnfKMVZQgB0tr7fLVC0+us9crW6m1
	nFrBk/5gTh+yzc2I/PuKVq5Bp7QsYpq7Rr568FafL2amQFRgmmiT2TZV48KvhXhYtqIihKz3fAv
	IeUy9kBScVz6JkLD3jMss57lFn7NVWPo0R38kS1J9s20dyDi8VWUzas0JJkdnHDkd72gnYZ6HLe
	UMVJDwZSFZRSL8PERc746WoEobCHfLsw4OewNN90UmG/YSxLUlpLuiK1aMYO8oMu9/7OoBVyIQC
	4KH7FU+7D0nE1+9wWerIqQtJv8y55dxZSthIXuyfRvenjJqFV3vtvQpmCGO2iT+HZfleNPXPymM
	R5Mh4uZcSWSw==
X-Received: by 2002:a05:7300:430a:b0:382:7375:1306 with SMTP id 5a478bee46e88-3856fc603eemr41288039eec.14.1795974657785;
        Sun, 29 Nov 2026 09:50:57 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm35681030eec.2.2026.11.29.09.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:50:57 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH v2 3/3] SUNRPC: refuse a stream socket that is not listening
Date: Sun, 29 Nov 2026 23:20:41 +0530
Message-Id: <20261129175041.1907678-4-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129175041.1907678-1-piyus@iiitd.ac.in>
References: <20261129175041.1907678-1-piyus@iiitd.ac.in>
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

svc_addsock() takes any unconnected TCP socket.  If it is not listening,
svc_tcp_init() goes down the connected-socket path, finds sk_state is
neither TCP_SYN_RECV nor TCP_ESTABLISHED, and marks the transport
closed - so nfsd builds a transport only to delete it again, while the
write() to portlist reports success.

A socket handed over this way is meant to be a listener.  Require that
and return -EINVAL otherwise.

Suggested-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/sunrpc/svcsock.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/sunrpc/svcsock.c b/net/sunrpc/svcsock.c
index 17116b188db1..d14db642f6e1 100644
--- a/net/sunrpc/svcsock.c
+++ b/net/sunrpc/svcsock.c
@@ -1641,6 +1641,10 @@ int svc_addsock(struct svc_serv *serv, struct net *net, const int fd,
 	if (so->sk->sk_protocol != IPPROTO_TCP &&
 	    so->sk->sk_protocol != IPPROTO_UDP)
 		goto out;
+	err = -EINVAL;
+	if (so->sk->sk_protocol == IPPROTO_TCP &&
+	    so->sk->sk_state != TCP_LISTEN)
+		goto out;
 	err = -EISCONN;
 	if (so->state > SS_UNCONNECTED)
 		goto out;
