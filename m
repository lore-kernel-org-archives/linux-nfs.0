Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064184;
	b=b/5p7NAgWONb+VyDptZrvM5GRkuccKZq12wTq8oEA+MOHXE222vxR10wRnsXYfkJKxKC
	 PaeyX2CsglUZD5W25p3oiPpWDPDpaq31LIh2AV/axU8wLFzFBfsB5OA3lupwD4+qMMLQY
	 w7gpLzHf5+p/c04Bfy7Kq0h+YvMJzlSbDDSyCF6S4lwosSbNzWyZ+wNygc/Wz0tluVLk6
	 3CPVPWaMF3VhUeJiQA5NYvu5jNDggM/7Du3knvndMf+L+W6lqOcIIXMDnfS0QScIXaKBA
	 3F/QgmDbei6wExPXIU/FoRh3BxDV6ti9d820f38+cbSKShqE+fMYHgq/F7AdCzXX1iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
	b=NsjP/+kvxm89kc0Ekw5RQEnq6DOpPnTlAjEnPpwnPRL2Z16alGIMzWT+b2DwDCrR9a2+
	 qpf42TOUSaLa6jyxpZCyYiE/sCQ7m9enyxI+OJKv8R8gZFWnEoJHINn0Yqje81ZU00SZB
	 8s9zuSzPfdELQ5g5/xSBOtFctHynmisNY5u7rnkTb94x5yi8wQB36SO6HP0R8G6NPqDur
	 ApbZCR8u6TywuRAsQ5jnSnug9mC/ew2cTSzqo/gz0sNZCSaC8l0lDvLrYRUQ3eY+OT6Fx
	 aEpVlghlcH4j57IqcVW19ZV/f4l0LHHe36xgr47TvsbBbfw/nYpUhXZQ9gq0a4LGrcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBDB606A32C
	for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 08:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBDB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67c58f18765so1095488d50.1
        for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 00:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797064183; cv=none;
        d=google.com; s=arc-20260327;
        b=YUryA5hAooxdQIfIsePiceZ7WAtn1JGdYEz0shmdCfcIQB88mTB98adhxHAnHJs0LM
         AsWMfwmUwaGTS+1PZ0uKvLAqIM8odPcMC0ao0P6AoqdFc6EzHjSkzEorhVVS7krfsFeC
         SLcVI9/05xtplN+YFPjUWtR7y7o49GwgePNzhJvitu8RHIct36qPVu5deyw4BtFKIRLw
         TdClCazsRGE5usQsylfJW2IMT3kmSgVF0l/73fqZS/rQYBPpKolavO3snU+kcdM9mpYF
         cUFnCtchxHKVNDTTebYKD47wjDUWh1MTo4M5tWAL3Ttzg4ib5XZcHai9X1b/n4bZZw+i
         AMcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        fh=87NmMb3rBDJoCIippiL8jmdQasOfZ+36I1Y0Je9kyvU=;
        b=g++HKwVOISQBK98AhS+zAW4VXs9YkzccjSVBKV4I8nU33q5nV/g7fu7F1P19vLpb/x
         VIR+YKUzxdt6cXi9TtR5VWmthSiHoo3P5ctw61oHljaoLadmilL5T5up7ar9/d/R7SiN
         RRtozocselvOTxc2rLi30HEM+5THEyx4fV/+YUvDz8birKOAkxRgQaRdOpO/It6BMz3s
         242JG/gL5lGXqZAJoF6gNKzELDG06huUNPTrpi4boiu84sMoKgRf82V1Y9D2KAs4Da2d
         7aTFVtI2M8qs4P1cY8O9zZQSeV7IOubNuz0PbD7aNK33L+1EP1DykQcOlMiEmT4y1CvI
         vHdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797064183; x=1797668983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=AIwAASbLfUYKzGdZACunTxF+t3O8jXTHp/buSdXV2B2QYNiglUC7NL1/b+ibv9v4tW
         1l687VZsP3jchzn3cGLLgXLybqTiL4AzJHOMVx107CZUWflgdH69XG+wsIaIdA3PLLsK
         aOawf99OT4mIJy2dKbhiZyfmqVRjVu4i4AiiE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064183; x=1797668983;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=Z6gtYRzy9/jL/Y589JYkf0Bb95w5gDDPc3LAjZYJron9wQy6PAEbLAUkxv/TPPomMK
         I5YhSZTZJngs05fmp0vV2oqAmnwuVOdb/xtcAX+g6oHgC9rtzYfMFAOKvDSHexkmpOoa
         3WYbRwSM0ZP/JpZiXJZs8ElGSVjuQhsWIIES9m9jkRB64mKxuHAmEdN3EQ+bSdeRDyfj
         hnoNgCtVVvgZG/Uq0qqlnoXGl1G71znOyYw2uVEOHmmGlEdM0mJzEcXPpoJCV8MRRpr1
         OCwtvYrR+dBoth7WqzEsgw3BqNDtkV1Xi8oKx3N/BTWaezTTsRXCoHRagv/4YTHYm55D
         X6ow==
