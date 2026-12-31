Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730799;
	b=QVrJ/AhNrt/UTso2MgPvhFaRXt7Kds0RWHzZMyegVbmXubhSM0B2rRUZr6OveNU/YZRy
	 1QlA0IjtH0EP4/uVecqzFrgSr3QbNO4VG6jCmo+PTWekI8LOy1LnPFx4HEIcfuVjiMWhm
	 0gpSW1mHydRgeV0IJ3Al7oZfvlJrp7Ai3WTFCtzX0ht3Cvxo/2uN8FwvFdUHuBZ1E3hRF
	 U3koddcwALs4oaAiO+MInAl5yiXDXlKtzfr2afW3hk2fyL1Bl4HlsptNRNDNb96OL4cmV
	 3+L83DElmH4pZQD4wdfjoP5OU7jtmwk/zsPD7e3bQmds6jw8+N10Ugl9lMy0cYneW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=jJI5mjp/FngW6vfpC7pC/SzJ5NgDEcq3PHtLWcdwS5c=;
	b=b/UDwC/xN7501PkIBxG5l9fO3h4OXGsb0tMiOsJxDiolFvfC7o+/RplnRv39A0uDZnLR
	 x8nGxytgu0wPHEHlFJ/enkfcUK2IIrvhZpjH+R13y3wNC4eRir7qFWNuXhmX9qm1eVg9O
	 +kKYAL9dZYtr9/J+MZbmK+l6z8QCHnjgz2QrZ3X4DeI8T1iMGYL2Y2b8p0vEd+YEl3eHb
	 L+xE8xjmA0Pm7HfpIIFsZj/YWFpa+2MN7mZjhiqxRDvox21vhiXSdfz4GqEktTVKTh6QS
	 0PRa2cohFpaoMRUw6j0xHTCVFwnREZOg+XtidtnUW3PI9sLhJYNdZUNr0VZZ2yjGs0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=hAM3Plib;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE3D606A31F
	for <linux-nfs@vger.kernel.org>; Thu, 31 Dec 2026 15:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=hAM3Plib
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866d2f23036so4297867a34.1
        for <linux-nfs@vger.kernel.org>; Thu, 31 Dec 2026 07:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1798730798; x=1799335598; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jJI5mjp/FngW6vfpC7pC/SzJ5NgDEcq3PHtLWcdwS5c=;
        b=hAM3PlibIXzCrNfRlj6/5o1RAa8vEdDf1vr5sPQD48OQAraG3MI4bbo4G8GE+9m/lF
         A5ow0NDrhk9F+KB8T2Zk/JHt6ub+W/rp/jig0gwMMBfEwZmfbsJRGprAQiGyfUH6nYIn
         7NhycE764LPPBBHvMIqsu48Ejl8y0g2jBS9ZcLWI1XXY5TvACt8EEaKO5YB8mS+y9UPY
         Kx7SWHd4WscltcDRXzOg2+pdlwM4OMIab/twjLekB26AcqeWWwiumk1gbnmakEYFGfW1
         KnoU5Rqb6oe3OEPmvj5uZdgWiFpv9Jw25yY3GHR4p/mZqix5T9oVpIzwR4G0kgj9Rj2k
         ehVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730798; x=1799335598;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jJI5mjp/FngW6vfpC7pC/SzJ5NgDEcq3PHtLWcdwS5c=;
        b=wzvwlxm9ZfyKslWNc6s1mKSDIaTMGp1mhTh8Y4/RT+Q/4iT9eeeJGTbbwyjVvoFPhD
         Ie3430GXAxdAl0Sm1KjcB+/L1JWdCc+ssq3W2CPb3C1KfILzcFlDGfkHur+qs8Zsh2tc
         jOYXy3j6fY9tju5BTwXgzxdHNo/TrPXGn4d2UMtW+RZKGucdXZ/oFRr2AmzEuSiqzS3E
         GPNVooEbUeKRfrvGrJJtI/mpSYVFIB2R7GAo7ZtHJVftJfeWZzr5NREdaKubcspXA+KG
         hOJ+wC7tZHga6TIwVoYY04ED3RMB2o5931MV0gcRpXXWUSu7/MpqccTVKM0GEyPdqEfc
         1JEw==
X-Forwarded-Encrypted: i=1; AL+hErGoj3goQL2bGSVVFlh802EHKfv6H0B0Gchwqn/4uDbU6e045twdkjRyH6QyGOJyUGLw8t8XENBysus=@vger.kernel.org
X-Gm-Message-State: AB4q+uFimiBke/zrR7sDu39elzGqVNd8UH2Nz/obKCP3TngdbRKfAZyM
	hc6W3potZc/XjvpKlN18z4YZx374jUA1hsrGGdXQkF4HZBe1jJju5BEynEk+YS11HwW566Ik3V7
	Rsxm69ec=
X-Gm-Gg: AZFdTZegbkwjyWriC919KsqkjwjjyQOMJL/FYmTrb/RwR7F9ftDs/dfGSOBzQDSsuZE
	M6BEq0tR0asGnbN8E8hrkrVd1sjn66yNL4WfTFpyDT3xaRilG1KAxdIn7A4qR2k5fmZi9oI+rHy
	lvDoHF9Q7GPT0Qq8XnpKuVZJlHuOLvA6bVwexOJcugbiapztFEXj2wKWPDZhPQvmxhb1qLz7LQ2
	G1mtxBPX6q16RoCez+3aI0oFZztwwHBEzk+eGRYpIYYWZ2/wcdz97yQIujY0LxfcT9YoRiv5SiT
	u10LcQRhEpf5Y6oJ2uNDbMdSe3rp1gznCsS/AzB9eb7lnhCOniKNvU1tAzKd+NA9nBNTifHRJQc
	1O37AbcUzvPgefhH2o15wp+4so877wjrFbhAocz2UxPj60Ll5nQpE6ugAD4nGs6dIbUH4j0sBAL
	ABxVtp0clbPevaOZpSyVyLGAfurRH00Riz0BXElcYb7eOJJipqPDzS+UYvkcpylUUHhhApGwXzI
	higpG/yPfm/83F6SEFpgY7O4JmL39MdMInaDyeHP05k+bObaaFmlL/PT8Qzzca38XwHCeTitAZL
	E8/7KgegA8vklMwFJ5ZGvKiE8rKvy/eUvOW8YBMQIgAfHPso8v5piv7ENwXWUP69dWxFEQ==
X-Received: by 2002:a05:6830:3152:b0:868:6f68:879b with SMTP id 46e09a7af769-8686f688897mr6215170a34.34.1798730798051;
        Thu, 31 Dec 2026 07:26:38 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab7besm35580087a34.5.2026.12.31.07.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:26:37 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Benjamin Coddington <ben.coddington@hammerspace.com>
Cc: Mike Snitzer <snitzer@kernel.org>, Trond Myklebust <trondmy@kernel.org>,
 Anna Schumaker <anna@kernel.org>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/3] NFS: report the errors that O_DIRECT loses after a
 pNFS failure
Date: Thu, 31 Dec 2026 10:26:36 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <02916866-59C7-47D3-A140-6511F6898046@hammerspace.com>
In-Reply-To: <1552E15D-1564-4B00-8D23-9E3A1FD6AD2E@hammerspace.com>
References: <cover.1796732784.git.bcodding@hammerspace.com>
 <cover.1798080623.git.snitzer@kernel.org>
 <1552E15D-1564-4B00-8D23-9E3A1FD6AD2E@hammerspace.com>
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

On 31 Dec 2026, at 9:13, Benjamin Coddington wrote:
> I'll run your series there with my 5/14 to 14/14 on top and report back.

I ran this on the mirror-count setup. Each iteration is a 64 MiB O_DIRECT write
while the layout is recalled and re-granted with 2 or 3 mirrors, then a compare
of the first two mirrors with the data written.

Without this series: 7 of 20 iterations lost data, and write() returned
success.  With this series: 0 of 100, with about 12000 -EAGAIN cleanups.  With
this series and my 5/14 to 14/14: 0 of 20, with about 12000 -EAGAIN cleanups.

The base was my v6 1/14 and 2/14. This covers the -EAGAIN reschedule in 3/3,
not the hard error cases.

For 3/3:
Tested-by: Benjamin Coddington <bcodding@hammerspace.com>


Ben
