Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282105;
	b=m3IjEJTTDH5xZdz1uYyjyW7ZssvyafqdxXZ6YC7R9jkJQxCISXsUHUmjxCEvKeTOUifa
	 lSFimR0DEknh65F3wqOUAk3AcYE8FlEmnGxGmHrGUa1fpel38+hi1GEasKgC48MkaKt7a
	 mMgOyBZ9p1dRYWkgPuDVBJrZvkroBlSrd1hgJ2MUeNiCgRKcEGMfoDFSO/vVhQQRgiZz8
	 IpxiQFt5UnAJhQ+xtvwPRc66+wREcl3E+Y3YAia3iOBa01P+3xxfU3xYcHrJ3OFY35TTr
	 UDYfuY67OjpgTjuBTzoRX42fo9yamGMF0eQQnXRSqxnbihAo6yamweY1b7w10O3J7wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=x5tzCX2ZapEkfpIf0PcSWPIWM2TITQ0iUJhsQx7jlcU=;
	b=cHn4uoBkPmSvNfPMLMn2vGvAwQJ/kEwcuZ0PkQbgE6seNTk0dRnNg2Og4EvZ2aCooC+V
	 iMUPr88sOLF2s0Y4kNeQpJH0WdOyHjiRMwGOQQVKEjyUvLWdjpJ4XBrUzY2X6H5H5vy2v
	 0fhnlY8ZUlfxN7YEgciIiKBNx9+pdhfAz+2WGlfe7Qn0Bi71ExP7QnfhY5+hepswx112D
	 tyDYo6z4opINXHfjGWfOXXytNRSFzZma2N1G9VyOgZkIR1sUOGRQe1Yr+8zgT1dNlVlNk
	 H9+O7fjQrBstQwKCqrUf3vNfpI509f53o7CpRFuhlz3H8qfrpVp1AoyxovLraDzToEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=ZadE5cYs;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99893606A332
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99893606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=ZadE5cYs
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso2394911a91.2
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282104; x=1797886904; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x5tzCX2ZapEkfpIf0PcSWPIWM2TITQ0iUJhsQx7jlcU=;
        b=ZadE5cYszost85tPb4PFl43+0xSrKqFIVkAPAPvU2cTodexMg1mefwu5lSzUmzySx4
         gncpU1P7DT08pQ4FD4haIMhDdLyVQmOCALfTXf5LbCS5+WodSFo489IsLmWHfMg6X3wq
         BQ8B4lc8PiqBPd0iIXz3wIpxZvo0cFwB6v7CVAB6JEWTxyDrdiauYv8kpmV2igFEifcS
         X9KnUcxMSu2+TUF5ANrRDRGDuYiCUI97aHO5uOML1aML3GSKd4LhCuyM6O0eCo+1iyIg
         G/cBEbFcnWtlJWpp4imY/cXNY7JvJlptAO1JZ8unpzm6rLE1y7m8sZzj1EXTDowQGQRl
         kpkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282104; x=1797886904;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x5tzCX2ZapEkfpIf0PcSWPIWM2TITQ0iUJhsQx7jlcU=;
        b=wD8EWkHNUVNtFyg4ZiJPySo5ImXabKxC0oOciLZkRtqxI5Zp/XYPHpCfJ+PvddIFz1
         gr/2JNKTsXqIAJQfNpJRaEqSasAwryt4pkGSLWBAmWpLYJuslMoVN5rogWkb0W6mNBqg
         xyQwxfoeY4xIKpThJs53Cxgxs4ZPLXTfwopVJNOqSev2JcFeJf9IBO5N3zpS6Pe9YKbf
         poFEnxRtYcp/wa3QuXJkeFjXhrl+Id75HFvjW/Z9O+/wUe7/YIXFn/x18INlRgQyhDVH
         n59mY0E+vfpc1/Z2jko6PeQsIxsNSxl4+fnCK9XQ+AH57iTefgEdOwMYoBojq7ysosrE
         DaUA==