X-Forwarded-Encrypted: i=1; AL+hErEAQrIEUMWnitnYvyNbWDDJnwN+F1wUM54fM+kWcQ49TkkCPaGZWqUMOs1wNlKF+hgT32NRVEjACdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVni4WVGyXpuu9rUct9dQrWRXynRaB0RduRSyx6ikTsaoQgxjx
	BnlXJySVHdT2M2+uPn52/deM+521QWte+aLh3K9+Nf3EqY2JqsxzdSIG10c1ggI4d/OZR3eHARP
	XJqI+FBqeb9ZqQGRb0/mg1uPJs9W0jIHCWkl/skEH0w==
X-Gm-Gg: AZFdTZc9rHK8D4ZY1gxVQy4dSTvKasi46Zgn1yNZPZXeD2KXLhX3ONS3eDYnJgI/Prv
	jeTP/PcK0FfAEUYTzOeIW+9on/4A8SntWFg0k63ILM/QGXXGrLUf26hs0969ck4YaJQTdWIExKF
	jtnhkHCmKt1aYnOgBmZatEN9Vl3Eo1Fl+aNxsQ3RlSoaUsjWj0gevOhSigMv32/DxgYXiMahK3e
	MfZtx1vNtZfeSYGcnZI+sgTAoxMVFrhsg1CL+CTMWPcfMlYgRrxZvnOCiBPiUKf/yj+5U0npnLT
	tWrk8B/4T8RnCN0CR9U8jMHDoDM20BLlpKtwX0q4u+Z69UlE6umj/Xj4cTd275P95U6O+dbMbqx
	SZE3LNUxkL31ETQ/ipKq2FUA5hMucwBW7Hm0wLJ0TIDuIFCugwz1K2w2h0gC6WAuTgSercghE1I
	01xaYozIahBNf88/dwx6yni/FmCQBxCjP2KHdLNvI8k+L1qU/3H6F/vAwYGb64zqFGQ+oRGjQkU
	e/N9Hvzv6zVD2mgBexRaMnnBBEuftuGWa8q
X-Received: by 2002:a05:690e:d03:b0:679:2a90:d3ad with SMTP id
 956f58d0204a3-68067e9e612mr42279d50.102.1797064182705; Sat, 12 Dec 2026
 00:29:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:41 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:36 -0600
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 00:29:13 -0800
In-Reply-To: <2026-12-11-1-daily-reply-0021@kernel.org>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com> <2026-12-11-1-daily-reply-0021@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sat, 12 Dec 2026 02:29:41 -0600
X-Gm-Features: Aa3M54pChsYX7V4WsAh7A8B6eUAFCfX9dGHRQ0QN9i4-M5G86oGC-X-tkNcIWWM
Message-ID: <CAFaZ9eq-tVac1AxPRr22gb=xJP3NzWVUDtizgNigMKws1Hh9pw@mail.gmail.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
To: sashal@kernel.org
Cc: stable@vger.kernel.org, clm@meta.com, chuck.lever@oracle.com, 
	anna.schumaker@hammerspace.com, linux-nfs@vger.kernel.org, 
	linux-rdma@vger.kernel.org, edumazet@google.com, kuba@kernel.org, 
	jv@jvosburgh.net, andrew+netdev@lunn.ch, netdev@vger.kernel.org, 
	linux-wireless@vger.kernel.org, linux1394-devel@lists.sourceforge.net, 
	linux-wpan@vger.kernel.org, devnull+dickson.wu.certik.com@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 06:56:35PM +0000, Sasha Levin wrote:
>> 1. xprtrdma: Fix ep kref imbalance on ADDR_CHANGE (CVE-2026-72469)
>> 2. bonding: prevent potential infinite loop in bond_header_parse()
>> (CVE-2026-23451).
>
> Queued the series for 6.1, thanks.

Could you drop patch 1 (xprtrdma) from 6.1, please? The bonding
patch is fine.

Sashiko flagged it and I've confirmed it in the 6.1.y code. 6.1.y
still handles RDMA_CM_EVENT_DEVICE_REMOVAL in
rpcrdma_cm_event_handler(); mainline moved that out with 3f4eb9ff9234
("xprtrdma: Handle device removal outside of the CM event handler").
With the backport, ADDR_CHANGE after ESTABLISHED sets
re_connect_status to -ENODEV and leaves the put to DISCONNECTED. If
DEVICE_REMOVAL comes first it skips the put, and cma_ib_handler()
drops the later DISCONNECTED once the id is in RDMA_CM_DEVICE_REMOVAL,
so the ep leaks and device removal waits forever.

6.6.y has had the same combination since 6.6.160.

Sorry for the extra work.

Thanks,
Dickson
