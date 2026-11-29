Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974648;
	b=XXj75fJGBfeBx8vYk/dLeQkMA0nLCMb/Q9KYDaG+tTvL/I+cwsgtwjqQGnDW+QT+u+Yb
	 X346I7pLyzRHH8TNUplrOFMVaQoyrttYeMq4UEp0HCdJPMWVpF90ums/ADowKTmysqxFZ
	 K1TVTCP2TPHfssvbkgQKdOmX6stk4CN3KXuqnhtkkUWvQzrKZexq87rrsJk4xpVzncn0r
	 1VRMnL1c8AAc9m57HTcznu2kbHdSrAc1LE6ADuUsvj+m/qDBVeDinicI+a+MnUM2Txfut
	 qL2uDixfCuVD6A47h4EGjIsUTKPeGlFakOlBlxzLAaa9DQqSvA1OflX20Fr67gOO9jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Uy7L9gU7KkPLPLhclG0WxSBdZi3FsaDGGURDexWFYzA=;
	b=j7iVJrgIC42RXGcDcdQtCGh1yzq/mUDAK6zOtFN+UpgnBHroR88gRF8kNxpaVs1DKxAz
	 eVknokRrC/9GbBvmDx2cSVfp4es6qfcSBaKo9GSISO1vuw3UgvzUg0QZeO4rzDrGin6wj
	 Pa1qJpau1bxV7aprNd9xNuFjO9X5w5WBIJcFbeIeQaWnUm5oQAGCb5xfY2Ajm6xBVzP1R
	 cR8DBKaSXsXQy6Ox2hc5nqvI6MMv3FHrg0nJg8h3Zec/xFFFUsH35UYo6WEZhoN2jpHm8
	 LGCBJT493Ste/+0DXwv76jSgnp2PMg5XGCTRNQC5o/pxxvpD12/Hz9P5E3MxZ07zZXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=cCk87owu;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96E3606A323
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 17:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96E3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=cCk87owu
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1925048eec.0
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 09:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974647; x=1796579447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uy7L9gU7KkPLPLhclG0WxSBdZi3FsaDGGURDexWFYzA=;
        b=cCk87owuH4aDYPth0Glp47ENCz26z69154c7y2p6YpjxBNnEyKY7zNHW7hLhbdXXs3
         VcCwyTo7gq+3T90M9WOSPg987I985q1E4sM6i+lWLvm9AghAAwVIqnaRipLKA5GwNyfX
         eQGdE2VTKG1eEDFp3tNSnwqBIMj4ub2ne/LMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974647; x=1796579447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy7L9gU7KkPLPLhclG0WxSBdZi3FsaDGGURDexWFYzA=;
        b=tti/5si/SY8YYftlRUT7RfEkhKHyrYEbMid3mBvTrDHALzkdv6TOQ0CQJ8OEPkW6/O
         5XXA+5v7NOvoiDU2vaqckZRBramXqCjTzgjA/Xu46terVAH7O1qd0HG36SQ6UI9RKb+v
         947hDMZYAP5lgTw1fXFYqardAZAOn21Iij5Q5i+2JddTba5Ie+FOhEd/p6A7DyrrWmEW
         Dja7/+wXy0D5eUj13Z1Dmh5eL57dV7zq6y6ij23tH+aAZrIQeUBqvPOLAxsFpTeiFvjQ
         BqQQ2xVqh9cg9jqnit+SOb2bWpAO5m5zTe7P0DRiRbi94gunVrr1OHhQ6i49U+0ZtBsG
         u2Jw==
X-Forwarded-Encrypted: i=1; AL+hErH2iN5c3DigyLY1POmDP0KDgvscC6uQ1bYbx5CGW4pjlKMDFTTaYefIcE/c3DfW4n+IaDLt7rlrurg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YzZa8sGbJfbPKscOlX2847mPvH/YESHXgNNTxz8zAq2c5N9rg
	TtPihzSfIjTiNO5W7U5qllNqJ4MkVEiWbIBNSJ8ssYH/jToy8y4GkUCj2mR1vaEpzH0=
