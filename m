Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974655;
	b=u0VeUIgIKVq/XQprB47Z7r3CQYWyOQ6QF9rVKZl1qlWmqc1S7VfUVxOJ+PI1MU1Gk38Q
	 mnJ0Lp0UE187LFSzh8KADkZDmW/U7COqJFO4JvXxiKKWIBZJtluVaHJTeHoZagynGDCcs
	 yHCYE3cpOect2P+p9fGubImwVxNH8a0WrLuoihsQ8xN/khhhDDJ/zXxZeu1rTUDBq5Quj
	 tUxJtwvlVkEijL3n4YtrH2TChayYULZPD+epwBITpHaenfpaj4Yp5WNCE86wm676SXcn6
	 7DhNbjxL2b2PtqBPe05TDjtaRdvXzdeJmvbSGNZ6KGurqJjQlNrfXl2/HqFpVHUB8hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uQNE8VcyDkt3iYfAGJRPrnR210DwMt3dJTU8s2zBFdg=;
	b=yL7XBUHFS/XbxzioVMmbiyo02GiAacqLPETy+HZt7ZQ9SbtdpCE1KWjgcwMcg/Lp/873
	 HIkCDiok2Ass+Y0+RmnpLtZEqnlKqfvG6FrNMuomnKm6doG6qibtJz5hmFW1w7xyqM1Va
	 QvxvgjywgPjZhSRMR8TCFjusYGcxB0DRsq5K2nYDvhKVTWd3fhsVaZtugLWc9vknruedR
	 CX0gpRnnajzZNUVfvAWBdIZlm/Kbw2jd+RMohhmyS36KQKYqniTtx6bBJgaQURXz7N8SJ
	 nZnBLPAP1UyLtvCltq6xXnPzeE8qw7Cvzk3w2+mA8eeA+cfY6/h8iwhkYum2sLT/xKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BIEAnN6A;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31F2606A33A
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 17:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31F2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BIEAnN6A
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386d1859e1cso3912322eec.0
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 09:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974654; x=1796579454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQNE8VcyDkt3iYfAGJRPrnR210DwMt3dJTU8s2zBFdg=;
        b=BIEAnN6Ax26mG6ZtAsZrT8vcnCU+6cxOLNlEbsO404KLzrxSClt6zMzlptLAfejJWW
         5nEViME7WcjO6PmeQ/A/T1zaGQXg9QYZCEKb2oEFMnc5xLRWeHFqiNf4nthjLQ/xL29O
         0r7SIon7sZfNWWVrh6PomMwEftGs4knIF4sOE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974654; x=1796579454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQNE8VcyDkt3iYfAGJRPrnR210DwMt3dJTU8s2zBFdg=;
        b=v/m3sfOvgMaVw6pSAxpkvjrOTnLgd48v/0iqmWAEX7ctJxvz+Xok8Hh6monnt+5Ezz
         Ukw+Q8hQ3G96Od7c/b+NQgyp+NvMMlBPifT5cj+7Cfvb5D7U6mN2Kds38n3IS4s/z5eD
         4KCYFHgUCBk9gCaaWI0fwsUUkWvkdnL8nDO0TADKQH0mVg2vRW+Q6hc1y68qnhPpBfjn
         2nhfnndUOR08YEsc7UViz8ojQBOXRIsUfXySPdMcSoL3dlmN9EFTfiMHo4JQRARcNYsE
         HZnmhNXdV33F2RLAQ0yPDcHveh7jJLioWCVJB4MhkJgYnCfoSL/755ZnH4zrM1GRyRSK
         /ysw==
X-Forwarded-Encrypted: i=1; AL+hErHFcbzS87g4t1+f/Tj+9mRBBME5vBG9noaJncarOhWttx39IBmwBR/gICIVPbSqfYTxp2+5J05AEKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ulHHW6m5xjNlqilNxONaBUtFEfR0GYPyrl8vyreA2w41/PtT2
	lhvUXOlE0InVp3oQiLltvhtpIr2T1nbO8ff4UStzva22NYgshmWxFVzYuxDptwQLAVw=
