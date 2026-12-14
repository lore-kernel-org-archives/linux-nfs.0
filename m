Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282130;
	b=gF/n3ezcgGM0lU7HWdws0vKE3rj5jsZkWZHOuZrOl38/nVt0/ml0WY6Yk3PwFY99nR18
	 b8wwNl9sIA8aHYUUCcwswgs0RCVDbIlA7MmG6bdscj/PWRRs0y5XpItzBRGmcbQK7eCEz
	 rzZdPkiqtCqj+6LR3zrRE2rd2hLijSWo+ozlLnH6vlOxHCFZrfdQz7mrMXnQa0xLctm6q
	 p2KV1FjzsBAcrOHKmPLjzNqWoZD0TRl+SfTY+U35teczTBTtcz57pX46fzdJ576HlHL06
	 G8VwLHdNHAKekuw8QzYPnarrGR+eK2EA94U3r5nwuq5w+xOtSJFGELySWPUcVQitR5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qeFhHkNG7w2vI9SucgFYf2U+qZKLy9KfwMJYuM730GU=;
	b=uTfPS19drIsTrfMjPAUQAEhA7NgNr15fQXT5kMFNhnEo2g3ITpDXVZAfTGC4eS/G+LJr
	 OZerR681zHPWsXVXP+Fxz/gWpf50xSYzFnuipKC6tfkYe+8cP8oNIv6VG8oIxuZp8t53A
	 4plO163zHnHmg/wqB2e0KFjTUBJwiujG1NwY1tNY/b2GnMJ03I1BqXTQrbgb3iBzV4fqH
	 zjVkLzv9lYKVSbwVR4lzRD5rysWBd2m9I0fV+hjVNsbIxqQsnQffzd0UywC4v+uoe8rs0
	 8pygZtXS1lKIvm558RKgpQ/aDW1DOxIsSfcacbHW1qgynYqX0k0eAZICgwuXkrY3H1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=dGgvEZPH;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8384A606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8384A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=dGgvEZPH
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f07a960666so510625ad.1
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282130; x=1797886930; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qeFhHkNG7w2vI9SucgFYf2U+qZKLy9KfwMJYuM730GU=;
        b=dGgvEZPHu/xYlvcBB04OSOPSIH5Q5zoJ8EAcpcvQ84voIZwI7vnqIlDICRlFks133M
         2uA/BWdJ22qMPd+6NBrxvfKLFElKquTFNSzyuVMfN9pr8xU274ONsTzZZtjtA/L8rWuY
         rstnufkaTL/43EiRdW/W4b/coOB52KfflZ3AIFJP1KpD1wG9PDC8Yl+PASz8BsafNFVz
         rrjT0XN9htcyrIPOauIrCx1TZl3A97pyYYwGAD9G4cGre9935b5pEtOJs8n7c5EnNd5g
         5qM/0zrca+BACNOhJfPkopGcpDwIn0NavAuHNlV1rpsuN83nCyR4YRZZ3AXETollTuWL
         ydPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282130; x=1797886930;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeFhHkNG7w2vI9SucgFYf2U+qZKLy9KfwMJYuM730GU=;
        b=pUm/zd+wY1qoIj820ej6E/k5pIpttduMCNaITauh+HZ5+Di7m92R+tJqWvT4TxcqVz
         M88xQuMCcQzrFGtvUqO3Vvx/SLSzMxDHnam8j2jBWdj9KYCOf27GUrck9zmkMintGxDO
         vVlGs/vG+4FIRHqrpbWivIIruzCwFDX0BMLcYPHPwhdfc1BE4S3kuA4s/MZU65lLtr71
         Ce3YfbRuOs0dIQWZsvDrZilnvx9ee1jDGLqin61hdFVT4kpAsgz+ozbAhuVAW2KG92yE
         XxD5MfBeRkLHTQowCKlwtJZWFO/xpqQgeIZX/ixzExzgIAqcCwqelWp2ocZrk1LzgB+9
         AifA==
X-Forwarded-Encrypted: i=1; AL+hErGt/st9O2TZRVoRNFH7ZH8g7U0/5VlYnbp5B4mby7VLu6LMp0OR3JWcxpdH0rrljfZyAXKnqmeR6Ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4JR6tCNznhS6hcStEdTt/O639EQwjYF39nx4BJRltEdncNMdl
	d7VQJ/yikfb/mEbN3o/s0jRqTUo4kNxv4VWuKICl91A+7Mj6zXSDP/0ER4cjc7Uyn9J4L0Bffdi
	zUr5GkD68yzBTuElOP/SR3qG3/WQWjx/6Dvag
X-Gm-Gg: AZFdTZfT2x05ZLXQVk7hjZWGsT64Rf9Yy8ErIvu9MuU0CxUMzmL3K2H6ueJHsl0FleR
	RuuAu+pe76qNKbca6RSYxZQ4aXLh9dEMTHTT7iggJEWv2QaVgJUwN5GFCpdP0U4i13WRDmTt/M2
	NdGXJtHXbXKx2MPVEblF1CA0M/wtyVRvVEy47dl77V0qllWjG2gPTflSmt8/wMb2nB0Z4T+Nqwo
	ge25/xlFlTcqfi9THT0KXRIh7T2N52679xhP7eQVzoEaAhCnl5+qhcQ8vSk76okaA0oSeBvkBLz
	siLtr/8+mh4qyCDoNspWXldzQ7yUZkBXrBNo9xdkNm8bnI20F7dzzzXPJboeU/S1tEsLSq7u+zT
	2Nc42d0Xv/M3lQDhuhIaxvdyXVtN/d7B+59v3u48=
X-Received: by 2002:a17:903:1b4e:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f4a9295d9fmr63408425ad.19.1797282129684;
        Mon, 14 Dec 2026 13:02:09 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b3b82de3sm3493235ad.41.2026.12.14.13.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:09 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 16140340D59;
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
Subject: Re: [PATCH v2 05/23] NFS: move write congestion state to struct
 nfs_client
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-5-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-5-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209129.3021263.3264178198213911335.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=786;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=CDU22bZ3BFi07WuqfpQklbSoVLRDdz5HPaqmNrLgS/M=;
 b=j4qOJkzpaPlFxYI5TGSAeeKtg0nNIX8Lvudsk+5YIAB5NXZJXYiTQXigJmNGU/u4ELS6fg4np
 9X7kHV0oSazDeGm8Ev6yFb8KRXg063nl5gXo4sc4PmSAD8PGXJOrphl
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:11 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> The write congestion count, flag and waitqueue live in struct
> nfs_server, one per superblock. Two mounts of the same server get
> separate nfs_server structs that share one nfs_client and one RPC
> transport, yet each gets a full nfs_congestion_kb budget, so the
> effective limit on a server grows with the number of mounts.
> 
> Move the state into a struct nfs_write_congestion embedded in struct
> nfs_client, so that every mount sharing a client shares the budget.
> This also gives pNFS data server clients a place for their own state,
> which a later patch uses.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
