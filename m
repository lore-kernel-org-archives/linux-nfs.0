Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660452;
	b=1DeAXmTUl5fu6skW6+9t0NGZfvMA4Kzv6sXCt2iF3A2leTFX+JPNcWN1SeZ7HC4ZmfAw
	 YFmPupPQwdL5frmYYcKSkzrxdNneHh666hMY+Y0ScctjcKEul0QVjCGH564lvJ/JtzQRo
	 tTis0uBs4pYl+T70aV6AixDACEZgwiijXQAklz6d6AXi+kbFAb+yTjh7kASRY9pQpY1db
	 3rTNao3s7SfKPsTi98rGhW6dc8qpjSFKrteHj6gDc32zIMKfDFwojHu4jK2ZJ/Ua4BzqF
	 t2JX/FI2PQbp9iIwV28wuXOxOanFd9UQoNwPamHKSzgJ4ru+lYDwA8AdYXxbp55/6NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LOTDtBoH5Bj5l4EmOGLARKbbsW7QLAca0WKdRh3aXVo=;
	b=tWW4VQefhXf7NkkUGBKD1BTsPUY2iocvAk7daE7DrX67yA4ATiuTQ1UKMccI47ldxTVe
	 qkWIq8vhIDFp3pBPr0IC72HEXGL1y8qJeFp+waqPy7I7Bas7zpNnraUea1YDH8wT6lSkl
	 FukW6jev4pSYUvOhWGAtkOqgwEWzCry6LBkYJB+IkmW3CfZ/XGdn3tRwX69BLHOJd6S1I
	 ms3eKBPxe6mltVYSp4L38/1qXnAfVCun8vBPsPhjY5NoQO6P1ZlGvBBlgNHYXj2U17jBR
	 5PNNblzV465IoJrtJJZ91pmctkmTiUcqGPId9X8Oou5JobdVAqS6PdZRSwRSrLX3uFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMf4eOeG;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3021606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3021606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMf4eOeG
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso3210118a91.2
        for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 11:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660451; x=1799265251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LOTDtBoH5Bj5l4EmOGLARKbbsW7QLAca0WKdRh3aXVo=;
        b=nMf4eOeG8VnsRyZ0fIslG3/I1AVgcQtk/951NjqDutJHtOCotjKTMFn3/Rn0Q0agL/
         flZGl4B+BE5GAwoZUoch84PAVE/SlfLFtCFokHcXKqepOkyLLS3A/DTlV5WM5QNLwqmc
         /dn6v2jBYCs1vBTIvwygEr0dgO+Li2ECgqOm40eI+t1cS7UA2KTfeHeARPAGn9en66OO
         y5mfDRQp6DE097PEtJr/LWF/znSaPb73HSSKDJsj6sPTAGSp01qRl2UxZUC0reuWLxvQ
         5r6TMCRhEZy9J+3tiDXAPBCoXbqIX12vquQxjHM8rBR56OEiSCfVdP4l2ij/ehOF2HjC
         JK1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660451; x=1799265251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LOTDtBoH5Bj5l4EmOGLARKbbsW7QLAca0WKdRh3aXVo=;
        b=qz74+COjvTD1gLPT4nEwPy5D/Pg0B1KEkRqzVUsa0SZUiPytWohYEd9+h07xQpo08m
         FwttBvA4iO2oI60zyZsulV1ctII0QoUBI3a+DzrwZ9uIOyAXQLAnuk7ZQkjSN4/tTfJz
         jPyeXri1Up0DEbQ3TCURqAFuAdYVf+sGmm0XISnd1xxyjPViKuHOL1FVEwKldBa64sfW
         rb5lylxUUREVAgLYRWBPwaaALG2OhD8v2A/ObPG5WZusmDbPU8xgui4adRyi8M9hTSoF
         pOTxJXdIY4YebzAJhMIYwDJJT4DKWKYBx6nIJZvm+ZQWnd4xD+tsLxXsdqsXfkKZdJRp
         q2Pg==
X-Gm-Message-State: AB4q+uGJMMDqI8Or/i1pWajWscy+OPwhzOE7dtOYAevv5H/OKjOOfzcB
	bLLqpCP+ampkYCx8WpEkeMn/VP0xHPm+LexOj3ov7QiHS3wSlG8tAfmlbOAb0g==
X-Gm-Gg: AZFdTZdBoZ6ufBDm2+qn4Cjd+dV1771pCPzRHVl/HxbHmP72sbcjlmsGcRZlvC0/Ewi
	rMdp6/nkuohtK+YZpSen/3en78BtLXtWvW+trj3T1VtJOpQXTuT9rg9l18/OHsdMdZ9ju/ITwkC
	Ki/MdM09tzRrto1Arj2sYsqgrr29HSzxEWFuaQx3StN5miX3qcedK66d4I5F7UF7To+fjtfIc5D
	TjC7aCGb9oLuBWX63/ShtvNhjX3S7LlCfPjXzkrC0GVOt/cOfyvMFGCsGvsc52SQlaQLKx2u3qh
	N4b+6nCdF7zLuqHVU/e9PBhCscR8rlKDCwoRoGcv83JHXz/Tm4FdwMZnj8wAFqMdjlWPQH/lfgt
	0cGiMm9IuhDBCcjBYq+faTfEQIkE/h1P1urf/IdIIGRQ7egZ2DkGMS1krH21brKy2OBAzl7Oqhe
	TNJJ7QxadeMaeT0lG9LRKnEGeBEdAmpSw0djjdxXwM2jVdaHRMnZKd38rnqr4qLD6ZzfT0X1SDo
	pxmCFIx9X3ICoZVw+J7wMCRImDqujeahV7qJ/fJRZZWd3EkD0hlpVuDHDk792VqKbE+uWIOfc53
	Kh+gKHKj015kTXPwHeTublMKASgf3OiK95v5rtPApxGgMa16ykpQ+zCS1W5FFbhH2SH0C4Ac6RH
	ripU+7qzaeLRxsdERS522WJqu+/iJDx8g66S2mSIlPEYNrYFFL0WaeWa/oYYVm6qi2jNs5bkD+i
	vT
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr20073251a91.66.1798660449506;
        Wed, 30 Dec 2026 11:54:09 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm3825300a91.16.2026.12.30.11.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:54:09 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: calum.mackay@oracle.com
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH pynfs 1/3] rpc: fix AuthGss.init_cred() with a source
Date: Thu, 31 Dec 2026 05:53:53 +1000
Message-ID: <20261230195355.3264497-2-ronniesahlberg@gmail.com>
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

It used names that the gssapi module does not have, so setting up a
context for a principal other than the default one always failed.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 rpc/security.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/rpc/security.py b/rpc/security.py
index 79e746b..872b828 100644
--- a/rpc/security.py
+++ b/rpc/security.py
@@ -254,8 +254,8 @@ class AuthGss(AuthNone):
         target = gssapi.Name(target, gssapi.NameType.hostbased_service)
         # Set source (of form USERNAME)
         if source is not None:
-            source = gssapi.Name(source, gssapi.NT_USER_NAME)
-            gss_cred = gssapi.Credential(gssapi.INITIATE, source.ptr) # XXX
+            source = gssapi.Name(source, gssapi.NameType.user)
+            gss_cred = gssapi.Credentials(name=source, usage="initiate")
         else:
             # Just use default cred
             gss_cred = None
-- 
2.56.0

