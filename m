Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726430;
	b=MCa0CwRea42wvKv8iLFTvwzAG7diXXVJvghX1wopcP6mkj40kXCv8T8vKXkxmqrF7xui
	 HPk1QLh0AFqdi2a7FO5wNl0m7qXEklpypauoTijH7XKQ6MXNofopLRNmL9gMMWMbzv3BN
	 vJsBL52R/Hc+WqK5cfdm3WBWUITmiQi4pwLqOjxh4Ubx1rKocrzmfJpyU+1/9Ossb29Xn
	 V1oil7RThyGZv/E2Ep6R4VKdWEauhzc2xFD5ia/PavB2zOvrNo2cs5OKBsQWg54iOLXSC
	 g2RLOD9rYmnhOfUQxO/sGegX9MDAyaeD72UrC0gPW0X/1s8TJH2K3mbclFC50z284DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=w0XMMS9AYtMFQXnuTQOmL/D46SJFFsw/7QMRyhq90I8=;
	b=LU2UvKd0Lza6R0BL2JJMr66EDFxT7Q34ZOOSuwvsuEMtY0YrEeFWZwhZ5SJrb0v5KPI7
	 HDyzGTRMSR3Ui2NcaAJdG3Z7IpP7sUFOE12gcssx8GE32vSvSTzDgC/NEQ68SM4e2IgHW
	 xxGYv6FXWB9thNoP0Uz7J1siZvMAWnFylpx61TQEZGSQ4Td6nvVnTAo+FsK8trdIgQe44
	 sHhPugvdX3UfWSepATRm9NqzAeWGIn9+Vch5F6AxudaH5Ie8S/5qOpMuopznCb0QENOYY
	 jddtQylQcTaIu/IUc0y9HYW/nhJAjMJI47VrmDPo3499g/nXDiNphq8Teq34ZItlqxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=NRbM6Xja;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455EA606A31F
	for <linux-nfs@vger.kernel.org>; Thu, 31 Dec 2026 14:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=NRbM6Xja
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-57ed36fe509so4248194b6e.3
        for <linux-nfs@vger.kernel.org>; Thu, 31 Dec 2026 06:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1798726429; x=1799331229; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0XMMS9AYtMFQXnuTQOmL/D46SJFFsw/7QMRyhq90I8=;
        b=NRbM6XjapSB9/MwT98DDIweLlQz+lt/higZIMhR+PZRun7QAB0A5L8FYH/G6+U7p9J
         VtpIz4VtnzS1OVhL1bLbxPKJ+z+KqdWCglVy3SFx3a4a8OZlNj8iz7DQOyOiwNvQ6Iqd
         gvhl9Q+jZCiUdbCssQNp0vLLdod3NctZ+2QGyiN3ORJ3CBcnQ8lgcyCG5EVCgV8i41O4
         UrGbB1uI29SaZLua1ysOLulSKQrE+CznCdq4aXPiR/nqsx+LYRyAOYRs45blYI23DdPc
         WrVGrspNYpCd4aj93tn4YHzrZPFft+E36f22WJcBuv0X4Uj2HLhkpKN5xSUwJxLvh8XT
         IKbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726429; x=1799331229;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0XMMS9AYtMFQXnuTQOmL/D46SJFFsw/7QMRyhq90I8=;
        b=b46ksZaRWJE2+EuR7/rsuKmMEIPQ5ygc4MlyH2koCFI7cmf2WOhtO7xEUUl8F2okEg
         LvUdoiA1Wm3my6N1ra2hHjc69Sg6P1LHgedaUjDYZ2kSqITXX0p+8mHlpGS7wfHYa6pZ
         EJyDLwWrkKqHe2PJn23OzqcW3Cyho0KH4eaurNfRcVxY5/9SHR43NE1dc5MxUYpTQ06l
         dG9OZJ5Oe2d24ezQFvfKNwxZEzJET3k6he+L2Nv6ns5aAYzEyUYjf4nb6yv4kV53m7vE
         /1vfp9iu4J+pdnEPduU1jdmHc9Rfkc7xECBLM+7wuPGEwsum4tF/yWyV9vUjx+a7wZ42
         qijg==
