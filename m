Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002522;
	b=OSIKazV7vxzMOSi9jqhNjpvO3hmD/2IxchpM5btudI6ADJX5/HhZQhdKEdyEkht4cOFk
	 VTkUwzahk5b8HLokmYlxUHbkNkxJvbeEbfliz1dJEYHt1OjuGZbU4ARp6lL8s/WaNbRZt
	 kt0hVdocvebYbYXRjenAd41q94K65fFh5BxiPQ0DugOVhPuYiuVGjX/7PuydaQOUvnwYT
	 DTb4LRrib2JwsLDxU9Zwlcml2bxnISnyCYWUpNLMbhvuY03hj2XXPXUufUlubFFD5cNwi
	 XHpesV2kNpjggp0TEWCnsdRZJYfl1BCdPad0ObneFZjgiORCVR5ZUjFNdb/BL4LvJWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0fJrXvED54EyOxK3lDlBj4bzOyU69dNxa7scCEg5Jvs=;
	b=QhhReFCSJrJTj/oVPN1G9nTiRaZ2QrBxd06YUTlOpRoTDMDrkppob4EMSzKdFF+avoRe
	 RxF4RTuhbzETcc1jonYOMRssmSl5PPZGrlDMMK6t/0c+RzAHF1JpZJPQz5Gd42p7RphvL
	 iEi+QFVKke7850Dm+6cqUDx3K+3EzpM8D/wPWa//DrhKURBXYz/pNpSiKASJ7A+NHC3Fo
	 ffFGrhCRiEt+gqmkj7/6g/UxG9PGsoniv8+0P2LTyP0cv2DRX71LbMpaYzGCqZ276BViK
	 qX7OQs1kv6LJwS9BzKio1HR+YInhMRV5nWDya8+2QyLiL++2nrZP8edztUyo1xPxpKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=M74B4ZRl;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2804606A325
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 01:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2804606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=M74B4ZRl
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so5598293a91.1
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 17:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796002521; x=1796607321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0fJrXvED54EyOxK3lDlBj4bzOyU69dNxa7scCEg5Jvs=;
        b=M74B4ZRldSfckh558dvsGEjO1/ftdKUYEnL4rNfw+HgqJ0McfgZDp+gYhNGP/5MaYk
         cqYRGJXT6y37aSj8Cw9578b/01ejVbrAmMJuIia7GwNIGygaGvt7pPK2PgpSCUH/pa9r
         TjzBHUd/bvuqoOp4tP2AkFDjNISH73o5zmbWA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796002521; x=1796607321;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fJrXvED54EyOxK3lDlBj4bzOyU69dNxa7scCEg5Jvs=;
        b=ubHK8BjL+5njYQJagyZz0rz0WGxwhogHwL8lk+sCGRNneUWbhCaLei6lOqD2zrx0q/
         imiE0jbO66Y2QIalW6MzTbTAznhZMsG7pWZKOin/UK6MaghcCI5PdODy+kSX4aPQURAb
         auQZl1baOcOjWPa7za8FMuKgrSPGuMrHV6bLNLKZxwL110e7lrdltRfnCPaI012mPmYn
         7SfE5dUzHGhBxbMZDwOeInoH1y4eq7HYArt/d097GdiAIhL3QmBM+ToRwa51YuAxJc+5
         iCR8HyeO6S4Wj62qqMVyH24RpXWR4HBDwm6KcWvWxQIzwg5ObuXjnJPBs05aozjrWIpw
         Hxug==
X-Forwarded-Encrypted: i=1; AL+hErGr3a4JGYUR0ce5lnQ9XkKhTbTRcvWfVSuT+XdgLgai5iAOzInx5rDUI28CSRfUAOFGj0QSFISJmiE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8k9YACH+Bq0PNl9CheBeNAUBVPT64pEehJvvqECQ/U/jVrsDoR
	SuGn9KkL02XVjgqExyxhWQbWp8pwWm0i6TcmK6qKQwQkiX5KDcdoV3aw81GSg1vHZMM=
X-Gm-Gg: AZFdTZeyMl/Cu+dx6UQHt+q6vfgaIFyQ+b5mXr/E2jhu/VKCSvw5Q0nmiBvIRd6wPLo
	HJGMc+CaCMCGXsvb+9S8WvwiXXRinpwi87mEerYEnB06nKAQDFGICgldi2KuRajV1d9HsRiM80L
	nSMuwB8H0TVO4ru0c2sUJjgZ46JF1U0gKrUoWoM3DfUwtUEjSLFrvZBI3hU+w+h99MhXM536acr
	jDRe7ccHOqxpSDTb19Ekylk3JQRzJgHW5iBeDtSwRA4rEMI5Vn7xzjeMN1AUxEQqp9wWvYuiv/k
	lfbR7ioKMH3Cir5tEzGKB2JhslflGcWdhda/SfEtp1BenoDYwA3nHpHRXpapVuEzcmDzbSmw52K
	vXP8YX1zHK02xjIMq6sv/evOH5d4qW8ipb/heX3pQGBulIT2byyu+2tGKE3PZ6eRlv22mQ1jW84
	cvv+TZmwM6USoP6Pu3vF6ocxNF5I1E2bV0AvDCiZLvzJKVDyduHFcAwfK5YCpfixBxicAzjOTIO
	gT+nd2X2PSRUSekyFpeQ8W7+FnhJTqfoXxohqniqwaOJ6FTjM3ewglWgwMXUIUIB6b2nG29xPKT
	CEXvj+BDHeFSYNd+oas4wF9CzpRsWhfD+KDt8+tWqfUTaREtuUu0e7DKXUW0jCT0Pd+DbBBPw20
	T6OejL4eGdkKEvDQ3Hb8pS/HefwbM/0LShy4Qm+yGnBqmfEILwWpBOaFt+Z7gslHv
X-Received: by 2002:a17:90b:57cc:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b41c9b2d2emr33843700a91.10.1796002521194;
        Sun, 29 Nov 2026 17:35:21 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm8131884a12.20.2026.11.29.17.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:35:20 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Chuck Lever <cel@kernel.org>
Cc: Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] SUNRPC: name a listener socket before publishing its transport
Date: Mon, 30 Nov 2026 07:05:15 +0530
Message-Id: <20261130013515.1974209-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ca34f8c3-292c-4c6a-974d-0ff779c83bb1@slotpi15m67>
References: <20261128102940.733689-1-piyus@iiitd.ac.in> <ca34f8c3-292c-4c6a-974d-0ff779c83bb1@slotpi15m67>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Chuck,

Thanks for the review. We have submitted three patches as suggested. Here are the links to each of them.

  the series: https://lore.kernel.org/linux-nfs/20261129175041.1907678-1-piyus@iiitd.ac.in/
  1/3 name a listener socket before publishing its transport:
    https://lore.kernel.org/linux-nfs/20261129175041.1907678-2-piyus@iiitd.ac.in/
  2/3 read a new listener's port before publishing its transport:
    https://lore.kernel.org/linux-nfs/20261129175041.1907678-3-piyus@iiitd.ac.in/
  3/3 refuse a stream socket that is not listening:
    https://lore.kernel.org/linux-nfs/20261129175041.1907678-4-piyus@iiitd.ac.in/

Kindly review and let us know if it is OK.

Thanks and regards,
Piyus Kedia
Kapil Vaswani