X-Gm-Gg: AZFdTZdcUV2cp2N+vOqxIgEF0KyVXLU4JdTJvYDJgZEmJuCQ9Sxu/VX5Oc5hVZNk6hh
	Vm3XindThf2bK1bfHBrAnp2GsWpAzEiq/xOuRn3TQn5a2TRW8DuqY45UOESfkSq0//E2Ir7F4wt
	sDaQiuB0ErkL/dpHpXlwC4Z/OSXVpYwK7w9gcijbANg8lAB0x9FRVRROx0TzbKmQI1EEooBU2NV
	40SGs6MlIbLrLGdA8OlrV4fP8Z5BgqztD00dbZ7ytQ+88IxnerhbLIjRv32/PbTJvSvVaa3oYFx
	CzIhwT0vzf1NW/hqv4h4BIFYTvd2NOU4dJyGhkbREXd3BAPgH/MUGuylVFSBrTI5GqPya0iqT6k
	pbrtFRSrkNWDzWzIH+xh1C0ynnGhjAbi1kM9l6Lh0LS6hlf4IxLcx0V8uiKtJufiZ7cm4TxsSbM
	fV2GmXe+EX+s/zUktUN2hevtoV9Q+V+OeT+g77d8LAJ/cM3xmNNbnjJtU1Z6VMUNkGF/n1vC4JK
	15bhv8jza0GR/1oEDpkTwEbx0KFU6fwB3FXB0GIWMi1niNuBZ6o7U2zgkydj+fkQDvp6X5lXSEP
	xhi0cm8y3gDxsWkY+y9DV4oaANM7n8faB94WYZanWb+cOIT+rrPsGee2nRB3sBMPOBwzvivZcQ5
	ubk/Qw83/ofSZqb9vUaS/iGqAQrFLHM4mTtVujdy3PfGgsltnfv/cob3MtBvAxhXn
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr32783988eec.5.1795974646905;
        Sun, 29 Nov 2026 09:50:46 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm35681030eec.2.2026.11.29.09.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:50:46 -0800 (PST)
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
Subject: [PATCH v2 0/3] SUNRPC: do not touch a transport after publishing it
Date: Sun, 29 Nov 2026 23:20:38 +0530
Message-Id: <20261129175041.1907678-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

Chuck, thanks for the review.  v1 was one patch; this is the three you
asked for.

Patch 1 is the svc_addsock() fix from v1, with the Fixes: tag corrected
to b41b66d63c73, the paragraph about ed2849d3ecfa dropped, and the
comment cut to one line.

Patch 2 moves the svc_xprt_local_port() call in _svc_xprt_create() ahead
of svc_add_new_perm_xprt().  I left Cc: stable off that one, since I have
no reproducer for it - happy to add it if you would rather have it.

Patch 3 makes svc_addsock() refuse a stream socket that is not
listening, no Fixes: tag.

Patches 2 and 3 carry your Suggested-by:, since they are your
suggestions; patch 1 does not, as it predates your review.

v1: https://lore.kernel.org/linux-nfs/20261128102940.733689-1-piyus@iiitd.ac.in/

One thing about the ordering, from reading the two together: patch 3
closes the only route I can demonstrate for patch 1.  svc_udp_init()
never sets XPT_CLOSE, so the immediate delete needs a TCP socket that is
not listening - which is exactly what patch 3 rejects.  So the
reproducer has to run against patch 1 alone; with 3 applied it gets
-EINVAL and never reaches svc_addsock()'s tail.

Patch 1 still wants Cc: stable on its own, since patch 3 has no Fixes:
tag and may not travel with it.  Patches 2 and 3 are by inspection; both
changed files build clean.

Piyus Kedia (3):
  SUNRPC: name a listener socket before publishing its transport
  SUNRPC: read a new listener's port before publishing its transport
  SUNRPC: refuse a stream socket that is not listening

 net/sunrpc/svc_xprt.c | 3 ++-
 net/sunrpc/svcsock.c  | 8 +++++++-
 2 files changed, 9 insertions(+), 2 deletions(-)


base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