X-Forwarded-Encrypted: i=1; AL+hErEZAEB7kg+tQLqHkBME9y0PEhiI096OO7yy5496844GRZL0voSMz+OCgZUwE8u6jMXrxK2Yc9u1fgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+HfZSiEjfAQymyYMN4VsWiLB4+yt0KU08ZzTgKXMcPwfBLyX2
	VnHB3M5VXKnHeLW/mSSp2Uabh01Xh6t5cm9K/yO9PMA9Kbr7W2L6eYl6utqcpMY/32zsfSwz2bX
	hsRg5w1gp2NI54OFioynWTPKOraaZLseJZSHB
X-Gm-Gg: AZFdTZezeEwmGoNL3Y7vivDwyAcBClUOBIZTubumz8yvs6iTlwcMLxbKUC0+pURiPXa
	vKcfUKIXOVcIkZGuCk47+nXyTjBIdWTa/ROPiX+NMoy6POqME9SgzByUYLgFtQkIeL3d852YmrO
	L2rWVTmtyOmWwZ8ePmwE/afMB/4hvzmjlePQG7UQND97hdOYXh/zAZAV8+7Uu4wdAIxKMVdgpMd
	0CDoP6KD08Q6m2xb4WO2KquEXtElj9onLwZb85v95Aq+CxdbIsIT3R36cQV8TxDk9M0KSBG2sf+
	iEBkBbao+95BLVQES43MHAlvhBYJAxmM7cfWobE2S0QUEcv3Mu7i74ZBa2YLhdYqjNzpZBKPaTF
	YG1lTI0Xo8k9s4mrzn6jjCDjZVAmgzLp+dbV0elM=
X-Received: by 2002:a17:90b:48ca:b0:3ab:afca:1d79 with SMTP id 98e67ed59e1d1-3b9312e9b95mr195832a91.21.1797282103955;
        Mon, 14 Dec 2026 13:01:43 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5e9062sm431972a91.7.2026.12.14.13.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:43 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 4646334181C;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 20/23] NFS: write back before returning a write
 delegation
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-20-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-20-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209144.3021263.1236089801173119659.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=2023;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=EPbjxfJd384PnBMtREftLjdgDz5AiAe+M4n+CQPDS4c=;
 b=8+ikS76XvkumkWPuroZqOBBJ37BXjHvEQxI+lZr9UgAQxf6neVfbJShp5vNB1QuKMnMDusxNL
 YoOpx1cfsxlBvrC/ll3mK6Y9tm4qImZw60enNFuwdmZ65Y+hZUhkBsM
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> @@ -636,28 +818,46 @@ static bool nfs_delegation_owes_writeback(struct inode *inode,
>  /*
>   * A write delegation is going back to the server, and nothing in the return
>   * path writes back the file's dirty data. Close-to-open consistency covers
> - * the data written before a close(), so start writeback of the data written
> - * before the last close() under this delegation (see
> - * nfs4_delegation_defer_close()) now: once the delegation is gone, another
> - * client can open the file. Data written since then is owed nothing yet: a
> - * file still open for write flushes when it is closed, since the delegation
> - * is gone by then.
> + * the data written before a close(), so write back the data written before
> + * the last close() under this delegation (see nfs4_delegation_defer_close()),
> + * and wait until it is on the server, written FILE_SYNC or committed,
> + * before the delegation goes: once it is gone, another client can open the
> + * file without a recall to hold it off. Data written since then is owed
> + * nothing yet: a file still open for write flushes when it is closed,
> + * since the delegation is gone by then.
> + *
> + * The writeback runs from the nfs_flush_async() work item: it can't run in
> + * the state manager, since it takes folio locks, and a folio lock holder
> + * can be waiting on a WRITE that needs state recovery. Nothing waits for
> + * it: WRITE and COMMIT completion report when it has ended.
>   *
> - * nfs_flush_async_start() does the writeback from a work item. It must not
> - * run in the state manager: it takes folio locks, and a folio lock holder
> - * can be waiting on a WRITE that needs state recovery.
> + * A mount with nocto has given up close-to-open consistency, so there the

This also gives up CTO consistency if !nfs_delegation_defer_return(),
which includes kmalloc failure. I read that as giving up CTO consistency
under severe memory pressure, too.

-- 
Tim Menninger <tmenninger@everpuredata.com>