X-Forwarded-Encrypted: i=1; AL+hErFIoiKUZcGP3alvlhsSER5JE68qrU17Vfl6ZLi+fsgZCA6kqL0K9W0wSnTEklT8vv4wmpf5fwx/xdw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmF7maCZAjZMBWYJDYgVrJAN2ppE7FOmk97W/Hset0qafZsBGL
	HtAaEmsEaD1ivJkbaYVxB2QOnVUmzcavh3RI/lHr8s3W9i7YDvDJ4mZFa5hH5gPNM6M=
X-Gm-Gg: AZFdTZf/JAQaS7LQ4gc9peDIoFLPWT8dcSoDrVW21m/OC+w0j91Usu4sqr2sPKBTN9G
	t/wk2jiAOPrI9WuqVmOvmHSAGDhkLqxRX7HxH8K0lIwwifLSJTdpK6or4kkYFgUK59hH3O552se
	ebvc0oSY2wKjOwkngw7OJPOQZcqDy7iqlm89texpglEuY11NMKSBse9kpgrz2G4lrdE1cKr1Ozl
	D+tM6DfUUO4tqu0FtgqnItM/HQhd2eduB9J6Ck67APbfw2CxCy9On6YxX4+/JRffA3tt8o31Zkc
	GRaqJSYpEODLx3HDWUHlDoK+xCZKFmS0Vo83lK8dQ8W7kkUUixNTsaLT8ZeZukzdGySBjHAu6b4
	UcYk472i38fJorG/ouye8Nq55T31EeAjBjZMAfbgD2BV6YpRsaUYOL6YfpXluYCxIG0aRvvbRq2
	sAR7sk+V8zuGKWHFJ6qZT6O4VY0b/+vYyFhnir4N+3ShyYsvwpDc1XTvO3UfDwjO7aGI2oYIZ6Z
	9PySJ+WPh50nsYQesmgF5y8lnVQBTmEzlv6M9eCTTkWIyMy5gpoayLTiZ9UdCYdEtIxrEpfjm4v
	YMDSBG5C1Ly4hA95iDtiIIFCMv3Cq7fUE7fayaCltrm6WxSk7yQNWUrfdq2EhblafGPxNcywFYq
	psUMxrht8IP9W2NI=
X-Received: by 2002:a05:6808:1905:b0:4f4:4eef:52cc with SMTP id 5614622812f47-5899e5aedfdmr23943613b6e.43.1798726429051;
        Thu, 31 Dec 2026 06:13:49 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad355sm26119081b6e.5.2026.12.31.06.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:13:48 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Mike Snitzer <snitzer@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/3] NFS: report the errors that O_DIRECT loses after a
 pNFS failure
Date: Thu, 31 Dec 2026 09:13:46 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <1552E15D-1564-4B00-8D23-9E3A1FD6AD2E@hammerspace.com>
In-Reply-To: <cover.1798080623.git.snitzer@kernel.org>
References: <cover.1796732784.git.bcodding@hammerspace.com>
 <cover.1798080623.git.snitzer@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi Mike,

Thanks, I agree with replacing my 3/14 and 4/14 with this series. Both gaps are
real: my 3/14 drops the error when queued writes are released on a hard error,
and nothing in my series picks up the error from a failed resend through the
MDS.

The Co-developed-by and Signed-off-by on 2/3 and 3/3 are fine with me.

I have a flexfiles server setup that hits the -EAGAIN case in 3/3 by changing
the mirror count across a layout recall. I'll run your series there with my
5/14 to 14/14 on top and report back.

Trond, please take these in place of my 3/14 and 4/14. The rest of v6 still
needs review.

Ben