X-Gm-Gg: AZFdTZeUVKwzJkQB5/svb+2eGwhnG9X0/oF5y/eRG3v1q2E601UEKlo4bj7Yip+pgy0
	oc8rB625oqokfynGllmBW1H0V9DXpQ/aCiQS4gL4Y0zb7I865ftterJQEhFNR1adJ+I2bjZfzYZ
	gEEgXB6yrjKg7PrbgMo1c975P2Wn5ozBN1/W4S/oC3UY5jFrIn9mtXvFXuoEYrJj0nCegNR2fX0
	OWaVo2Mlf2wcaPZFLQ2NC5p0uFM/FgLDt+s+UzZVlacthNvHeEP/6JMbVWMgWGlcgLZ7qeFp7YN
	F6OqKHqUq5nQy+5D7UIQwq/mgPsfKhZ6igtkZmNzs2dS68yPSddAWMUIpSO1k1keX+N0fhF9SyY
	Ea/pn2Ynx117+pJLIw7yPsJoOc8fnhU1PiTLiaXqkkjEGb/JqGXAvrKZhCEw4aep+CuBOEoovHv
	vDX8rh4oeGN7bHXaZIl5WIUxX3kRWYw76Poh8PjStvnx3KphGbfE/y40ulf+gptwbwSN20S43HX
	mXzC4kQ6jo0m5aDq9KH4366tLDK6OzukJ3AUkKJZ6AMVk1yQgR0GCHfflGbg/LD6SqUuRwYbcRU
	9DzBFJlE6BWHm6z7bG5gB8giipDvGUI8Pa1jUDy1isdbGf2VF50dPkjTPaL0N0DAq8Sb5Wc7B9p
	7b7ijeUEsDm6nD/mjrWSvEGtmxVx/bdj7aatM5Z/4b9DqyaRM/I0P84r2+/zL4ra9
X-Received: by 2002:a05:693c:20ce:20b0:381:761b:f335 with SMTP id 5a478bee46e88-3856f94eda0mr30798363eec.6.1795974654158;
        Sun, 29 Nov 2026 09:50:54 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm35681030eec.2.2026.11.29.09.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:50:53 -0800 (PST)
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
Subject: [PATCH v2 2/3] SUNRPC: read a new listener's port before publishing its transport
Date: Sun, 29 Nov 2026 23:20:40 +0530
Message-Id: <20261129175041.1907678-3-piyus@iiitd.ac.in>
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

_svc_xprt_create() has the same ordering as svc_addsock() had:

	svc_add_new_perm_xprt(serv, newxprt);
	newport = svc_xprt_local_port(newxprt);

Once XPT_BUSY is clear the creating thread has dropped its only
reference, so newxprt may be gone before the port is read.
ed2849d3ecfa ("sunrpc: prevent use-after-free on clearing XPT_BUSY")
read the port first for exactly this reason; 39b553013719 moved the read
back after publication when it factored this code out of
svc_create_xprt().

I have no reproducer for this one - a freshly created listener does not
get XPT_CLOSE set the way svc_addsock()'s unconnected socket does - but
the rule holds either way, so swap the two statements back.

Fixes: 39b553013719 ("svcrpc: share some setup of listening sockets")
Suggested-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/sunrpc/svc_xprt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/svc_xprt.c b/net/sunrpc/svc_xprt.c
index 08cfe8a31189..74b50326d67c 100644
--- a/net/sunrpc/svc_xprt.c
+++ b/net/sunrpc/svc_xprt.c
@@ -290,8 +290,9 @@ static int _svc_xprt_create(struct svc_serv *serv, const char *xprt_name,
 			return PTR_ERR(newxprt);
 		}
 		newxprt->xpt_cred = get_cred(cred);
-		svc_add_new_perm_xprt(serv, newxprt);
+		/* svc_add_new_perm_xprt() drops this thread's only reference */
 		newport = svc_xprt_local_port(newxprt);
+		svc_add_new_perm_xprt(serv, newxprt);
 		return newport;
 	}
  err:
