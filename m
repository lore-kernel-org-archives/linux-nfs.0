Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282103;
	b=bE2a8W9jZ0nHmojHqIxs54ZvpMOnG6um7l5H7O2kaZIWd6vvC/qT7Hk0f12aLMJU8W/1
	 hiTaPcCfUuIohmeBKphI1lXl8SgALDCvFnOFJcgnCQXhcypmO2xLP79KzbW/I7DpFVMqh
	 R0wYqPzWo6op2kNL/gvA6Q4HCF5uXU7sV3zqfB0K8qfF5d5NAC2vMyokDrrk3uxklkw3d
	 SCmzoNMj/CADMy6buYvli+dbLoTYxOxNJSwek3PBxKocHGb27U/4YOI6ybOyyud+kYmmc
	 UtwQzGpGioET8SBye8IVwmMfJZHFA8ckkdfW5zx3JoS0My0PtKJRbEAF5UrX2yQUY1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=inh6Bqz+mS1OpL/tgV/3sGID05R5W0kuxy35tARxfCQ=;
	b=y+N8mc8Ysu9sUcOx6D9NoqvRxaEN8TRTNXLc3fy/+GbvQnKntvsegNeWyP3db/hRcXXq
	 Bf66lIj7pjKaiB9FF0O5VGzLBMlqJekTX6H0VH+rcShInU4Om+eTDk2Cef4+ug+6raxoo
	 ToEIGl/dWqVrHXUkrFr2EgXcVoyvrtdliotPocS9s08Z4+D7bg/eJtVyMSRsW+6vWLvwm
	 81RrDS9jBRhWaLdPs/5iUyX5FyuRx+zX4aN+piA2MWy0iFH1pZrA9GN38vxCA0Q1QAVZS
	 xHUUKafgQRJW4LtWJiP0Ddk+hBbi9l1/ACythdzFaEav/ID5zLXAGe6v6RxbuCISjxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="DM9Avp/0";
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3F8606A31F
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=DM9Avp/0
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso411605ad.2
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282102; x=1797886902; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=inh6Bqz+mS1OpL/tgV/3sGID05R5W0kuxy35tARxfCQ=;
        b=DM9Avp/0GlPa7t+iAJzDxXZF5V7AoWWys4/5joF9MNLltlG3K7rMs2lpkorEdVh7w7
         9SJWh9SEmOFsyJAjq939gBhNRI6dn+DrdBXdJ0ccZmMfpBorpNiAQ+jUe57Cxuw1wDF0
         wcQ90F3JnXM1RqncTKmN3CjpeAi2ZFhJ+5FZ1tWiNguOrw/fvjKm7SPHTnn+pumY497n
         PVDLUksD4WXK624kJMqXjNE1GhS/4RTeUrw5r1GOU6IsrFV0udWMB43l7bud8FIyIMBl
         TIVmDTYDK6GNG31+oOjFT9bt2TvnaIjImgs+FNkOTQCur0IzSrZMyU6XKefQqKHZ4S5A
         qm2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282102; x=1797886902;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=inh6Bqz+mS1OpL/tgV/3sGID05R5W0kuxy35tARxfCQ=;
        b=wdzFJSs95+w8RcnJ8x1ssF6tNYaWcSbnVg6MkS7+sImvoqe63Psh4gX1/78vWI/hwo
         IGdmgDs1gsC/xWOoTd7hibMDzHiA2b8s/nyhgwh/2b/iOaKlC56QvBSFxGa+rKgb49w5
         z75cG++/cWhvhDqbs8Tu/OT66haw+riPj/EIRwOoivky9fzw2CEVEC2rtVX/ETb5c0CL
         eFBBXUB6xD1eQV8mFHBaxE1Ok+nWrVVHwgRQJzHoX0i0kYeTmXdLB+zy5JWjLA7Y0kyr
         kJ0c8OgZdJAf/uzuFh8a2+1466w6YET4MgOYFVspLLGmpeebwxYRXv15wXF06v3tiBfh
         3iQA==
X-Forwarded-Encrypted: i=1; AL+hErGxmlVM5O3qY08DwOasUDzjBIexOJ/MRJB4oi3fr2pU+3B2DM7KPe2MJhaYU2oZrhEdxiZGPeUe+FI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHg7ZgHIWZKXyi2eHfPHwMx0o+bUQHVqqeu95Mq1XIyeuBaKBu6
	OncXNYVQ5JhzYIFOnlIDbmpvXqWv/ujbYeBi+Oj7DhqKQNHa2Mha7k1jpulJZogndi/b+AYkKix
	Pelj64ooQ0a/BDVLEJp7IC+0SE9boQmt9Ynyv
X-Gm-Gg: AZFdTZd7nJTY3wHx6PPk3oYI4mr196GCSJ6YTDhNjXASYuPVvzLuQuWlCO4BCHDNiPQ
	lJltDqW5W/CFusJwncGGl6Fh1QFSjD2iplUMzk6BpA5PBFZVFRDC7zV2pbU5rttG9Wm3mduEVxl
	c+wzIbkp91EylkkS78YcIxcL3KlLE9ppZhqMdYbbtBnT0mxHlkrXtfaoV/KjI69K9heJw+CZWzN
	q0wcnmAnBhzwxK6/aj49yWIhYOSZ4LR8jPHHwi/3+VKreUyrhkVQGRGBjuM3s1EP2k9lfltJN8q
	GKcP7lJDH2jVV3Hbb2YLYr2suKWU9BMqHd+9rQcf4lrO9jkbJAIqD6yA445ifOXGQ0N9J3HcMwo
	dsZzmLw4xaKlv/dmOusgmIz8h00b6rpnHJFhqyhM=
X-Received: by 2002:a17:902:e750:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f504420c36mr1060275ad.5.1797282102246;
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b3b71b8csm3575715ad.35.2026.12.14.13.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 3072C3416D1;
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
Subject: Re: [PATCH v2 14/23] NFSv4: give a held delegation back when
 REMOVE or RENAME gets NFS4ERR_DELAY
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-14-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-14-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209132.3021263.1697446814083394598.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=591;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=2Qu+fPYocle1gKPyJVlUTBgLMhWpyRw/a5khN0cb31Q=;
 b=6UrJDbqCt/msOc2XMB1EZcf+S4ii+x+vYLj2rDKoV1O/kTc3orDuJU1aPJyosQi9rAowkvZK7
 koSfWXMVoqyB4yqe7Daf8VfDG+YgwBKVAsMXy63kGDOVImtcA94EMJS
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:20 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> knfsd hasn't recalled a delegation from the client whose own operation
> conflicts with it since v5.8, but older servers, and maybe others, do.
> Such a server answers a REMOVE, or a RENAME over the file, with
> NFS4ERR_DELAY until the delegation comes back. If the client holds that
> delegation over the operation, with nfs4_inode_hold_delegation(), the
> retries never succeed.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
